"""Tests of d7_except_pop_leave (d7-except-pop-leave-v1) on SynEditHighlighter.LoadNewStyle 008A1C88 (1050 B: four
frames - outer finally, try/except, two finally frames; seven Exit leaves, each `call @TryFinallyExit` twice and then the
try/except unlink + jmp to the outer finally's unlink; Exit #7 at 008A1F22 in the pop form `pop dword ptr fs:[0];
add esp,8; jmp`, the other six in the xor form) and near misses. Native image: decomp/game-g/cossacks.exe.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_except_pop_leave   (from decomp/toolchain/c3)
"""
import json
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
NATIVE = HERE.parents[1] / 'game-g/cossacks.exe'
RT = {'finally': 0x404D1C, 'any': 0x404A68, 'typed': 0x404B94, 'done': 0x404DD0, 'raise': 0x404D7C,
      'exit_finally': 0x404E00}
VA, SIZE, UPPER = 0x8A1C88, 1050, 0x8A21A4
POP, EXIT7_CALLS, EXIT6_JMP, OUTER_UNLINK = 0x8A1F22, (0x8A1F18, 0x8A1F1D), 0x8A1EF0, 0x8A205C
V4_ROW = (0x542D94, 742)  # TTGAImage.LoadFromStream, accepted d7-except-compiler-tail-v4 (round 186)
_IMAGE = {}


def native(changes=None):
    """The native image (cached), or a fresh one with {va: bytes} written at their file offsets."""
    import pefile
    if 'pe' not in _IMAGE:
        _IMAGE['bytes'] = NATIVE.read_bytes()
        _IMAGE['pe'] = pefile.PE(data=_IMAGE['bytes'])
    if not changes:
        return _IMAGE['pe']
    pe, data = _IMAGE['pe'], bytearray(_IMAGE['bytes'])
    for va, b in changes.items():
        off = pe.get_offset_from_rva(va - pe.OPTIONAL_HEADER.ImageBase)
        data[off:off + len(b)] = b
    return pefile.PE(data=bytes(data))


def rel32(at, target):
    return (target - at - 5).to_bytes(4, 'little', signed=True)


@unittest.skipUnless(NATIVE.is_file(), 'native image missing')
class ExceptPopLeave(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_except_pop_leave as X
        cls.X = X

    def refused(self, reason, changes, module=None):
        from address_link import LinkFailure
        with self.assertRaisesRegex(LinkFailure, reason):
            (module or self.X).bounded(native(changes), VA, UPPER, RT)

    def test_native_graph(self):
        raw, shape, ins, _ = self.X.bounded(native(), VA, UPPER, RT)
        self.assertEqual(len(raw), SIZE)
        self.assertEqual(shape['pop_leaves'], [[POP - VA, OUTER_UNLINK - VA]])
        catch, = (f for f in shape['frames'] if f['role'] == 'any')
        alternates = {store: owner for store, owner, _ in shape['alternate_unlinks']}
        self.assertEqual(len(alternates), 7)
        self.assertEqual(set(alternates.values()), {catch['registration']})
        self.assertEqual(alternates[POP - VA], catch['registration'])
        # the second early @TryFinallyExit of Exit #7 continues directly into the pop
        self.assertIn([EXIT7_CALLS[1] - VA, shape['frames'][2]['registration'], shape['frames'][2]['cleanup'],
                       POP - VA], shape['early_finally'])
        self.assertEqual(sum(i.size for i in ins), SIZE)

    def test_paired_proof_and_replay(self):
        raw, _, _, fields = self.X.bounded(native(), VA, UPPER, RT)
        binds = {f.target: f.target for f in fields if not VA <= f.target < VA + SIZE}
        receipt = json.loads(json.dumps(self.X.prove(raw, VA, native(), raw, VA, native(), binds,
                                                     compiled_runtimes=RT, native_runtimes=RT)))
        self.assertEqual((receipt['cfg_profile'], receipt['size']), ('d7-except-pop-leave-v1', SIZE))
        self.assertEqual(self.X.replay(raw, VA, native(), VA, receipt), raw)
        # the pop's displacement is no address field: its bytes are compared literally
        self.assertFalse(any(p['offset'] in range(POP - VA, POP - VA + 10) for p in receipt['patches']))

    def test_installer_head_replays_the_profile(self):
        import d7_case_record_copy_install as head
        raw, _, _, fields = self.X.bounded(native(), VA, UPPER, RT)
        binds = {f.target: f.target for f in fields if not VA <= f.target < VA + SIZE}
        receipt = json.loads(json.dumps(self.X.prove(raw, VA, native(), raw, VA, native(), binds,
                                                     compiled_runtimes=RT, native_runtimes=RT)))
        self.assertIs(dict(head._RULES_WAVE)[self.X.PROFILE], self.X.replay)
        self.assertIn(self.X.PROFILE, head.PROFILES)
        self.assertEqual(dict(head._RULES_WAVE)[self.X.PROFILE](raw, VA, native(), VA, receipt), raw)

    def test_accepted_v4_body_walks_unchanged(self):
        # without a pop leave the walk is exactly d7-except-compiler-tail-v4 (plus the empty pop_leaves record)
        import d7_except_link_v4 as V4
        va, size = V4_ROW
        mine = self.X.bounded(native(), va, va + size, RT)
        theirs = V4.bounded(native(), va, va + size, RT)
        self.assertEqual(mine[1].pop('pop_leaves'), [])
        self.assertEqual((mine[0], mine[1], [i.size for i in mine[2]]), (theirs[0], theirs[1], [i.size for i in theirs[2]]))

    def test_accepted_profiles_refuse(self):
        import d7_except_link_v4 as V4, d7_except_tail_dead_done as XTDD, d7_except_link_v2 as V2
        for module in (V4, XTDD, V2):
            self.refused('d7_except_unrecognized_segment_access', {}, module)

    def test_other_stack_adjustment_refused(self):
        self.refused('d7_except_unrecognized_segment_access', {POP + 7: bytes.fromhex('83c40c')})

    def test_other_fs_displacement_refused(self):
        self.refused('d7_except_unrecognized_segment_access', {POP: bytes.fromhex('648f0504000000')})

    def test_leave_without_jmp_refused(self):
        self.refused('d7_except_unrecognized_segment_access', {POP + 10: b'\x90' * 5})

    def test_backward_jmp_refused(self):
        self.refused('d7_except_pop_leave_branch', {POP + 10: b'\xe9' + rel32(POP + 10, VA + 4)})

    def test_branch_into_leave_refused(self):
        # Exit #6's jmp to the outer unlink lands on the pop leave's `add esp,8` instead
        self.refused('d7_except_branch_into_frame_sequence', {EXIT6_JMP: b'\xe9' + rel32(EXIT6_JMP, POP + 7)})

    def test_pop_site_is_not_an_xor_continuation(self):
        # a 5-byte instruction between the early call and the pop: the xor form's "unlink 5 bytes later" does not apply
        self.refused('d7_except_noncanonical_early_finally_continuation', {EXIT7_CALLS[1]: bytes.fromhex('b800000000')})

    def test_pinned_sources(self):
        with self.assertRaises(AssertionError):
            self.X._text(self.X.CFG, '0' * 64, ())
        with self.assertRaises(AssertionError):
            self.X._text(self.X.LINK, self.X.LINK_SHA256, (('no such text', ''),))


if __name__ == '__main__':
    unittest.main()
