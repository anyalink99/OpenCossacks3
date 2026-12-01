"""Tests of d7_index_split (index-split-v1) on the three fixed-index entries jointly covered by two proved routines:
00405B84 = WStrError 00405B18 (8) + _WStrAsg 00405B84 (36); 0040E0B8 = CvtIntW 0040C6F8 (96, merges 0040C714) +
WideFormatBuf 0040DF78 (951); 00409D48 = FreeLargeBlock 00409854 (151) + FastFreeMem 00409D48 (436); and near misses.
Index: decomp/reference/native_ranges.json (frozen, read only).

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_index_split   (from decomp/toolchain/c3)
"""
import copy
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / 'fixtures/d7_rules4'))
import rules4_fixture as F  # noqa: E402
import d7_index_split as S  # noqa: E402

PAIRS = {0x405B84: [(0x405B18, 8, 'WStrError'), (0x405B84, 36, '_WStrAsg')],
         0x40E0B8: [(0x40C6F8, 96, 'CvtIntW'), (0x40DF78, 951, 'WideFormatBuf')],
         0x409D48: [(0x409854, 151, 'FreeLargeBlock'), (0x409D48, 436, 'FastFreeMem')]}


@unittest.skipUnless(F.INDEX.is_file(), 'index missing')
class IndexSplit(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.index = F.index()

    def test_each_partner_owns_part_of_its_entry(self):
        for entry, rows in PAIRS.items():
            for va, size, _ in rows:
                self.assertEqual(S.splits(self.index, va, size), [entry], hex(va))

    def test_kinds(self):
        self.assertEqual(S.classify(self.index, 0x40C6F8, 96), {0x40E0B8: 'split', 0x40C714: 'merge'})
        self.assertEqual(S.classify(self.index, 0x405B84, 36), {0x405B84: 'split'})
        self.assertEqual(S.classify(self.index, 0x4053F8, 7), {0x4053F8: 'own'})

    def test_check_row_counts_the_inside_chunks(self):
        self.assertEqual(S.check_row(self.index, 0x405B18, 8, [0x405B84]), {0x405B84: 7})
        self.assertEqual(S.check_row(self.index, 0x405B84, 36, [0x405B84]), {0x405B84: 36})
        self.assertEqual(S.check_row(self.index, 0x40C6F8, 96, [0x40E0B8], [0x40C714]), {0x40E0B8: 28})
        self.assertEqual(S.check_row(self.index, 0x409854, 151, [0x409D48]), {0x409D48: 151})
        # FastFreeMem: its entry's eight other chunks (422 bytes; 14 bytes of alignment fill between them)
        self.assertEqual(S.check_row(self.index, 0x409D48, 436, [0x409D48]), {0x409D48: 422})

    def test_joint_coverage_is_exact(self):
        for entry, rows in PAIRS.items():
            parts = S.coverage(self.index, [(va, size, name) for va, size, name in rows])[entry]
            self.assertTrue(all(p['owner'] for p in parts), hex(entry))
            self.assertEqual(sum(p['end'] - p['start'] for p in parts),
                             sum(c['end'] - c['start'] for c in self.index['ranges'][str(entry)]['chunks']))

    def test_pending_partner_reported(self):
        parts = S.coverage(self.index, [(0x405B84, 36, '_WStrAsg')])[0x405B84]
        self.assertEqual([p['owner'] for p in parts], [None, '_WStrAsg'])
        parts = S.coverage(self.index, [(0x405B84, 36, '_WStrAsg')], installed=[(0x405B18, 8, 'layer')])[0x405B84]
        self.assertEqual([p['owner'] for p in parts], ['layer', '_WStrAsg'])

    def test_divided_chunk_refused(self):
        # WStrError's 7-byte chunk cut by a 5-byte row; _WStrAsg's chunk cut by a 30-byte row
        with self.assertRaisesRegex(S.SplitRefused, 'straddles'):
            S.classify(self.index, 0x405B18, 5)
        with self.assertRaisesRegex(S.SplitRefused, 'straddles'):
            S.classify(self.index, 0x405B84, 30)

    def test_listed_splits_must_match(self):
        with self.assertRaisesRegex(S.SplitRefused, 'split entries'):
            S.check_row(self.index, 0x405B18, 8, [])
        with self.assertRaisesRegex(S.SplitRefused, 'split entries'):
            S.check_row(self.index, 0x405B18, 8, [0x405B84, 0x40E0B8])

    def test_listed_merges_must_match(self):
        with self.assertRaisesRegex(S.SplitRefused, 'merged entries'):
            S.check_row(self.index, 0x40C6F8, 96, [0x40E0B8], [])

    def test_two_owners_of_a_chunk_refused(self):
        with self.assertRaisesRegex(S.SplitRefused, 'two owners'):
            S.coverage(self.index, [(0x405B18, 8, 'WStrError')], installed=[(0x405B10, 0x20, 'other')])

    def test_installed_row_dividing_a_chunk_refused(self):
        with self.assertRaisesRegex(S.SplitRefused, 'divided'):
            S.coverage(self.index, [(0x405B84, 36, '_WStrAsg')], installed=[(0x405B18, 4, 'other')])

    def test_whole_entry_is_not_a_split(self):
        # a row covering every chunk owns the entry (own entry / index-merge-v1), never as a split
        self.assertEqual(S.classify(self.index, 0x405B18, 0x405BA8 - 0x405B18)[0x405B84], 'merge')
        self.assertEqual(S.splits(self.index, 0x405B18, 0x405BA8 - 0x405B18), [])


if __name__ == '__main__':
    unittest.main()
