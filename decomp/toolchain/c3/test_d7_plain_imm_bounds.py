"""d7-plain-imm-*-bounds-v1: unrelocated image-range constants and loop* branches, exact and nothing else."""
import hashlib
from pathlib import Path
import unittest

import address_link
from address_link import LinkFailure, load_pe
from test_address_link import FakePE
import d7_plain_imm_bounds as P

ROOT = Path(__file__).resolve().parents[3]
EXE = ROOT / 'decomp/game-g/cossacks.exe'
A, B = 0x401000, 0x402000
K = 0x403000                       # a constant inside FakePE's image range
MOVK = bytes.fromhex('ba00304000')  # mov edx, 0x403000
LOOP = bytes.fromhex('b905000000' '40' 'e2fd' 'c3')   # mov ecx,5; L: inc eax; loop L; ret


def pe(code, at=A, relocs=()):
    return FakePE(relocs=relocs, constants={at: code})


class PinsAndOldWalks(unittest.TestCase):
    def test_pinned_sources(self):
        for name, digest in P.PINS.items():
            self.assertEqual(hashlib.sha256((P.HERE / name).read_bytes()).hexdigest(), digest)
        self.assertEqual(hashlib.sha256(P.SOURCE.read_bytes()).hexdigest(), P.SOURCE_SHA256)
        self.assertEqual(hashlib.sha256(P.FRAMES.read_bytes()).hexdigest(), P.FRAMES_SHA256)

    def test_the_accepted_walks_refuse_these_bodies(self):
        import d7_btr_bounds, d7_basm_bounds, d7_frames_bounds_v3
        code = MOVK + b'\xc3'
        with self.assertRaisesRegex(LinkFailure, 'regex62_unrelocated_image_immediate'):
            d7_btr_bounds.bounded(pe(code), A, A + len(code), 0x404d1c)
        with self.assertRaisesRegex(LinkFailure, 'graph_unrelocated_image_immediate'):
            d7_frames_bounds_v3.bounded(pe(code), A, A + len(code), (0x404d1c,))
        with self.assertRaisesRegex(LinkFailure, 'regex62_unrelocated_image_immediate'):
            d7_basm_bounds.bounded(pe(LOOP), A, A + len(LOOP), 0x404d1c)


class PlainImmediates(unittest.TestCase):
    def test_admitted_in_all_three_walks(self):
        code = MOVK + b'\xc3'
        for walk in (lambda p: P.bounded(p, A, A + 6, 0x404d1c), lambda p: P.bounded_basm(p, A, A + 6, 0x404d1c),
                     lambda p: P.bounded_frames(p, A, A + 6, (0x404d1c,))):
            result = walk(pe(code))
            self.assertEqual(result[0], code)
            self.assertEqual(result[-1]['plain_immediates'], [[1, 4, K]])
        self.assertEqual(P.bounded_any(pe(code), A, A + 6, 0x404d1c)[1], P.PROFILE)

    def test_field_store_and_push_forms(self):
        for hexcode, offset in (('c7868800000000304000c3', 6),   # mov dword ptr [esi+0x88], 0x403000
                                ('6800304000c3', 1),             # push 0x403000
                                ('3d00304000c3', 1)):            # cmp eax, 0x403000
            code = bytes.fromhex(hexcode)
            with self.subTest(code=hexcode):
                self.assertEqual(P.bounded(pe(code), A, A + len(code), 0x404d1c)[1]['plain_immediates'],
                                 [[offset, 4, K]])

    def test_relocation_anywhere_in_the_instruction_refuses(self):
        # mov dword ptr [0x402000], 0x403000: the displacement is relocated, the immediate is not
        code = bytes.fromhex('c70500204000' '00304000' 'c3')
        with self.assertRaisesRegex(LinkFailure, 'regex62_unrelocated_image_immediate'):
            P.bounded(pe(code, relocs=(A + 2,)), A, A + len(code), 0x404d1c)
        with self.assertRaisesRegex(LinkFailure, 'graph_unrelocated_image_immediate'):
            P.bounded_frames(pe(code, relocs=(A + 2,)), A, A + len(code), (0x404d1c,))

    def test_relocated_immediate_stays_an_address_field(self):
        code = MOVK + b'\xc3'
        shape = P.bounded(pe(code, relocs=(A + 1,)), A, A + 6, 0x404d1c)[1]
        self.assertEqual(shape['plain_immediates'], [])
        self.assertEqual([f['offset'] for f in shape['fields']], [1])

    def test_prove_same_constant(self):
        code = MOVK + b'\xc3'
        self.assertEqual(P.prove(code, A, pe(code), code, B, pe(code, B), {}), [])

    def test_prove_refuses_one_changed_byte(self):
        code, other = MOVK + b'\xc3', bytes.fromhex('ba01304000c3')
        with self.assertRaisesRegex(LinkFailure, 'plain_imm_immediates_differ'):
            P.prove(code, A, pe(code), other, B, pe(other, B), {})

    def test_prove_refuses_relocated_on_one_side(self):
        code = MOVK + b'\xc3'
        with self.assertRaisesRegex(LinkFailure, 'plain_imm_immediates_differ'):
            P.prove(code, A, pe(code), code, B, pe(code, B, relocs=(B + 1,)), {})
        with self.assertRaisesRegex(LinkFailure, 'plain_imm_immediates_differ'):
            P.prove(code, A, pe(code, relocs=(A + 1,)), code, B, pe(code, B), {})

    def test_prove_refuses_when_nothing_is_admitted(self):
        code = bytes.fromhex('b801000000c3')
        with self.assertRaisesRegex(LinkFailure, 'plain_imm_nothing_admitted'):
            P.prove(code, A, pe(code), code, B, pe(code, B), {})

    def test_replay(self):
        code = MOVK + b'\xc3'
        patches = P.prove(code, A, pe(code), code, B, pe(code, B), {})
        proof = dict(compiled_sha256=address_link.sha(code), native_sha256=address_link.sha(code), native_va=B,
                     compiled_va=A, size=len(code), instruction_sizes=[5, 1], patches=patches)
        self.assertEqual(P.replay(code, A, pe(code), B, proof), code)


class Loops(unittest.TestCase):
    def test_loop_is_walked_as_a_branch(self):
        code, shape = P.bounded_basm(pe(LOOP), A, A + len(LOOP), 0x404d1c)
        self.assertEqual(code, LOOP)
        self.assertEqual(shape['plain_immediates'], [])
        self.assertEqual(P.loop_targets(LOOP, A), [[6, 5]])

    def test_loop_outside_the_body_is_refused(self):
        code = bytes.fromhex('e210c3')
        with self.assertRaisesRegex(LinkFailure, 'regex62_external_jump'):
            P.bounded_basm(pe(code), A, A + len(code), 0x404d1c)

    def test_loop_into_an_instruction_is_refused(self):
        code = bytes.fromhex('b905000000' 'e2fa' 'c3')   # loop to A+1, inside the mov
        with self.assertRaises(LinkFailure):
            P.bounded_basm(pe(code), A, A + len(code), 0x404d1c)
        with self.assertRaisesRegex(LinkFailure, 'plain_imm_loop_target'):
            P.loop_targets(code, A)

    def test_prove_loops(self):
        self.assertEqual(P.prove(LOOP, A, pe(LOOP), LOOP, B, pe(LOOP, B), {}), [])
        one = bytes.fromhex('b905000000' '40' '40' 'e2fc' 'c3')     # loop to the first inc
        other = bytes.fromhex('b905000000' '40' '40' 'e2fd' 'c3')   # loop to the second inc: one changed byte
        self.assertEqual(P.bounded_basm(pe(other), A, A + len(other), 0x404d1c)[0], other)
        with self.assertRaisesRegex(LinkFailure, 'plain_imm_loops_differ'):
            P.prove(one, A, pe(one), other, B, pe(other, B), {})


@unittest.skipUnless(EXE.is_file(), 'game image not present')
class RealTargets(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.n = load_pe(EXE.read_bytes())

    def test_targets(self):
        for va, size, profile, plain in ((0x8CC0EC, 495, P.PROFILE, [[145, 4, 0x800000]]),
                                         (0x8CBD1C, 599, P.PROFILE, [[527, 4, 0x800000]]),
                                         (0x8CB914, 800, P.PROFILE, [[728, 4, 0x800000]]),
                                         (0x8C5618, 293, P.FRAMES_PROFILE, [[211, 4, 0x800000]]),
                                         (0x571128, 75, P.FRAMES_PROFILE, [[45, 4, 0x500000]]),
                                         (0x40673C, 120, P.BASM_PROFILE, []),
                                         (0x4067B8, 122, P.BASM_PROFILE, [])):
            with self.subTest(va=hex(va)):
                code, prof, shape = P.bounded_any(self.n, va, va + size, 0x404d1c)
                self.assertEqual((len(code), prof, shape['plain_immediates']), (size, profile, plain))

    def test_one_changed_native_byte(self):
        va, size = 0x571128, 75
        raw = address_link.image_bytes(self.n, va, size)
        bad = bytearray(raw)
        bad[45 + 2] ^= 1   # 0x500000 -> 0x510000 at the same offset
        with self.assertRaisesRegex(LinkFailure, 'plain_imm_immediates_differ'):
            P.prove(raw, va, self.n, bytes(bad), va, pe(bytes(bad), va), {})


if __name__ == '__main__':
    unittest.main()
