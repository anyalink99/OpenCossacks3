"""Compose independent local recovery branches once, then validate one tree."""
import argparse
import json
import subprocess
import uuid
from pathlib import Path

from recovery_coordination import Repository, Refusal
from recovery_preflight import preflight


def added_intervals(repo, base, ref):
    old = {f['va']: f for f in repo.json_at(base, 'recovery/accepted.json')['functions']}
    new = {f['va']: f for f in repo.json_at(ref, 'recovery/accepted.json')['functions']}
    for va, row in old.items():
        if new.get(va) != row:
            raise Refusal('branch_rewrites_ledger', f'{ref} changed accepted entry {va:08X}')
    return [(lo, hi, va, ref) for va, row in new.items() if va not in old
            for lo, hi in row['ranges']]


def plan(repo, base, refs):
    if not refs or len(set(refs)) != len(refs):
        raise Refusal('window_refs', 'Supply distinct local branch refs')
    rows = []
    for ref in refs:
        if repo.git('merge-base', '--is-ancestor', base, ref, check=False).returncode:
            raise Refusal('branch_base', f'{ref} must descend from the chosen integration base')
        rows.extend(added_intervals(repo, base, ref))
    rows.sort()
    for left, right in zip(rows, rows[1:]):
        if left[1] > right[0]:
            raise Refusal('window_overlap', f'{left[3]} and {right[3]} overlap at {right[0]:08X}')
    return {'base': repo.rev(base), 'branches': refs, 'new_intervals': len(rows)}


def compose(repo, base, refs):
    result = plan(repo, base, refs)
    if repo.dirty():
        raise Refusal('dirty_worktree', 'Commit local changes before composing the window')
    path = repo.local / ('window-' + uuid.uuid4().hex[:12])
    repo.git('worktree', 'add', '--detach', str(path), base)
    for ref in refs:
        merged = subprocess.run(['git', 'merge', '--no-ff', '--no-edit', ref], cwd=path,
                                capture_output=True, text=True, encoding='utf-8', errors='replace')
        if merged.returncode:
            raise Refusal('window_conflict',
                          f'Merge {ref} needs ordinary conflict resolution in {path}: {merged.stderr.strip()}')
    result.update(worktree=str(path), head=Repository(path).rev())
    result['preflight'] = preflight(Repository(path), result['base'])
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--repo', type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument('--base', default='origin/main')
    parser.add_argument('--compose', action='store_true')
    parser.add_argument('branches', nargs='+')
    args = parser.parse_args()
    repo = Repository(args.repo)
    result = compose(repo, args.base, args.branches) if args.compose else plan(repo, args.base, args.branches)
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    try:
        main()
    except Refusal as error:
        print(json.dumps({'passed': False, 'code': error.code, 'message': str(error)}))
        raise SystemExit(2)
