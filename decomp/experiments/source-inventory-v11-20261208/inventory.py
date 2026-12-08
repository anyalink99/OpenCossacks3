"""Guarded physical inventory v11: inventory v10 with in-process read and parse sharing (PERF15).

    python decomp/experiments/source-inventory-v11-20261208/inventory.py --output DIR [--raw-ledger]

Inventory v10 (source-inventory-v10-20261208/inventory.py: inventory v9 with revisions and absorptions undone in their
recorded order) is SHA-256 pinned here together with v9, v8 and record v8, and executed from its verified bytes,
unchanged, after shared_reads.install binds Path.read_bytes and json.loads to the sharing versions described in
shared_reads.py:
* repeated reads of an unchanged repository file return the bytes of its first read; every shared file is re-read and
  compared by SHA-256 after the run, so a file that changed during the run fails the inventory;
* repeated parses of an identical large JSON input return a fresh copy (marshal image) of the first parse.
The output directory and .local are never shared, and nothing is kept between processes. Every output file of v10 is
left exactly as v10 writes it (v10 and v11 outputs are byte-identical: v11 adds no record tool and no pin to
summary.json). v11's own inputs and the sharing statistics are in DIR/source-inventory-v11.json.
"""
import argparse
import hashlib
import importlib.util
import json
from pathlib import Path
import sys
import types

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
SELF = Path(__file__).resolve().relative_to(ROOT).as_posix()
SHARED = HERE.relative_to(ROOT).as_posix() + '/shared_reads.py'
V10 = 'decomp/experiments/source-inventory-v10-20261208/inventory.py'
V10_SHA256 = '9a55deb7ad1c51a673e6c3e1952e019ad081cfbb84ed24be8b59e1aefd324dab'
V9 = 'decomp/experiments/source-inventory-v9-20261207/inventory.py'
V9_SHA256 = 'bebb873cc28130df4afa02f279e55e472ddd7c437b570a997e30af80738fcf9e'
V8 = 'decomp/experiments/source-inventory-v8-20261207/inventory.py'
V8_SHA256 = '13504d22e1ec1ebcb825cd41b2093e15f98c59333c6e7a629f48972880988be1'
RECORD_V8 = 'tools/recovery_source_revision_history_v8.py'
RECORD_V8_SHA256 = 'b91e210cda385878b3592fd58b79bb65d4b0bb1f91c485069cfd29e063a3226e'
REPORT_V11 = 'source-inventory-v11.json'


def require(condition, message):
    if not condition:
        raise ValueError(message)


def run(output, raw_ledger=False):
    spec = importlib.util.spec_from_file_location('_inventory_v11_shared_reads', ROOT / SHARED)
    shared = importlib.util.module_from_spec(spec)
    sys.modules[spec.name] = shared
    spec.loader.exec_module(shared)
    shared.install(ROOT, excluded=(ROOT / '.local', output))
    pins = {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in (SELF, SHARED, V10, V9, V8, RECORD_V8)}
    require(pins[V10] == V10_SHA256 and pins[V9] == V9_SHA256 and pins[V8] == V8_SHA256
            and pins[RECORD_V8] == RECORD_V8_SHA256, 'Pinned inventory v10, v9, v8 or record v8 changed')
    data = (ROOT / V10).read_bytes()
    require(hashlib.sha256(data).hexdigest() == V10_SHA256, 'Pinned inventory v10 changed')
    v10 = types.ModuleType('_inventory_v10_for_v11')  # executed from its verified bytes (it loads v9, v8, v7, ...)
    v10.__file__ = str(ROOT / V10)
    sys.modules[v10.__name__] = v10
    exec(compile(data, str(ROOT / V10), 'exec'), v10.__dict__)
    report, absorption = v10.run(output, raw_ledger)
    shared.verify()
    extra = dict(schema=1, inventory_v10=V10, input_sha256=pins, sharing=dict(shared.STATS),
                 primary_metric=report['primary_metric'])
    (output / REPORT_V11).write_text(json.dumps(extra, indent=1) + '\n', encoding='utf-8', newline='\n')
    return report, absorption, shared


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--output', type=Path, default=ROOT / '.local/source-inventory-v11/physical')
    parser.add_argument('--raw-ledger', action='store_true', help='feed the ledger file itself to the frozen code')
    args = parser.parse_args()
    output = args.output.resolve()
    require(output != ROOT / 'decomp/experiments/native-index-audit-20261116/physical/report',
            'Refusing to overwrite the frozen tracked report')
    report, absorption, shared = run(output, args.raw_ledger)
    print(json.dumps(dict(passed=True, primary_metric=report['primary_metric'], record_check=report['record_check'],
                          absorbing_layers=len(absorption['absorbing_layers']),
                          pre_absorption_adapters=len(absorption['pre_absorption_adapters']),
                          pre_revision_adapters=len(report['pre_revision_adapters']),
                          current_view_adapters=len(report['current_view_adapters']),
                          sharing=dict(shared.STATS))), flush=True)


if __name__ == '__main__':
    main()
