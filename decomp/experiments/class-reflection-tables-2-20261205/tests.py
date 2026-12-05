"""Tests of class-reflection-tables-2-20261205 (no compiler; verify.py runs the DCC32 oracle).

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

    def test_pointer_addresses_count_word(self):
        out = {o: d for o, _, r, d, _ in declare.fields(read, self.selection, self.delta)}
        counts = {o for o, v, r in self.selection if r == 'class-table-count'}
        for o, v, r in self.selection:
            if r == 'class-table-pointer':
                self.assertIn(int.from_bytes(out[o], 'little') - self.delta, counts)

    def test_moved_placement_refused(self):
        for row in self.selection[:2]:
            bad = [row[0] + 2] + row[1:]
            with self.assertRaises(ValueError):
                declare.fields(read, [bad], self.delta)

    def test_unknown_role_or_class_refused(self):
        row = self.selection[0]
        with self.assertRaises(ValueError):
            declare.fields(read, [[row[0], row[1], 'count']], self.delta)
        with self.assertRaises(ValueError):
            declare.fields(read, [[row[0], 1, row[2]]], self.delta)

    def test_incomplete_accepted_table_not_derivable(self):
        accepted = json.loads(read(declare.ACCEPTED + 'selection.json'))
        vmt = self.selection[0][1]
        drop = next(r for r in accepted if r[1] == vmt and r[2] == 'published-field' and r[4] == 'component-class-cell')
        def reader(path):
            if path == declare.ACCEPTED + 'selection.json':
                return json.dumps([r for r in accepted if r != drop]).encode()
            return read(path)
        self.assertNotIn(vmt, declare.tables(reader, self.delta))
        self.assertIn(vmt, declare.tables(read, self.delta))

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
