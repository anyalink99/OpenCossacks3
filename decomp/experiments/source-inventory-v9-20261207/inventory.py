"""Guarded physical inventory v9: inventory v8 with the source revision record checked by record v8.

    python decomp/experiments/source-inventory-v9-20261207/inventory.py --output DIR [--raw-ledger]

Inventory v8 (source-inventory-v8-20261207/inventory.py, SHA-256 pinned here and executed from its verified bytes,
unchanged) runs inventory v7 (pinned by v8), which binds record v7's ``check_record`` through its module global
``record`` (tools/recovery_source_revision_history_v7.py). Record v7 refuses a retired row whose original proof is a
pass report (``decomp/experiments/<dir>/pass<NN>/report.json``, e.g. glscene-lifecycle-20261025/pass06 of
PushModelViewMatrix 0x4D1950); record v8 (tools/recovery_source_revision_history_v8.py, SHA-pinned on v7) admits it
under the ties its docstring names (point (d)). v9 replaces exactly one binding before v8 runs: inventory v7's global
``record`` becomes a view of record v7 whose ``check_record`` is record v8's and whose ``TOOLS`` are record v7's
followed by record v8 and this file (so both are pinned in every inventory's input_sha256; TOOLS[0] and TOOLS[1] stay
record v7's and v6's, which inventory v7 checks). Every other attribute is record v7's; v8's encoder binding, v7's
composition, the absorption views and every check of the frozen inventory are unchanged.

On a tree whose record record v7 accepts the result is inventory v8's (record v8's check returns record v7's
summary; tools/test_recovery_source_revision_history_v8.py). DIR/source-inventory-v9.json names the record tool.
"""
import argparse
import hashlib
import json
from pathlib import Path
import sys
import types

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
SELF = Path(__file__).resolve().relative_to(ROOT).as_posix()
V8 = 'decomp/experiments/source-inventory-v8-20261207/inventory.py'
V8_SHA256 = '13504d22e1ec1ebcb825cd41b2093e15f98c59333c6e7a629f48972880988be1'
RECORD_V8 = 'tools/recovery_source_revision_history_v8.py'
REPORT_V9 = 'source-inventory-v9.json'
if str(ROOT / 'tools') not in sys.path:
    sys.path.insert(0, str(ROOT / 'tools'))
import recovery_source_revision_history_v8 as record_v8  # noqa: E402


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


class Record:
    """Record v7's module as inventory v7 imported it, with record v8's check_record and record v8 pinned."""

    def __init__(self, base):
        self._base = base
        self.TOOLS = (*base.TOOLS, RECORD_V8, SELF)

    def __getattr__(self, name):
        if name == 'check_record':
            return record_v8.check_record
        return getattr(self._base, name)


v8 = load_pinned(V8, V8_SHA256, '_inventory_v8_for_v9')
v7 = v8.v7  # inventory v7 (pinned by v8)
require(v7.record.TOOLS == record_v8.v7.TOOLS and v7.record.V6_SHA256 == record_v8.V6_SHA256
        and v7.record.RECORDS == record_v8.RECORDS, 'Inventory v7 bound another record v7')
v7.record = Record(v7.record)  # the one rebinding (inventory v7 reads its global `record` at compose/run time)


def run(output, raw_ledger=False):
    report, absorption = v8.run(output, raw_ledger)
    require(isinstance(v7.record, Record), 'The record binding changed during the run')
    summary = json.loads((output / 'summary.json').read_bytes())
    pinned_v8 = json.loads((output / v8.REPORT_V8).read_bytes())['input_sha256']
    files = (SELF, V8, RECORD_V8)
    pins = {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in files}
    for path in (SELF, RECORD_V8):  # pinned through record.TOOLS by inventory v7
        require(summary['input_sha256'].get(path) == pins[path], 'Unpinned inventory v9 input ' + path)
    require(pinned_v8.get(V8) == pins[V8] == V8_SHA256, 'The inventory ran another v8')  # v8 pins itself
    extra = dict(schema=1, inventory_v8=V8, record_tool=RECORD_V8, input_sha256=pins,
                 recorded_revisions=report['record_check']['revisions'], primary_metric=report['primary_metric'])
    (output / REPORT_V9).write_text(json.dumps(extra, indent=1) + '\n', encoding='utf-8', newline='\n')
    return report, absorption


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--output', type=Path, default=ROOT / '.local/source-inventory-v9/physical')
    parser.add_argument('--raw-ledger', action='store_true', help='feed the ledger file itself to the frozen code')
    args = parser.parse_args()
    output = args.output.resolve()
    require(output != ROOT / 'decomp/experiments/native-index-audit-20261116/physical/report',
            'Refusing to overwrite the frozen tracked report')
    report, absorption = run(output, args.raw_ledger)
    print(json.dumps(dict(passed=True, primary_metric=report['primary_metric'], record_check=report['record_check'],
                          absorbing_layers=len(absorption['absorbing_layers']),
                          pre_absorption_adapters=len(absorption['pre_absorption_adapters']),
                          pre_revision_adapters=len(report['pre_revision_adapters']),
                          current_view_adapters=len(report['current_view_adapters']),
                          record_tool=RECORD_V8, encoder=dict(v8.fast.STATS))), flush=True)


if __name__ == '__main__':
    main()
