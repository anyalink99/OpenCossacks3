"""Check chronology.json against Git (PERF15): python decomp/experiments/source-inventory-v10-20261208/check_chronology.py

For every entry: the commit is the first commit (oldest, --diff-filter-free pickaxe) whose version of the layer's
manifest file declares source_absorption, and exactly the first recorded_revisions_before revisions of the joined record
(source-revisions.json then source-revisions-2.json) have commits that are ancestors of it. Every absorbing layer of the
current manifest has an entry. Read-only; not run by the inventory (which reads no Git history)."""
import json
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = ROOT / 'decomp/recovered'


def git(*args):
    return subprocess.run(['git', '-C', str(ROOT), *args], capture_output=True, text=True, creationflags=0x08000000)


def main():
    chronology = json.loads((HERE / 'chronology.json').read_bytes())
    revisions = []
    for name in ('source-revisions.json', 'source-revisions-2.json'):
        revisions += json.loads((REC / name).read_bytes())['revisions']
    index = json.loads((REC / 'project-manifest.json').read_bytes())
    project = json.loads((REC / 'project.json').read_bytes())
    absorbing = [q['module'] for q in project['pascal_layers'] if 'source_absorption' in q]
    entries = {e['layer']: e for e in chronology['absorptions']}
    problems = [f'absorbing layer {m} has no entry' for m in absorbing if m not in entries]
    for e in chronology['absorptions']:
        i = next((n for n, q in enumerate(project['pascal_layers']) if q.get('module') == e['layer']), None)
        if i is None:
            problems.append(f'{e["layer"]}: not in the manifest')
            continue
        path = 'decomp/recovered/' + index['pascal_layers'][i]['path']
        first = git('log', '--format=%H', '-S"source_absorption"', '--', path).stdout.split()
        if not first or first[-1] != e['commit']:
            problems.append(f'{e["layer"]}: declared by {first[-1] if first else None}, not {e["commit"]}')
        older = [git('merge-base', '--is-ancestor', r['commit'], e['commit']).returncode == 0 for r in revisions]
        n = e['recorded_revisions_before']
        if older != [True] * n + [False] * (len(revisions) - n):
            problems.append(f'{e["layer"]}: ancestors {sum(older)} (prefix {older[:n] == [True] * n}), not the first {n}')
    print(json.dumps(dict(passed=not problems, revisions=len(revisions), absorbing=absorbing, problems=problems)))
    sys.exit(1 if problems else 0)


if __name__ == '__main__':
    main()
