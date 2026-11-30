"""Data checks of publication route 13: source-revision-views-20261130/check_data.py with this route's batch.

The v2 sequence, none of it dropped: the guarded physical inventory v2 (frozen inventory, pre-revision views for the
adapters listed in views.json) must total batch.json `source_bytes`; then every data layer of `data_overlays` runs its
declared checks, newest first, on decomp/recovered/project.json replaced by that layer's own manifest view (newer chunk
layers peeled; recorded source revisions undone for checks frozen before them), and project.json is restored byte for
byte. The inventory goes to the route's OUTPUT/physical, where the runner, route_precheck and the map read it.

Two parts of a layer's own view that v2 does not provide, both through hooks the verifiers already have:
- C3_MIXED_RUNNER (initialized-globals verifiers): their private mixed builds run through mixed_runner.py, decomp.py
  without the refresh of the shared project.json, which holds the layer's manifest view during the check;
- C3_LEDGER for the experiments in batch.json `ledger_at_freeze`: initialized-globals-20261130 freezes a count of the
  accepted bodies that read its cells (`pointer_cells.readers_in_ledger`, 5 415 at its install); later rounds add
  readers (5 440 at 05ee1b7d2), so its check reads recovery/accepted.json as of the commit that froze its proof.json
  (that proof.json must be byte-identical to the current one). The current ledger is still checked by the inventory
  above (every owner, overlaps), by `ledger --check` and by the manifest rows its own ownership check marks.
"""
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXPERIMENTS = ROOT / 'decomp/experiments'
INVENTORY = ROOT / '.local/coverage30p13/physical'


def git(*args):
    return subprocess.run(['git', '-c', 'core.autocrlf=false', *args], cwd=ROOT, capture_output=True,
                          check=True).stdout


def frozen_ledger(experiment, work, require):
    """recovery/accepted.json at the commit that last wrote the experiment's proof.json, as a file in `work`."""
    proof = f'decomp/experiments/{experiment}/proof.json'
    commit = git('log', '-1', '--format=%H', 'HEAD', '--', proof).decode().strip()
    require(len(commit) == 40, 'No commit froze ' + proof)
    require(git('show', f'{commit}:{proof}') == (ROOT / proof).read_bytes(), 'Frozen proof changed: ' + proof)
    path = Path(work) / f'{experiment}-accepted.json'
    path.write_bytes(git('show', f'{commit}:recovery/accepted.json'))
    return path, commit


def scoped_ledgers(ledgers):
    """subprocess.run that gives a layer check of an experiment in `ledgers` its C3_LEDGER, and nothing else."""
    original = subprocess.run
    directories = {(EXPERIMENTS / name).resolve(): str(path) for name, path in ledgers.items()}

    def run(args, *positional, **kwargs):
        if isinstance(args, (list, tuple)) and len(args) >= 2:
            ledger = directories.get(Path(str(args[1])).resolve().parent)
            if ledger is not None:
                kwargs['env'] = dict(kwargs.get('env') or os.environ, C3_LEDGER=ledger)
        return original(args, *positional, **kwargs)

    return original, run


def main():
    os.environ['C3_MIXED_RUNNER'] = str(HERE / 'mixed_runner.py')
    os.environ.pop('C3_LEDGER', None)
    os.environ.pop('C3_MANIFEST', None)
    spec = importlib.util.spec_from_file_location('_source_revision_views_check_data',
                                                  HERE.parent / 'source-revision-views-20261130/check_data.py')
    views = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(views)
    batch = json.loads((HERE / 'batch.json').read_bytes())
    views.require(set(batch['ledger_at_freeze']) <= set(batch['data_overlays']), 'Unknown ledger_at_freeze layer')
    with tempfile.TemporaryDirectory(dir=ROOT / '.local', prefix='route13-ledgers-') as work:
        ledgers = {}
        for name in batch['ledger_at_freeze']:
            ledgers[name], commit = frozen_ledger(name, work, views.require)
            print(f'{name}: recovery/accepted.json of {commit}', flush=True)
        original, run = scoped_ledgers(ledgers)
        subprocess.run = run
        try:
            checked = views.main(HERE / 'batch.json', INVENTORY)
        finally:
            subprocess.run = original
    views.require([row['overlay'] for row in checked] == list(reversed(batch['data_overlays'])),
                  'Not every declared data layer was checked')
    print('Checked physical inventory and all declared data transitions', flush=True)


if __name__ == '__main__':
    main()
