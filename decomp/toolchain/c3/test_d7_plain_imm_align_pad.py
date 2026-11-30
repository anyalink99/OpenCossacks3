"""d7-basm-align-pad-v1: alignment filler between BASM code chunks, exact and nothing else."""
import hashlib
from pathlib import Path
import unittest

import address_link
from address_link import LinkFailure, load_pe
from test_address_link import FakePE
import d7_plain_imm_align_pad as AP

ROOT = Path(__file__).resolve().parents[3]
EXE = ROOT / 'decomp/game-g/cossacks.exe'
A, B = 0x401000, 0x402000
ASM = 'unit U; interface procedure P; implementation procedure P; asm\n  nop\nend;\nend.'
PASCAL = 'unit U; interface procedure P; implementation procedure P; begin\nend;\nend.'
# je L; ret; nop; L: inc eax; ret   (L = start + 4, an aligned branch target after a ret)
PAD = bytes.fromhex('7402' 'c3' '90' '40' 'c3')


def pe(code, at=A):
    return FakePE(constants={at: code})


def walk(code, at=A):
    return AP.bounded(pe(code, at), at, at + len(code), 0x404d1c)


class Pins(unittest.TestCase):
    def test_pinned_sources(self):
        self.assertEqual(hashlib.sha256(AP.LINK.read_bytes()).hexdigest(), AP.LINK_SHA256)
        self.assertEqual(hashlib.sha256(AP.PI.SOURCE.read_bytes()).hexdigest(), AP.PI.SOURCE_SHA256)

    def test_the_accepted_checks_refuse_padding(self):
        import d7_basm_bounds
        with self.assertRaisesRegex(LinkFailure, 'regex62_unowned_bytes'):
            d7_basm_bounds.bounded(pe(PAD), A, A + len(PAD), 0x404d1c)
        with self.assertRaisesRegex(LinkFailure, 'unreachable_body_bytes'):
            address_link.prove_body(PAD, A, pe(PAD), PAD, B, pe(PAD, B), {})


class Walk(unittest.TestCase):
    def test_admitted_fillers(self):
        code, shape = walk(PAD)
        self.assertEqual((code, shape['padding'], shape['profile']), (PAD, [[3, 1]], AP.BOUNDS_PROFILE))
        for hexcode, padding in (('eb02' '8bc0' '40c3', [[2, 2]]),              # jmp L; mov eax,eax; L:
                                 ('eb02' '89c0' '40c3', [[2, 2]]),
                                 ('e903000000' '8d4000' '40c3', [[5, 3]]),    # lea eax,[eax+0]
                                 ('e903000000' '8d7600' '40c3', [[5, 3]]),    # lea esi,[esi+0]
                                 ('33c0' 'eb04' '8d742600' '40c3', [[4, 4]]),  # lea esi,[esi+eiz+0]
                                 ('7406' 'c3' '90' '8bc0' '90' '90' '40c3', [[3, 1], [4, 2], [6, 1], [7, 1]])):
            with self.subTest(code=hexcode):
                code = bytes.fromhex(hexcode)
                self.assertEqual(walk(code)[1]['padding'], padding)

    def test_refused_shapes(self):
        for hexcode, why in (('7402c3cc40c3', 'int3 is no recognised filler'),
                             ('7401c39040c3', 'the gap does not end at the branch target'),
                             ('7403c39040c3', 'target inside the gap'),
                             ('33c0eb10' + '90' * 16 + '40c3', 'sixteen filler bytes')):
            with self.subTest(why=why), self.assertRaises(LinkFailure):
                walk(bytes.fromhex(hexcode))
        with self.assertRaisesRegex(LinkFailure, 'regex62_unowned_bytes'):   # target not 4-aligned (body at +1)
            walk(PAD, A + 1)
        # no branch targets the instruction after the gap: c3 90 40 c3 (the inc is unreachable)
        with self.assertRaises(LinkFailure):
            walk(bytes.fromhex('c3' '90' '40c3'))
        # the filler is reached by fall-through: nothing to admit, not this profile
        with self.assertRaisesRegex(LinkFailure, 'regex62_no_alignment_padding'):
            walk(bytes.fromhex('7402' '40' '90' '40c3'))

    def test_admitted_padding_is_no_cfg_node(self):
        # a branch into the filler itself: the filler is then a walked instruction, no gap, no padding
        with self.assertRaisesRegex(LinkFailure, 'regex62_no_alignment_padding'):
            walk(bytes.fromhex('7401' 'c3' '90' 'c3'))


class Prove(unittest.TestCase):
    def test_prove_and_replay(self):
        patches = AP.prove(PAD, A, pe(PAD), PAD, B, pe(PAD, B), {}, source=ASM, routine='P')
        proof = dict(cfg_profile=AP.PROFILE, compiled_sha256=address_link.sha(PAD), native_sha256=address_link.sha(PAD),
                     native_va=B, compiled_va=A, size=len(PAD), instruction_sizes=[2, 1, 1, 1, 1], patches=patches)
        self.assertEqual(AP.replay(PAD, A, pe(PAD), B, proof), PAD)
        with self.assertRaisesRegex(LinkFailure, 'align_pad_profile_changed'):
            AP.replay(PAD, A, pe(PAD), B, dict(proof, cfg_profile='d7-basm-bounds-v1'))

    def test_prove_requires_an_asm_routine(self):
        with self.assertRaisesRegex(LinkFailure, 'align_pad_not_basm_routine'):
            AP.prove(PAD, A, pe(PAD), PAD, B, pe(PAD, B), {}, source=PASCAL, routine='P')

    def test_prove_refuses_different_filler(self):
        one = bytes.fromhex('eb02' '8bc0' '40c3')
        other = bytes.fromhex('eb02' '89c0' '40c3')   # same size, one changed byte
        with self.assertRaisesRegex(LinkFailure, 'align_pad_padding_differs'):
            AP.prove(one, A, pe(one), other, B, pe(other, B), {}, source=ASM, routine='P')

    def test_prove_refuses_padding_on_one_side(self):
        other = bytes.fromhex('7402' 'c3' 'cc' '40' 'c3')
        with self.assertRaisesRegex(LinkFailure, 'align_pad_padding_differs'):
            AP.prove(PAD, A, pe(PAD), other, B, pe(other, B), {}, source=ASM, routine='P')


@unittest.skipUnless(EXE.is_file(), 'game image not present')
class RealTargets(unittest.TestCase):
    def test_fastmm_medium_bins(self):
        n = load_pe(EXE.read_bytes())
        for va, size, padding in ((0x40962C, 62, [[15, 1]]), (0x40966C, 96, [[50, 1], [51, 1]])):
            with self.subTest(va=hex(va)):
                code, shape = AP.bounded(n, va, va + size, 0x404d1c)
                self.assertEqual((len(code), shape['padding']), (size, padding))
                patches = AP.prove(code, va, n, code, va, n, {t: t for t in self._targets(code, va, n)},
                                   source=ASM, routine='P')
                self.assertTrue(patches)

    @staticmethod
    def _targets(code, va, n):
        return {f.target for f in address_link.address_fields(address_link.decode(code, va), va, n)}


if __name__ == '__main__':
    unittest.main()
