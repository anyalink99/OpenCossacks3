"""Prepare a committed HEAD for the guarded checkpoint: cheap gates first, then warm-up.

    python tools/checkpoint_prepare.py --runner decomp/experiments/BATCH/runner.py [--refresh-inventory]
        [--fix-markers] [--cache .local/cache310] [--workers 4] [--gates-only]

Gates (seconds, no build) catch what refused earlier checkpoints:
- clean tracked tree, and origin/main an ancestor of HEAD;
- the runner's reviewed-inputs.json: every row's `after` is the HEAD blob and origin/main's blob is
  its `before` or `after`; every pre-existing file changed since origin/main that is not a known
  generated output, and every new file under tools/, is listed. `--refresh-inventory` writes the
  missing or stale rows (before = origin/main blob or null, after = HEAD blob) for review and commit;
- layer purity: a Pascal layer with rows of a switch or exception receipt profile (the ones replayed
  through the switch-installer chain) holds rows of that one profile only (those installers replay
  them only from a dedicated layer);
- validator worker markers whose worktree no longer exists (`--fix-markers` renames them aside);
- free disk space.

Warm-up (skipped with --gates-only): a detached worktree at HEAD under
.local/checkpoint-prepare/HEAD laid out like the validator's (ordinary checkout, IDR map as its exact
blob), the validator's setup, the route's
canonical baseline (fills the authenticated cache for the admitted task cohort), and the physical
inventory that the checkpoint-speed runner passes to the coverage map when its input hashes match. The worktree is removed afterwards; the cache and the inventory stay. Nothing here
certifies the checkpoint: the guarded run still builds, compares and checks everything itself.
"""
import argparse
import os
import json
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
GENERATED = {
    'recovery/accepted.json', 'decomp/recovered/project-manifest.json',
    'decomp/reference/native_index_recovery_overlay_v2.json', 'README.md', 'PROGRESS.md',
    'docs/RECOVERY_HISTORY.md', 'docs/recovery-progress-history/daily.csv',
    'docs/recovery-progress-history/progress.svg', 'decomp/experiments/semantic-coverage-map/index.html',
    'decomp/experiments/semantic-coverage-map/preview.svg',
}
GENERATED_PREFIXES = ('decomp/recovered/project-manifest/',)
EXACT_BLOBS = ('derived/cossacks_idr.map',)
# Profiles replayed through the switch-installer chain (d7_switch_install and the d7_except*/ctor
# installers rebound onto it): it accepts their receipts only from a layer of that profile alone.
DEDICATED_MODULES = ('d7_switch_link', 'd7_except_link', 'd7_except_link_v2', 'd7_except_link_v3',
                     'd7_except_link_v4', 'd7_except_sparse_link', 'd7_ctor_catch_link', 'd7_except_near_finally')


def dedicated_profiles():
    import re
    names = set()
    for module in DEDICATED_MODULES:
        path = ROOT / 'decomp/toolchain/c3' / (module + '.py')
        if path.is_file():
            names.update(re.findall(r"^PROFILE\s*=\s*'([^']+)'", path.read_text(encoding='utf-8'), re.M))
    return names


def git(*args, check=True):
    return subprocess.run(['git', *args], cwd=ROOT, capture_output=True, text=True, check=check).stdout


def blob(ref, path):
    out = subprocess.run(['git', 'rev-parse', f'{ref}:{path}'], cwd=ROOT, capture_output=True, text=True)
    return out.stdout.strip() if out.returncode == 0 else None


def inventory_gate(runner, base, refresh):
    path = Path(runner).resolve().parent / 'reviewed-inputs.json'
    data = json.loads(path.read_bytes())
    rows = data['files']
    problems = []
    # the batch runner's own directory (its inventory included) is not reviewed against itself
    own = path.parent.relative_to(ROOT).as_posix() + '/'
    for name in [n for n in rows if n.startswith(own)]:
        problems.append(('self-referential', name))
        if refresh:
            del rows[name]
    for name, row in rows.items():
        head, prev = blob('HEAD', name), blob(base, name)
        if row.get('after') != head or prev not in (row.get('before'), row.get('after')):
            problems.append(('stale', name))
            if refresh:
                rows[name] = dict(before=prev, after=head)
    changed = [line.split('\t') for line in git('diff', '--name-status', f'{base}..HEAD').splitlines()]
    for status, name, *rest in changed:
        name = rest[-1] if rest else name
        if name in rows or name in GENERATED or name.startswith(GENERATED_PREFIXES) or name.startswith(own):
            continue
        if status.startswith('M') or (status.startswith('A') and name.startswith('tools/')):
            problems.append(('unreviewed', name))
            if refresh:
                rows[name] = dict(before=blob(base, name), after=blob('HEAD', name))
    if refresh and problems:
        path.write_text(json.dumps(data, indent=2, sort_keys=True) + '\n', encoding='utf-8', newline='\n')
    return problems, path


def layer_gate():
    subprocess.run([sys.executable, 'tools/project_manifest.py', 'materialize'], cwd=ROOT, capture_output=True, check=True)
    manifest = json.loads((ROOT / 'decomp/recovered/project.json').read_bytes())
    bad, dedicated = [], dedicated_profiles()
    for layer in manifest.get('pascal_layers', []):
        profiles = {(row.get('link_proof') or {}).get('cfg_profile') for row in layer['functions']}
        if len(profiles) > 1 and profiles & dedicated:
            bad.append((layer.get('module'), sorted(str(p) for p in profiles)))
    return bad


def marker_gate(fix):
    stale = []
    for storage in (ROOT / '.local').glob('*/process-state'):
        for marker in storage.glob('*.worker.json'):
            target = Path(json.loads(marker.read_bytes()).get('path', ''))
            if not target.exists():
                stale.append(marker)
                if fix:
                    marker.rename(marker.with_name(marker.name + '.stale'))
    return stale


# Everything the canonical build's cache keys depend on, as Git tree/blob ids at a commit: the
# recovered layers, decomp/reference (hashed into every key), the toolchain and the builder
# experiments listed in the route's implementation inventory. Equal fingerprints mean the cache
# filled for the earlier commit already holds every artifact the checkpoint will look up.
WARM_INPUTS = (
    'decomp/recovered', 'decomp/reference', 'decomp/toolchain',
    'decomp/experiments/validation-cache-54', 'decomp/experiments/recovery-iteration-126',
    'decomp/experiments/fixed-map-bindings-127', 'decomp/experiments/compiler-inventory-20261120',
    'decomp/experiments/canonical-pe-cache-20261120', 'decomp/experiments/canonical-input-audit-20261120',
    'decomp/experiments/checkpoint-performance-20261120', 'decomp/experiments/validation-manifest-121',
    'decomp/experiments/validation-baseline-95', 'decomp/experiments/save-replay-19',
    'decomp/experiments/save-replay-38', 'decomp/experiments/checkpoint-speed-2-20261124/build_speed.py',
    'tools/recovery_pe_index.py',
)


def fingerprint(head):
    ids = {path: blob(head, path) for path in WARM_INPUTS}
    carriers = [line for line in git('ls-tree', '-r', head, 'decomp/experiments').splitlines()
                if line.endswith('/carrier_compile.py')]
    return dict(inputs=ids, carriers=carriers, python=str(Path(sys.executable).resolve()))


def warm_state():
    path = ROOT / '.local/checkpoint-prepare/warm.json'
    return path, (json.loads(path.read_bytes()) if path.is_file() else {})


def warm(head, cache, workers, fast=False, build=True, runner=None):
    work = ROOT / '.local/checkpoint-prepare' / head
    tree = work / 'wt'
    if tree.exists():
        subprocess.run(['git', 'worktree', 'remove', '--force', str(tree)], cwd=ROOT)
    work.mkdir(parents=True, exist_ok=True)
    # The validator's worktree: an ordinary checkout (the build depends on it), except files the
    # route rewrites from their exact blob; the IDR map is one, and the physical inventory hashes it.
    git('worktree', 'add', '--detach', str(tree), head)
    for name in EXACT_BLOBS:
        (tree / name).write_bytes(subprocess.run(['git', 'cat-file', 'blob', f'{head}:{name}'], cwd=ROOT,
                                                 capture_output=True, check=True).stdout)
    try:
        run = lambda args, log: subprocess.run(args, cwd=tree, stdout=open(work / log, 'w'), stderr=subprocess.STDOUT, check=True)
        run([sys.executable, str(ROOT / 'tools/recovery.py'), '--repo', str(tree), 'setup', '--skip-venv'], 'setup.log')
        if build:
            script = 'checkpoint-speed-2-20261124/build_speed.py' if fast else 'recovery-iteration-126/profile_baseline.py'
            run([sys.executable, 'decomp/experiments/' + script, '--cache', str(Path(cache).resolve()),
                 '--workers', str(workers), '--nonce', 'prepare-' + head[:16]], 'baseline.log')
        # fill the content-keyed NASM cache that the transition test reads (round 2 runner)
        speed = tree / 'decomp/experiments/checkpoint-speed-2-20261124/test_speed.py'
        transition = Path("decomp/experiments/combined-publication-20261122/test_transition.py")
        if runner is not None:
            candidate = Path(runner).resolve().relative_to(ROOT).parent / "checkpoint_transition_test.py"
            if (tree / candidate).is_file():
                transition = candidate
        if speed.is_file():
            run([sys.executable, str(speed.relative_to(tree)),
                 str(transition)], 'test-assembly.log')
        # fill the commit-keyed map snapshot cache that the checkpoint's map build reads (--with-map only)
        if os.environ.get('CHECKPOINT_WITH_MAP') == '1':
            run([sys.executable, 'decomp/experiments/map-speed-2-20261128/map_speed.py', str(work / 'map')], 'map.log')
        physical = work / 'physical'
        shutil.rmtree(physical, ignore_errors=True)
        run([sys.executable, 'decomp/experiments/native-index-audit-20261116/physical/inventory.py', '--output', str(physical)],
            'physical.log')
    finally:
        subprocess.run(['git', 'worktree', 'remove', '--force', str(tree)], cwd=ROOT)
    return work


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--runner', required=True)
    ap.add_argument('--cache', default='.local/cache310')
    ap.add_argument('--workers', type=int, default=4)
    ap.add_argument('--with-map', action='store_true', help='also build the coverage map (off by default)')
    ap.add_argument('--refresh-inventory', action='store_true')
    ap.add_argument('--fix-markers', action='store_true')
    ap.add_argument('--gates-only', action='store_true')
    ap.add_argument('--warm-only', action='store_true',
                    help='only a clean tree is required; for a background warm-up right after a finalized round')
    ap.add_argument('--force-build', action='store_true', help='warm the build even if its inputs are unchanged')
    ap.add_argument('--fast-build', action='store_true', help='warm through checkpoint-speed-2-20261124/build_speed.py')
    ap.add_argument('--min-free-gb', type=float, default=20)
    a = ap.parse_args()
    if a.with_map:
        os.environ['CHECKPOINT_WITH_MAP'] = '1'
    failures = []
    if git('status', '--porcelain', '--untracked-files=no').strip():
        failures.append('tracked changes are not committed')
    if a.warm_only:
        if failures:
            print('NOT READY'); [print(' -', f) for f in failures]
            return 1
        return warm_step(a)
    subprocess.run(['git', 'fetch', '-q', 'origin'], cwd=ROOT)
    if subprocess.run(['git', 'merge-base', '--is-ancestor', 'origin/main', 'HEAD'], cwd=ROOT).returncode:
        failures.append('origin/main is not an ancestor of HEAD: integrate first')
    problems, path = inventory_gate(a.runner, 'origin/main', a.refresh_inventory)
    for kind, name in problems:
        print(f'inventory {kind}: {name}' + (' (refreshed)' if a.refresh_inventory else ''))
    if problems:
        failures.append(f'{len(problems)} inventory rows ' + (f'refreshed in {path}: review and commit' if a.refresh_inventory
                                                              else 'need review (--refresh-inventory)'))
    for module, profiles in layer_gate():
        failures.append(f'layer {module} mixes proof profiles {profiles}: split it into its own round')
    stale = marker_gate(a.fix_markers)
    if stale and not a.fix_markers:
        failures.append(f'{len(stale)} worker markers without worktree (--fix-markers): ' + ', '.join(str(m) for m in stale))
    free = shutil.disk_usage(ROOT).free / 2 ** 30
    if free < a.min_free_gb:
        failures.append(f'only {free:.1f} GB free (need {a.min_free_gb})')
    if failures:
        print('NOT READY'); [print(' -', f) for f in failures]
        return 1
    print('gates passed')
    if a.gates_only:
        return 0
    return warm_step(a)


def warm_step(a):
    head = git('rev-parse', 'HEAD').strip()
    path, state = warm_state()
    current = fingerprint(head)
    build = a.force_build or state.get('fingerprint') != current
    if not build:
        print(f"build inputs unchanged since {state.get('head', '?')[:12]}: cache already warm, build skipped")
    work = warm(head, a.cache, a.workers, a.fast_build, build, a.runner)
    if build:
        path.write_text(json.dumps(dict(head=head, fingerprint=current), indent=1), encoding='utf-8')
    print('prepared', head, '->', work, '(build warmed)' if build else '(map and inventory only)')
    return 0


if __name__ == '__main__':
    sys.exit(main())
