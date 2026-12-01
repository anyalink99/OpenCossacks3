"""Guarded physical inventory v3: inventory v2 with the index-split-v1 ledger view.

    python decomp/experiments/index-split-views-20261201/inventory.py --output DIR [--raw-ledger]

Inventory v2 (source-revision-views-20261130/inventory.py, SHA-pinned here and executed from the verified bytes,
unchanged) runs the frozen native-index-audit-20261116/physical/inventory.py with the pre-revision manifest views of
views.json and feeds the frozen code, as recovery/accepted.json, the index-merge-v1 ledger view of index_merge.py.
That view stops on the index-split-v1 rows of RULES4 ('00405B18 overlaps index entries outside index-merge-v1:
00405B84'). v3 is v2 with one difference: the ledger view is index_split.py of this directory (index-merge-v1 exactly
as v1, plus index-split-v1). The storage adapter views (v2's Views, frozen_inventory), the served ledger, the frozen
inventory and every one of its checks are v2's own objects. Views also reads this file, index_split.py and the two
modules it executes (v1 index_merge.py and decomp/toolchain/c3/d7_index_split.py) through the inventory's reader, so
they are pinned in the report's input_sha256 next to v2's inputs. The facts of the view and both hashes are written
to DIR/index-split-views.json (v2's report name source-revision-views.json is not written). On a ledger without split
rows the view, and so the inventory, is exactly v2's.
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
V2 = 'decomp/experiments/source-revision-views-20261130/inventory.py'
V2_SHA256 = 'c334abed5a57759a089129e79aab9276c54b264dfd371db98e26935af4daf976'
SELF = Path(__file__).resolve().relative_to(ROOT).as_posix()
VIEW = HERE.relative_to(ROOT).as_posix() + '/index_split.py'
REPORT = 'index-split-views.json'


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


v2 = load_pinned(V2, V2_SHA256, '_inventory_v2_for_index_split')
history = v2.history
require = v2.require
served = v2.served
frozen_inventory = v2.frozen_inventory
LEDGER = v2.LEDGER


def view_module():
    spec = importlib.util.spec_from_file_location('_index_split_view', HERE / 'index_split.py')
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


split = view_module()
PINNED = (SELF, VIEW, split.MERGE_V1, split.RULE)


class Views(v2.Views):
    """v2's adapter views; the v3 inputs are read once through the inventory's reader (pinned in input_sha256)."""

    def load(self, reader, manifest):
        if self.record is None:
            for path in PINNED:
                reader(path)
        super().load(reader, manifest)


def ledger_view(raw):
    """(bytes the frozen code reads as the ledger, index-split-v1 view facts)."""
    ledger = (ROOT / LEDGER).read_bytes()
    if raw:
        return ledger, dict(applied=False)
    reads = {}

    def read(path):
        data = (ROOT / path).read_bytes()
        reads[path] = history.sha(data)
        return data

    view, facts = split.ledger_view(read, ledger)
    data = ledger if not facts['rows'] else json.dumps(view, indent=1).encode() + b'\n'
    reads[VIEW] = history.sha((HERE / 'index_split.py').read_bytes())
    return data, dict(applied=bool(facts['rows']), rules=['index-merge-v1', split.PROFILE],
                      ledger_sha256=history.sha(ledger), view_sha256=history.sha(data), rows=facts['rows'],
                      bytes=facts['bytes'], changed=facts['changed'], splits=facts['splits'], source=view['source'],
                      inputs=reads)


def run(output, raw_ledger=False):
    views = Views()
    inventory = frozen_inventory(views)
    ledger, facts = ledger_view(raw_ledger)
    previous = sys.argv
    try:
        sys.argv = [str(ROOT / v2.FROZEN), '--output', str(output)]
        with served(LEDGER, ledger):
            inventory.main()
    finally:
        sys.argv = previous
    require(views.record is not None, 'No storage adapter ran')
    missing = sorted(set(views.cut) - set(views.applied))
    require(not missing, 'Listed adapters absent from the inventory chain: ' + ', '.join(missing))
    summary = json.loads((output / 'summary.json').read_bytes())
    for path in (v2.VIEWS, v2.SELF, *v2.TOOLS, history.RECORD, *PINNED):
        require(path in summary['input_sha256'], 'Unpinned view input ' + path)
    require(summary['input_sha256'][V2] == V2_SHA256, 'The inventory ran another inventory v2')
    require(summary['input_sha256'][LEDGER] == history.sha(ledger), 'The inventory read another ledger')
    report = dict(schema=1, inventory_v2=V2, frozen_inventory=v2.FROZEN, record=history.RECORD,
                  index_split_ledger_view=facts, record_sha256=summary['input_sha256'][history.RECORD],
                  record_check=views.summary,
                  pre_revision_adapters=sorted(n for n, k in views.applied.items() if k),
                  current_view_adapters=sorted(n for n, k in views.applied.items() if not k),
                  primary_metric=summary['primary_metric'], source_availability=summary['source_availability'])
    (output / REPORT).write_text(json.dumps(report, indent=1) + '\n', encoding='utf-8', newline='\n')
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--output', type=Path, default=ROOT / '.local/index-split-views/physical')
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
