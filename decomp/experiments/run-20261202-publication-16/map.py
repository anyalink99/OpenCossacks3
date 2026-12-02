"""Coverage map of publication route 16 on the guarded inventory v4 (a separate, timed step after the checkpoint).

    python decomp/experiments/run-20261202-publication-16/map.py [--reuse-inventory] [--copy]

Route 15's map.py with this route's constants: OUTPUT .local/coverage30p16, `--accepted-base` 60005bf87 (publication
15) and this route's batch.json; history inventory v5 (source-revision-views-20261202/history_inventory.py, not pinned:
only this separate step loads it) for collect.py's snapshots, as route 15. Route 15's notes follow (OUTPUT and the
accepted base read as this route's).

Route 14's map.py with route 15's constants: OUTPUT .local/coverage30p15, `--accepted-base` 2f6a2c770 (publication
14), this route's batch.json, and history inventory v5 (source-revision-views-20261202/history_inventory.py) for
collect.py's snapshots instead of v4: v4 as published by route 14 (and pinned there) gave the snapshots that continued
record v1 and views v1 in place (7c678b3d6, the last coverage commit of 2026-12-01 before ac21f8655 restored the v1
files) the working tree's restored views v1, which do not fit their record; v5 gives such a snapshot its own views v1,
checked to be the pinned views v1 followed by a prefix of views v2 on a record that is the pinned record v1 followed by
a prefix of record v2. Everything else is v4's (route 13's history inventory and inventory v4, SHA-pinned in v5). The
snapshot-cache version suffix stays route 13's, as in route 14. Route 14's notes follow.

Route 13's map.py (run-20261130-publication-13/map.py) with this route's constants only: OUTPUT
.local/coverage30p16, the accepted base of the map (`--accepted-base`) bd75a9cf9 (publication 13), this route's
batch.json for the census, and source-revision-views-20261201/history_inventory.py for collect.py's snapshots
(route 13's history_inventory.py, SHA-pinned there and run unchanged for a snapshot without record v2; a snapshot
with record v2 gets inventory v4's joined views and record). The snapshot-cache version suffix stays route 13's: the
wrapped adapters and views are the same, so cached snapshots of earlier days remain valid answers; the snapshot of a
new commit is computed afresh. Route 13's notes follow; route 14 differs in two views: the inventory is v4
(source-revision-views-20261201/inventory.py: inventory v3 of index-split-views-20261201, i.e. inventory v2 with the
ledger view of index_split.py, which is index-merge-v1 exactly as v1 plus index-split-v1 for the RULES4 rounds that
own parts of fixed-index entries, on the joined source revision record and views v1 + v2), and the ledger view below
is that view (identical to v1's on a ledger without split rows, so the cached snapshots stay valid). Its facts are
read from the v3 report index-split-views.json, which inventory v4 writes.

The map of routes 10-12 (map-speed-2-20261128/map_speed.py with `--physical`) cannot run on this tree as it is:
- its physical inventory must come from source-revision-views-20261130/inventory.py (the frozen inventory refuses
  the source revisions and index-merge-v1), and that report pins the index-merge-v1 ledger view as
  `recovery/accepted.json`, so build.py's stale-inventory check refuses the ledger file itself;
- the daily history (docs/recovery-progress-history/collect.py) recomputes today's snapshot through the frozen storage
  adapters, which refuse the source revisions exactly as the frozen inventory does, and requires the map's
  ledger_sha256 to equal the hash of the ledger it reads at that commit.

This wrapper runs map-speed-2 unchanged (build.py, collect.py, plot.py and their checks untouched) with the same two
views the inventory v2 already uses, nothing else:
1. `recovery/accepted.json` is the index-merge-v1 view: inventory v2's own ledger_view() of the working ledger, served
   to build.py's file reads, and to `git show C:recovery/accepted.json` only where the ledger blob at C is the working
   ledger (the view is then recomputed from C's own files and must be identical). The inventory report must bind the
   view to the file (ledger_sha256 = the file, view_sha256 = what the inventory read).
2. collect.py's `_coverage_inventory` is history_inventory.py: the frozen inventory with the views of views.json
   (pre-revision manifest for the listed adapters, the record checked first), as in inventory v2.
3. anonymous-dynarray-typeinfo's adapter reads `decomp/recovered/project.json` through its reader (the CODE section
   delta). That file is generated and untracked, so `git show C:decomp/recovered/project.json` fails at a snapshot;
   only then the answer is the manifest a checkout of C materializes from its own tracked shards
   (tools/project_manifest.py load_git + encode, as ensure() writes it).
4. The daily row of 2026-11-29 is the snapshot of its last coverage commit 988c8f45, whose vmt-method-slots-9/10
   inputs-sha256.json pinned the CRLF hash of their committed LF excluded-reservations.json; the frozen
   installed-inherited-slots adapter refuses that snapshot ('Changed pinned property input'), with or without this
   wrapper. The published 938a58bf corrected exactly those pins. PIN_CORRECTIONS answers those two pin files at
   988c8f45 with 938a58bf's version, checked first: 938a58bf descends from 988c8f45, the key sets are equal, and every
   changed value is the hash of the file as committed at 988c8f45.
Its snapshot cache entries carry their own version, so they never answer an unwrapped map build.

Steps and timing: inventory v3 into .local/coverage30p16/physical (skipped with --reuse-inventory: build.py then
refuses it if any input changed), the map into .local/coverage30p16, census checks (revision = HEAD, source = batch
source_bytes, ledger binding), map-receipt.json with the seconds of each step and the artifacts that differ from HEAD.
--copy then copies the four artifacts to their tracked paths for a commit:
decomp/experiments/semantic-coverage-map/index.html, decomp/experiments/semantic-coverage-map/preview.svg,
docs/recovery-progress-history/daily.csv, docs/recovery-progress-history/progress.svg.
"""
import argparse
import hashlib
import importlib.util
import json
from pathlib import Path
import shutil
import subprocess
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
OUTPUT = ROOT / '.local/coverage30p16'
HISTORY = HERE.parent / 'source-revision-views-20261202/history_inventory.py'  # v5: v4 + own views v1 of in-place snapshots
VIEWS = HERE.parent / 'index-split-views-20261201'  # the ledger view index_split.py of inventory v3
INVENTORY = HERE.parent / 'source-revision-views-20261201/inventory.py'  # inventory v4 (v3 on record/views v1 + v2)
FROZEN = (HERE.parent / 'native-index-audit-20261116/physical/inventory.py').resolve()
LEDGER = 'recovery/accepted.json'
PROJECT = 'decomp/recovered/project.json'
# The last coverage commit of 2026-11-29 (988c8f45, round 246) pinned the CRLF hash of two committed LF files; the
# published 938a58bf corrected exactly those pins ("VMT slot batches 9-10 pin their reservations as committed (LF)").
PIN_CORRECTIONS = {('988c8f4577e9d35f51339c6866c69cbd70949ba7', 'decomp/experiments/vmt-method-slots-%d-20261129/inputs-sha256.json' % n):
                   '938a58bfd5d4586a80ce9d219dbb7696216e007c' for n in (9, 10)}
BASE = '60005bf87837fa890474f530c565671d2f37607b'  # --accepted-base: publication 15
VERSION_SUFFIX = '+route13-source-revision-views'
ARTIFACTS = (('index.html', 'decomp/experiments/semantic-coverage-map/index.html'),
             ('preview.svg', 'decomp/experiments/semantic-coverage-map/preview.svg'),
             ('history/daily.csv', 'docs/recovery-progress-history/daily.csv'),
             ('history/progress.svg', 'docs/recovery-progress-history/progress.svg'))


def require(condition, message):
    if not condition:
        raise ValueError(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def git(*args):
    return subprocess.run(['git', '-c', 'core.autocrlf=false', *args], cwd=ROOT, capture_output=True,
                          check=True).stdout


def bound_view(physical):
    """(ledger file bytes, the view bytes the inventory read), bound through the inventory report."""
    wrapper = load('_route16_views_inventory', INVENTORY)
    ledger = (ROOT / LEDGER).read_bytes()
    view, facts = wrapper.ledger_view(False)
    summary = json.loads((physical / 'summary.json').read_bytes())
    report = json.loads((physical / wrapper.REPORT).read_bytes())['index_split_ledger_view']
    require(summary['input_sha256'][LEDGER] == sha(view), 'The inventory read another ledger view')
    require(report.get('applied') == facts['applied'] and report.get('view_sha256', sha(view)) == sha(view)
            and report.get('ledger_sha256', sha(ledger)) == sha(ledger), 'Ledger view not bound to the ledger file')
    return ledger, view, wrapper


def build(physical, output):
    ledger, view, wrapper = bound_view(physical)
    m2 = load('_route16_map_speed_2', HERE.parent / 'map-speed-2-20261128/map_speed.py')
    v1 = m2.v1
    merge = load('_route16_index_split', VIEWS / 'index_split.py')
    views_at = {}

    def ledger_at(commit):
        """The view for `commit` when its ledger blob is the working ledger; None otherwise."""
        if commit not in views_at:
            blob = git('show', f'{commit}:{LEDGER}')
            if blob != ledger:
                views_at[commit] = None
            else:
                data, facts = merge.ledger_view(lambda path: git('show', f'{commit}:{path}'), blob)
                at = blob if not facts['rows'] else json.dumps(data, indent=1).encode() + b'\n'
                require(at == view, f'Ledger view at {commit} differs from the working view')
                views_at[commit] = at
        return views_at[commit]

    sys.path.insert(0, str(ROOT / 'tools'))
    import project_manifest
    manifests = {}

    def project_at(commit):
        """decomp/recovered/project.json as a checkout of `commit` materializes it from its tracked shards."""
        if commit not in manifests:
            require(subprocess.run(['git', 'cat-file', '-e', f'{commit}:decomp/recovered/{project_manifest.INDEX}'],
                                   cwd=ROOT, capture_output=True).returncode == 0, 'No sharded manifest at ' + commit)
            manifests[commit] = project_manifest.encode(project_manifest.load_git(ROOT, commit))
        return manifests[commit]

    corrected = {}

    def pin_correction(commit, path):
        """The pin file of PIN_CORRECTIONS[(commit, path)], checked to change only hashes to the committed bytes."""
        key = commit, path
        if key not in corrected:
            fix = PIN_CORRECTIONS[key]
            require(subprocess.run(['git', 'merge-base', '--is-ancestor', commit, fix], cwd=ROOT).returncode == 0,
                    'Pin correction is not a descendant')
            old, new = (json.loads(git('show', f'{ref}:{path}')) for ref in (commit, fix))
            require(set(old) == set(new) and any(old[k] != new[k] for k in old), 'Pin correction changes the inventory')
            for name in (k for k in old if old[k] != new[k]):
                require(new[name] == sha(git('show', f'{commit}:{name}')),
                        'Pin correction does not pin the committed bytes: ' + name)
            corrected[key] = git('show', f'{fix}:{path}')
        return corrected[key]

    check_output = v1.check_output

    def served_check_output(args, *a, **k):
        if (isinstance(args, (list, tuple)) and len(args) == 3 and args[:2] == ['git', 'show']
                and Path(k.get('cwd') or ROOT).resolve() == ROOT.resolve()):
            commit, _, path = str(args[2]).partition(':')
            if (commit, path) in PIN_CORRECTIONS:
                return pin_correction(commit, path)
            if str(args[2]).endswith(':' + LEDGER):
                at = ledger_at(str(args[2])[:-len(LEDGER) - 1])
                if at is not None:
                    return at
            if str(args[2]).endswith(':' + PROJECT):
                # Untracked generated file: an adapter (anonymous-dynarray-typeinfo) reads it through its reader
                # for the CODE section delta; a snapshot answers with the materialization of its own shards.
                commit = str(args[2])[:-len(PROJECT) - 1]
                try:
                    return check_output(args, *a, **k)
                except subprocess.CalledProcessError:
                    return project_at(commit)
        return check_output(args, *a, **k)

    spec_from_file_location = v1.spec_from_file_location

    def shimmed_spec(name, location, *a, **k):
        if name == '_coverage_inventory' and Path(str(location)).resolve() == FROZEN:
            return v1._spec_from_file_location(name, HISTORY, *a, **k)
        return spec_from_file_location(name, location, *a, **k)

    v1.check_output = served_check_output
    v1.spec_from_file_location = shimmed_spec
    v1.VERSION = v1.VERSION + VERSION_SUFFIX
    argv = sys.argv
    sys.argv = [str(HERE.parent / 'map-speed-2-20261128/map_speed.py'), str(output), '--snapshot',
                str(output / 'index.html'), '--physical', str(physical), '--accepted-base', BASE]
    try:
        with wrapper.served(LEDGER, view):
            m2.main()
    finally:
        sys.argv = argv
    return ledger, view


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--output', type=Path, default=OUTPUT)
    parser.add_argument('--reuse-inventory', action='store_true', help='use OUTPUT/physical as it is')
    parser.add_argument('--copy', action='store_true', help='copy the four artifacts to their tracked paths')
    args = parser.parse_args()
    output = args.output.resolve()
    physical = output / 'physical'
    batch = json.loads((HERE / 'batch.json').read_bytes())
    head = git('rev-parse', 'HEAD').decode().strip()
    seconds = {}
    start = time.perf_counter()
    if not args.reuse_inventory:
        subprocess.run([sys.executable, str(INVENTORY), '--output', str(physical)], cwd=ROOT, check=True)
        seconds['inventory'] = round(time.perf_counter() - start, 1)
    middle = time.perf_counter()
    ledger, view = build(physical, output)
    seconds['map'] = round(time.perf_counter() - middle, 1)
    census = json.loads((output / 'summary.json').read_bytes())
    require(census['revision'] == head[:12], 'Coverage census of another revision')
    require(census['source'] == batch['source_bytes'], 'Coverage census differs from the batch source bytes')
    require(census['ledger_sha256'] == sha(view), 'Coverage census of another ledger view')
    stale = [tracked for name, tracked in ARTIFACTS
             if (output / name).read_bytes() != subprocess.run(['git', 'show', 'HEAD:' + tracked], cwd=ROOT,
                                                               capture_output=True).stdout]
    receipt = dict(head=head, base=BASE, source_bytes=census['source'], file_bytes=census['file'],
                   ledger_sha256=sha(ledger), ledger_view_sha256=sha(view), seconds=seconds,
                   total_seconds=round(time.perf_counter() - start, 1), artifacts_differing_from_head=stale,
                   artifacts=[dict(output=str(output / name), tracked=tracked) for name, tracked in ARTIFACTS])
    (output / 'map-receipt.json').write_text(json.dumps(receipt, indent=2) + '\n', encoding='utf-8', newline='\n')
    if args.copy:
        for name, tracked in ARTIFACTS:
            shutil.copyfile(output / name, ROOT / tracked)
    print(json.dumps(receipt), flush=True)


if __name__ == '__main__':
    main()
