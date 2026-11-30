"""Whole-EXE build of route 13: the checkpoint-speed-3 entry with the DCC path transport v2.

    python decomp/experiments/run-20261130-publication-13/build.py --cache PATH --workers 1 --nonce N

The checkpoint-speed-3 entry (decomp/experiments/checkpoint-speed-3-20261127/build_speed.py) runs
recovery-iteration-149-20261127/profile_baseline.py, which runs recovery-iteration-149-20261127/baseline.py, which runs
validation-manifest-121/baseline.py (canonical-cache95) through a hard-coded TRANSPORT, the v1 DCC path transport
(validation-catalog-122/compiler_paths.py). v1 authenticates every DCC32 call against the one compiler of
`project.json` `pascal.compiler_sha256` (Delphi 7.0) and refuses the first Delphi 7.1 layer of this route
('Unauthenticated DCC path transport').

This entry runs the same modules, from the same files, each through its own main(); one name is rebound:
iteration-149 baseline's TRANSPORT, from v1 to this route's compiler_paths_v2.py (exactly the Delphi 7.0 compiler of the
manifest and the `bin/DCC32.EXE` row of the pinned Delphi71 manifest; v1's junction code; v1's cache-context entry plus
v2's own). To reach that module, the `runpy` name of build_speed and of profile_baseline is bound to a dispatcher that
accepts only the next file of the chain and calls that module's main(); any other path is refused. Every file of the
chain is checked against this route's inputs-sha256.json before anything runs. Cache keys, admission, compilers,
installers, replays, the whole-image comparison and the canonical receipt (.local/baseline95/current.json) are the
chain's own.
"""
import hashlib
import importlib.util
import json
from pathlib import Path
import sys
from types import SimpleNamespace

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = ROOT / 'decomp/experiments'
SPEED = EXP / 'checkpoint-speed-3-20261127/build_speed.py'
PROFILE = EXP / 'recovery-iteration-149-20261127/profile_baseline.py'
BASELINE = EXP / 'recovery-iteration-149-20261127/baseline.py'
V1 = EXP / 'validation-catalog-122/compiler_paths.py'
TARGET = EXP / 'validation-manifest-121/baseline.py'
CHAIN = (SPEED, PROFILE, BASELINE, V1, TARGET, EXP / 'validation-baseline-95/baseline.py')
TRANSPORT = HERE / 'compiler_paths_v2.py'


def require(condition, message):
    if not condition:
        raise ValueError(message)


def check_pins():
    pins = json.loads((HERE / 'inputs-sha256.json').read_bytes())
    for path in CHAIN:
        name = path.relative_to(ROOT).as_posix()
        require(pins.get(name) == hashlib.sha256(path.read_bytes()).hexdigest(),
                'Build chain file differs from the route pin: ' + name)


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def same(path, expected):
    return Path(path).resolve() == expected.resolve()


def run_baseline(path, run_name=None):
    """profile_baseline's only run_path: iteration-149 baseline.py, loaded from the path the profile names (its frame
    filter matches that file name) and run through its main() with TRANSPORT bound to v2."""
    require(same(path, BASELINE) and run_name == '__main__', 'Unexpected profile target: ' + str(path))
    module = load('_route13_iteration149_baseline', path)
    require(same(module.TRANSPORT, V1) and same(module.BASELINE, TARGET), 'Unexpected iteration-149 transport')
    module.TRANSPORT = TRANSPORT
    module.main()


def run_profile(path, run_name=None):
    """build_speed's only run_path: the iteration-149 profile, through its main()."""
    require(same(path, PROFILE) and run_name == '__main__', 'Unexpected build_speed target: ' + str(path))
    profile = load('_route13_profile_baseline', path)
    profile.runpy = SimpleNamespace(run_path=run_baseline)
    profile.main()


def main():
    require(not sys.flags.optimize, 'Enabled assertions required')
    require(Path.cwd().resolve() == ROOT, 'Run from the repository root')
    check_pins()
    speed = load('_route13_build_speed', SPEED)
    require(same(speed.PROFILE, PROFILE), 'Unexpected checkpoint-speed profile')
    speed.runpy = SimpleNamespace(run_path=run_profile)
    speed.main()


if __name__ == '__main__':
    main()
