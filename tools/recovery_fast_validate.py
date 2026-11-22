"""Run integration checks and select the versioned checkpoint for this format."""
import argparse
import json
import subprocess
import sys
from pathlib import Path

from recovery_coordination import Repository, Refusal
from recovery_preflight import preflight


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--claim', required=True)
    parser.add_argument('--cache', required=True)
    parser.add_argument('--workers', type=int, default=4)
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[1]
    from recovery_setup import load_config
    core = load_config(root).get('core_python')
    if core and Path(core).exists() and Path(core).resolve() != Path(sys.executable).resolve():
        return subprocess.run([core, str(Path(__file__).resolve()), *sys.argv[1:]], cwd=root).returncode
    repo = Repository(root)
    row, base, _ = repo.current(args.claim)
    repo.require_publication_window(row)
    print(json.dumps(preflight(repo, base), indent=2), flush=True)
    from importlib.util import spec_from_file_location, module_from_spec
    route_path = root / 'decomp/experiments/validation-fast-120/runner.py'
    spec = spec_from_file_location('_fast120_route', route_path)
    route = module_from_spec(spec)
    spec.loader.exec_module(route)
    migration = any(repo.tree_object(base, path) != repo.tree_object('HEAD', path)
                    for path in route.MIGRATION)
    # The standing route adds catalog generator v2 and reuse-aware ledger metadata to iteration 126.
    route = 'checkpoint-route-20261122'
    runner = (route if (root / 'decomp/experiments' / route / 'runner.py').exists()
              else 'recovery-iteration-126' if (root / 'decomp/recovered/project-manifest.json').exists()
              else 'validation-fast-120' if migration else 'validation-fast-119')
    command = [sys.executable, f'decomp/experiments/{runner}/runner.py',
               'validate', '--claim', args.claim, '--cache', args.cache,
               '--workers', str(args.workers)]
    return subprocess.run(command, cwd=repo.root).returncode


if __name__ == '__main__':
    try:
        raise SystemExit(main())
    except Refusal as error:
        print(json.dumps({'passed': False, 'code': error.code, 'message': str(error)}),
              file=sys.stderr)
        raise SystemExit(2)
