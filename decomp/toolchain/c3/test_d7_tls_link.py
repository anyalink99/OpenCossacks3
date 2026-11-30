"""d7_tls_link (d7-threadvar-tls-v1 / d7-threadvar-tls-except-v1) on real game bodies.

The game image serves as both sides: a "compiled" body is the native body with its TLS displacements set to the probe
library's offsets (as the probe compiled them), its @GetTls call bound to the native routine. Positive cases must link
back to the native bytes; near misses (one changed byte, a wrong or missing binding, a non-injective mapping, an eax use
between call and access, a changed witness) must be refused.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_tls_link   (from decomp/toolchain/c3)
"""
import copy
from pathlib import Path
import struct
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
import address_link as AL  # noqa: E402
import d7_tls_link as T  # noqa: E402

ROOT = Path(__file__).resolve().parents[3]
N = AL.load_pe((ROOT / 'decomp/game-g/cossacks.exe').read_bytes())


class Identity(dict):
    """Bindings of the game image to itself: every other target is bound to the same address (both sides are the
    game image here); the TLS rule's own checks are what is tested."""

    def get(self, key, default=None):
        return dict.get(self, key, key)


BIND = Identity({T.GETTLS_NATIVE: T.GETTLS_NATIVE, 0x404D1C: 0x404D1C})
TLS0 = 0x90D000


def native(va, size):
    return AL.image_bytes(N, va, size)


def compiled(raw, va, offsets):
    """The native body with the displacement of each TLS site replaced (offsets: native -> compiled)."""
    out = bytearray(raw)
    for s in T.tls_sites(raw, va, {T.GETTLS_NATIVE}, N):
        out[s['offset']:s['offset'] + 4] = offsets[s['value']].to_bytes(4, 'little')
    return bytes(out)


def entry(compiled_offset, native_offset, symbol='U.V', witness_va=0x401000, slot_va=0x8F2000):
    return {compiled_offset: dict(symbol=symbol, native_offset=native_offset, native_va=TLS0 + native_offset,
                                  compiled_offset=compiled_offset, witness_va=witness_va, slot_va=slot_va)}


class WitnessImage(T._View):
    """The game image with a witness `call @GetTls; lea eax, [eax+D]; mov [slot], eax` written at 0x401000 and the
    store's relocation added (as the carrier's program body has it)."""

    def __init__(self, d, slot=0x8F2000, body_va=None, body=None):
        at = 0x401000
        code = (b'\xe8' + struct.pack('<i', T.GETTLS_NATIVE - (at + 5)) + b'\x8d\x80' + struct.pack('<I', d)
                + b'\xa3' + struct.pack('<I', slot))
        super().__init__(N, at, code)
        self._body = (body_va - N.OPTIONAL_HEADER.ImageBase, body) if body is not None else None
        self._c3_relocation_types = dict(AL.relocation_types(N))
        self._c3_relocation_types[at + 12] = 3
        self._c3_relocation_addresses = sorted(self._c3_relocation_types)

    def get_data(self, rva=0, length=None):
        data = bytearray(super().get_data(rva, length))
        if self._body:
            lo, body = self._body
            a, b = max(rva, lo), min(rva + len(data), lo + len(body))
            if a < b:
                data[a - rva:b - rva] = body[a - lo:b - lo]
        return bytes(data)


class Sites(unittest.TestCase):
    def test_native_sites(self):
        self.assertEqual([(s['offset'], s['value']) for s in T.tls_sites(native(0x4BFA1C, 12), 0x4BFA1C,
                                                                          {T.GETTLS_NATIVE}, N)], [(7, 0x10)])
        # an instruction between the call and the access that does not touch eax (mov edx, [ebp-4])
        sites = T.tls_sites(native(0x4C0464, 99), 0x4C0464, {T.GETTLS_NATIVE}, N)
        self.assertEqual([(s['instruction'] - s['call'], s['value']) for s in sites], [(8, 0x10)])
        self.assertEqual([s['value'] for s in T.tls_sites(native(0x8E5684, 112), 0x8E5684, {T.GETTLS_NATIVE}, N)],
                         [0x20, 0x24, 0x28])

    def test_eax_between_call_and_access_refused(self):
        # call @GetTls; mov edx, eax; mov eax, [edx+0x10]
        code = b'\xe8' + struct.pack('<i', T.GETTLS_NATIVE - 0x401005) + b'\x8b\xd0\x8b\x82\x10\x00\x00\x00\xc3'
        with self.assertRaisesRegex(AL.LinkFailure, 'tls_access_shape'):
            T.tls_sites(code, 0x401000, {T.GETTLS_NATIVE})

    def test_disp8_access_refused(self):
        code = b'\xe8' + struct.pack('<i', T.GETTLS_NATIVE - 0x401005) + b'\x8b\x40\x10\xc3'
        with self.assertRaisesRegex(AL.LinkFailure, 'tls_access_shape'):
            T.tls_sites(code, 0x401000, {T.GETTLS_NATIVE})

    def test_indexed_access_refused(self):
        code = b'\xe8' + struct.pack('<i', T.GETTLS_NATIVE - 0x401005) + b'\x8b\x84\x88\x10\x00\x00\x00\xc3'
        with self.assertRaisesRegex(AL.LinkFailure, 'tls_access_shape'):
            T.tls_sites(code, 0x401000, {T.GETTLS_NATIVE})


class Prove(unittest.TestCase):
    def prove(self, va, size, offsets, tls, **kw):
        raw = native(va, size)
        code = compiled(raw, va, offsets)
        return code, raw, T.prove(code, va, N, raw, va, N, Identity(BIND), tls, finally_handlers=[0x404D1C], **kw)

    def test_current_gl_context(self):
        code, raw, proof = self.prove(0x4BFA1C, 12, {0x10: 8}, entry(8, 0x10))
        self.assertNotEqual(code, raw)
        self.assertEqual(proof['cfg_profile'], T.PROFILE)
        self.assertEqual([(s['compiled_tls_offset'], s['native_tls_offset']) for s in proof['tls_sites']], [(8, 0x10)])
        self.assertEqual(proof['native_sha256'], AL.sha(raw))
        self.assertEqual(T.replay(code, 0x4BFA1C, WitnessImage(8), 0x4BFA1C, proof), raw)

    def test_finalization_three_threadvars(self):
        tls = {}
        for c, n in ((0x18, 0x20), (0x1C, 0x24), (0x20, 0x28)):
            tls.update(entry(c, n, 'U.V%x' % n))
        code, raw, proof = self.prove(0x8E5684, 112, {0x20: 0x18, 0x24: 0x1C, 0x28: 0x20}, tls)
        self.assertEqual(len(proof['tls_sites']), 3)

    def test_one_changed_byte_refused(self):
        raw = native(0x4BFA1C, 12)
        code = bytearray(compiled(raw, 0x4BFA1C, {0x10: 8}))
        code[6] = 0x98  # mov ebx, [eax+8] instead of mov eax, [eax+8]
        with self.assertRaises(AL.LinkFailure):
            T.prove(bytes(code), 0x4BFA1C, N, raw, 0x4BFA1C, N, Identity(BIND), entry(8, 0x10))

    def test_wrong_binding_refused(self):
        with self.assertRaisesRegex(AL.LinkFailure, 'tls_binding_differs'):
            self.prove(0x4BFA1C, 12, {0x10: 8}, entry(8, 0x14))

    def test_unbound_offset_refused(self):
        with self.assertRaisesRegex(AL.LinkFailure, 'tls_unbound_offset'):
            self.prove(0x4BFA1C, 12, {0x10: 8}, entry(0xC, 0x10))

    def test_unbound_gettls_refused(self):
        raw = native(0x4BFA1C, 12)
        with self.assertRaisesRegex(AL.LinkFailure, 'gettls_unbound'):
            T.prove(compiled(raw, 0x4BFA1C, {0x10: 8}), 0x4BFA1C, N, raw, 0x4BFA1C, N, {0x404D1C: 0x404D1C},
                    entry(8, 0x10))

    def test_non_injective_mapping_refused(self):
        # two compiled threadvars bound to the same native slot inside one body
        tls = {}
        tls.update(entry(0x18, 0x20, 'U.A'))
        tls.update(entry(0x1C, 0x20, 'U.B'))
        tls.update(entry(0x20, 0x28, 'U.C'))
        raw = native(0x8E5684, 112)
        code = bytearray(compiled(raw, 0x8E5684, {0x20: 0x18, 0x24: 0x1C, 0x28: 0x20}))
        raw2 = bytearray(raw)
        site = T.tls_sites(raw, 0x8E5684, {T.GETTLS_NATIVE}, N)[1]
        raw2[site['offset']:site['offset'] + 4] = (0x20).to_bytes(4, 'little')  # native reads slot 0x20 twice
        with self.assertRaisesRegex(AL.LinkFailure, 'tls_mapping_not_injective'):
            T.prove(bytes(code), 0x8E5684, N, bytes(raw2), 0x8E5684, N, Identity(BIND), tls,
                    finally_handlers=[0x404D1C])

    def test_body_without_site_refused(self):
        raw = native(0x4BFA54, 6)  # mov al, [global]; ret
        with self.assertRaisesRegex(AL.LinkFailure, 'tls_no_site'):
            T.prove(raw, 0x4BFA54, N, raw, 0x4BFA54, N, Identity(BIND), {})

    def test_except_frame(self):
        raw = native(0x4C0464, 99)
        code = compiled(raw, 0x4C0464, {0x10: 8})
        runtimes = {'finally': 0x404D1C, 'any': 0x404A68, 'typed': 0x404B94, 'done': 0x404DD0, 'raise': 0x404D7C,
                    'exit_finally': 0x404E00}
        proof = T.prove_except(code, 0x4C0464, N, raw, 0x4C0464, N, Identity(BIND), entry(8, 0x10),
                               compiled_runtimes=runtimes, native_runtimes=runtimes)
        self.assertEqual(proof['cfg_profile'], T.EXCEPT_PROFILE)
        image = WitnessImage(8, body_va=0x4C0464, body=code)
        self.assertEqual(T.replay(code, 0x4C0464, image, 0x4C0464, proof), raw)


class Replay(unittest.TestCase):
    def setUp(self):
        self.raw = native(0x4BFA1C, 12)
        self.code = compiled(self.raw, 0x4BFA1C, {0x10: 8})
        self.proof = T.prove(self.code, 0x4BFA1C, N, self.raw, 0x4BFA1C, N, Identity(BIND), entry(8, 0x10))

    def test_changed_witness_refused(self):
        with self.assertRaisesRegex(AL.LinkFailure, 'tls_witness_changed'):
            T.replay(self.code, 0x4BFA1C, WitnessImage(0xC), 0x4BFA1C, self.proof)

    def test_changed_compiled_offset_refused(self):
        code = compiled(self.raw, 0x4BFA1C, {0x10: 0xC})
        with self.assertRaisesRegex(AL.LinkFailure, 'compiled_body_changed'):
            T.replay(code, 0x4BFA1C, WitnessImage(8), 0x4BFA1C, self.proof)
        with self.assertRaisesRegex(AL.LinkFailure, 'tls_sites_changed'):
            T.replay(code, 0x4BFA1C, WitnessImage(8), 0x4BFA1C, self.proof, allow_changes=True)

    def test_other_profile_refused(self):
        proof = dict(copy.deepcopy(self.proof), cfg_profile='d7-near-finally-v1')
        with self.assertRaisesRegex(AL.LinkFailure, 'tls_profile_changed'):
            T.replay(self.code, 0x4BFA1C, WitnessImage(8), 0x4BFA1C, proof)


class Sources(unittest.TestCase):
    TEXT = ('unit X;\ninterface\nthreadvar\n  { c } dep_0090D018: AnsiString;\n  A, B: Integer;\n'
            'procedure P;\nimplementation\nthreadvar\n  Hidden: Integer;\nprocedure P; begin end;\nend.\n')

    def test_interface_threadvars(self):
        self.assertEqual(T.interface_threadvars(self.TEXT), ['dep_0090D018', 'A', 'B'])
        self.assertEqual(T.interface_threadvars('unit Y;\ninterface\nthreadvar\n  V: TObject;\nimplementation\nend.'),
                         ['V'])

    def test_declared(self):
        self.assertEqual(T.declared_threadvars({'X': self.TEXT}, {'X.B': 0x90D004}),
                         {'X.dep_0090D018': 0x90D018, 'X.B': 0x90D004})
        with self.assertRaisesRegex(AL.LinkFailure, 'tls_declared_binding_conflict'):
            T.declared_threadvars({'X': self.TEXT}, {'X.dep_0090D018': 0x90D01C})

    def test_witness_source(self):
        decl, body = T.witness_source(['X.A', 'Y.B'])
        self.assertEqual(decl, 'var TlsWitness0, TlsWitness1: array[0..0] of Pointer;')
        self.assertEqual(body, '  TlsWitness0[0] := @X.A;\n  TlsWitness1[0] := @Y.B;')

    def test_native_tls_and_gettls(self):
        self.assertEqual(T.native_tls(N), (0x90D000, 0x2C))
        self.assertEqual(T.gettls_identity(N, T.GETTLS_NATIVE, N, {T.GETTLS_IDR: {T.GETTLS_NATIVE}}),
                         T.GETTLS_NATIVE)
        with self.assertRaises(AL.LinkFailure):
            T.gettls_identity(N, 0x407D08, N)  # InitThreadTLS is not @GetTls
        with self.assertRaisesRegex(AL.LinkFailure, 'gettls_idr_identity'):
            T.gettls_identity(N, T.GETTLS_NATIVE, N, {T.GETTLS_IDR: {0x407D08}})


if __name__ == '__main__':
    unittest.main()
