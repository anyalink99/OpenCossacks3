"""d7-except-combo-v1 / d7-except-combo-jmp-v1 on real native bodies of the game image, and near misses refused.

Positive cases walk real native bodies (each construct recorded in the shape) and prove a body against itself (every
external target pinned to itself), replaying it exactly. Negative cases change one byte, a runtime identity or a target,
or present a construct outside the rule, and must be refused.
"""
from pathlib import Path
import unittest

import pefile

from address_link import LinkFailure
import d7_except_combo as CB
import d7_except_combo_jmp as CJ
import d7_except_dead_tail_link as DT

GAME = Path(__file__).resolve().parents[2] / 'game-g' / 'cossacks.exe'
RT = {'finally': 0x404D1C, 'any': 0x404A68, 'typed': 0x404B94, 'done': 0x404DD0, 'raise': 0x404D7C,
      'exit_finally': 0x404E00}
COMBO_RT = dict(RT, raise_except=0x404D54, class_create=0x4048EC, after_construction=0x404944)


class Patched:
    """The game image with a few bytes replaced (relocations and sections are the image's own)."""

    def __init__(self, pe, patches):
        self._pe, self._patches = pe, patches

    def __getattr__(self, name):
        return getattr(self._pe, name)

    def get_data(self, rva, size):
        data = bytearray(self._pe.get_data(rva, size))
        base = self._pe.OPTIONAL_HEADER.ImageBase
        for va, new in self._patches.items():
            for k, b in enumerate(new):
                if 0 <= va - base + k - rva < len(data):
                    data[va - base + k - rva] = b
        return bytes(data)


@unittest.skipUnless(GAME.is_file(), 'game image not present')
class ExceptComboTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.pe = pefile.PE(str(GAME))

    def walk(self, module, va, size, runtimes=COMBO_RT, pe=None):
        return module.bounded(pe or self.pe, va, va + size, runtimes)

    def self_proof(self, module, va, size, runtimes=COMBO_RT):
        raw, _, _, fields = self.walk(module, va, size, runtimes)
        pins = {f.target: f.target for f in fields if not va <= f.target < va + size}
        proof = module.prove(raw, va, self.pe, raw, va, self.pe, pins, compiled_runtimes=runtimes,
                             native_runtimes=runtimes)
        self.assertEqual(proof['cfg_profile'], module.PROFILE)
        self.assertEqual(module.replay(raw, va, self.pe, va, proof), raw)
        return raw, proof

    # (a) guarded two-level case table inside try/except
    def test_byte_index_case_in_except(self):
        raw, shape, _, _ = self.walk(CB, 0x61051C, 209)
        self.assertEqual(len(raw), 209)
        table, = shape['branch_tables']
        self.assertEqual(table['bytes'][:3], [0x38, 33, 0x2B])
        self.assertEqual(table['offset'], 0x59)
        self.self_proof(CB, 0x61051C, 209)
        with self.assertRaisesRegex(LinkFailure, 'indexed_branch_guard'):
            self.walk(DT, 0x61051C, 209, RT)
        # the mov's table operand moved one byte: no longer the jmp's end
        moved = Patched(self.pe, {0x61054D - 4: (0x610555).to_bytes(4, 'little')})
        with self.assertRaises(LinkFailure):
            self.walk(CB, 0x61051C, 209, pe=moved)

    def test_byte_table_byte_changed_is_refused(self):
        raw, _, _, fields = self.walk(CB, 0x61051C, 209)
        pins = {f.target: f.target for f in fields if not 0x61051C <= f.target < 0x61051C + 209}
        changed = Patched(self.pe, {0x610554 + 1: bytes([2])})
        other = changed.get_data(0x61051C - 0x400000, 209)
        with self.assertRaises(LinkFailure):
            CB.prove(raw, 0x61051C, self.pe, other, 0x61051C, changed, pins, compiled_runtimes=COMBO_RT,
                     native_runtimes=COMBO_RT)

    # (b) two try/finally frames in a case body (TList.Assign)
    def test_finally_frames_in_case_body(self):
        raw, shape, _, _ = self.walk(CB, 0x425024, 714)
        self.assertEqual([f['role'] for f in shape['frames']], ['finally', 'finally'])
        self.assertTrue(shape['branch_tables'])
        self.self_proof(CB, 0x425024, 714)
        with self.assertRaisesRegex(LinkFailure, 'catch_frame_required'):
            self.walk(DT, 0x425024, 714, RT)

    def test_body_without_frames_is_refused(self):
        # TWideStrings.Error's nested ReturnAddr (mov eax,[ebp+4]; ret): no frame at all
        with self.assertRaisesRegex(LinkFailure, 'frame_required'):
            self.walk(CB, 0x8D7274, 4)

    # (c) a routine that calls itself inside its own frame
    def test_self_recursive_call(self):
        raw, shape, _, _ = self.walk(CB, 0x404FA0, 112)
        self.assertEqual(shape['combo']['recursive_calls'], [0x5A])
        self.self_proof(CB, 0x404FA0, 112)
        raw, shape, _, _ = self.walk(CB, 0x5AB07C, 626)
        self.assertEqual(shape['combo']['recursive_calls'], [0x23D])
        with self.assertRaisesRegex(LinkFailure, 'catch_exit_without_runtime'):
            self.walk(DT, 0x404FA0, 112, RT)
        # the call retargeted to the second byte of the body: neither the entry nor an instruction
        retarget = Patched(self.pe, {0x404FFB: (0x404FA1 - 0x404FFF).to_bytes(4, 'little', signed=True)})
        with self.assertRaises(LinkFailure):
            self.walk(CB, 0x404FA0, 112, pe=retarget)

    # (d) frames registered through ebx
    def test_ebx_registration(self):
        raw, shape, _, _ = self.walk(CB, 0x6C45C0, 76)
        self.assertEqual(shape['frames'][0]['registration'], 0xF)
        self.self_proof(CB, 0x6C45C0, 76)
        self.self_proof(CB, 0x7171E4, 170)
        # push fs:[edi] instead of fs:[ebx]: not a registration
        with self.assertRaises(LinkFailure):
            self.walk(CB, 0x6C45C0, 76, pe=Patched(self.pe, {0x6C45D9: bytes([0x37])}))

    # (e) the constructor's ClassCreate frame unlink beside try/except/finally frames
    def test_constructor_frame_pop(self):
        raw, shape, _, _ = self.walk(CB, 0x8D34FC, 492)
        self.assertEqual(shape['combo']['ctor_pops'], [0x1D8])
        self.self_proof(CB, 0x8D34FC, 492)
        with self.assertRaisesRegex(LinkFailure, 'unrecognized_segment_access'):
            self.walk(CB, 0x8D34FC, 492, RT)
        with self.assertRaisesRegex(LinkFailure, 'ctor_pop_call'):
            self.walk(CB, 0x8D34FC, 492, dict(COMBO_RT, after_construction=0x404948))
        with self.assertRaisesRegex(LinkFailure, 'ctor_prologue'):
            self.walk(CB, 0x8D34FC, 492, dict(COMBO_RT, class_create=0x4048F0))
        # add esp,0Ch changed to add esp,8
        with self.assertRaises(LinkFailure):
            self.walk(CB, 0x8D34FC, 492, pe=Patched(self.pe, {0x8D36DD: bytes([8])}))

    # (f) protected block ending in jmp @RaiseExcept: the finally unlink is dead
    def test_noreturn_raise_in_finally(self):
        raw, shape, _, _ = self.walk(CB, 0x8D7278, 115)
        self.assertEqual(shape['combo']['noreturn_jumps'], [0x4B])
        self.assertEqual(shape['combo']['dead_unlinks'], [[0x11, 0x50, 0x4B]])
        self.self_proof(CB, 0x8D7278, 115)
        with self.assertRaisesRegex(LinkFailure, 'external_control_transfer'):
            self.walk(CB, 0x8D7278, 115, RT)
        with self.assertRaisesRegex(LinkFailure, 'external_control_transfer'):
            self.walk(CB, 0x8D7278, 115, dict(COMBO_RT, raise_except=0x404D7C))
        # one byte of the dead unlink changed (pop ecx -> pop ebx): refused
        with self.assertRaises(LinkFailure):
            self.walk(CB, 0x8D7278, 115, pe=Patched(self.pe, {0x8D72CC: bytes([0x5B])}))

    # (g) true extent past the index row (handler tails): the closed walk owns exactly the true extent
    def test_true_extent_past_row(self):
        for va, row, true in ((0x8D34FC, 0x1C3, 492), (0x891CF0, 0x109, 284), (0x892750, 0x16D, 382)):
            with self.subTest(va=hex(va)):
                with self.assertRaisesRegex(LinkFailure, 'handler_bound'):
                    self.walk(CB, va, row)
                self.assertEqual(len(self.walk(CB, va, true)[0]), true)

    # d7-except-combo-jmp-v1: the dead jmp after an unconditional jmp (ScanDate)
    def test_dead_jmp_after_jmp(self):
        with self.assertRaisesRegex(LinkFailure, 'unowned_body_bytes'):
            self.walk(CB, 0x40FF6C, 812)
        raw, shape, _, _ = self.walk(CJ, 0x40FF6C, 812)
        self.assertEqual(shape['combo']['dead_jumps'], [[0x26A, 0x265, 0x26E]])
        self.self_proof(CJ, 0x40FF6C, 812)
        # the dead jmp retargeted into the middle of an instruction: refused
        with self.assertRaises(LinkFailure):
            self.walk(CJ, 0x40FF6C, 812, pe=Patched(self.pe, {0x4101D7: bytes([0x03])}))

    def test_replay_refuses_edited_code(self):
        raw, proof = self.self_proof(CB, 0x6C45C0, 76)
        edited = bytearray(raw)
        edited[0x21] ^= 1
        with self.assertRaises(LinkFailure):
            CB.replay(bytes(edited), 0x6C45C0, self.pe, 0x6C45C0, proof)


if __name__ == '__main__':
    unittest.main()
