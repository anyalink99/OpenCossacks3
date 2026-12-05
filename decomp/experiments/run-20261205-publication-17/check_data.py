"""Data checks of publication route 17: the v2 sequence on the guarded inventory v7 and its composed views.

    python decomp/experiments/run-20261205-publication-17/check_data.py

Route 16's check_data.py ran the v2 sequence (source-revision-views-20261130/check_data.py, through its v4 with the
inventory v4 and record v2). Waves 12 and 13 moved the guarded inventory to v7 (source-inventory-v7-20261205: inventory
v6 = inventory v5 with record v3 + inventory v5-absorption with the absorption views, each executed unchanged from its
SHA-256-pinned bytes on the pinned inventory v4, with record v7's check_record); their READMEs left the data-check
counterpart pending. This file is that counterpart. It runs the v2 sequence's steps in the v2 order, none dropped:

1. the guarded inventory v7 runs (subprocess, into .local/coverage30p17/physical, where the runner, route_precheck and
   map.py read it) and must total batch.json `source_bytes`;
2. the record is loaded and tied to the frozen proofs (record v7's check_record) and the absorption views are loaded,
   both through the inventory's own Views object (the composed class inventory v7 instantiates: inventory v5-absorption's
   AbsorptionViews on inventory v4's Views), before any layer check;
3. every new data layer of `data_overlays` runs its declared checks (batch.json `layer_checks`), newest first, on
   decomp/recovered/project.json replaced by that layer's own manifest view, and project.json is restored byte for byte
   at the end;
4. after its checks each layer's prior_manifest peels its chunk rows (it must leave the Pascal layers alone), so older
   layers see the chunks as they were when they were frozen.

The only difference to v2 is where the manifest view of step 3 comes from: v2 computed it as
`pre_revision_manifest(current, record, views.cut[name])`; here it is the manifest the inventory's Views object gives
the same experiment's storage adapter (`view(name, reader, manifest)`): the absorbing layers from the experiment's
absorption-views.json group onwards undone first (absorptions are newer than the recorded revisions), then the
recorded revisions from its views.json group onwards undone - for a layer in no group the current manifest, and only
while no revision or absorption was recorded after the views were last versioned (the Views refuse otherwise). With no
absorption listed for a layer, that view is v2's. The reader the views read through serves project.json from the
complete manifest saved at the start (the file on disk holds the previous layer's view meanwhile); every other file is
read from the tree.

Route 16's two settings stay: C3_MIXED_RUNNER is route 13's mixed_runner.py (initialized-globals verifiers build their
private mixed projects through decomp.py without the refresh of the shared project.json, which holds the view), and
C3_LEDGER is given to the checks of the experiments in batch.json `ledger_at_freeze` (families whose frozen proof counts
the accepted readers of their cells), and to no other: recovery/accepted.json as of the commit that froze the
experiment's proof.json (byte-identical to the current one; the current ledger is still checked by the inventory,
`ledger --check` and the manifest rows the layer's ownership check marks).
"""
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import types

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXPERIMENTS = ROOT / 'decomp/experiments'
PROJECT = ROOT / 'decomp/recovered/project.json'
PROJECT_PATH = 'decomp/recovered/project.json'
INVENTORY = ROOT / '.local/coverage30p17/physical'
MIXED_RUNNER = EXPERIMENTS / 'run-20261130-publication-13/mixed_runner.py'
INVENTORY_V7 = 'decomp/experiments/source-inventory-v7-20261205/inventory.py'
INVENTORY_V7_SHA256 = '4c0f8e1da4054b8f47e13bd47c6d992d4ca503b7fe6cac66e62e061d7dcfa2d9'


def require(condition, message):
    if not condition:
        raise ValueError(message)


def git(*args):
    return subprocess.run(['git', '-c', 'core.autocrlf=false', *args], cwd=ROOT, capture_output=True,
                          check=True).stdout


def load_pinned(path, digest, name):
    """The module at `path` executed from its verified bytes (refused unless SHA-256 `digest`)."""
    data = (ROOT / path).read_bytes()
    require(hashlib.sha256(data).hexdigest() == digest, 'Pinned module changed: ' + path)
    module = types.ModuleType(name)
    module.__file__ = str(ROOT / path)
    sys.modules[name] = module
    exec(compile(data, str(ROOT / path), 'exec'), module.__dict__)
    return module


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def inventory_views():
    """A fresh instance of the Views class inventory v7 instantiates (its own composition, in this process)."""
    v7 = load_pinned(INVENTORY_V7, INVENTORY_V7_SHA256, '_route17_inventory_v7')
    _, _, v4, views_class = v7.compose()
    require(v4.v3.Views is views_class and v4.history.check_record is v7.record.check_record,
            'Inventory v7 composed other views or another record check')
    return views_class()


def frozen_ledger(experiment, work):
    """recovery/accepted.json at the commit that last wrote the experiment's proof.json, as a file in `work`."""
    proof = f'decomp/experiments/{experiment}/proof.json'
    commit = git('log', '-1', '--format=%H', 'HEAD', '--', proof).decode().strip()
    require(len(commit) == 40, 'No commit froze ' + proof)
    require(git('show', f'{commit}:{proof}') == (ROOT / proof).read_bytes(), 'Frozen proof changed: ' + proof)
    path = Path(work) / f'{experiment}-accepted.json'
    path.write_bytes(git('show', f'{commit}:recovery/accepted.json'))
    return path, commit


def run(path, *args, ledger=None):
    env = None if ledger is None else dict(os.environ, C3_LEDGER=str(ledger))
    subprocess.run([sys.executable, str(path), *map(str, args)], cwd=ROOT, check=True, env=env)


def main(batch_path=HERE / 'batch.json', inventory=INVENTORY):
    os.environ['C3_MIXED_RUNNER'] = str(MIXED_RUNNER)
    os.environ.pop('C3_LEDGER', None)
    os.environ.pop('C3_MANIFEST', None)
    batch = json.loads(Path(batch_path).read_bytes())
    inventory = Path(inventory).resolve()
    require(set(batch['ledger_at_freeze']) <= set(batch['data_overlays']), 'Unknown ledger_at_freeze layer')
    require(set(batch['layer_checks']) == set(batch['data_overlays']), 'Layer checks differ from the data layers')
    # 1. the guarded inventory v7 totals the batch
    run(ROOT / INVENTORY_V7, '--output', inventory)
    with (inventory / 'summary.json').open(encoding='utf-8') as stream:
        summary = json.load(stream)
    total = summary['primary_metric']['numerator']
    require(INVENTORY_V7 in summary['input_sha256'], 'The data check ran another inventory')
    require(total == batch['source_bytes'], f'Installed physical ownership {total} differs from the batch')
    original = PROJECT.read_bytes()
    current = json.loads(original)

    def reader(path):
        return original if path == PROJECT_PATH else (ROOT / path).read_bytes()

    # 2. the record (tied to the frozen proofs) and the absorption views, through the inventory's own Views object
    views = inventory_views()
    views.load(reader, current)
    views.absorption_load(reader, current)
    require(views.record is not None and views.summary is not None and views.absorbing is not None,
            'Record or absorption views not loaded')
    print(json.dumps(dict(record=views.summary, absorbing_layers=views.absorbing)), flush=True)
    checked = []
    with tempfile.TemporaryDirectory(dir=ROOT / '.local', prefix='route17-data-views-') as work:
        ledgers = {}
        for name in batch['ledger_at_freeze']:
            ledgers[name], commit = frozen_ledger(name, work)
            print(f'{name}: recovery/accepted.json of {commit}', flush=True)
        previous = Path(work) / 'complete.json'
        os.replace(PROJECT, previous)
        try:
            # 3. newest layer first, each on its own manifest view
            for name in reversed(batch['data_overlays']):
                experiment = EXPERIMENTS / name
                view, _ = views.view(name, reader, current)
                with PROJECT.open('w', encoding='utf-8', newline='\n') as stream:
                    json.dump(view, stream, separators=(',', ':'), ensure_ascii=False)
                for command in batch['layer_checks'][name]:
                    script, *args = command
                    run(experiment / script, *[inventory if value == '{inventory}' else value for value in args],
                        ledger=ledgers.get(name))
                # 4. this layer's chunk rows peeled for the older layers
                module = load('peel_' + name.replace('-', '_'), experiment / 'physical.py')
                peeled = module.prior_manifest(lambda path: (ROOT / path).read_bytes(), view)
                require(peeled['pascal_layers'] == view['pascal_layers'], name + ' peels Pascal layers')
                current = dict(peeled, pascal_layers=current['pascal_layers'])
                checked.append(dict(overlay=name, revisions_undone=views.applied.get(name, 0),
                                    absorptions_undone=views.absorption_applied.get(name, 0)))
                print(json.dumps(checked[-1]), flush=True)
        finally:
            os.replace(previous, PROJECT)
    require(hashlib.sha256(PROJECT.read_bytes()).digest() == hashlib.sha256(original).digest(),
            'project.json was not restored')
    require([row['overlay'] for row in checked] == list(reversed(batch['data_overlays'])),
            'Not every declared data layer was checked')
    print(json.dumps(dict(passed=True, source_bytes=total, overlays=len(checked),
                          revision_views=sum(1 for row in checked if row['revisions_undone']),
                          absorption_views=sum(1 for row in checked if row['absorptions_undone']))), flush=True)
    print('Checked physical inventory and all declared data transitions', flush=True)
    return checked


if __name__ == '__main__':
    main()
