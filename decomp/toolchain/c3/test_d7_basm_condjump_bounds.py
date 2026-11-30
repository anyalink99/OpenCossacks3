"""d7-basm-condjump-bounds-v1: a BASM conditional jump into another routine's entry, bound like a tail jmp/call target."""
import hashlib
import json
from pathlib import Path
import struct
from types import SimpleNamespace as NS
import unittest

from address_link import LinkFailure, decode, load_pe, prove_body, replay_link, sha
from test_address_link import FakePE
import d7_basm_bounds
import d7_basm_condjump_bounds as C

ROOT = Path(__file__).resolve().parents[3]
EXE = ROOT / 'decomp/game-g/cossacks.exe'
HANDLER = 0x404D1C
DELTA = 0x200000  # the compiled copy of a native body lies here (inside ImagePE's code section)
# native BASM bodies whose only obstacle was a conditional jump into another routine (va, size, jcc target)
TARGETS = {
    0x4056C8: (68, 0x405454),    # System._LStrCat: JE _LStrAsg
    0x405B20: (21, None),        # System._NewWideString
    0x405B84: (36, None),        # System._WStrAsg
    0x405C3C: (35, None),        # System._WStrFromPWCharLen
    0x406134: (31, None),        # System._WStrAddRef
    0x407660: (48, None),        # System._IntfCast
    0x40570C: (115, 0x405454),   # System._LStrCat3: JE _LStrAsg
    0x4255B0: (43, 0x4254E8),    # Classes.TBits.SetBit: JL TBits.Error
    0x4255DC: (21, 0x4254E8),    # Classes.TBits.GetBit: JAE TBits.Error
    0x413F2C: (87, 0x413E00),    # FastMove Backwards_MMX: JL Backwards_IA32
    0x4141F4: (65, None),        # FastMove Backwards_SSE
    0x4144EC: (74, None),        # FastMove Backwards_SSE2
}
_NATIVE = None


def native():
    global _NATIVE
    if _NATIVE is None:
        _NATIVE = load_pe(EXE.read_bytes())
    return _NATIVE


class ImagePE(FakePE):
    """A compiled image laid out like the game: code section 0x401000..0x8F2000 (executable), data above it."""
    def __init__(self, relocs=(), constants=None):
        super().__init__(relocs, constants)
        self.sections = [NS(VirtualAddress=0x1000, Misc_VirtualSize=0x4F1000, SizeOfRawData=0x4F1000,
                            Characteristics=0x60000020),
                         NS(VirtualAddress=0x4F2000, Misc_VirtualSize=0x70E000, SizeOfRawData=0x70E000,
                            Characteristics=0xC0000040)]


def shifted(va, code, shape, delta=DELTA):
    """A compiled copy of a native body at va+delta: internal absolute fields and data cells move with it, external
    absolute fields keep their target (bound to itself), relative branches to other routines are re-encoded."""
    out, relocs, bindings = bytearray(code), [], {}
    ends = {o + k: o + s for o, s in shape['instructions'] for k in range(s)}
    cells = [dict(offset=c, width=4, target=struct.unpack_from('<I', code, c)[0], relative=False)
             for c in shape.get('cells', [])]
    for f in list(shape['fields']) + cells:
        target, internal = f['target'], va <= f['target'] < va + len(code)
        if f['relative']:
            if internal:
                continue
            value, bindings[target] = target - (va + delta + ends[f['offset']]), target
        else:
            value = target + delta if internal else target
            if not internal:
                bindings[target] = target
            relocs.append(va + delta + f['offset'])
        out[f['offset']:f['offset'] + f['width']] = (value & ((1 << 8 * f['width']) - 1)).to_bytes(f['width'], 'little')
    return bytes(out), relocs, bindings


def link_proof(code, at, raw, va, patches):
    return json.loads(json.dumps(dict(compiled_sha256=sha(code), native_sha256=sha(raw), native_va=va, compiled_va=at,
                                      size=len(code), instruction_sizes=[i.size for i in decode(code, at)],
                                      patches=patches, compiled_finally_handlers=[])))


class Pins(unittest.TestCase):
    def test_pinned_sources(self):
        self.assertEqual(hashlib.sha256(C.BASM_FILE.read_bytes()).hexdigest(), C.BASM_SHA256)
        self.assertEqual(Path(d7_basm_bounds.__file__).resolve(), C.BASM_FILE)
        self.assertEqual(hashlib.sha256(C.SOURCE.read_bytes()).hexdigest(), C.SOURCE_SHA256)
        text = C.source_text()
        self.assertIn("PROFILE = 'd7-basm-condjump-bounds-v1'", text)
        self.assertEqual(text.count('CONDJUMP'), 1)


class RealTargets(unittest.TestCase):
    def test_basm_bounds_refuse_and_condjump_walks_whole_row(self):
        n = native()
        for va, (size, _) in TARGETS.items():
            with self.subTest(va=hex(va)):
                with self.assertRaisesRegex(LinkFailure, 'regex62_external_jump'):
                    d7_basm_bounds.bounded(n, va, va + size, HANDLER)
                code, shape = C.bounded(n, va, va + size, HANDLER)
                self.assertEqual(len(code), size)
                self.assertEqual(shape['profile'], C.PROFILE)

    def test_prove_and_replay_against_a_relocated_copy(self):
        n = native()
        for va, (size, target) in TARGETS.items():
            with self.subTest(va=hex(va)):
                raw, shape = C.bounded(n, va, va + size, HANDLER)
                code, relocs, bindings = shifted(va, raw, shape)
                at = va + DELTA
                compiled = ImagePE(relocs, {at: code})
                self.assertEqual(C.bounded(compiled, at, at + size, HANDLER)[0], code)
                patches = prove_body(code, at, compiled, raw, va, n, bindings, finally_handlers=[HANDLER])
                if target is not None:
                    jcc = [p for p in patches if p['native_target'] == target and p['relative']]
                    self.assertTrue(jcc and all(p['evidence'] == 'pinned_symbol_binding' for p in jcc))
                proof = link_proof(code, at, raw, va, patches)
                self.assertEqual(replay_link(code, at, compiled, va, proof), raw)
                self.assertEqual(C.replay(code, at, compiled, va, dict(proof, cfg_profile=C.PROFILE)), raw)

    def test_wrong_or_missing_binding_of_the_jcc_target(self):
        n = native()
        va, (size, target) = 0x4255DC, TARGETS[0x4255DC]   # TBits.GetBit: jae TBits.Error
        raw, shape = C.bounded(n, va, va + size, HANDLER)
        code, relocs, bindings = shifted(va, raw, shape)
        compiled = ImagePE(relocs, {va + DELTA: code})
        for wrong in ({}, {target: target + 4}, {target + 4: target}):
            with self.subTest(bindings=wrong), self.assertRaisesRegex(LinkFailure, 'unresolved_address_identity'):
                prove_body(code, va + DELTA, compiled, raw, va, n, wrong, finally_handlers=[HANDLER])

    def test_one_changed_byte(self):
        n = native()
        va, (size, _) = 0x4056C8, TARGETS[0x4056C8]
        raw, shape = C.bounded(n, va, va + size, HANDLER)
        code, relocs, bindings = shifted(va, raw, shape)
        bad = bytearray(code)
        bad[0] ^= 0x01                      # test edx,edx -> test dl,dl
        compiled = ImagePE(relocs, {va + DELTA: bytes(bad)})
        with self.assertRaisesRegex(LinkFailure, 'non_address_bytes_differ'):
            prove_body(bytes(bad), va + DELTA, compiled, raw, va, n, bindings, finally_handlers=[HANDLER])


A = 0x401000


def walk(code, relocs=()):
    pe = FakePE(relocs=relocs, constants={A: code})
    return C.bounded(pe, A, A + len(code), HANDLER)


def jcc(op, target, at=A):
    return bytes([0x0F, op]) + struct.pack('<i', target - (at + 6))


class Synthetic(unittest.TestCase):
    def test_admitted_forms(self):
        for op in range(0x80, 0x90):            # jo .. jg rel32 to another routine in the code section
            code = jcc(op, 0x403000) + b'\xc3'
            with self.subTest(op=hex(op)):
                self.assertEqual(walk(code)[0], code)
        code = b'\x85\xc0\x74\x7f' + b'\xc3' * 0x7f + b'\xc3'   # je rel8 past the body (another routine nearby)
        self.assertEqual(walk(code[:5])[0], code[:5])

    def test_refused_forms(self):
        for code in (jcc(0x84, 0x406100) + b'\xc3',            # je into the data section
                     jcc(0x84, 0x300000) + b'\xc3',            # je outside the image
                     bytes.fromhex('7580c3'),                  # jne rel8 below the code section
                     bytes.fromhex('e305c3')):                 # jecxz past the body: not a routine-leaving jcc
            with self.subTest(code=code.hex()), self.assertRaisesRegex(LinkFailure, 'regex62_external_jump'):
                walk(code)
        # loop is not a jump in this walk: its external target stays a refused image immediate
        with self.assertRaisesRegex(LinkFailure, 'regex62_unrelocated_image_immediate'):
            walk(bytes.fromhex('e205c3'))

    def test_fall_through_is_walked(self):
        # je other; <garbage that does not decode as an admitted opcode>: the fall-through is part of the body
        with self.assertRaisesRegex(LinkFailure, 'regex62_(opcode|decode)'):
            walk(jcc(0x84, 0x403000) + b'\x0f\x0b')            # ud2 after the jcc


if __name__ == '__main__':
    unittest.main()
