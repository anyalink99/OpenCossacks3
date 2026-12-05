"""Tests of class-typeinfo-counts-4-20261205 (no compiler; verify.py runs the DCC32 oracle).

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


class NameIndex(unittest.TestCase):
    types = {'tkClass.A': dict(ancestor=None, name='A', unit='U', published=['X', 'Y']),
             'tkClass.B': dict(ancestor='tkClass.A', name='B', unit='U', published=['Z', 'X', 'W']),
             'tkClass.C': dict(ancestor='tkClass.B', name='C', unit='U', published=['W', 'Y', 'V'])}

    def numbers(self, key):
        return declare.name_indices(self.types, key, declare.chain(self.types, key))

    def test_oracle_shape(self):
        # the same chain as verify.PROBE: new names take the next distinct number, redeclarations keep theirs
        self.assertEqual(self.numbers('tkClass.A'), {'X': 0, 'Y': 1})
        self.assertEqual({k: self.numbers('tkClass.B')[k] for k in ('Z', 'X', 'W')}, {'Z': 2, 'X': 0, 'W': 3})
        self.assertEqual({k: self.numbers('tkClass.C')[k] for k in ('W', 'Y', 'V')}, {'W': 3, 'Y': 1, 'V': 4})

    def test_no_redeclaration_is_parent_count_plus_position(self):
        types = dict(self.types, **{'tkClass.D': dict(ancestor='tkClass.A', name='D', unit='U', published=['P', 'Q'])})
        n = declare.name_indices(types, 'tkClass.D', declare.chain(types, 'tkClass.D'))
        self.assertEqual((n['P'], n['Q']), (2, 3))

    def test_offsets_follow_declared_names(self):
        place = {'tkClass.B': {'cell': 0x1000}}
        offs = declare.name_index_offsets(self.types, place, 'tkClass.B', 0)
        first = 0x1004 + 15 + 1 + 1 + 24
        self.assertEqual(offs, {'Z': first, 'X': first + 28, 'W': first + 56})


class Batch(unittest.TestCase):
    def setUp(self):
        self.selection = json.loads(read(physical.EXP + 'selection.json'))
        self.delta = physical.code_delta(read)

    def test_selection_values_equal_native(self):
        image = read('decomp/game/cossacks.exe')
        out = declare.fields(read, physical.EXP, self.selection, self.delta)
        self.assertEqual(len(out), len(self.selection))
        for off, symbol, role, data, asm in out:
            self.assertEqual(image[off:off + 2], data, symbol)

    def test_moved_offset_refused(self):
        row = list(self.selection[0])
        row[0] += 2
        with self.assertRaises(ValueError):
            declare.fields(read, physical.EXP, [row], self.delta)

    def test_wrong_role_refused(self):
        row = list(self.selection[0])
        row[2] = 'total_count'
        with self.assertRaises(ValueError):
            declare.fields(read, physical.EXP, [row], self.delta)

    def test_undeclared_property_refused(self):
        row = list(self.selection[0])
        row[3] = 'NoSuchProperty'
        with self.assertRaises(ValueError):
            declare.fields(read, physical.EXP, [row], self.delta)

    def test_changed_pin_refused(self):
        pins = physical.producer.pins
        def tampered(path):
            data = read(path)
            return data + b' ' if path.endswith('selection.json') else data
        with self.assertRaises(ValueError):
            pins(tampered)

    def test_redeclared_number_differs_from_position_rule(self):
        # the words this version adds: at least one per class differs from parent count + own position
        types, place, kinds = declare.load(read)
        differs = set()
        for off, key, role, prop in self.selection:
            anc = declare.chain(types, key)
            parent = len(declare.name_indices(types, anc[0], declare.chain(types, anc[0]))) if anc else 0
            if declare.name_indices(types, key, anc)[prop] != parent + declare.names(types[key]).index(prop):
                differs.add(key)
        self.assertEqual(differs, {k for _, k, _, _ in self.selection})


if __name__ == '__main__':
    result = unittest.main(exit=False, verbosity=0).result
    print(json.dumps(dict(tests=result.testsRun, passed=result.testsRun - len(result.failures) - len(result.errors))))
    sys.exit(not result.wasSuccessful())
