"""Data checks of publication route 15: route 14's check_data.py with this route's batch and inventory.

Route 15 declares no data layers (data_overlays and ledger_at_freeze empty), so the sequence below reduces to the
guarded inventory v4 into .local/coverage30p15/physical, which must total batch.json `source_bytes`, the record check
and the restore of project.json. Route 14's notes follow.

The v2 sequence (source-revision-views-20261130/check_data.py), none of it dropped, run through its v4
(source-revision-views-20261201/check_data.py: v3 of index-split-views-20261201, SHA-pinned, i.e. the same v2 module
with the guarded physical inventory v3, whose ledger view adds index-split-v1 to index-merge-v1, here as inventory v4
on the joined source revision record and views v1 + v2; route 13 froze the v1 files): the inventory
must total batch.json `source_bytes`; then every new data layer of `data_overlays` runs its declared checks, newest
first, on decomp/recovered/project.json replaced by that layer's own manifest view (newer chunk layers peeled;
recorded source revisions undone for checks frozen before them), and project.json is restored byte for byte. The
inventory goes to .local/coverage30p15/physical, where the runner, route_precheck and map.py read it.

As in route 13 (its file differs only in these constants and the v3 data check):
- C3_MIXED_RUNNER is route 13's mixed_runner.py (SHA-pinned here): initialized-globals verifiers build their private
  mixed projects through decomp.py without the refresh of the shared project.json, which holds the view;
- C3_LEDGER for the experiments in batch.json `ledger_at_freeze` (prepare.py: families whose frozen proof counts the
  accepted readers of their cells): recovery/accepted.json as of the commit that froze the experiment's proof.json
  (byte-identical to the current one). The current ledger is still checked by the inventory, `ledger --check` and the
  manifest rows the layer's ownership check marks.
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
INVENTORY = ROOT / '.local/coverage30p15/physical'
MIXED_RUNNER = EXPERIMENTS / 'run-20261130-publication-13/mixed_runner.py'
DATA_CHECK = EXPERIMENTS / 'source-revision-views-20261201/check_data.py'  # v2 data checks on the inventory v4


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
    os.environ['C3_MIXED_RUNNER'] = str(MIXED_RUNNER)
    os.environ.pop('C3_LEDGER', None)
    os.environ.pop('C3_MANIFEST', None)
    spec = importlib.util.spec_from_file_location('_revision_views_2_check_data', DATA_CHECK)
    views = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(views)
    batch = json.loads((HERE / 'batch.json').read_bytes())
    views.require(set(batch['ledger_at_freeze']) <= set(batch['data_overlays']), 'Unknown ledger_at_freeze layer')
    with tempfile.TemporaryDirectory(dir=ROOT / '.local', prefix='route15-ledgers-') as work:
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
