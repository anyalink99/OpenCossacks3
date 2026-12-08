"""initialized-globals-36-20261208 tests: the IG15 layout witness with all layout points (plan.layout_witness) and the
IG36 name witness (plan.name_witness, Q-POOL17-1). python tests.py"""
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


T = 0x900060  # Menus.PopupList, native
READER = 'pascal-fast-tnt-112#1b1cbc39af71'
W1, W2 = 'pascal-fast-vcl-129#a', 'pascal-fast-vcl-117#b'
ACCEPTED = {READER, W1, W2}


class NameWitnessTests(unittest.TestCase):
    def test_accepted_binding(self):
        got = plan.name_witness('Menus', 'PopupList', T, READER,
                                {W1: {('Menus', 'PopupList', T)}, W2: {('Menus', 'PopupList', T), ('Forms', 'Screen', 0x900038)}},
                                ACCEPTED)
        self.assertEqual(got, sorted([W1, W2]))

    def test_refuses_unaccepted_layer(self):  # the only binding comes from a layer that is not accepted/installed
        self.assertIsNone(plan.name_witness('Menus', 'PopupList', T, READER, {'pascal-draft#c': {('Menus', 'PopupList', T)}},
                                            ACCEPTED))

    def test_unaccepted_conflict_is_ignored(self):
        self.assertEqual(plan.name_witness('Menus', 'PopupList', T, READER,
                                           {W1: {('Menus', 'PopupList', T)}, 'pascal-draft#c': {('Menus', 'Other', T)}},
                                           ACCEPTED), [W1])

    def test_refuses_symbol_name_mismatch(self):
        self.assertIsNone(plan.name_witness('Menus', 'PopupList', T, READER, {W1: {('Menus', 'PopupLists', T)}}, ACCEPTED))
        self.assertIsNone(plan.name_witness('Menus', 'PopupList', T, READER, {W1: {('TntMenus', 'PopupList', T)}}, ACCEPTED))

    def test_refuses_conflicting_second_binding(self):
        self.assertIsNone(plan.name_witness('Menus', 'PopupList', T, READER,
                                            {W1: {('Menus', 'PopupList', T)}, W2: {('Menus', 'MenuKeyCaps', T)}}, ACCEPTED))

    def test_refuses_unnamed_patch_at_pointee(self):  # a pinned patch at t whose compiled target is no BSS public
        self.assertIsNone(plan.name_witness('Menus', 'PopupList', T, READER,
                                            {W1: {('Menus', 'PopupList', T)}, W2: {(None, '00489bdc', T)}}, ACCEPTED))

    def test_refuses_pointee_off_by_4(self):
        self.assertIsNone(plan.name_witness('Menus', 'PopupList', T, READER, {W1: {('Menus', 'PopupList', T + 4)}}, ACCEPTED))

    def test_refuses_symbol_also_at_other_va(self):
        self.assertIsNone(plan.name_witness('Menus', 'PopupList', T, READER,
                                            {W1: {('Menus', 'PopupList', T)}, W2: {('Menus', 'PopupList', T + 4)}}, ACCEPTED))

    def test_refuses_reader_only(self):  # the reader's own binding is no witness
        self.assertIsNone(plan.name_witness('Menus', 'PopupList', T, READER, {READER: {('Menus', 'PopupList', T)}}, ACCEPTED))

    def test_refuses_uncompiled_layer(self):
        self.assertIsNone(plan.name_witness('Menus', 'PopupList', T, READER, None, ACCEPTED))


if __name__ == '__main__':
    unittest.main()
