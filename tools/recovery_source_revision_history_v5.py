"""Source revision history v5: record v4's tool with exact revert pairs left out of a layer file's history (coordinator decision
Q-INTEG10-1 option A, 2026-12-04 19:49, under the standing rule: versioned tool on the SHA-pinned record v4).

Record v1's ``_first_parent``/``_history`` (run by records v2-v4 unchanged) read the first-parent history of a layer
file: the revision layer's round is the OLDEST commit that added the file, and a retired layer's file may change only
at recorded revision commits. A revision attempt that was committed and then reverted with ``git revert`` (wave 13:
14b032b7a / ce1b89cfe, ANONI-3) leaves both commits in that history, so the record cannot be built for the later,
real revision of the same layers.

Record v5 (record v4 SHA-pinned and executed from its verified bytes; it pins record v3 -> v2 -> v1) changes only how
that history is read: a pair (C, R) of commits touching the file is left out when

- R is the next first-parent commit after C that touches the file,
- R's subject is exactly ``Revert "<subject of C>"`` and R has one parent,
- the file at R is byte-identical to the file at C's parent (or absent at both),
- C added or changed the file (C's own file differs from its parent's),
- neither C nor R is a recorded revision commit (checked in ``_history``).

Pairs are removed oldest first (a revert of a revert is not special: it is an ordinary change). The round of a revision
layer is then the oldest remaining commit, which must still add the file (absent in its parent); a retired layer's file
may change only at recorded revision commits among the remaining ones. Everything else is record v4's.
"""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import types

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

V4_PATH = HERE / 'recovery_source_revision_history_v4.py'
V4_SHA256 = '6dd5a5b9fc0b75f450c56658611c524dae776cc031ca068f5d903d1bc9a47267'


def _load_v4():
    data = V4_PATH.read_bytes()
    if hashlib.sha256(data).hexdigest() != V4_SHA256:
        raise ValueError('Pinned source revision record v4 code changed: tools/recovery_source_revision_history_v4.py')
    module = types.ModuleType('_recovery_source_revision_history_v4_pinned')
    module.__file__ = str(V4_PATH)
    exec(compile(data, str(V4_PATH), 'exec'), module.__dict__)
    return module


v4 = _load_v4()
v3 = v4.v3
_bound = v3.v1  # record v1 with source revision v3's retirements (record v4's binding)
_record_v1 = v4._record_v1
require = v4.require


def _run(*args, cwd=None):
    return subprocess.run(['git', *args], cwd=cwd or ROOT, capture_output=True,
                          creationflags=getattr(subprocess, 'CREATE_NO_WINDOW', 0))


def _blob(commit, path, cwd=None):
    """Bytes of `path` at `commit`, or None when absent."""
    result = _run('show', f'{commit}:{path}', cwd=cwd)
    return result.stdout if result.returncode == 0 else None


def _subject(commit, cwd=None):
    return _run('log', '-1', '--format=%s', commit, cwd=cwd).stdout.decode().strip()


def _parents(commit, cwd=None):
    return _run('rev-list', '--parents', '-n', '1', commit, cwd=cwd).stdout.decode().split()[1:]


def revert_pairs(commits, path, cwd=None):
    """[(C, R)] exact revert pairs among `commits` (oldest first), removed oldest first."""
    remaining = list(commits)
    pairs = []
    changed = True
    while changed:
        changed = False
        for n in range(len(remaining) - 1):
            c, r = remaining[n], remaining[n + 1]
            if len(_parents(r, cwd)) != 1 or _subject(r, cwd) != f'Revert "{_subject(c, cwd)}"':
                continue
            parents = _parents(c, cwd)
            if len(parents) != 1:
                continue
            before = _blob(parents[0], path, cwd)
            if _blob(r, path, cwd) == before and _blob(c, path, cwd) != before:
                pairs.append((c, r))
                del remaining[n:n + 2]
                changed = True
                break
    return pairs, remaining


LEFT_OUT = {}  # path -> [(C, R)] exact revert pairs left out by _first_parent (checked by _history)


def _no_recorded_pair(path, revised_commits):
    """Neither commit of a left-out pair may be a recorded revision commit."""
    for pair in LEFT_OUT.get(path, []):
        require(not set(pair) & revised_commits, f'{path}: a left-out revert pair contains a recorded revision commit')


def _first_parent(path, cwd=None):
    """record v1's _first_parent with exact revert pairs left out: (round commit, remaining commits newest first)."""
    commits = _run('log', '--first-parent', '--format=%H', 'HEAD', '--', path, cwd=cwd).stdout.decode().split()
    require(commits, 'No history for ' + path)
    pairs, remaining = revert_pairs(list(reversed(commits)), path, cwd)
    require(remaining, 'Only reverted history for ' + path)
    LEFT_OUT[path] = pairs
    first = remaining[0]
    require(_run('cat-file', '-e', first + '^:' + path, cwd=cwd).returncode != 0, 'Unexpected history for ' + path)
    return first, list(reversed(remaining))


def _history(record, index, current):
    """record v1's _history on the history read by _first_parent above (code otherwise identical)."""
    revised_commits = {item['commit'] for item in record['revisions']}
    wanted = {entry['module'] for item in record['revisions'] for entry in item['retired']}
    modules, duplicate = _record_v1._layers(current)
    require(wanted <= set(modules) and not wanted & duplicate, 'Retired layers are not addressable')
    for module in sorted(wanted):
        path = 'decomp/recovered/' + index['pascal_layers'][modules[module]]['path']
        added, commits = _first_parent(path)
        _no_recorded_pair(path, revised_commits)
        require(set(commits) - {added} <= revised_commits, f'{path} changed outside its recorded revisions')
        layer = json.loads(_record_v1._git('show', added + ':' + path))
        require(layer.get('module') == module, 'Layer file names another module: ' + path)
        rows = {row['va']: row for row in layer['functions']}
        for item in record['revisions']:
            for entry in item['retired']:
                if entry['module'] == module:
                    require(rows.get(entry['va']) == entry['row'],
                            f'{entry["va"]:08X} differs from its originally installed row')


v3.v1 = v4._Bound(_record_v1, revision=_bound.revision, _first_parent=_first_parent, _history=_history)

SCHEMA = v4.SCHEMA
RECORD = v4.RECORD
RECORDS = v4.RECORDS
PROJECT = v4.PROJECT
sha = v4.sha
encode = v4.encode
split = v4.split
compose = v4.compose
load_record = v4.load_record
check_record = v4.check_record
pre_revision_manifest = v4.pre_revision_manifest
pre_revision_files = v4.pre_revision_files
overlay = v4.overlay
replay_history = v4.replay_history
build = v4.build


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('action', choices=('build', 'check', 'history'))
    args = parser.parse_args()

    def read(path):
        return (ROOT / path).read_bytes()

    if args.action == 'build':
        (ROOT / RECORD).write_bytes(encode(build()))
    first, second = split(read)
    record = compose(first, second)
    manifest = json.loads(read(PROJECT))
    summary = check_record(read, manifest, record)
    view = pre_revision_manifest(manifest, record)
    summary.update(layers_before=len(manifest['pascal_layers']), layers_after=len(view['pascal_layers']),
                   record_v1_revisions=len(first['revisions']), record_v2_revisions=len(second['revisions']),
                   record_sha256={path: sha(read(path)) for path in RECORDS}, record_tool='v5', passed=True)
    if args.action == 'history':
        summary['history'] = replay_history(manifest, record)
    print(json.dumps(summary, indent=1))


if __name__ == '__main__':
    main()
