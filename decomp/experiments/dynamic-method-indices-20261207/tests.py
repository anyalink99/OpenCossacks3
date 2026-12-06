"""Tests of dynamic-method-indices-20261207 (no compiler; verify.py runs the DCC32 oracle).

python tests.py
"""
import json
from pathlib import Path
import sys
import unittest

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import physical  # noqa: E402

declare = physical.declare
read = physical.producer.read


class Batch(unittest.TestCase):
    def setUp(self):
        self.selection = json.loads(read(physical.EXP + 'selection.json'))
        self.delta = physical.code_delta(read)

    def test_values_equal_native(self):
        image = read('decomp/game/cossacks.exe')
        out = declare.fields(read, self.selection, self.delta)
        self.assertEqual(len(out), len(self.selection))
        for off, symbol, role, data, asm in out:
            self.assertEqual(image[off:off + len(data)], data, symbol)

    def test_moved_placement_refused(self):
        for row in self.selection[:2]:
            with self.assertRaises(ValueError):
                declare.fields(read, [[row[0] + 2] + row[1:]], self.delta)

    def test_other_slot_or_class_refused(self):
        row = self.selection[0]
        with self.assertRaises(ValueError):
            declare.fields(read, [[row[0], row[1], row[2] + 7]], self.delta)
        with self.assertRaises(ValueError):
            declare.fields(read, [[row[0], 1, row[2]]], self.delta)

    def test_unowned_count_not_derivable(self):
        accepted = json.loads(read(declare.REFLECTION))
        vmt, slot = self.selection[0][1], self.selection[0][2]
        def reader(path):
            if path == declare.REFLECTION:
                return json.dumps([r for r in accepted if not (r[1] == vmt and r[2] == 'dynamic' and r[4] == 'count')]).encode()
            return read(path)
        self.assertNotIn((vmt, slot), declare.entries(reader))
        self.assertIn((vmt, slot), declare.entries(read))

    def test_unowned_pointer_not_derivable(self):
        pointers = json.loads(read(declare.POINTERS))
        vmt, slot = self.selection[0][1], self.selection[0][2]
        def reader(path):
            if path == declare.POINTERS:
                return json.dumps(dict(entries=[e for e in pointers['entries'] if (e[0], e[2]) != (vmt, slot)])).encode()
            return read(path)
        self.assertNotIn((vmt, slot), declare.entries(reader))

    def test_other_stock_table_refused(self):
        old = declare.STOCK['TPersistent']
        try:
            declare.STOCK['TPersistent'] = [(-2, 'GetNamePath'), (-1, 'GetOwner')]
            with self.assertRaises(ValueError):
                declare.entries(read)
        finally:
            declare.STOCK['TPersistent'] = old

    def test_index_without_stock_introducer_not_derivable(self):
        old = declare.INTRODUCED
        try:
            declare.INTRODUCED = {'TPersistent': {-2}, 'TComponent': set(range(-16, -2))}
            got = declare.entries(read)
            self.assertFalse(any(e['index'] == -1 for e in got.values()))
        finally:
            declare.INTRODUCED = old

    def test_changed_pin_refused(self):
        def tampered(path):
            data = read(path)
            return data + b' ' if path.endswith('selection.json') else data
        with self.assertRaises(ValueError):
            physical.producer.pins(tampered)


if __name__ == '__main__':
    result = unittest.main(exit=False, verbosity=0).result
    print(json.dumps(dict(tests=result.testsRun, passed=result.testsRun - len(result.failures) - len(result.errors))))
    sys.exit(not result.wasSuccessful())
