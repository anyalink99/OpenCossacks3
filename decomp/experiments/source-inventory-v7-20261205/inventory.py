"""Guarded physical inventory v7: inventory v6 with the source revision record checked by record v7.

    python decomp/experiments/source-inventory-v7-20261205/inventory.py --output DIR [--raw-ledger]

Inventory v6 (source-inventory-v6-20261204/inventory.py, SHA-256 pinned here and executed from its verified bytes,
unchanged) composes inventory v5 (record v3's check) and inventory v5-absorption (absorption views) on the pinned
inventory v4. Record v3's check refuses an original proof without ``module`` and a proof function with ``symbol`` but
no ``map_symbol`` (coordinator decision Q-INTEG11-1 option A, 2026-12-05). v7 replaces exactly one binding: after v6's
composition, the record module inventory v4, inventory v3 and inventory v5 read as ``history`` is record v3's module
with ``check_record`` replaced by tools/recovery_source_revision_history_v7.py's (record v3's check with those two ties
admitted under the conditions its docstring names). load_record, the pre-revision views, the Views classes, the
absorption views and every check of the frozen inventory are unchanged. Record v7's third point (absorption commits in
a retired layer's Git history) concerns the record build only; the inventory reads no Git history.

Record v7 and the record tools it pins (v6, v5, v4) and this file are added to the inputs every inventory pins
(input_sha256); DIR/source-inventory-v7.json names them. On a tree whose record record v3 accepts the result is
inventory v6's (record v7's check returns record v3's summary).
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
V6 = 'decomp/experiments/source-inventory-v6-20261204/inventory.py'
V6_SHA256 = 'cc601cab770770d03421cfdd8c12b158792cc08b2b82a44d8db0abdcd77d1e9c'
REPORT_V7 = 'source-inventory-v7.json'
if str(ROOT / 'tools') not in sys.path:
    sys.path.insert(0, str(ROOT / 'tools'))
import recovery_source_revision_history_v7 as record  # noqa: E402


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


class History:
    """Record v3's module (as inventory v5 imported it) with check_record replaced by record v7's."""

    def __init__(self, base):
        self._base = base

    def __getattr__(self, name):
        if name == 'check_record':
            return record.check_record
        return getattr(self._base, name)


v6 = load_pinned(V6, V6_SHA256, '_inventory_v6_for_v7')
_compose_v6 = v6.compose
BOUND = []


def compose():
    """v6's composition, then record v7's check bound where v6 bound record v3 (v4, v3 and v5 read one object)."""
    v5, v5a, v4, views_class = _compose_v6()
    require(v4.history is v5.history and v4.v3.history is v5.history, 'Inventory v6 did not bind record v3')
    require(v5.history.RECORDS == record.RECORDS, 'Record v7 reads other record files')
    history = History(v5.history)
    v4.history = history
    v4.v3.history = history
    v5.history = history
    v4.PINNED = (*v4.PINNED, SELF, V6, *record.TOOLS)
    v5.PINNED = v4.PINNED
    BOUND.append(history)
    return v5, v5a, v4, views_class


v6.compose = compose  # v6's run() composes through this binding; v6's code is otherwise unchanged


def run(output, raw_ledger=False):
    report, absorption = v6.run(output, raw_ledger)
    require(len(BOUND) == 1, 'The inventory composed twice')
    summary = json.loads((output / 'summary.json').read_bytes())
    files = (SELF, V6, *record.TOOLS)
    for path in files:
        require(path in summary['input_sha256'], 'Unpinned inventory v7 input ' + path)
    require(summary['input_sha256'][V6] == V6_SHA256
            and summary['input_sha256'][record.TOOLS[1]] == record.V6_SHA256, 'The inventory ran other wrappers')
    extra = dict(schema=1, inventory_v6=V6, record_tool=record.TOOLS[0],
                 input_sha256={p: summary['input_sha256'][p] for p in files},
                 recorded_revisions=report['record_check']['revisions'], primary_metric=report['primary_metric'])
    (output / REPORT_V7).write_text(json.dumps(extra, indent=1) + '\n', encoding='utf-8', newline='\n')
    return report, absorption


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--output', type=Path, default=ROOT / '.local/source-inventory-v7/physical')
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
                          current_view_adapters=len(report['current_view_adapters']))), flush=True)


if __name__ == '__main__':
    main()
