"""Tests of inventory v5-absorption's absorption views (synthetic manifest bundles; no inventory run).

    python decomp/experiments/source-absorption-views-20261204/test_inventory.py
"""
import copy
import importlib.util
import json
from pathlib import Path
import sys
import tempfile
import types
import unittest

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / 'tools'))
import project_manifest as storage  # noqa: E402

spec = importlib.util.spec_from_file_location('_absorption_views_inventory', HERE / 'inventory.py')
inventory = importlib.util.module_from_spec(spec)
spec.loader.exec_module(inventory)
FIELD = inventory.FIELD
PREFIX = inventory.PREFIX


def row(va, size, tag='x'):
    return dict(va=va, size=size, name='sub_%08X' % va, baseline_sha256=tag * 64,
                link_proof=dict(native_va=va, size=size, native_sha256=tag * 64))


def layer(module, functions, **extra):
    return dict(module=module, origin='recovered_pascal', source_directory='pascal-' + str(module), functions=functions,
                **extra)


def base_value():
    """Before the absorption: m-a holds the fragment row 0x200 at position 1."""
    return dict(pascal=dict(module='base', functions=[]), chunks=[dict(source='c', va=1, size=1)],
                pascal_layers=[layer('m-a', [row(0x100, 0x10), row(0x200, 6, 'f'), row(0x300, 0x10)]),
                               layer('m-b', [row(0x400, 0x10)])])


def absorbed_value(position=1, absorbed=None):
    """After the absorption: m-new's row 0x1F0..0x210 absorbs m-a's 0x200 (declared at `position`)."""
    value = base_value()
    old = value['pascal_layers'][0]['functions'][1]
    value['pascal_layers'][0]['functions'].pop(1)
    declared = dict(module='m-a', va=0x200, position=position, row=absorbed if absorbed is not None else old)
    value['pascal_layers'].append(layer('m-new', [row(0x1F0, 0x20, 'n')],
                                        **{FIELD: dict(schema=1, absorbs=[declared])}))
    return value


def bundle(value):
    """{repository path: bytes} of a packed project (tools/project_manifest.py's own pack)."""
    with tempfile.TemporaryDirectory() as tmp:
        project = Path(tmp)
        (project / storage.LEGACY).write_bytes(storage.encode(value))
        storage.pack(project)
        return {PREFIX + p.relative_to(project).as_posix(): p.read_bytes()
                for p in project.rglob('*') if p.is_file() and '.local' not in p.parts}


def reader(files, extra=None):
    def read(path):
        if extra and path in extra:
            return extra[path]
        if path in files:
            return files[path]
        return (ROOT / path).read_bytes()
    return read


def served(files):
    return {path: (value() if callable(value) else value) for path, value in files.items()}


def layer_path(files, index):
    index_file = storage.parse(files[PREFIX + storage.INDEX])
    return PREFIX + index_file['pascal_layers'][index]['path']


class FakeBase:
    """Stand-in for inventory v4: a Views whose view() is the identity (v4's revision view with nothing recorded)."""

    class Views:
        def __init__(self, views=None):
            self.loaded = 0

        def load(self, reader, manifest):
            self.loaded += 1

        def view(self, name, reader, manifest):
            self.load(reader, manifest)
            return manifest, reader


def views_file(groups, count):
    return dict(schema=1, meaning='test', absorbing_layers=count, groups=groups)


class PreAbsorptionFiles(unittest.TestCase):
    def test_view_reproduces_the_frozen_files(self):
        before, after = bundle(base_value()), bundle(absorbed_value())
        manifest = absorbed_value()
        layers, files = inventory.pre_absorption_files(reader(after), manifest, 0)
        files = served(files)
        old = layer_path(before, 0)
        self.assertNotEqual(after[old], before[old])            # the absorption changed m-a's file
        self.assertEqual(files[old], before[old])               # the view gives the frozen bytes back
        self.assertEqual(files[PREFIX + storage.INDEX], before[PREFIX + storage.INDEX])
        self.assertEqual(files[PREFIX + storage.LEGACY], storage.encode(base_value()))
        self.assertEqual([q['module'] for q in layers], ['m-a', 'm-b'])
        self.assertIs(layers[1], manifest['pascal_layers'][1])  # untouched layers are the manifest's own

    def test_wrong_position_does_not_reproduce_the_pin(self):
        before = bundle(base_value())
        manifest = absorbed_value(position=0)
        _, files = inventory.pre_absorption_files(reader(bundle(manifest)), manifest, 0)
        self.assertNotEqual(storage.sha(served(files)[layer_path(before, 0)]),
                            storage.sha(before[layer_path(before, 0)]))

    def test_position_out_of_range_is_refused(self):
        manifest = absorbed_value(position=7)
        with self.assertRaises(ValueError):
            inventory.pre_absorption_files(reader(bundle(manifest)), manifest, 0)

    def test_altered_absorbed_row_does_not_reproduce_the_pin(self):
        before = bundle(base_value())
        changed = dict(row(0x200, 6, 'f'), baseline_sha256='0' * 64)
        manifest = absorbed_value(absorbed=changed)
        _, files = inventory.pre_absorption_files(reader(bundle(manifest)), manifest, 0)
        self.assertNotEqual(served(files)[layer_path(before, 0)], before[layer_path(before, 0)])

    def test_bundle_not_matching_the_manifest_is_refused(self):
        manifest = absorbed_value()
        files = bundle(manifest)
        files[layer_path(files, 0)] = files[layer_path(files, 0)].replace(b'"pascal-m-a"', b'"pascal-m-z"')
        with self.assertRaises(ValueError):
            inventory.pre_absorption_files(reader(files), manifest, 0)

    def test_start_undoes_only_later_absorbing_layers(self):
        manifest = absorbed_value()
        second = dict(module='m-b', va=0x400, position=0, row=manifest['pascal_layers'][1]['functions'][0])
        manifest['pascal_layers'][1]['functions'] = []
        manifest['pascal_layers'].append(layer('m-new2', [row(0x3F0, 0x40, 'm')],
                                               **{FIELD: dict(schema=1, absorbs=[second])}))
        layers, origins = inventory.undo(manifest, 1)
        self.assertEqual(origins, [0, 1, 2])
        self.assertIs(layers[0], manifest['pascal_layers'][0])        # m-a keeps the first absorption
        self.assertIs(layers[2], manifest['pascal_layers'][2])        # the first absorbing layer keeps its declaration
        self.assertEqual([q['va'] for q in layers[1]['functions']], [0x400])
        layers, origins = inventory.undo(manifest, 0)
        self.assertEqual(origins, [0, 1])
        self.assertEqual([q['va'] for q in layers[0]['functions']], [0x100, 0x200, 0x300])

    def test_unrelated_duplicate_modules_are_tolerated(self):
        manifest = absorbed_value()
        manifest['pascal_layers'][1:1] = [layer(None, [row(0x500, 4)]), layer(None, [row(0x600, 4)])]
        layers, origins = inventory.undo(manifest, 0)
        self.assertEqual(origins, [0, 1, 2, 3])
        self.assertEqual([q['va'] for q in layers[0]['functions']], [0x100, 0x200, 0x300])

    def test_ambiguous_absorbed_module_is_refused(self):
        manifest = absorbed_value()
        manifest['pascal_layers'].insert(1, layer('m-a', [row(0x700, 4)]))
        with self.assertRaises(ValueError):
            inventory.undo(manifest, 0)

    def test_no_absorption_is_the_identity(self):
        manifest = base_value()
        layers, origins = inventory.undo(manifest, 0)
        self.assertEqual(origins, [0, 1])
        self.assertTrue(all(a is b for a, b in zip(layers, manifest['pascal_layers'])))


class Views(unittest.TestCase):
    def setUp(self):
        self.cls = inventory.install(FakeBase)
        self.cls.instances = []
        self.before, self.after = bundle(base_value()), bundle(absorbed_value())
        self.manifest = absorbed_value()

    def make(self, groups, count):
        views = views_file(groups, count)
        read = reader(self.after, {inventory.ABSORPTION_VIEWS: json.dumps(views).encode()})
        return self.cls(absorption_views=views), read

    def test_listed_adapter_sees_the_pre_absorption_manifest_and_files(self):
        views, read = self.make([dict(first_layer='m-new', basis='t', adapters=['frozen'])], 1)
        manifest, view_read = views.view('frozen', read, self.manifest)
        self.assertEqual(manifest['chunks'], self.manifest['chunks'])
        self.assertEqual([q['module'] for q in manifest['pascal_layers']], ['m-a', 'm-b'])
        path = layer_path(self.before, 0)
        self.assertEqual(view_read(path), self.before[path])
        self.assertEqual(views.absorption_applied, {'frozen': 1})

    def test_unlisted_adapter_sees_the_current_manifest(self):
        views, read = self.make([dict(first_layer='m-new', basis='t', adapters=['frozen'])], 1)
        manifest, view_read = views.view('later', read, self.manifest)
        self.assertIs(manifest, self.manifest)
        self.assertIs(view_read, read)
        self.assertEqual(views.absorption_applied, {'later': 0})

    def test_unlisted_adapter_after_a_new_absorption_is_refused(self):
        views, read = self.make([], 0)
        with self.assertRaises(ValueError) as error:
            views.view('frozen', read, self.manifest)
        self.assertIn('version the absorption views', str(error.exception))

    def test_group_not_at_an_absorbing_layer_is_refused(self):
        views, read = self.make([dict(first_layer='m-b', basis='t', adapters=['frozen'])], 1)
        with self.assertRaises(ValueError):
            views.view('frozen', read, self.manifest)

    def test_adapter_listed_twice_is_refused(self):
        with self.assertRaises(ValueError):
            inventory.check_views(views_file([dict(first_layer='m-new', basis='t', adapters=['a']),
                                              dict(first_layer='m-new', basis='t', adapters=['a'])], 1))

    def test_changed_views_file_is_refused(self):
        views = views_file([dict(first_layer='m-new', basis='t', adapters=['frozen'])], 1)
        changed = copy.deepcopy(views)
        changed['groups'][0]['adapters'] = ['other']
        read = reader(self.after, {inventory.ABSORPTION_VIEWS: json.dumps(changed).encode()})
        with self.assertRaises(ValueError):
            self.cls(absorption_views=views).view('frozen', read, self.manifest)

    def test_frozen_adapter_pin_check_passes_only_with_the_view(self):
        path = layer_path(self.before, 0)
        pinned = storage.sha(self.before[path])

        def owners(read):
            if storage.sha(read(path)) != pinned:
                raise ValueError('Changed input ' + path)
            return True

        views, read = self.make([dict(first_layer='m-new', basis='t', adapters=['frozen'])], 1)
        with self.assertRaises(ValueError):
            owners(read)                                       # inventory v4: the frozen adapter stops
        _, view_read = views.view('frozen', read, self.manifest)
        self.assertTrue(owners(view_read))

    def test_pins(self):
        self.assertEqual(inventory.PINNED, (inventory.SELF, inventory.ABSORPTION_VIEWS, inventory.TOOL))
        self.assertEqual(storage.sha((ROOT / inventory.V4).read_bytes()), inventory.V4_SHA256)


if __name__ == '__main__':
    result = unittest.main(exit=False, verbosity=1).result
    print(json.dumps(dict(tests=result.testsRun, failures=len(result.failures), errors=len(result.errors),
                          passed=result.wasSuccessful())))
    sys.exit(0 if result.wasSuccessful() else 1)
