"""Guarded physical inventory v5: inventory v4 with the source revision record checked by record v3.

    python decomp/experiments/source-revision-record-v3-20261204/inventory.py --output DIR [--raw-ledger]

Inventory v4 (source-revision-views-20261201/inventory.py, SHA-pinned here and executed from its verified bytes,
unchanged) loads and ties the joined record (record v1 + record v2) with tools/recovery_source_revision_history_v2.py.
Record v2's check derives a retired row's original proof from the retired layer's module name and reads the proof
function's ``symbol``, so it cannot tie a revision of a C3 layer (owner decision Q-ANONF-3, 2026-12-03). v5 rebinds
exactly that name: inventory v4's ``history`` (and inventory v3's, which v4 bound to the same module) is
tools/recovery_source_revision_history_v3.py, whose check_record is record v2's with the original proof path taken
from the row's ledger proof sources and the symbol read as symbol|map_symbol|name; load_record, the pre-revision
views and every other function are record v2's (= v1's) code. The views files, the record files, inventory v4's
Views/load/run, inventory v3/v2 and the frozen inventory with all its checks are unchanged. Both tools and this file
are added to the inputs every inventory pins (input_sha256). On a tree whose record record v2 accepts, the result is
inventory v4's (record v3's check returns record v2's summary). DIR/source-revision-record-v3.json names the record
tool and the hashes.
"""
import argparse
import hashlib
import json
from pathlib import Path
import sys
import types

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
V4 = 'decomp/experiments/source-revision-views-20261201/inventory.py'
V4_SHA256 = '170facca0ffc63d5a33e03efeee6496ef0e1cad6cc18fcebd6b414019f6950ed'
SELF = Path(__file__).resolve().relative_to(ROOT).as_posix()
TOOL = 'tools/recovery_source_revision_history_v3.py'
REPORT_V5 = 'source-revision-record-v3.json'
if str(ROOT / 'tools') not in sys.path:
    sys.path.insert(0, str(ROOT / 'tools'))
import recovery_source_revision_history_v3 as history  # noqa: E402

require = history.require


def load_pinned(path, digest, name):
    """The module at `path` executed from its verified bytes (refused unless SHA-256 `digest`)."""
    data = (ROOT / path).read_bytes()
    if hashlib.sha256(data).hexdigest() != digest:
        raise ValueError('Pinned module changed: ' + path)
    module = types.ModuleType(name)
    module.__file__ = str(ROOT / path)
    sys.modules[name] = module
    exec(compile(data, str(ROOT / path), 'exec'), module.__dict__)
    return module


v4 = load_pinned(V4, V4_SHA256, '_inventory_v4_for_record_v3')
require(v4.history.RECORDS == history.RECORDS and v4.v3.history is v4.history, 'Inventory v4 binds another record')
v4.history = history
v4.v3.history = history
v4.PINNED = (*v4.PINNED, SELF, TOOL)
v3 = v4.v3
v2 = v4.v2
Views = v4.Views
REPORT = v4.REPORT
LEDGER = v4.LEDGER
ledger_view = v4.ledger_view
served = v4.served
frozen_inventory = v4.frozen_inventory
join = v4.join
VIEWS = v4.VIEWS
PINNED = v4.PINNED


def run(output, raw_ledger=False):
    report = v4.run(output, raw_ledger)
    summary = json.loads((output / 'summary.json').read_bytes())
    files = (SELF, TOOL, V4, *history.V2_CODE)
    for path in files:
        require(path in summary['input_sha256'], 'Unpinned record v3 input ' + path)
    require(summary['input_sha256'][V4] == V4_SHA256, 'The inventory ran another inventory v4')
    extra = dict(schema=1, inventory_v4=V4, record_tool=TOOL, records=list(history.RECORDS),
                 input_sha256={path: summary['input_sha256'][path] for path in files},
                 recorded_revisions=report['record_check']['revisions'], primary_metric=report['primary_metric'])
    (output / REPORT_V5).write_text(json.dumps(extra, indent=1) + '\n', encoding='utf-8', newline='\n')
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--output', type=Path, default=ROOT / '.local/source-revision-record-v3/physical')
    parser.add_argument('--raw-ledger', action='store_true', help='feed the ledger file itself to the frozen code')
    args = parser.parse_args()
    output = args.output.resolve()
    require(output != (ROOT / v2.FROZEN).parent / 'report', 'Refusing to overwrite the frozen tracked report')
    report = run(output, args.raw_ledger)
    facts = report['index_split_ledger_view']
    print(json.dumps(dict(passed=True, primary_metric=report['primary_metric'], record_check=report['record_check'],
                          ledger_view_rows=facts.get('rows', 0), ledger_view_bytes=facts.get('bytes', 0),
                          split_rows=facts.get('splits', {}).get('rows', 0),
                          pending_split_bytes=facts.get('splits', {}).get('pending_bytes', 0),
                          pre_revision_adapters=len(report['pre_revision_adapters']),
                          current_view_adapters=len(report['current_view_adapters']))), flush=True)


if __name__ == '__main__':
    main()
