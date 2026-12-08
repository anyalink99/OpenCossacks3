"""initialized-globals-35-20261208 tests: the IG15 layout witness with all layout points (plan.layout_witness). python tests.py"""
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
import plan  # noqa: E402

D = 5130420


class LayoutWitnessTests(unittest.TestCase):
    def test_cell_and_direct_patch(self):  # IdStack: GSocketListClass cell + direct patch of .6
        self.assertTrue(plan.layout_witness([D], {('cell', 0x41EB4C): D, ('direct', 0x41FA5C): D}))

    def test_owned_cells_count(self):  # TntSysUtils: one unowned candidate, three cells in all
        self.assertTrue(plan.layout_witness([4702320], {('cell', 1): 4702320, ('cell', 2): 4702320, ('cell', 3): 4702320}))

    def test_refuses_single_point(self):  # Menus.PopupList / Classes.GlobalNameSpace
        self.assertFalse(plan.layout_witness([D], {('cell', 0x41EB4C): D}))

    def test_refuses_two_deltas(self):
        self.assertFalse(plan.layout_witness([D], {('cell', 1): D, ('direct', 2): D + 4}))

    def test_refuses_candidate_with_other_delta(self):
        self.assertFalse(plan.layout_witness([D + 4], {('cell', 1): D, ('direct', 2): D}))

    def test_refuses_no_points(self):
        self.assertFalse(plan.layout_witness([D, D], {}))


if __name__ == '__main__':
    unittest.main()
