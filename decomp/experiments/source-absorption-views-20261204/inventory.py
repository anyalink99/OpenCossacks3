"""Guarded physical inventory v5-absorption: inventory v4 with absorption views for frozen storage adapters.

    python decomp/experiments/source-absorption-views-20261204/inventory.py --output DIR [--raw-ledger]

Source absorption v1 (tools/recovery_source_absorption.py, owner decision Q-EXECC-1 of 2026-12-04) drops absorbed rows
from earlier template-round layers. A storage adapter frozen before the absorption may pin such a layer file
(initialized-globals-2-20261130 pins round 151's), so inventory v4 stops with its 'Changed input'. This is the
absorption counterpart of the source revision views (owner decision Q-XGLENUM-3 = A, 2026-12-04):

Inventory v4 (source-revision-views-20261201/inventory.py, SHA-pinned here and executed from its verified bytes,
unchanged; it executes v3 and v2 the same way) is run with one object replaced: the Views class v3's run() instantiates
is v4's Views with view() extended. An adapter listed in absorption-views.json (groups like views.json's: the adapters
registered before the absorbing layer `first_layer`) receives the manifest with every absorption from that absorbing
layer onwards undone - exactly tools/recovery_source_absorption.py's pre_absorption_manifest restricted to those
layers - both as its manifest argument and, through its reader, as the stored manifest (project.json, the sharded index
and the changed layer files rebuilt with tools/project_manifest.py's own encoding, as the revision views do). The
absorption view is applied first (absorptions are newer than the recorded revisions) and v4's revision view then works
on it unchanged. The adapters' own checks are unchanged: a pinned layer file is accepted only if the rebuilt view
reproduces its frozen SHA-256. An adapter outside every group sees the current manifest, and only while the manifest
holds exactly `absorbing_layers` absorbing layers (as views.json's `recorded_revisions`). Every listed adapter must run.

Not changed: views/record files and their checks, the frozen inventory and every one of its checks (whole-image
accounting, installed rows, extents, ledger, overlaps), v2/v3/v4 and their reports. This file, absorption-views.json and
tools/recovery_source_absorption.py are read through the inventory's reader, so they are pinned in its input_sha256;
DIR/source-absorption-views.json names them with their hashes. On a tree without absorbing layers (and an empty group
list with absorbing_layers 0) the inventory is exactly v4's.

Version name: "v5-absorption". ANONG's inventory v5 (source-revision-record-v3-20261204, record v3) is a sibling on the
same pinned v4; a tree that needs both needs a later version that applies these views on top of that v5 (install()
takes the module whose Views to extend).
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
ABSORPTION_VIEWS = HERE.relative_to(ROOT).as_posix() + '/absorption-views.json'
TOOL = 'tools/recovery_source_absorption.py'
REPORT = 'source-absorption-views.json'
PREFIX = 'decomp/recovered/'
if str(ROOT / 'tools') not in sys.path:
    sys.path.insert(0, str(ROOT / 'tools'))
import recovery_source_absorption as absorption  # noqa: E402
import project_manifest as storage  # noqa: E402

FIELD = absorption.FIELD
PINNED = (SELF, ABSORPTION_VIEWS, TOOL)


def require(condition, message):
    if not condition:
        raise ValueError(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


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


def check_views(views):
    """The absorption views file: schema 1, a count, groups with a first absorbing layer, each adapter listed once."""
    require(isinstance(views, dict) and set(views) == {'schema', 'meaning', 'absorbing_layers', 'groups'}
            and views['schema'] == 1 and isinstance(views['absorbing_layers'], int) and views['absorbing_layers'] >= 0
            and isinstance(views['groups'], list), 'Invalid absorption views')
    cut = {}
    for group in views['groups']:
        require(isinstance(group, dict) and set(group) == {'first_layer', 'basis', 'adapters'}
                and isinstance(group['first_layer'], str) and isinstance(group['adapters'], list) and group['adapters'],
                'Invalid absorption view group')
        for name in group['adapters']:
            require(isinstance(name, str) and name not in cut, 'Adapter listed twice: ' + str(name))
            cut[name] = group['first_layer']
    return cut


def absorbing_layers(manifest):
    """Modules of the absorbing layers in manifest order."""
    return [q.get('module') for q in manifest['pascal_layers'] if FIELD in q]


def undo(manifest, start):
    """(layers, origins): pre_absorption_manifest with only the absorbing layers from the start-th onwards undone.

    The earlier absorbing layers are shown to the tool without their declaration and get it back afterwards (a row
    returned into such a layer keeps the declaration on the rebuilt layer); origins[i] is the index in
    manifest['pascal_layers'] of the view's layer i."""
    layers = manifest['pascal_layers']
    positions = [i for i, q in enumerate(layers) if FIELD in q]
    require(0 <= start <= len(positions), 'Absorption view start out of range')
    targets = set(positions[start:])
    modules = [q.get('module') for q in layers]
    named = {q.get('module') for i in targets for q in [layers[i]]} | \
        {item['module'] for i in targets for item in layers[i][FIELD]['absorbs']}
    require(all(modules.count(m) == 1 for m in named), 'An absorbing or absorbed layer module is not unique')
    kept = set(positions[:start])
    shown = [dict((k, v) for k, v in q.items() if k != FIELD) if i in kept else q for i, q in enumerate(layers)]
    view = absorption.pre_absorption_manifest(dict(manifest, pascal_layers=shown))['pascal_layers']
    plain = lambda layer: {k: v for k, v in layer.items() if k not in ('functions', FIELD)}
    originals = {id(s) for s in shown}
    result, origins, j = [], [], 0
    for i, q in enumerate(shown):
        # the tool rebuilds layers in place (new dicts with other functions) and removes emptied absorbing layers only
        if j < len(view) and (view[j] is q or (id(view[j]) not in originals and plain(view[j]) == plain(q))):
            v = view[j]
            if v is q:
                v = layers[i]
            elif i in kept:
                v = dict(v, **{FIELD: layers[i][FIELD]})
            result.append(v)
            origins.append(i)
            j += 1
        else:
            require(i in targets, 'Absorption view lost a layer that absorbs nothing')
    require(j == len(view), 'Absorption view does not follow the manifest layers')
    return result, origins


def pre_absorption_files(read, manifest, start):
    """The same view as stored files ({repository path: bytes or a zero-argument function}), built like
    tools/recovery_source_revision_history.py's pre_revision_files: the changed layer files and the sharded index with
    tools/project_manifest.py's encoding, project.json as the view's materialized manifest. The current bundle is first
    tied to `manifest` for every layer the view changes."""
    layers, origins = undo(manifest, start)
    index = storage.parse(read(PREFIX + storage.INDEX))
    require(len(index['pascal_layers']) == len(manifest['pascal_layers']), 'Manifest bundle and project.json differ')
    files, refs = {}, []
    for view, origin in zip(layers, origins):
        ref = index['pascal_layers'][origin]
        current = manifest['pascal_layers'][origin]
        if view is current:
            refs.append(ref)
            continue
        raw = read(PREFIX + ref['path'])
        require(sha(raw) == ref['sha256'], 'Manifest part hash mismatch: ' + ref['path'])
        stored = storage.parse(raw)
        plain = lambda layer: {k: v for k, v in layer.items() if k not in (*storage.SHARED, 'functions', FIELD)}
        require(plain(stored) == plain(current) == plain(view) and stored['functions'] == current['functions'],
                'Manifest bundle and project.json differ at ' + ref['path'])
        stored = {k: v for k, v in stored.items() if k != FIELD or k in view}
        data = storage.encode(dict(stored, functions=view['functions']))
        files[PREFIX + ref['path']] = data
        refs.append({'path': ref['path'], 'sha256': sha(data)})
    expanded = dict(manifest, pascal_layers=layers)
    cache = {}

    def materialized():
        if 'project' not in cache:
            cache['project'] = storage.encode(expanded)
        return cache['project']

    def bundle():
        if 'index' not in cache:
            cache['index'] = storage.encode(dict(index, pascal_layers=refs,
                                                 expanded_sha256=sha(storage.canonical(expanded))))
        return cache['index']

    files[PREFIX + storage.INDEX] = bundle
    files[PREFIX + storage.LEGACY] = materialized
    return layers, files


def overlay(read, files):
    """A reader that serves the view's files and every other path from `read`."""
    def reader(path):
        value = files.get(path)
        if value is None:
            return read(path)
        return value() if callable(value) else value
    return reader


def install(base):
    """Extend base.Views (inventory v4's) with the absorption views; returns the class."""

    class AbsorptionViews(base.Views):
        """v4's adapter views with the absorbing layers from a listed adapter's group onwards undone first."""

        instances = []

        def __init__(self, views=None, absorption_views=None):
            super().__init__(views)
            self.absorption_views = absorption_views if absorption_views is not None else \
                json.loads((ROOT / ABSORPTION_VIEWS).read_bytes())
            self.absorption_cut = check_views(self.absorption_views)
            self.absorbing = None
            self.absorption_cache = {}
            self.absorption_applied = {}
            AbsorptionViews.instances.append(self)

        def absorption_load(self, reader, manifest):
            if self.absorbing is not None:
                return
            for path in PINNED:
                reader(path)  # pinned in the inventory report's input_sha256
            require(json.loads(reader(ABSORPTION_VIEWS)) == self.absorption_views,
                    'Absorption views changed during the inventory')
            self.absorbing = absorbing_layers(manifest)
            require(len(self.absorbing) >= self.absorption_views['absorbing_layers'], 'Absorbing layers lost')
            for group in self.absorption_views['groups']:
                require(group['first_layer'] in self.absorbing[:self.absorption_views['absorbing_layers']],
                        'Absorption view group does not start at an absorbing layer: ' + group['first_layer'])

        def absorption_first(self, name):
            if name in self.absorption_cut:
                return self.absorbing.index(self.absorption_cut[name])
            require(len(self.absorbing) == self.absorption_views['absorbing_layers'],
                    f'{name} is not listed in absorption-views.json and layers were absorbed after it: version the '
                    'absorption views')
            return len(self.absorbing)

        def view(self, name, reader, manifest):
            self.load(reader, manifest)  # v4's record check on the current manifest, as without absorptions
            self.absorption_load(reader, manifest)
            start = self.absorption_first(name)
            self.absorption_applied[name] = len(self.absorbing) - start
            if start < len(self.absorbing):
                layers = manifest['pascal_layers']
                key = (id(layers), start)
                if key not in self.absorption_cache:
                    # keep `layers` referenced so its id cannot be reused by another list while cached
                    self.absorption_cache[key] = (layers, *pre_absorption_files(reader, manifest, start))
                _, view, files = self.absorption_cache[key]
                manifest, reader = dict(manifest, pascal_layers=view), overlay(reader, files)
            return super().view(name, reader, manifest)

    return AbsorptionViews


def run(output, raw_ledger=False):
    v4 = load_pinned(V4, V4_SHA256, '_inventory_v4_for_absorption_views')
    views_class = install(v4)
    v4.v3.Views = views_class
    report = v4.run(output, raw_ledger)
    require(len(views_class.instances) == 1, 'The inventory built other views')
    views = views_class.instances[0]
    require(views.absorbing is not None or not views.absorption_cut, 'No storage adapter ran')
    missing = sorted(set(views.absorption_cut) - set(views.absorption_applied))
    require(not missing, 'Listed adapters absent from the inventory chain: ' + ', '.join(missing))
    summary = json.loads((output / 'summary.json').read_bytes())
    files = (SELF, ABSORPTION_VIEWS, TOOL, V4)
    for path in files:
        require(path in summary['input_sha256'], 'Unpinned absorption view input ' + path)
    require(summary['input_sha256'][V4] == V4_SHA256, 'The inventory ran another inventory v4')
    extra = dict(schema=1, inventory_v4=V4, absorption_views=ABSORPTION_VIEWS,
                 input_sha256={path: summary['input_sha256'][path] for path in files},
                 absorbing_layers=views.absorbing or [],
                 pre_absorption_adapters=sorted(n for n, k in views.absorption_applied.items() if k),
                 current_absorption_view_adapters=sorted(n for n, k in views.absorption_applied.items() if not k),
                 primary_metric=report['primary_metric'])
    (output / REPORT).write_text(json.dumps(extra, indent=1) + '\n', encoding='utf-8', newline='\n')
    return report, extra


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--output', type=Path, default=ROOT / '.local/source-absorption-views/physical')
    parser.add_argument('--raw-ledger', action='store_true', help='feed the ledger file itself to the frozen code')
    args = parser.parse_args()
    output = args.output.resolve()
    require(output != (ROOT / 'decomp/experiments/native-index-audit-20261116/physical/report'),
            'Refusing to overwrite the frozen tracked report')
    report, extra = run(output, args.raw_ledger)
    print(json.dumps(dict(passed=True, primary_metric=report['primary_metric'], record_check=report['record_check'],
                          absorbing_layers=len(extra['absorbing_layers']),
                          pre_absorption_adapters=len(extra['pre_absorption_adapters']),
                          current_absorption_view_adapters=len(extra['current_absorption_view_adapters']),
                          pre_revision_adapters=len(report['pre_revision_adapters']),
                          current_view_adapters=len(report['current_view_adapters']))), flush=True)


if __name__ == '__main__':
    main()
