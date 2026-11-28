"""Fast pre-check of a publication route before the publication window is claimed.

    python tools/d7_lifter/route_precheck.py decomp/experiments/<route>   (from the repository root)

A full validation recompiles every new round and the whole image in a clean worktree, and stops at
the first failing step, often after 15 minutes. This runs the route's cheap steps on the current
(warm) tree in a few minutes, in the route's own order, so a missing artifact or an unclassifiable
input shows up before the window is claimed:

  0. every link-proof profile in the layers is one an installed layer at BASE already carries
     (tools/d7_lifter/installed_profiles.py): the whole-image installer has no replay for a new one;
  1. canonical input audit of every game-template layer (tools/d7_lifter/audit_inputs.py);
  2. the route's data checks (`batch.json` data_checks), which also write the physical inventory;
  3. physical numerator == `batch.json` source_bytes;
  4. native-index catalog (`generate.py --check`) and ledger (`recovery.py ledger --check`);
  5. with `--with-map` only: coverage map regenerated from the route's OUTPUT/physical and compared byte for
     byte with the tracked artifacts (the map is built on request, not by default).

With `--full CACHE` it then dry-runs the route itself on this tree: `runner.py execute` with the
current HEAD (every new round proof, data checks, catalog, the whole-image build through CACHE,
ledger, map, artifacts). That needs a committed, clean tree; core.autocrlf is forced off for it, as
in validation. It changes no tracked file; it writes only below `.local`.
"""
import ast
import json
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
PY = sys.executable


def step(name, *args):
    print(f'-- {name}', flush=True)
    run = subprocess.run([PY, *map(str, args)], cwd=ROOT, capture_output=True, text=True)
    if run.returncode:
        print(run.stdout[-1500:], run.stderr[-2500:], sep='\n', file=sys.stderr)
        raise SystemExit(f'precheck failed at {name}')
    return run.stdout


def route_constants(runner):
    """BASE and OUTPUT of the route's runner.py, read without importing it."""
    values = {}
    for node in ast.parse(runner.read_text(encoding='utf-8')).body:
        if isinstance(node, ast.Assign) and len(node.targets) == 1 and isinstance(node.targets[0], ast.Name):
            name = node.targets[0].id
            if name == 'BASE' and isinstance(node.value, ast.Constant):
                values['BASE'] = node.value.value
            if name == 'OUTPUT' and isinstance(node.value, ast.BinOp) and isinstance(node.value.right, ast.Constant):
                values['OUTPUT'] = ROOT / node.value.right.value
    return values['BASE'], values['OUTPUT']


def main(route, cache=None, with_map=False):
    route = (ROOT / route).resolve()
    batch = json.loads((route / 'batch.json').read_bytes())
    base, output = route_constants(route / 'runner.py')
    step('project materialize', 'tools/project_manifest.py', 'materialize')
    print('-- installed profiles', flush=True)
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    from installed_profiles import new_profiles, installed
    fresh = new_profiles(base)
    from installed_profiles import EXTENSIONS, installed as _at
    runner_text = (route / 'runner.py').read_text(encoding='utf-8')
    for profile in sorted(set(EXTENSIONS) & (installed() - _at(base))):
        entry = EXTENSIONS[profile][1]
        if entry.split('/')[-2] not in runner_text:
            raise SystemExit(f'precheck failed: layers carry {profile}; the route must build the image through {entry}')
    if fresh:
        raise SystemExit('precheck failed: link-proof profiles without an installed replay at BASE: '
                         + '; '.join(f'{k} ({", ".join(v)})' for k, v in sorted(fresh.items())))
    step('input audit', 'tools/d7_lifter/audit_inputs.py')
    for check in batch['data_checks']:
        step('data ' + Path(check).name, check)
    summary = output / 'physical/summary.json'
    if not summary.exists():
        raise SystemExit(f'no physical inventory at {summary}: the map step needs a data check that writes it')
    total = json.loads(summary.read_bytes())['primary_metric']['numerator']
    if total != batch['source_bytes']:
        raise SystemExit(f'physical numerator {total} != batch source_bytes {batch["source_bytes"]}')
    step('catalog', 'decomp/experiments/native-index-integration-20261122/generate.py', '--check')
    step('ledger', 'tools/recovery.py', 'ledger', '--check')
    if with_map:  # the coverage map is built on request only (--with-map)
        step('map', 'decomp/experiments/map-speed-2-20261128/map_speed.py', output, '--snapshot', output / 'index.html',
             '--physical', output / 'physical', '--accepted-base', base)
        stale = []
        for name, tracked in (('index.html', 'decomp/experiments/semantic-coverage-map/index.html'),
                              ('preview.svg', 'decomp/experiments/semantic-coverage-map/preview.svg'),
                              ('history/daily.csv', 'docs/recovery-progress-history/daily.csv'),
                              ('history/progress.svg', 'docs/recovery-progress-history/progress.svg')):
            committed = subprocess.run(['git', 'show', 'HEAD:' + tracked], cwd=ROOT, capture_output=True).stdout
            if (output / name).read_bytes() != committed:
                stale.append(tracked)
        if stale:
            raise SystemExit('stale coverage artifacts (copy them from ' + str(output) + ' and commit): ' + ', '.join(stale))
    if cache:
        import os, uuid
        head = subprocess.run(['git', 'rev-parse', 'HEAD'], cwd=ROOT, capture_output=True, text=True).stdout.strip()
        env = dict(os.environ, GIT_CONFIG_PARAMETERS="'core.autocrlf=false'")
        print('-- full dry run (runner execute)', flush=True)
        run = subprocess.run([PY, str(route / 'runner.py'), 'execute', '--head', head, '--cache', str(cache),
                              '--nonce', uuid.uuid4().hex, *(['--with-map'] if with_map else [])], cwd=ROOT, env=env, capture_output=True, text=True)
        if run.returncode:
            print(run.stdout[-1500:], file=sys.stderr)
            print(run.stderr[-3000:], file=sys.stderr)
            raise SystemExit('full dry run failed')
    print(json.dumps({'passed': True, 'route': route.name, 'source_bytes': total, 'full': bool(cache)}))


if __name__ == '__main__':
    args = sys.argv[1:]
    cache = None
    with_map = '--with-map' in args
    if with_map:
        args.remove('--with-map')
    if '--full' in args:
        i = args.index('--full'); cache = Path(args[i + 1]).resolve(); del args[i:i + 2]
    main(args[0], cache, with_map)
