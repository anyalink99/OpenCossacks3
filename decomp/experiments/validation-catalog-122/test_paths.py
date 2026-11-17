"""Search transport preserves every compiler option and resolved directory."""
import tempfile
import unittest
from pathlib import Path
from compiler_paths import shorten, aliases, transport_inventory, TRANSPORT


class Paths(unittest.TestCase):
    def test_only_search_paths_change(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            cwd = root / 'source'
            cwd.mkdir()
            lib = root / 'lib'
            lib.mkdir()
            args = ['DCC32.EXE', '-B', '-U' + str(lib), '-I' + str(lib),
                    '-R' + str(lib), '-$R-', '-$C-', 'Fixture.dpr']
            changed = shorten(args, cwd)
            self.assertEqual(changed[:2], args[:2])
            self.assertEqual(changed[5:], args[5:])
            for argument in changed[2:5]:
                self.assertEqual((cwd / argument[2:]).resolve(), lib.resolve())

    def test_directory_order_and_duplicates_preserved(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            args = ['DCC32.EXE', '-U' + ';'.join(str(root / p) for p in ['a', 'b', 'a'])]
            changed = shorten(args, root)
            self.assertEqual(changed[1], '-Ua;b;a')

    def test_empty_directory_refused(self):
        with self.assertRaisesRegex(ValueError, 'Empty'):
            shorten(['DCC32.EXE', '-Ua;;b'], Path.cwd())

    def test_owned_junctions_preserve_targets_order_and_cleanup(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp).resolve()
            source, library = root / 'source', root / 'library'
            source.mkdir()
            library.mkdir()
            (source / 'input.pas').write_bytes(b'immutable')
            args = ['DCC32.EXE', '-B', '-U' + str(library) + ';' + str(library), '-$C-']
            with aliases(args, source, root) as (changed, cwd):
                self.assertEqual(Path(cwd).resolve(), source)
                dirs = changed[2][2:].split(';')
                self.assertEqual(dirs[0], dirs[1])
                self.assertEqual(Path(dirs[0]).resolve(), library)
                self.assertEqual(changed[:2], args[:2])
                self.assertEqual(changed[3:], args[3:])
                home = Path(cwd).parent
            self.assertFalse(home.exists())
            self.assertEqual((source / 'input.pas').read_bytes(), b'immutable')
            self.assertTrue(library.is_dir())

    def test_nested_worker_uses_short_shared_owned_home(self):
        with tempfile.TemporaryDirectory() as temp:
            common = Path(temp).resolve()
            worker = common / 'deep' / 'worker'
            source = worker / 'source'
            source.mkdir(parents=True)
            with aliases(['DCC32.EXE'], source, worker, common) as (_, cwd):
                self.assertEqual(Path(cwd).resolve(), source)
                self.assertTrue(Path(cwd).is_relative_to(common / '.local'))

    def test_canonical_cache_sibling_in_same_workspace(self):
        with tempfile.TemporaryDirectory() as temp:
            common = Path(temp).resolve()
            worker, canonical = common / 'worker', common / 'canonical'
            worker.mkdir()
            canonical.mkdir()
            with aliases(['DCC32.EXE', '-U' + str(canonical)], canonical, worker, common) as (args, cwd):
                self.assertEqual(Path(cwd).resolve(), canonical)
                self.assertEqual(Path(args[1][2:]).resolve(), canonical)

    def test_directory_outside_owned_workspace_refused(self):
        with tempfile.TemporaryDirectory() as temp:
            common = Path(temp).resolve()
            with self.assertRaises(ValueError):
                with aliases(['DCC32.EXE'], common.parent, common):
                    self.fail('External directory admitted')

    def test_cache_context_adds_transport_without_replacing_old_inputs(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            source = root / TRANSPORT
            source.parent.mkdir(parents=True)
            source.write_bytes(b'version-one')
            before = {'old-checker.py': 'fixed'}
            first = transport_inventory(before, root)
            self.assertEqual(before, {'old-checker.py': 'fixed'})
            self.assertEqual(first['old-checker.py'], 'fixed')
            source.write_bytes(b'version-two')
            self.assertNotEqual(first[TRANSPORT], transport_inventory(before, root)[TRANSPORT])
            with self.assertRaisesRegex(ValueError, 'collision'):
                transport_inventory(first, root)

    def test_relative_uses_in_preserves_project_topology(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp).resolve()
            project = root / 'canonical'
            cwd = project / 'data' / 'variant'
            cwd.mkdir(parents=True)
            (project / 'project.json').write_bytes(b'{}')
            dependency = project / 'scene' / 'variant'
            dependency.mkdir(parents=True)
            unit = dependency / 'GLObjects.pas'
            unit.write_bytes(b'original-unit')
            with aliases(['DCC32.EXE', '-U' + str(dependency)], cwd, root) as (_, short_cwd):
                relative = Path(short_cwd) / '..' / '..' / 'scene' / 'variant' / 'GLObjects.pas'
                self.assertEqual(relative.resolve(), unit)
                self.assertEqual(relative.read_bytes(), b'original-unit')


if __name__ == '__main__':
    unittest.main()
