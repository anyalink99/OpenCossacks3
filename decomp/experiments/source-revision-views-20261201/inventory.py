"""Guarded physical inventory v4: inventory v3 with the source revision record and views continued in second files.

    python decomp/experiments/source-revision-views-20261201/inventory.py --output DIR [--raw-ledger]

Publication route 13 pinned the source revision record v1 (decomp/recovered/source-revisions.json, 7 revisions) and
views v1 (source-revision-views-20261130/views.json, 3 groups), so later revisions are recorded in
decomp/recovered/source-revisions-2.json and their adapter group in views.json of this directory; both v1 files stay
as route 13 pinned them. Inventory v3 (index-split-views-20261201/inventory.py, SHA-pinned here and executed from the
verified bytes, unchanged; it executes inventory v2 the same way) reads one record and one views file, so v4 changes
exactly two of its objects:
- the record is tools/recovery_source_revision_history_v2.py (record v1, checked against its pinned SHA-256, joined
  with record v2; every view function is v1's code), bound as v3's `history`;
- Views is v3's Views whose views are the join of views v1 (checked against the SHA-256 pinned in views v2) and views
  v2: v1's groups followed by v2's, `recorded_revisions` of v2 counting the joined record. Its load() is v2's load()
  with both views files and both records read through the inventory's reader (so all four are pinned in the report's
  input_sha256, next to v3's and v2's inputs); first(), view(), the adapters, frozen_inventory, the ledger view, the
  served ledger, the frozen inventory and every one of its checks are v2's and v3's own code.
On a tree whose joined record and views equal a single record and views file, the inventory is exactly v3's. The
report of v3 (DIR/index-split-views.json) names record v2; DIR/source-revision-views-2.json adds both records and
both views files with their hashes.
"""
import argparse
import hashlib
import json
from pathlib import Path
import sys
import types

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
V3 = 'decomp/experiments/index-split-views-20261201/inventory.py'
V3_SHA256 = '9c02c57123e1c6d0471caeee110eb5be3f281f9259572e50ab85a6cbe3a057ea'
SELF = Path(__file__).resolve().relative_to(ROOT).as_posix()
VIEWS = HERE.relative_to(ROOT).as_posix() + '/views.json'
TOOL = 'tools/recovery_source_revision_history_v2.py'
V1_VIEWS_SHA256 = 'c545dcf1671765cd31f75f1908d7382617316c31e45c312c94c2c2137de6b674'  # route 13 inputs-sha256.json
REPORT_V4 = 'source-revision-views-2.json'
if str(ROOT / 'tools') not in sys.path:
    sys.path.insert(0, str(ROOT / 'tools'))
import recovery_source_revision_history_v2 as history  # noqa: E402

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


v3 = load_pinned(V3, V3_SHA256, '_inventory_v3_for_revision_views_2')
v2 = v3.v2
REPORT = v3.REPORT
LEDGER = v3.LEDGER
ledger_view = v3.ledger_view
served = v3.served
frozen_inventory = v3.frozen_inventory
PINNED = (SELF, VIEWS, TOOL, v2.VIEWS, v2.SELF, *v2.TOOLS, *v3.PINNED)


def join(read):
    """(joined views, views v1, views v2) from the two files, views v1 checked against the pin in views v2."""
    data = read(v2.VIEWS)
    second = json.loads(read(VIEWS))
    require(isinstance(second, dict) and set(second) == {'schema', 'meaning', 'continues', 'recorded_revisions', 'groups'}
            and second['schema'] == 1 and isinstance(second['recorded_revisions'], int)
            and isinstance(second['groups'], list) and second['groups'], 'Invalid views v2')
    continues = second['continues']
    require(history.sha(data) == V1_VIEWS_SHA256, 'Frozen views v1 changed: ' + v2.VIEWS)
    require(continues == dict(views=v2.VIEWS, sha256=V1_VIEWS_SHA256, recorded_revisions=history.V1_REVISIONS),
            'Views v2 does not continue the pinned views v1')
    first = json.loads(data)
    require(first.get('recorded_revisions') == continues['recorded_revisions'], 'Views v1 counts other revisions')
    require(all(group['first_revision'] >= continues['recorded_revisions'] for group in second['groups']),
            'A views v2 group starts inside record v1')
    joined = dict(schema=1, meaning=second['meaning'], recorded_revisions=second['recorded_revisions'],
                  groups=first['groups'] + second['groups'])
    return joined, first, second


class Views(v3.Views):
    """v2's adapter views on the joined views and the joined record."""

    def __init__(self, views=None):
        super().__init__(views if views is not None else join(lambda path: (ROOT / path).read_bytes())[0])

    def load(self, reader, manifest):
        """v2's load(): inputs pinned through the reader, views unchanged, record loaded and tied, groups at their
        recorded revisions; here with both views files and both records."""
        if self.record is not None:
            return
        for path in PINNED:
            reader(path)  # pinned in the inventory report's input_sha256
        require(join(reader)[0] == self.views, 'Views changed during the inventory')
        self.record = history.load_record(reader)
        revisions = self.record['revisions']
        require(len(revisions) >= self.views['recorded_revisions'], 'Record lost revisions')
        for group in self.views['groups']:
            require(0 <= group['first_revision'] < len(revisions)
                    and revisions[group['first_revision']]['layer'] == group['first_layer'],
                    'View group does not start at its recorded revision')
        self.summary = history.check_record(reader, manifest, self.record)


v3.Views = Views
v3.history = history


def run(output, raw_ledger=False):
    report = v3.run(output, raw_ledger)
    summary = json.loads((output / 'summary.json').read_bytes())
    files = (*history.RECORDS, v2.VIEWS, VIEWS, SELF, TOOL)
    for path in files:
        require(path in summary['input_sha256'], 'Unpinned view input ' + path)
    require(summary['input_sha256'][V3] == V3_SHA256, 'The inventory ran another inventory v3')
    extra = dict(schema=1, inventory_v3=V3, records=list(history.RECORDS), views=[v2.VIEWS, VIEWS],
                 input_sha256={path: summary['input_sha256'][path] for path in files},
                 recorded_revisions=report['record_check']['revisions'],
                 primary_metric=report['primary_metric'])
    (output / REPORT_V4).write_text(json.dumps(extra, indent=1) + '\n', encoding='utf-8', newline='\n')
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--output', type=Path, default=ROOT / '.local/source-revision-views-2/physical')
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
