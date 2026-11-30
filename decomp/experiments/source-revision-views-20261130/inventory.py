"""Guarded physical inventory v2: the frozen inventory with source revision views for frozen storage adapters.

Runs decomp/experiments/native-index-audit-20261116/physical/inventory.py unchanged in this process: its whole-image
accounting, installed-row native hashes, installed/accepted extents, ledger source union, overlap checks and every
storage adapter keep the current manifest and the current ledger. The one difference is the manifest a storage adapter
listed in views.json receives: those adapters were frozen before the source revisions (owner decision 2026-11-30) and
pin the retired rows (map_symbol, compiled_sha256, layer membership), so they get the pre-revision view of
tools/recovery_source_revision_history.py, both as the manifest argument and, through their reader, as the stored
manifest (project.json, the sharded index and the changed layer files) for adapters that read it themselves. The view
is rebuilt from decomp/recovered/source-revisions.json only after
that record is tied to the frozen original proofs, to the installed revision rows (identical native identity) and to
the ledger. No adapter check is changed or skipped; an unlisted adapter sees the current manifest, and only while no
revision has been recorded after views.json was written.

Rounds 261 and 262 (index-merge-v1) need a second, independent view: the ledger generator counts only a row's own
index entry as indexed, the frozen prior classifier counts every proved byte inside the fixed index, so the classifier
stops with 'Indexed Pascal mismatch'. index_merge.py builds the ledger as index-merge-v1 accounts it, from the rounds'
selection.json `merges` and proof.json indexed_bytes, and the frozen code reads that view as recovery/accepted.json
(a no-op without merged entries; --raw-ledger reproduces the mismatch). The view's facts and both hashes are reported.

The record, views.json, this wrapper and the two revision modules are read through the inventory's own reader, so
they appear in the report's input_sha256. The report directory defaults to .local, never the tracked frozen report.
"""
import argparse
import contextlib
import importlib.util
import json
import os
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
FROZEN = 'decomp/experiments/native-index-audit-20261116/physical/inventory.py'
VIEWS = HERE.relative_to(ROOT).as_posix() + '/views.json'
SELF = Path(__file__).resolve().relative_to(ROOT).as_posix()
TOOLS = ('tools/recovery_source_revision.py', 'tools/recovery_source_revision_history.py')
if str(ROOT / 'tools') not in sys.path:
    sys.path.insert(0, str(ROOT / 'tools'))
import recovery_source_revision_history as history  # noqa: E402
LEDGER = 'recovery/accepted.json'

require = history.require


class Views:
    """Per-adapter manifest views; the record is loaded and checked once, through the inventory's reader."""

    def __init__(self, views=None):
        self.views = views if views is not None else json.loads((ROOT / VIEWS).read_bytes())
        require(self.views.get('schema') == 1 and isinstance(self.views.get('recorded_revisions'), int),
                'Invalid views.json')
        self.cut = {}
        for group in self.views['groups']:
            for name in group['adapters']:
                require(name not in self.cut, 'Adapter listed twice: ' + name)
                self.cut[name] = group['first_revision']
        self.record = self.summary = None
        self.cache = {}
        self.applied = {}

    def load(self, reader, manifest):
        if self.record is not None:
            return
        for path in (VIEWS, SELF, *TOOLS):
            reader(path)  # pinned in the inventory report's input_sha256
        require(json.loads(reader(VIEWS)) == self.views, 'views.json changed during the inventory')
        self.record = history.load_record(reader)
        revisions = self.record['revisions']
        require(len(revisions) >= self.views['recorded_revisions'], 'Record lost revisions')
        for group in self.views['groups']:
            require(0 <= group['first_revision'] < len(revisions)
                    and revisions[group['first_revision']]['layer'] == group['first_layer'],
                    'View group does not start at its recorded revision')
        self.summary = history.check_record(reader, manifest, self.record)

    def first(self, name):
        if name in self.cut:
            return self.cut[name]
        require(len(self.record['revisions']) == self.views['recorded_revisions'],
                f'{name} is not listed in views.json and revisions were recorded after it: version the views')
        return len(self.record['revisions'])

    def view(self, name, reader, manifest):
        """(manifest view, reader view) of one adapter call."""
        self.load(reader, manifest)
        first = self.first(name)
        self.applied[name] = len(self.record['revisions']) - first
        if first == len(self.record['revisions']):
            return manifest, reader
        layers = manifest['pascal_layers']
        key = (id(layers), first)
        if key not in self.cache:
            # keep `layers` referenced so its id cannot be reused by another list while cached
            self.cache[key] = (layers, history.pre_revision_manifest(manifest, self.record, first)['pascal_layers'],
                               history.pre_revision_files(reader, manifest, self.record, first))
        _, view, files = self.cache[key]
        return dict(manifest, pascal_layers=view), history.overlay(reader, files)


class Adapter:
    """The frozen adapter module with owners() fed its view; every other attribute is the module's own."""

    def __init__(self, name, module, views):
        self._name, self._module, self._views = name, module, views

    def __getattr__(self, attribute):
        return getattr(self._module, attribute)

    def owners(self, reader, manifest, blob):
        manifest, reader = self._views.view(self._name, reader, manifest)
        return self._module.owners(reader, manifest, blob)


def frozen_inventory(views):
    spec = importlib.util.spec_from_file_location('_physical_inventory_frozen', ROOT / FROZEN)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    load = module.load_storage_adapter

    def load_storage_adapter(experiment, read):
        return Adapter(experiment, load(experiment, read), views)

    module.load_storage_adapter = load_storage_adapter
    return module


@contextlib.contextmanager
def served(path, data):
    """Serve `data` as the content of one repository file to every Path.read_bytes in this process."""
    target = os.path.normcase(os.path.abspath(ROOT / path))
    original = Path.read_bytes

    def read_bytes(self):
        if os.path.normcase(os.path.abspath(self)) == target:
            return data
        return original(self)

    Path.read_bytes = read_bytes
    try:
        yield
    finally:
        Path.read_bytes = original


def ledger_view(raw):
    """(bytes the frozen code reads as the ledger, index-merge-v1 facts)."""
    ledger = (ROOT / LEDGER).read_bytes()
    if raw:
        return ledger, dict(applied=False)
    spec = importlib.util.spec_from_file_location('_index_merge_view', HERE / 'index_merge.py')
    merge = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(merge)
    reads = {}

    def read(path):
        data = (ROOT / path).read_bytes()
        reads[path] = history.sha(data)
        return data

    view, facts = merge.ledger_view(read, ledger)
    data = ledger if not facts['rows'] else json.dumps(view, indent=1).encode() + b'\n'
    reads[HERE.relative_to(ROOT).as_posix() + '/index_merge.py'] = history.sha((HERE / 'index_merge.py').read_bytes())
    return data, dict(applied=bool(facts['rows']), ledger_sha256=history.sha(ledger), view_sha256=history.sha(data),
                      rows=facts['rows'], bytes=facts['bytes'], changed=facts['changed'],
                      source=view['source'], inputs=reads)


def run(output, raw_ledger=False):
    views = Views()
    inventory = frozen_inventory(views)
    ledger, merge = ledger_view(raw_ledger)
    previous = sys.argv
    try:
        sys.argv = [str(ROOT / FROZEN), '--output', str(output)]
        with served(LEDGER, ledger):
            inventory.main()
    finally:
        sys.argv = previous
    require(views.record is not None, 'No storage adapter ran')
    missing = sorted(set(views.cut) - set(views.applied))
    require(not missing, 'Listed adapters absent from the inventory chain: ' + ', '.join(missing))
    summary = json.loads((output / 'summary.json').read_bytes())
    for path in (VIEWS, SELF, *TOOLS, history.RECORD):
        require(path in summary['input_sha256'], 'Unpinned view input ' + path)
    require(summary['input_sha256'][LEDGER] == history.sha(ledger), 'The inventory read another ledger')
    report = dict(schema=1, frozen_inventory=FROZEN, record=history.RECORD, index_merge_ledger_view=merge,
                  record_sha256=summary['input_sha256'][history.RECORD], record_check=views.summary,
                  pre_revision_adapters=sorted(n for n, k in views.applied.items() if k),
                  current_view_adapters=sorted(n for n, k in views.applied.items() if not k),
                  primary_metric=summary['primary_metric'], source_availability=summary['source_availability'])
    (output / 'source-revision-views.json').write_text(json.dumps(report, indent=1) + '\n', encoding='utf-8', newline='\n')
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--output', type=Path, default=ROOT / '.local/source-revision-views/physical')
    parser.add_argument('--raw-ledger', action='store_true', help='feed the ledger file itself to the frozen code')
    args = parser.parse_args()
    output = args.output.resolve()
    require(output != (ROOT / FROZEN).parent / 'report', 'Refusing to overwrite the frozen tracked report')
    report = run(output, args.raw_ledger)
    merge = report['index_merge_ledger_view']
    print(json.dumps(dict(passed=True, primary_metric=report['primary_metric'], record_check=report['record_check'],
                          index_merge_rows=merge.get('rows', 0), index_merge_bytes=merge.get('bytes', 0),
                          pre_revision_adapters=len(report['pre_revision_adapters']),
                          current_view_adapters=len(report['current_view_adapters']))), flush=True)


if __name__ == '__main__':
    main()
