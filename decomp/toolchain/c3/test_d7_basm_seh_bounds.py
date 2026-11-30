"""d7-basm-seh-bounds-v1: explicit fs: SEH-chain / TIB accesses in BASM bodies, exact and nothing else."""
import hashlib
from pathlib import Path
import unittest

from address_link import LinkFailure, load_pe, prove_body, sha, decode
from test_address_link import FakePE
import d7_basm_bounds
import d7_basm_seh_bounds as S

ROOT = Path(__file__).resolve().parents[3]
EXE = ROOT / 'decomp/game-g/cossacks.exe'
ASM = 'unit U; interface procedure P; implementation procedure P; asm\n  nop\nend;\nend.'
PASCAL = 'unit U; interface procedure P; implementation procedure P; begin\nend;\nend.'
A, B = 0x401000, 0x402000
# xor edx,edx; mov ecx,fs:[edx]; mov fs:[edx],eax; ret  (SetExceptionHandler's chain swap)
SWAP = bytes.fromhex('33d2648b0a648902c3')


def walk(code, relocs=()):
    pe = FakePE(relocs=relocs, constants={A: code})
    return S.bounded(pe, A, A + len(code), 0x404d1c)


class SehShapes(unittest.TestCase):
    def test_pinned_sources(self):
        self.assertEqual(hashlib.sha256(S.BASM_FILE.read_bytes()).hexdigest(), S.BASM_SHA256)
        self.assertEqual(Path(d7_basm_bounds.__file__).resolve(), S.BASM_FILE)

    def test_admitted_forms(self):
        for hexcode, fs in (('33d2648b0a648902c3', [[2, '648b0a'], [5, '648902']]),
                            ('648f0500000000c3', [[0, '648f0500000000']]),          # pop dword ptr fs:[0]
                            ('64ff30c3', [[0, '64ff30']]),                          # push dword ptr fs:[eax]
                            ('648b152c0000008b0482c3', [[0, '648b152c000000']]),   # mov edx, fs:[0x2c] (tlsArray)
                            ('33c9648921c3', [[2, '648921']])):                    # mov fs:[ecx], esp
            with self.subTest(code=hexcode):
                code, shape = walk(bytes.fromhex(hexcode))
                self.assertEqual(code, bytes.fromhex(hexcode))
                self.assertEqual(shape['profile'], S.PROFILE)
                self.assertEqual(shape['seh_fs'], fs)

    def test_refused_forms(self):
        for hexcode in ('33d2658b0ac3',        # gs:
                        '64a100104000c3',      # mov eax, fs:[0x401000]: an image address
                        '64a100100000c3',      # fs:[0x1000]: beyond the TIB window
                        '648b0490c3',          # mov eax, fs:[eax+edx*4]: index register
                        '64ff1500000000c3',    # call fs:[0]: control transfer
                        '640102c3',            # add fs:[edx], eax: arithmetic
                        '64c70200000000c3',    # mov dword ptr fs:[edx], imm: non-register source
                        '64648b0ac3',          # doubled prefix
                        '64668b0ac3',          # operand-size prefix after fs
                        '66648b0ac3',          # fs after operand-size prefix
                        '2e8b0ac3'):           # cs: override
            with self.subTest(code=hexcode), self.assertRaisesRegex(LinkFailure, 'regex62_unregistered_segment'):
                walk(bytes.fromhex(hexcode))
        with self.assertRaisesRegex(LinkFailure, 'regex62_no_seh_fs_access'):  # no fs access at all: not this profile
            walk(bytes.fromhex('33c0c3'))

    def test_relocated_displacement_is_refused(self):
        code = bytes.fromhex('64a100000000c3')     # mov eax, fs:[0] but its displacement carries a relocation
        walk(code)
        with self.assertRaisesRegex(LinkFailure, 'regex62_unregistered_segment'):
            walk(code, relocs=(A + 2,))


class SehProof(unittest.TestCase):
    def test_prove_and_replay(self):
        native = FakePE(constants={B: SWAP})
        compiled = FakePE(constants={A: SWAP})
        patches = S.prove(SWAP, A, compiled, SWAP, B, native, {}, source=ASM, routine='P')
        self.assertEqual(patches, [])
        proof = dict(compiled_sha256=sha(SWAP), native_sha256=sha(SWAP), native_va=B, compiled_va=A, size=len(SWAP),
                     instruction_sizes=[i.size for i in decode(SWAP, A)], patches=patches)
        self.assertEqual(S.replay(SWAP, A, compiled, B, proof), SWAP)

    def test_one_changed_byte(self):
        other = bytes.fromhex('33d2648b0b648902c3')   # mov ecx, fs:[ebx]
        with self.assertRaisesRegex(LinkFailure, 'seh_fs_accesses_differ'):
            S.prove(SWAP, A, FakePE(), other, B, FakePE(), {}, source=ASM, routine='P')
        moved = bytes.fromhex('33d2648b0a90648902')   # same accesses, other offset
        with self.assertRaisesRegex(LinkFailure, 'seh_fs_accesses_differ'):
            S.prove(SWAP, A, FakePE(), moved, B, FakePE(), {}, source=ASM, routine='P')
        changed = bytes.fromhex('33c0648b0a648902c3')  # a non-FS byte differs: the strict prove_body refuses
        with self.assertRaisesRegex(LinkFailure, 'non_address_bytes_differ'):
            S.prove(SWAP, A, FakePE(), changed, B, FakePE(), {}, source=ASM, routine='P')

    def test_only_basm_routines(self):
        with self.assertRaisesRegex(LinkFailure, 'seh_fs_not_basm_routine'):
            S.prove(SWAP, A, FakePE(), SWAP, B, FakePE(), {}, source=PASCAL, routine='P')
        with self.assertRaisesRegex(LinkFailure, 'seh_fs_not_basm_routine'):
            S.prove(SWAP, A, FakePE(), SWAP, B, FakePE(), {}, source=ASM, routine='Q')
        self.assertTrue(S.basm_routine('unit U; interface implementation function T.F(var X: Integer; const Y: Byte): '
                                       'Integer; stdcall; { begin } asm\nend;\nend.', 'T.F'))
        self.assertFalse(S.basm_routine('unit U; interface implementation function F(X: Integer): Integer;\n'
                                        'var Y: Integer; begin asm nop end; end;\nend.', 'F'))

    def test_plain_prove_body_never_saw_a_relocated_fs_field(self):
        # the admitted operands carry no address field: prove_body compares them as ordinary bytes
        self.assertEqual(prove_body(SWAP, A, FakePE(), SWAP, B, FakePE(), {}), [])


@unittest.skipUnless(EXE.is_file(), 'native image not present')
class NativeTargets(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.pe = load_pe(EXE.read_bytes())

    def test_rtl_seh_routines(self):
        for va, size, fs in ((0x404F58, 29, [[5, '648b0a'], [8, '648902']]),                 # SetExceptionHandler
                             (0x404F78, 40, [[11, '648b0a'], [20, '648902']]),               # UnsetExceptionHandler
                             (0x40537C, 54, [[16, '648b11'], [20, '648921'], [45, '64890a']]),  # ThreadWrapper
                             (0x404E00, 21, [[13, '648902']]),                               # _TryFinallyExit
                             (0x4048EC, 41, [[16, '648b1a'], [34, '64890a']]),               # _ClassCreate (to ret)
                             (0x407D4C, 64, [[15, '648b152c000000']])):                      # SysInit._GetTls
            with self.subTest(va=hex(va)):
                code, shape = S.bounded(self.pe, va, va + size, 0x404d1c)
                self.assertEqual((len(code), shape['seh_fs']), (size, fs))
                self.assertEqual(S.seh_instructions(code, va, self.pe), fs)

    def test_handlers_still_refused_for_their_indirect_jumps(self):
        for va, size in ((0x404A68, 298), (0x404B94, 390)):
            with self.subTest(va=hex(va)), self.assertRaisesRegex(LinkFailure, 'indirect_jump_or_call'):
                S.bounded(self.pe, va, va + size, 0x404d1c)


if __name__ == '__main__':
    unittest.main()
