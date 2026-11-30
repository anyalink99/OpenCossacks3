"""d7-basm-inline-data-v1: BASM bodies whose unreached bytes are inline data, proved byte for byte with every relocated
data cell bound."""
import json
import struct
import unittest

from address_link import LinkFailure, sha
from test_address_link import FakePE
from test_d7_basm_condjump_bounds import DELTA, HANDLER, ImagePE, native, shifted
import d7_basm_bounds
import d7_basm_condjump_bounds as CJ
import d7_basm_condjump_data as D

# native BASM bodies with inline data: va -> (extent, data runs)
TARGETS = {
    0x4058C0: (12, [[5, 1]]),             # System._LStrToPChar: @@zeroByte DB 0
    0x405D74: (14, [[5, 3]]),             # System._WStrToPWChar: alignment nop + zero WideChar
    0x4040C4: (740, [[169, 571]]),        # System._Pow10: infval/tab0/tab1/tab2 after the code (+ the asm end's ret)
    0x40E730: (556, [[319, 16]]),         # SysUtils.FloatToDecimal: @@DecimalTable DD 10,100,1000,10000
    0x4096CC: (106, [[10, 2], [58, 2]]),  # FastMM4 BinMediumSequentialFeedRemainder: nop alignment; JNB into another routine
}


def roundtrip(receipt):
    return json.loads(json.dumps(receipt))


class RealTargets(unittest.TestCase):
    def test_walks(self):
        n = native()
        for va, (size, data) in TARGETS.items():
            with self.subTest(va=hex(va)):
                if va == 0x4040C4:  # the code-only walk ends _Pow10 at its ret: the tables stay outside the body
                    self.assertEqual(len(CJ.bounded(n, va, va + size, HANDLER)[0]), 169)
                else:
                    with self.assertRaisesRegex(LinkFailure, 'regex62_unowned_bytes'):
                        CJ.bounded(n, va, va + size, HANDLER)
                code, shape = D.bounded(n, va, va + size, HANDLER)
                self.assertEqual((len(code), shape['data'], shape['profile']), (size, data, D.PROFILE))

    def test_prove_and_replay_against_a_relocated_copy(self):
        n = native()
        for va, (size, data) in TARGETS.items():
            with self.subTest(va=hex(va)):
                raw, shape = D.bounded(n, va, va + size, HANDLER)
                code, relocs, bindings = shifted(va, raw, shape)
                at = va + DELTA
                compiled = ImagePE(relocs, {at: code})
                receipt = roundtrip(D.prove(code, at, compiled, raw, va, n, bindings, finally_handlers=[HANDLER]))
                self.assertEqual((receipt['cfg_profile'], receipt['data_bytes']), (D.PROFILE, sum(k for _, k in data)))
                self.assertEqual(D.replay(code, at, compiled, va, receipt), raw)

    def test_pow10_needs_its_tables(self):
        n = native()
        with self.assertRaisesRegex(LinkFailure, 'regex62_inline_data_required'):
            D.bounded(n, 0x4040C4, 0x4040C4 + 169, HANDLER)     # the index row alone: the tables are not in it

    def test_one_changed_data_byte(self):
        n = native()
        for va, offset in ((0x4040C4, 400), (0x40E730, 320), (0x4058C0, 5), (0x4096CC, 10)):
            with self.subTest(va=hex(va)):
                size = TARGETS[va][0]
                raw, shape = D.bounded(n, va, va + size, HANDLER)
                code, relocs, bindings = shifted(va, raw, shape)
                bad = bytearray(code)
                bad[offset] ^= 0x40
                compiled = ImagePE(relocs, {va + DELTA: bytes(bad)})
                with self.assertRaisesRegex(LinkFailure, 'non_address_bytes_differ'):
                    D.prove(bytes(bad), va + DELTA, compiled, raw, va, n, bindings, finally_handlers=[HANDLER])

    def test_wrong_binding_of_the_jcc_target(self):
        n = native()
        va, size = 0x4096CC, 106
        raw, shape = D.bounded(n, va, va + size, HANDLER)
        code, relocs, bindings = shifted(va, raw, shape)
        compiled = ImagePE(relocs, {va + DELTA: code})
        wrong = {**bindings, 0x40966C: 0x409670}             # InsertMediumBlockIntoBin bound elsewhere
        with self.assertRaisesRegex(LinkFailure, 'unresolved_address_identity'):
            D.prove(code, va + DELTA, compiled, raw, va, n, wrong, finally_handlers=[HANDLER])

    def test_float_to_text_is_outside_this_rule(self):
        # FloatToText's DD vector and templates are inline data, but its `loop` rel8 operands are refused as image
        # immediates by the walk (capstone does not group loop as a jump): a separate rule, not admitted here
        with self.assertRaisesRegex(LinkFailure, 'regex62_unrelocated_image_immediate'):
            D.bounded(native(), 0x40E45C, 0x40E730, HANDLER)


A, B = 0x401000, 0x402000


def vector(at, l2=None):
    """call [eax*4 + table]; ret; table: DD L1, DD L2; L1: ret; L2: xor eax, eax; ret (cells relocated)."""
    table = at + 8
    return (b'\xff\x14\x85' + struct.pack('<I', table) + b'\xc3' + struct.pack('<II', at + 16, at + 17 if l2 is None else l2)
            + b'\xc3\x33\xc0\xc3')


def zero(at, target=None):
    """test eax,eax; je @@h; ret; @@z: DB 0; @@h: mov eax, offset @@z; ret (System._LStrToPChar's shape)."""
    return b'\x85\xc0\x74\x02\xc3\x00\xb8' + struct.pack('<I', at + 5 if target is None else target) + b'\xc3'


def walk(code, relocs=(), at=A, upper=None):
    return D.bounded(FakePE(relocs=relocs, constants={at: code}), at, upper or at + len(code), HANDLER)


class Synthetic(unittest.TestCase):
    def test_code_pointer_vector(self):
        code, shape = walk(vector(A), relocs=(A + 3, A + 8, A + 12))
        self.assertEqual((shape['data'], shape['cells'], [o for o, _ in shape['instructions']]),
                         ([[8, 8]], [8, 12], [0, 7, 16, 17, 19]))
        native_pe = FakePE(relocs=(B + 3, B + 8, B + 12), constants={B: vector(B)})
        compiled = FakePE(relocs=(A + 3, A + 8, A + 12), constants={A: vector(A)})
        receipt = roundtrip(D.prove(vector(A), A, compiled, vector(B), B, native_pe, {}))
        self.assertEqual(sorted((p['kind'], p['evidence']) for p in receipt['patches']),
                         [(D.CELL, 'same_internal_instruction')] * 2 + [('image_memory', 'same_internal_data')])
        self.assertEqual(D.replay(vector(A), A, compiled, B, receipt), vector(B))

    def test_operand_relocations_of_unreached_code_are_no_entries(self):
        # call [eax*4+T]; ret; T: DD L1; L1: mov eax, offset D; ret; D: 'AB' - the relocated operand of L1's mov lies
        # in unreached bytes until L1 is walked; its target D stays data
        body = (b'\xff\x14\x85' + struct.pack('<I', A + 8) + b'\xc3' + struct.pack('<I', A + 12) + b'\xb8'
                + struct.pack('<I', A + 18) + b'\xc3AB')
        code, shape = walk(body, relocs=(A + 3, A + 8, A + 13))
        self.assertEqual((code, shape['data'], shape['cells']), (body, [[8, 4], [18, 2]], [8]))
        # the same with the data below the code pointer and the code (the operand's target is found first)
        body = (b'\xff\x14\x85' + struct.pack('<I', A + 12) + b'\xc3ABCD' + struct.pack('<I', A + 16) + b'\xb8'
                + struct.pack('<I', A + 8) + b'\xc3')
        code, shape = walk(body, relocs=(A + 3, A + 12, A + 17))
        self.assertEqual((code, shape['data'], shape['cells']), (body, [[8, 8]], [12]))

    def test_self_named_unreached_code_is_refused(self):
        # call [eax*4+T]; ret; T: DD 0; L: mov eax, offset L; ret - L is named only by an operand inside L itself
        body = (b'\xff\x14\x85' + struct.pack('<I', A + 8) + b'\xc3\x00\x00\x00\x00\xb8' + struct.pack('<I', A + 12)
                + b'\xc3')
        with self.assertRaisesRegex(LinkFailure, 'regex62_inline_data_entries'):
            walk(body, relocs=(A + 3, A + 13))

    def test_cell_relocated_in_one_image_only(self):
        native_pe = FakePE(relocs=(B + 3, B + 8, B + 12), constants={B: vector(B)})
        compiled = FakePE(relocs=(A + 3, A + 8), constants={A: vector(A)})
        with self.assertRaisesRegex(LinkFailure, 'inline_data_(extent|layout)_differs'):  # L2 unreached: data
            D.prove(vector(A), A, compiled, vector(B), B, native_pe, {})

    def test_cell_targets(self):
        with self.assertRaisesRegex(LinkFailure, 'regex62_'):                       # into the middle of xor eax,eax
            walk(vector(A, A + 18), relocs=(A + 3, A + 8, A + 12))
        with self.assertRaisesRegex(LinkFailure, 'regex62_inline_data_cell_target_outside_image'):
            walk(vector(A, 0x300000), relocs=(A + 3, A + 8, A + 12))
        # a pointer to another routine is an external field: it needs a binding like any absolute operand
        native_pe = FakePE(relocs=(B + 3, B + 8, B + 12), constants={B: vector(B, 0x404000)})
        compiled = FakePE(relocs=(A + 3, A + 8, A + 12), constants={A: vector(A, 0x403000)})
        with self.assertRaisesRegex(LinkFailure, 'inline_data_(extent|layout)_differs'):  # L2 now unreached
            D.prove(vector(A, 0x403000), A, compiled, vector(B, 0x404000), B, native_pe, {})

    def test_external_cell_binding(self):
        def body(at, ext):
            return b'\xff\x14\x85' + struct.pack('<I', at + 8) + b'\xc3' + struct.pack('<I', ext) + b'\x00\x00\x00\x00'
        native_pe = FakePE(relocs=(B + 3, B + 8), constants={B: body(B, 0x404000)})
        compiled = FakePE(relocs=(A + 3, A + 8), constants={A: body(A, 0x403000)})
        with self.assertRaisesRegex(LinkFailure, 'unresolved_address_identity'):
            D.prove(body(A, 0x403000), A, compiled, body(B, 0x404000), B, native_pe, {})
        receipt = D.prove(body(A, 0x403000), A, compiled, body(B, 0x404000), B, native_pe, {0x403000: 0x404000})
        self.assertEqual([(p['kind'], p['evidence']) for p in receipt['patches']],
                         [('image_memory', 'same_internal_data'), (D.CELL, 'pinned_symbol_binding')])
        self.assertEqual(D.replay(body(A, 0x403000), A, compiled, B, roundtrip(receipt)), body(B, 0x404000))

    def test_zero_byte_and_changed_byte(self):
        native_pe = FakePE(relocs=(B + 7,), constants={B: zero(B)})
        compiled = FakePE(relocs=(A + 7,), constants={A: zero(A)})
        receipt = D.prove(zero(A), A, compiled, zero(B), B, native_pe, {})
        self.assertEqual([p['evidence'] for p in receipt['patches']], ['same_internal_instruction', 'same_internal_data'])
        bad = bytearray(zero(A))
        bad[5] = 1
        compiled = FakePE(relocs=(A + 7,), constants={A: bytes(bad)})
        with self.assertRaisesRegex(LinkFailure, 'non_address_bytes_differ'):
            D.prove(bytes(bad), A, compiled, zero(B), B, native_pe, {})

    def test_refused_layouts(self):
        with self.assertRaisesRegex(LinkFailure, 'regex62_inline_data_cell_layout'):          # cell into code
            walk(zero(A), relocs=(A + 5, A + 7))
        with self.assertRaisesRegex(LinkFailure, 'regex62_inline_data_target_inside_instruction'):
            walk(zero(A, A + 8), relocs=(A + 7,))                                         # into mov's immediate
        with self.assertRaisesRegex(LinkFailure, 'relocation_not_in_address_operand'):
            walk(zero(A), relocs=(A + 4, A + 7))                                          # a relocation in `ret`
        with self.assertRaisesRegex(LinkFailure, 'regex62_unowned_bytes|regex62_inline_data_required'):
            walk(b'\xc3\x00\x00')                                                         # unreferenced tail
        # unreferenced bytes after the last instruction are no data of the body: it ends at the ret (ordinary walk)
        self.assertEqual(CJ.bounded(FakePE(constants={A: b'\xc3\x00\x00'}), A, A + 3, HANDLER)[0], b'\xc3')

    def test_referenced_tail(self):
        body = b'\xb8' + struct.pack('<I', A + 6) + b'\xc3\x07\x00'                     # mov eax, offset @@d; ret; @@d
        code, shape = walk(body, relocs=(A + 1,))
        self.assertEqual((code, shape['data']), (body, [[6, 2]]))
        with self.assertRaisesRegex(LinkFailure, 'regex62_inline_data_required'):
            walk(body[:6], relocs=(A + 1,))   # the referenced byte is beyond the bound: no data in the body

    def test_replay_refuses_changes(self):
        native_pe = FakePE(relocs=(B + 7,), constants={B: zero(B)})
        compiled = FakePE(relocs=(A + 7,), constants={A: zero(A)})
        receipt = roundtrip(D.prove(zero(A), A, compiled, zero(B), B, native_pe, {}))
        with self.assertRaisesRegex(LinkFailure, 'inline_data_profile_version'):
            D.replay(zero(A), A, compiled, B, dict(receipt, cfg_profile=CJ.PROFILE))
        moved = zero(A, A + 6)          # @@h instead of @@zeroByte: the field now names an instruction
        changed = FakePE(relocs=(A + 7,), constants={A: moved})
        with self.assertRaisesRegex(LinkFailure, 'compiled_body_changed'):
            D.replay(moved, A, changed, B, receipt)
        with self.assertRaisesRegex(LinkFailure, 'edited_address_operands_changed'):
            D.replay(moved, A, changed, B, receipt, allow_changes=True)

    def test_ordinary_bodies_stay_with_their_profiles(self):
        with self.assertRaisesRegex(LinkFailure, 'regex62_inline_data_required'):
            walk(bytes.fromhex('85c07401c333c0c3'))
        self.assertEqual(d7_basm_bounds.bounded(FakePE(constants={A: b'\x33\xc0\xc3'}), A, A + 3, HANDLER)[0],
                         b'\x33\xc0\xc3')


if __name__ == '__main__':
    unittest.main()
