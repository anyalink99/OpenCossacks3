import hashlib
from pathlib import Path
import os
import sys
import tempfile
import unittest

import compiler_inventory

sys.path.insert(0, str(Path(__file__).resolve().parents[2]/'toolchain/c3'))
from fixed_image_cached import backend


class InventoryTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        for name, raw in {'src/app.dpr': b'library app; {$I refs.inc} begin end.',
                          'src/refs.inc': b'{$C+}', 'bin/dcc.exe': b'dcc',
                          'bin/lib/unit.dcu': b'unit', 'aux.dat': b'aux'}.items():
            path = self.root/name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(raw)
        self.pin = lambda name: dict(path=name, sha256=hashlib.sha256((self.root/name).read_bytes()).hexdigest())
        self.settings = dict(compiler='bin/dcc.exe', compiler_sha256=self.pin('bin/dcc.exe')['sha256'],
                             library_directory='bin/lib', source_directory='src', entry_point='app.dpr',
                             sources=[self.pin('src/app.dpr')], libraries=[self.pin('bin/lib/unit.dcu')],
                             compiler_support=[self.pin('aux.dat')])

    def compare(self, scans=None):
        old, new = scans if scans is not None else ({}, {})
        def capture(fn):
            try:
                return fn()
            except ValueError as error:
                return type(error), str(error)
        result = capture(lambda: backend.inputs.compiler(self.root,self.settings,old))
        self.assertEqual(result,capture(lambda: compiler_inventory.compiler(
            backend.inputs,self.root,self.settings,new)))
        return result

    def overwrite(self, name, data):
        path = self.root/name
        stat = path.stat()
        path.write_bytes(data)
        os.utime(path, ns=(stat.st_atime_ns,stat.st_mtime_ns))

    def test_repeated_scope(self):
        scans = {}, {}
        self.settings['libraries'].append(self.pin('bin/lib/../lib/unit.dcu'))
        original = self.compare(scans)
        self.assertIsInstance(original,dict)
        self.assertEqual(original,self.compare(scans))
        self.overwrite('src/refs.inc',b'{$C-}')
        self.assertNotEqual(original['sources'],self.compare(scans)['sources'])
        self.overwrite('aux.dat',b'AUX')
        self.assertEqual(self.compare(scans)[1],'Pinned compiler input changed')
        self.settings['compiler_support'] = [self.pin('aux.dat')]
        self.assertIsInstance(self.compare(scans),dict)
        self.settings['libraries'][1]['sha256'] = '0'*64
        self.assertEqual(self.compare(scans)[1],'Pinned compiler input changed')
        self.settings['libraries'].pop()
        (self.root/'src/app.cfg').write_bytes(b'@options')
        self.assertIn('Unmodelled compiler configuration',self.compare(scans)[1])

    def test_fresh_tree_and_generated_overlap(self):
        initial = self.compare()
        orig = self.root/'bin/lib/unit.dcu'
        self.overwrite('bin/lib/unit.dcu', b'UNIT')
        self.assertEqual(self.compare()[1],'Pinned compiler input changed')
        orig.write_bytes(b'unit')
        extra = self.root/'bin/lib/extra.dcu'
        extra.write_bytes(b'extra')
        self.assertNotEqual(initial['tools'],self.compare()['tools'])
        extra.unlink()
        self.assertEqual(self.compare(),initial)
        (self.root/'src/app.drc').write_bytes(b'drc')
        self.settings['compiler_support'].append(self.pin('src/app.drc'))
        self.assertIn('overlaps a compiler output',self.compare()[1])
        self.settings['compiler_support'].pop()
        self.overwrite('bin/dcc.exe',b'DCC')
        self.assertEqual(self.compare()[1],'Pinned compiler changed')
        orig.unlink()
        with self.assertRaises(FileNotFoundError):
            backend.inputs.compiler(self.root,self.settings,{})
        with self.assertRaises(FileNotFoundError):
            compiler_inventory.compiler(backend.inputs,self.root,self.settings,{})

    def test_switch_library_in_live_scan(self):
        other = self.root/'other'
        other.mkdir()
        (other/'unit.dcu').write_bytes(b'other')
        scans = {}, {}
        first = self.compare(scans)
        self.settings['library_directory'] = 'other'
        self.settings['libraries'] = [self.pin('other/unit.dcu')]
        changed = self.compare(scans)
        self.assertNotEqual(first['tools']['library_directory'],changed['tools']['library_directory'])


if __name__ == '__main__':
    unittest.main()
