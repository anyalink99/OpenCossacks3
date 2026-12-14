"""Data checks of publication route 19: route 17's v2 sequence on the guarded inventory v10 and its chronological views.

    python decomp/experiments/run-20261214-publication-20/check_data.py

Route 17's check_data.py (data checks v8; SHA-256 pinned here and executed from its verified bytes, unchanged) runs the
v2 sequence on the guarded inventory v7: (1) the inventory totals batch.json `source_bytes`; (2) the record and the
absorption views are loaded through the inventory's own Views object before any layer check; (3) every new data layer
runs its declared checks, newest first, on decomp/recovered/project.json replaced by the manifest view that the
inventory gives the same experiment's storage adapter; (4) each layer's prior_manifest then peels its chunk rows;
project.json is restored byte for byte at the end.

Wave 14 moved the guarded inventory to v10 (source-inventory-v10-20261208): v10 runs v9 (record v8's check_record, which
also ties pass-report proofs), v8 (byte-identical encoder) and v7 unchanged from their pinned bytes, and replaces the
Views class by ChronologicalViews, which undoes revisions and absorptions in their recorded order (chronology.json).
Inventory v7 refuses this transition's tree (initialized-globals-2-20261130: 'Changed input', v10 README). This file is
the data-check counterpart: exactly two of route 17's module bindings are replaced before its main() runs, none of its
steps is dropped or reordered:

* `INVENTORY_V7` names inventory v10, so step 1 runs inventory v10 (subprocess) into .local/coverage30p20/physical and
  requires it in the summary's input_sha256;
* `inventory_views` returns a fresh instance of the class inventory v10 installs (its own composition in this process:
  ChronologicalViews on v6's AbsorptionViews, with record v8's check_record bound where v7 bound record v7's), so steps
  2 and 3 load the record and the absorption views and take each layer's view exactly as the inventory gave it to that
  layer's storage adapter.

Before main() runs, check_chronology.py (inventory v10's own verifier of chronology.json against Git) must pass.

Q-PUB-6 (a', coordinator 2026-12-09): the layers of batch.json `inventory_at_freeze` (families that require their
recorded owners to equal the inventory's) receive, in place of the inventory argument of their declared checks,
freeze_view.py's freeze-time view of the same inventory (owner rows of layers installed after the layer's freeze removed,
with the refusals listed there). Their verify.py runs unchanged.
"""
import hashlib
import importlib.util
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import types

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
ROUTE17 = 'decomp/experiments/run-20261205-publication-17/check_data.py'
ROUTE17_SHA256 = '51e4192e82473be50e66ea9d108db51b79841da14c048a7e498bd4e95cc624b5'
INVENTORY_V10 = 'decomp/experiments/source-inventory-v10-20261208/inventory.py'
INVENTORY_V10_SHA256 = '9a55deb7ad1c51a673e6c3e1952e019ad081cfbb84ed24be8b59e1aefd324dab'
CHRONOLOGY_CHECK = 'decomp/experiments/source-inventory-v10-20261208/check_chronology.py'


def require(condition, message):
    if not condition:
        raise ValueError(message)


def load_pinned(path, digest, name):
    """The module at `path` executed from its verified bytes (refused unless SHA-256 `digest`)."""
    data = (ROOT / path).read_bytes()
    require(hashlib.sha256(data).hexdigest() == digest, 'Pinned module changed: ' + path)
    module = types.ModuleType(name)
    module.__file__ = str(ROOT / path)
    sys.modules[name] = module
    exec(compile(data, str(ROOT / path), 'exec'), module.__dict__)
    return module


route17 = load_pinned(ROUTE17, ROUTE17_SHA256, '_route20_route17_data_checks')
freeze_view = route17.load('_route20_freeze_view', HERE / 'freeze_view.py')  # Q-PUB-6 (a')


def inventory_views():
    """A fresh instance of the Views class inventory v10 instantiates (its own composition, in this process)."""
    v10 = load_pinned(INVENTORY_V10, INVENTORY_V10_SHA256, '_route20_inventory_v10')
    record = v10.v9.v7.record
    require(isinstance(record, v10.v9.Record), 'Inventory v9 did not bind record v8')
    _, _, v4, _ = v10.v6.compose()
    require(len(v10.INSTALLED) == 1 and v4.v3.Views is v10.INSTALLED[0], 'Inventory v10 composed other views')
    require(v4.history.check_record is v10.v9.record_v8.check_record, 'Inventory v10 bound another record check')
    return v10.INSTALLED[0]()


route17.INVENTORY_V7 = INVENTORY_V10
route17.inventory_views = inventory_views


def recorded_owners(experiment):
    """Owner rows (va, size, symbol, evidence) a batch recorded at its freeze (freeze_view's explicit guard)."""
    directory = ROOT / 'decomp/experiments' / experiment
    if experiment.startswith('compiled-pool-pointers-'):
        owners = json.loads((directory / 'bindings.json').read_bytes())['owners']
        return [(obj[1], obj[2], obj[0], obj[3]) for _, obj in owners if obj]
    if experiment.startswith('initialized-globals-'):
        sys.path.insert(0, str(directory))
        try:
            plan = route17.load('_freeze_plan_' + experiment.replace('-', '_'), directory / 'plan.py')
        finally:
            sys.path.remove(str(directory))
        placements = json.loads((directory / 'placements.json').read_bytes())
        pairings = json.loads((directory / 'pairings.json').read_bytes())
        return list(plan.recorded_owners(placements, pairings).rows)
    raise ValueError('No recorded-owner reader for ' + experiment)


def main(batch_path=HERE / 'batch.json', inventory=ROOT / '.local/coverage30p20/physical'):
    """Route 17's main; the layers of batch.json `inventory_at_freeze` (Q-PUB-6) get, wherever their declared check
    passes the inventory, freeze_view's freeze-time view of it instead (built once per layer)."""
    subprocess.run([sys.executable, str(ROOT / CHRONOLOGY_CHECK)], cwd=ROOT, check=True)
    batch = json.loads(Path(batch_path).read_bytes())
    frozen = set(batch.get('inventory_at_freeze', []))
    require(frozen <= set(batch['data_overlays']), 'Unknown inventory_at_freeze layer')
    live = Path(inventory).resolve()
    plain_run = route17.run
    views, used = {}, set()
    with tempfile.TemporaryDirectory(dir=ROOT / '.local', prefix='route20-freeze-views-') as work:
        def run(path, *args, ledger=None):
            name = Path(path).parent.name
            if name in frozen and any(Path(str(a)) == live for a in args if isinstance(a, (str, Path))):
                if name not in views:
                    views[name], report = freeze_view.build(name, live, work, recorded_owners(name))
                    print(json.dumps(dict(freeze_view=report)), flush=True)
                args = [views[name] if isinstance(a, (str, Path)) and Path(str(a)) == live else a for a in args]
                used.add(name)
            return plain_run(path, *args, ledger=ledger)

        route17.run = run
        try:
            checked = route17.main(batch_path, inventory)
        finally:
            route17.run = plain_run
    require(used == frozen, 'An inventory_at_freeze layer had no inventory check')
    return checked


if __name__ == '__main__':
    main()
