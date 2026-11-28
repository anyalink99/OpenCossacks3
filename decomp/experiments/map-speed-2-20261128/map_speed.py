"""Coverage map build with the daily history collected in the same process (checkpoint-speed map v2).

checkpoint-speed-20261124/map_speed.py batches `git show` and caches History.snapshot(commit) in
.local/map-snapshots, but only inside its own process. semantic-coverage-map/build.py then runs
docs/recovery-progress-history/collect.py as a child process, which has neither: every day whose last
coverage commit is not in the published daily.csv is recomputed from scratch with one `git show` per
file (about 30 minutes for two new days on 2026-11-28). This wrapper runs the unchanged v1 wrapper and
answers that one child process in-process: collect.py is loaded through the same patched spec loader
(snapshot cache) and its main() runs with the same arguments under the batched `git show`. Output files
are the ones the child process writes; any other subprocess runs unchanged.
"""
import importlib.util
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
COLLECT = (ROOT / 'docs/recovery-progress-history/collect.py').resolve()

_spec = importlib.util.spec_from_file_location('map_speed_v1', ROOT / 'decomp/experiments/checkpoint-speed-20261124/map_speed.py')
v1 = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(v1)
_run = subprocess.run
STATS = dict(collect_in_process=0)


def run(args, *a, **k):
    if (isinstance(args, (list, tuple)) and len(args) >= 2 and str(args[0]) == sys.executable
            and Path(str(args[1])).resolve() == COLLECT and not a and Path(k.get('cwd') or ROOT).resolve() == ROOT.resolve()):
        spec = importlib.util.spec_from_file_location('_coverage_history_collect_cli', COLLECT)
        module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)  # the v1 loader hook installs the snapshot cache here
        argv = sys.argv
        sys.argv = [str(COLLECT), *map(str, args[2:])]
        try:
            module.main()
        finally:
            sys.argv = argv
        STATS['collect_in_process'] += 1
        return subprocess.CompletedProcess(args, 0)
    return _run(args, *a, **k)


def main():
    subprocess.run = run
    try:
        v1.main()
    finally:
        subprocess.run = _run
        print('map_speed_v2', STATS, flush=True)


if __name__ == '__main__':
    main()
