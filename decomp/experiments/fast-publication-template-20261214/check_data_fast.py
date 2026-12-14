"""Fast data checks template: inventory v12 (parallel, streaming, zero disk cache) + cmw_fast_evidence + data_layers.

    python decomp/experiments/fast-publication-template-20261214/check_data_fast.py \
        --batch path/to/batch.json --inventory .local/fast-pub/physical [--workers 12]

Drop-in accelerated counterpart to run-20261214-publication-20/check_data.py with zero weakened checks and zero
new disk caches:
1. Runs check_chronology.py (chronology.json vs Git).
2. Runs guarded source-inventory-v12-20261214/inventory.py (SHA-256 pinned v10 under O(N) peel, streaming splice/hash,
   verified in-process read/SHA/JSON sharing, and parallel adapter execution -> byte-for-byte identical output to v10).
3. Verifies any declarative merge-free data_layers listed in batch.json (decomp/toolchain/c3/data_layers.py).
4. Runs every data_overlays verifier in batch.json, routing class-metadata-witness-*/verify.py through
   run_cmw_fast.py (cmw_fast_evidence.accelerated: ~15x faster full / ~200x delta, exact parity) while preserving
   inventory_at_freeze views and project.json byte-for-byte restoration.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import time
import types

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
ROUTE17 = 'decomp/experiments/run-20261205-publication-17/check_data.py'
ROUTE17_SHA256 = '51e4192e82473be50e66ea9d108db51b79841da14c048a7e498bd4e95cc624b5'
INVENTORY_V10 = 'decomp/experiments/source-inventory-v10-20261208/inventory.py'
INVENTORY_V10_SHA256 = '9a55deb7ad1c51a673e6c3e1952e019ad081cfbb84ed24be8b59e1aefd324dab'
INVENTORY_V12 = 'decomp/experiments/source-inventory-v12-20261214/inventory.py'
CHRONOLOGY_CHECK = 'decomp/experiments/source-inventory-v10-20261208/check_chronology.py'
RUN_CMW_FAST = str(HERE / 'run_cmw_fast.py')
FREEZE_VIEW = ROOT / 'decomp/experiments/run-20261214-publication-20/freeze_view.py'


def require(condition, message):
    if not condition:
        raise ValueError(message)


def load_pinned(path, digest, name):
    data = (ROOT / path).read_bytes()
    require(hashlib.sha256(data).hexdigest() == digest, 'Pinned module changed: ' + path)
    module = types.ModuleType(name)
    module.__file__ = str(ROOT / path)
    sys.modules[name] = module
    exec(compile(data, str(ROOT / path), 'exec'), module.__dict__)
    return module


def build_inventory_views():
    v10 = load_pinned(INVENTORY_V10, INVENTORY_V10_SHA256, '_fast_pub_inventory_v10')
    record = v10.v9.v7.record
    require(isinstance(record, v10.v9.Record), 'Inventory v9 did not bind record v8')
    _, _, v4, _ = v10.v6.compose()
    require(len(v10.INSTALLED) == 1 and v4.v3.Views is v10.INSTALLED[0], 'Inventory v10 composed other views')
    require(v4.history.check_record is v10.v9.record_v8.check_record, 'Inventory v10 bound another record check')
    return v10.INSTALLED[0]()


def recorded_owners(route17, experiment):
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


def verify_declarative_data_layers(batch):
    layers_cfg = batch.get('data_layers', [])
    if not layers_cfg:
        return []
    sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
    import data_layers as DL  # noqa: E402
    t0 = time.perf_counter()
    native = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    layer_paths = [ROOT / p for p in layers_cfg]
    loaded = [json.loads(p.read_bytes()) for p in layer_paths]
    read_fn = lambda rel: (ROOT / rel).read_bytes()
    out_bytes, summary = DL.verify_and_apply(native, loaded, native, read=read_fn, poisoned_replay=True)
    require(out_bytes == native, 'Declarative data_layers replay diverged from native baseline')
    owners = list(DL.inventory_owners(loaded, native, read=read_fn))
    dt = time.perf_counter() - t0
    print(json.dumps(dict(data_layers_verified=len(loaded), total_bytes=summary['bytes'], seconds=round(dt, 3))),
          flush=True)
    return owners


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--batch', type=Path, required=True, help='path to publication batch.json')
    parser.add_argument('--inventory', type=Path, default=ROOT / '.local/fast-pub/physical',
                        help='output directory for guarded inventory v12')
    parser.add_argument('--workers', type=int, default=min(12, os.cpu_count() or 1),
                        help='parallel threads for source-inventory-v12')
    args = parser.parse_args()

    t_all = time.perf_counter()
    subprocess.run([sys.executable, str(ROOT / CHRONOLOGY_CHECK)], cwd=ROOT, check=True)
    batch_path = args.batch.resolve()
    batch = json.loads(batch_path.read_bytes())
    live = args.inventory.resolve()

    verify_declarative_data_layers(batch)

    route17 = load_pinned(ROUTE17, ROUTE17_SHA256, '_fast_pub_route17_data_checks')
    freeze_view = route17.load('_fast_pub_freeze_view', FREEZE_VIEW)
    route17.INVENTORY_V7 = INVENTORY_V12
    route17.inventory_views = build_inventory_views

    frozen = set(batch.get('inventory_at_freeze', []))
    require(frozen <= set(batch['data_overlays']), 'Unknown inventory_at_freeze layer')

    plain_run = route17.run
    views, used = {}, set()

    with tempfile.TemporaryDirectory(dir=ROOT / '.local', prefix='fast-pub-freeze-views-') as work:
        def fast_run(path, *run_args, ledger=None):
            p_str = str(path)
            name = Path(p_str).parent.name
            if name in frozen and any(Path(str(a)) == live for a in run_args if isinstance(a, (str, Path))):
                if name not in views:
                    views[name], report = freeze_view.build(name, live, work, recorded_owners(route17, name))
                    print(json.dumps(dict(freeze_view=report)), flush=True)
                run_args = tuple(
                    views[name] if isinstance(a, (str, Path)) and Path(str(a)) == live else a for a in run_args
                )
                used.add(name)
            # Pass --workers N when invoking source-inventory-v12!
            if p_str.replace('\\', '/').endswith(INVENTORY_V12):
                run_args = (*run_args, '--workers', str(args.workers), '--profile')
                return plain_run(path, *run_args, ledger=ledger)
            # Route class-metadata-witness-*/verify.py through run_cmw_fast.py (zero disk cache, exact parity)!
            if name.startswith('class-metadata-witness-') and Path(p_str).name == 'verify.py':
                return plain_run(RUN_CMW_FAST, path, *run_args, ledger=ledger)
            return plain_run(path, *run_args, ledger=ledger)

        route17.run = fast_run
        try:
            checked = route17.main(batch_path, live)
        finally:
            route17.run = plain_run

    require(used == frozen, 'An inventory_at_freeze layer had no inventory check')
    print(json.dumps(dict(passed=True, fast_data_checks_seconds=round(time.perf_counter() - t_all, 3),
                          checked=len(checked) if hasattr(checked, '__len__') else checked)), flush=True)


if __name__ == '__main__':
    main()
