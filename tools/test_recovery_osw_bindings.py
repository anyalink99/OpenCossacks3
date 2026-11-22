"""Rename-aware name bindings bind only names unique on both sides."""
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
from recovery_osw_bindings import renamed_name_bindings


def entry(symbol, address, segment=1):
    return dict(symbol=symbol, address=address, segment=segment)


class RenamedNames(unittest.TestCase):
    def test_unique_renamed_pair_binds(self):
        entries = [entry('GLMisc.TGLCoordinates.Assign', 0x1000)]
        native = {'oswmisc.toswcoordinates.assign': {0x890000}}
        self.assertEqual(renamed_name_bindings(entries, native), {0x1000: 0x890000})

    def test_ambiguous_sides_do_not_bind(self):
        native = {'oswmisc.toswcoordinates.assign': {0x890000}}
        twice = [entry('GLMisc.TGLCoordinates.Assign', 0x1000), entry('GLMisc.TGLCoordinates.Assign', 0x2000)]
        self.assertEqual(renamed_name_bindings(twice, native), {})
        both = {'oswmisc.toswcoordinates.assign': {0x890000}, 'glmisc.tglcoordinates.assign': {0x891000}}
        self.assertEqual(renamed_name_bindings([entry('GLMisc.TGLCoordinates.Assign', 0x1000)], both), {})

    def test_data_symbols_are_not_code_bindings(self):
        entries = [entry('GLMisc.vSomething', 0x1000, segment=2)]
        self.assertEqual(renamed_name_bindings(entries, {'oswmisc.vsomething': {0x8F0000}}), {})


if __name__ == '__main__':
    unittest.main()
