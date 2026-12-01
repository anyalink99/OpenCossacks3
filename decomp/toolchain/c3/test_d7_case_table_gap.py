"""Tests of d7_case_table_gap (d7-case-table-gap-v1) on TDSManager.ParseStatement 00535774 (925 B,
d7-guarded-two-level-case-v2; fixed-index entry with the chunks [00535774, 00535871) and [005358D6, 00535B11), the
gap between them its byte table 00535871..005358A2 and jump table 005358A2..005358D6) and near misses.

Fixture: fixtures/d7_case_table_gap/delphi70 (the dry round library GameTemplateBodies2101.dll/.map and its proof row)
and the pipeline's native image decomp/game/cossacks.exe (fixed_image.TARGET; the case walks need its relocations).

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_case_table_gap   (from decomp/toolchain/c3)
"""
import copy
import json
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
FIX = HERE / 'fixtures/d7_case_table_gap/delphi70'
ROOT = HERE.parents[2]
NATIVE = ROOT / 'decomp/game/cossacks.exe'
INDEX = ROOT / 'decomp/reference/native_ranges.json'
READY = NATIVE.is_file() and INDEX.is_file() and (FIX / 'GameTemplateBodies2101.dll').is_file()
VA, SIZE, END = 0x535774, 925, 0x535B11
CHUNK1_END, CHUNK2_START = 0x535871, 0x5358D6        # the index entry's chunks: [VA, CHUNK1_END) + [CHUNK2_START, END)
BYTES, JUMPS = (0x535871, 0x5358A2), (0x5358A2, 0x5358D6)
DISPATCH = 0x53586A                                   # jmp dword ptr [eax*4 + 005358A2] (7 bytes)
FINALLY = 0x404D1C
_CACHE = {}


def native():
    if 'pe' not in _CACHE:
        from address_link import load_pe, sha
        from fixed_image import TARGET
        data = NATIVE.read_bytes()
        assert sha(data) == TARGET, 'native image changed'
        _CACHE['pe'] = load_pe(data)
        _CACHE['index'] = json.loads(INDEX.read_bytes())
    return _CACHE['pe']


def index():
    native()
    return copy.deepcopy(_CACHE['index'])


def with_chunks(chunks, extra=None):
    """The fixed index with the entry 00535774 given these chunks (and optional other entries)."""
    idx = index()
    idx['ranges'][str(VA)] = dict(idx['ranges'][str(VA)], chunks=[dict(start=a, end=b) for a, b in chunks])
    for k, parts in (extra or {}).items():
        idx['ranges'][str(k)] = dict(chunks=[dict(start=a, end=b) for a, b in parts])
    return idx


@unittest.skipUnless(READY, 'fixture or native image missing')
class CaseTableGap(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_case_byte_link_v2 as L
        import d7_case_table_gap as G
        cls.L, cls.G = L, G
        cls.raw, cls.shape, _, _ = L.bounded(native(), VA, END, [FINALLY])

    def refused(self, reason, idx=None, shape=None, size=SIZE, profile=None, raw=None):
        with self.assertRaisesRegex(self.G.CaseGapRefused, reason):
            self.G.check(idx or index(), VA, size, shape or self.shape, profile or self.L.PROFILE, raw or self.raw)

    # ------------------------------------------------------------------------------------------------ positive
    def test_parse_statement_gap_is_its_tables(self):
        idx = index()
        self.assertEqual(idx['ranges'][str(VA)]['chunks'], [dict(start=VA, end=CHUNK1_END), dict(start=CHUNK2_START, end=END)])
        got = self.G.check(idx, VA, SIZE, self.shape, self.L.PROFILE, self.raw)
        self.assertEqual(got['gaps'], [dict(start=CHUNK1_END, end=CHUNK2_START, dispatch=DISPATCH,
                                            byte_table=list(BYTES), jump_table=list(JUMPS), dead_jmp=None)])
        self.assertEqual((got['indexed_bytes'], got['gap_bytes']), (824, 101))
        self.assertEqual((got['profile'], got['link_profile']), ('d7-case-table-gap-v1', 'd7-guarded-two-level-case-v2'))

    def test_single_chunk_entry_needs_no_gap(self):
        got = self.G.check(with_chunks([(VA, END)]), VA, SIZE, self.shape, self.L.PROFILE, self.raw)
        self.assertEqual(got['gaps'], [])

    def test_compiled_body_proof_and_installer_replay(self):
        # the fixture library's body walks to the same tables; the strict proof and the profile's replay (the replay the
        # whole-image installer head d7_case_record_copy_install registers for this cfg_profile) give the native bytes
        import pefile
        from address_link import image_bytes, sha
        fixture = json.loads((FIX / 'row.json').read_bytes())
        row = fixture['row']
        pe = pefile.PE(str(FIX / 'GameTemplateBodies2101.dll'))
        at = row['compiled_va']
        code = image_bytes(pe, at, SIZE)
        _, cshape, _, _ = self.L.bounded(pe, at, at + SIZE, [])
        self.assertEqual(cshape['tables'], self.shape['tables'])
        self.assertEqual(cshape['instructions'], self.shape['instructions'])
        self.assertEqual(sha(code), row['compiled_sha256'])
        self.assertEqual(row['receipt']['cfg_profile'], self.L.PROFILE)
        linked = self.L.replay(code, at, pe, VA, row['receipt'])
        self.assertEqual(linked, self.raw)
        self.assertEqual(sha(linked), row['native_sha256'])
        self.assertEqual((row['indexed_bytes'], row['outside_index_bytes']), (824, 101))
        self.assertEqual(fixture['case_table_gap_rows'][0]['gaps'],
                         self.G.check(index(), VA, SIZE, self.shape, self.L.PROFILE, self.raw)['gaps'])
        import d7_case_record_copy_install as head
        self.assertIn(self.L.PROFILE, head.PROFILES)
        sys.path.insert(0, str(ROOT / 'tools/d7_lifter'))
        import installed_profiles
        self.assertIn(self.L.PROFILE, installed_profiles.EXTENSIONS)

    # ------------------------------------------------------------------------------------------------ negative
    def test_gap_starting_inside_the_dispatch_refused(self):
        self.refused('walked instruction in gap', with_chunks([(VA, CHUNK1_END - 1), (CHUNK2_START, END)]))

    def test_gap_missing_the_last_cell_byte_refused(self):
        self.refused('not exactly the tables', with_chunks([(VA, CHUNK1_END), (CHUNK2_START - 1, END)]))

    def test_gap_only_the_jump_table_refused(self):
        # the byte table left in the first chunk: the gap is part of the dispatch's data only
        self.refused('not exactly the tables', with_chunks([(VA, BYTES[1]), (CHUNK2_START, END)]))

    def test_gap_reaching_into_code_refused(self):
        # mov eax, esi at 005358D6 (2 bytes, right after the jump table) inside the gap: not the dead jmp
        self.refused('only the dispatch.s dead jmp may follow its tables', with_chunks([(VA, CHUNK1_END), (CHUNK2_START + 2, END)]))
        # the next instruction too
        self.refused('walked instruction in gap', with_chunks([(VA, CHUNK1_END), (CHUNK2_START + 7, END)]))

    def test_code_gap_refused(self):
        # a third chunk cut leaving code (call 00538BDC at 005358D8) between chunks: not a table gap
        self.refused('walked instruction in gap', with_chunks([(VA, CHUNK1_END), (CHUNK2_START, 0x5358D8), (0x5358DD, END)]))

    def test_table_split_by_a_chunk_refused(self):
        # a chunk inside the jump table cuts the tables into two gaps, each only part of the dispatch's data
        self.refused('not exactly the tables', with_chunks([(VA, CHUNK1_END), (0x5358B0, 0x5358B4), (CHUNK2_START, END)]))

    def test_other_index_entry_in_gap_refused(self):
        self.refused('touches another index entry', with_chunks([(VA, CHUNK1_END), (CHUNK2_START, END)],
                                                                 extra={0x5358A2: [(0x5358A2, 0x5358A6)]}))

    def test_chunk_outside_the_row_refused(self):
        self.refused('chunk outside the row', with_chunks([(VA, CHUNK1_END), (CHUNK2_START, END + 4)]))

    def test_entry_not_at_the_row_refused(self):
        idx = with_chunks([(VA + 2, CHUNK1_END), (CHUNK2_START, END)])
        self.refused('entry does not start at the row', idx)

    def test_walk_not_closing_at_the_row_end_refused(self):
        self.refused('walk does not close', size=SIZE + 1)

    def test_other_profile_refused(self):
        self.refused('not a guarded case link profile', profile='d7-guarded-case-opcodes-v1')
        self.refused('not a guarded case link profile', profile='d7-guarded-dense-case-v1')

    def test_shape_of_another_profile_refused(self):
        shape = dict(copy.deepcopy(self.shape), profile='d7-guarded-two-level-case-v1')
        self.refused('walk shape of another profile', shape=shape)

    def test_table_target_outside_the_row_refused(self):
        shape = copy.deepcopy(self.shape)
        shape['tables'][0]['targets'][0] = SIZE + 8
        self.refused('table target outside the walked row', shape=shape)

    def test_byte_table_not_before_the_jump_table_refused(self):
        shape = copy.deepcopy(self.shape)
        shape['tables'][0]['bytes'][1] -= 1
        self.refused('byte table not right before the jump table', shape=shape)


    # ------------------------------------------------------------------ accepted v2 rows (round 176) with a dead jmp
    def accepted(self, va, size):
        raw, shape, _, _ = self.L.bounded(native(), va, va + size, [FINALLY])
        return raw, shape

    def test_dead_jmp_after_the_table(self):
        # TReader.SkipValue 0042B020 (410 B) and 004EC3F0 (840 B), accepted in round 176: the gap is the one-level jump
        # table plus the compiler's dead `jmp` right after it (the construct v2 of the profile admits)
        for va, size, gap, table_end in ((0x42B020, 410, (0x42B057, 0x42B0B0), 0x42B0AB),
                                         (0x4EC3F0, 840, (0x4EC428, 0x4EC451), 0x4EC44C)):
            raw, shape = self.accepted(va, size)
            got = self.G.check(index(), va, size, shape, self.L.PROFILE, raw)
            g, = got['gaps']
            self.assertEqual((g['start'], g['end'], g['byte_table'], g['jump_table'][1], g['dead_jmp']),
                             (gap[0], gap[1], None, table_end, [table_end, gap[1]]))

    def test_dead_jmp_reached_refused(self):
        raw, shape = self.accepted(0x42B020, 410)
        shape = copy.deepcopy(shape)
        shape['tables'][0]['targets'][0] = 0x42B0AB - 0x42B020  # a table cell targeting the jmp after the table
        with self.assertRaisesRegex(self.G.CaseGapRefused, 'reached .not dead.'):
            self.G.check(index(), 0x42B020, 410, shape, self.L.PROFILE, raw)

    def test_dead_jmp_leaving_the_row_refused(self):
        raw, shape = self.accepted(0x42B020, 410)
        o = 0x42B0AB - 0x42B020
        self.assertEqual(raw[o], 0xE9)
        bad = bytearray(raw)
        bad[o + 1:o + 5] = (0x1000).to_bytes(4, 'little')  # jmp 0042C0B0, outside the row
        with self.assertRaisesRegex(self.G.CaseGapRefused, 'leaves the walked row'):
            self.G.check(index(), 0x42B020, 410, shape, self.L.PROFILE, bytes(bad))

    def test_gap_cut_inside_the_dead_jmp_refused(self):
        raw, shape = self.accepted(0x42B020, 410)
        idx = index()
        idx['ranges'][str(0x42B020)]['chunks'][1]['start'] = 0x42B0AE  # the gap ends inside the 5-byte jmp
        with self.assertRaisesRegex(self.G.CaseGapRefused, 'walked instruction in gap'):
            self.G.check(idx, 0x42B020, 410, shape, self.L.PROFILE, raw)

    def test_table_reached_code_in_the_gap_refused(self):
        # 0074191C (563 B, accepted in round 176 by an older build with no gap check): its gap 0074197A..00741A61 holds
        # the tables and then case-branch code reached only through the table; this rule does not admit it
        raw, shape = self.accepted(0x74191C, 563)
        with self.assertRaisesRegex(self.G.CaseGapRefused, 'walked instruction in gap 0074197A..00741A61'):
            self.G.check(index(), 0x74191C, 563, shape, self.L.PROFILE, raw)


if __name__ == '__main__':
    unittest.main()
