"""d7_opcodes rule (d7-basm-opcodes-v1, d7-frames-opcodes-v1, d7-except-opcodes-v1, d7-guarded-case-opcodes-v1):
positive walks on the real native bodies, near misses that the rule must still refuse."""
from pathlib import Path
import unittest

import capstone

from address_link import LinkFailure, load_pe, relocation_types
import d7_opcodes as OPC

ROOT = Path(__file__).resolve().parents[3]
EXE = ROOT / 'decomp/game-g/cossacks.exe'
RT = {'finally': 0x404D1C, 'any': 0x404A68, 'typed': 0x404B94, 'done': 0x404DD0, 'raise': 0x404D7C,
      'exit_finally': 0x404E00}
_PE = {}


def native(patch=None):
    """The reference image; `patch` = {va: bytes} gives a separately loaded, patched copy."""
    if patch is None and 'n' in _PE:
        return _PE['n']
    data = bytearray(EXE.read_bytes())
    pe = load_pe(bytes(data))
    for va, new in (patch or {}).items():
        off = pe.get_offset_from_rva(va - pe.OPTIONAL_HEADER.ImageBase)
        data[off:off + len(new)] = new
    pe = load_pe(bytes(data))
    if patch is None:
        _PE['n'] = pe
    return pe


def one(code, at=0x401000):
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    return next(md.disasm(code, at, count=1), None)


class Admit(unittest.TestCase):
    def test_exact_encodings(self):
        rel = {}
        for code, cls in ((b'\xcc', 'exact'), (b'\xdb\xe2', 'exact'), (b'\xa4', 'string'), (b'\x66\xa5', 'string'),
                          (b'\xf3\xa4', 'string'), (b'\xf3\xa5', 'string'), (b'\x0f\xa3\xd0', 'bit'),
                          (b'\x0f\xab\xc3', 'bit'), (b'\x0f\xb3\xc3', 'bit'), (b'\x0f\xba\xe0\x05', 'bit'),
                          (b'\x0f\xba\xe8\x05', 'bit'), (b'\x0f\xba\xf0\x05', 'bit'), (b'\x0f\xa3\x51\x28', 'bit'),
                          (b'\x0f\x54\xc0', 'sse_logic'), (b'\x0f\x57\xc9', 'sse_logic'), (b'\x66\x0f\x54\xc0', 'sse_logic')):
            self.assertEqual(OPC.admit(one(code), rel), cls, code.hex())

    def test_near_misses(self):
        rel = {}
        for code in (b'\xcd\x03',              # int 3 in its two-byte form
                     b'\x9b\xdb\xe2',          # waiting fclex
                     b'\x26\xa4', b'\x64\xa4', b'\x2e\xa5', b'\x67\xa4',   # segment / address-size prefixed moves
                     b'\xf2\xa4', b'\xf3\x66\xa5',   # repne, rep movsw
                     b'\x64\x0f\xa3\x10',      # fs: bit test
                     b'\x0f\xbb\xc3',          # btc (not in the rule)
                     b'\x0f\xba\xf8\x05',      # btc imm
                     b'\xf3\x0f\x54\xc0',      # andps with a stray rep prefix
                     b'\x0f\x58\xc0',          # addps (arithmetic, not a logic op of the rule)
                     b'\xab', b'\xa6', b'\xac', b'\xe2\xfe', b'\x0f\x31'):
            ins = one(code)
            self.assertTrue(ins is None or OPC.admit(ins, rel) is None, code.hex())

    def test_absolute_memory_operand_needs_relocation(self):
        n = native()
        ins = one(bytes.fromhex('0fa30538288f00'), 0x40F4A3)   # bt [LeadBytes], eax in DateTimeToString
        self.assertEqual(OPC.admit(ins, relocation_types(n)), 'bit')
        self.assertIsNone(OPC.admit(ins, {}))
        self.assertIsNone(OPC.admit(one(bytes.fromhex('0f540538288f00'), 0x40F4A3), {}))


class Walks(unittest.TestCase):
    def test_int3_ordinary_body(self):
        import d7_basm_bounds, d7_opcodes_bounds
        n = native()
        with self.assertRaisesRegex(LinkFailure, 'regex62_opcode'):
            d7_basm_bounds.bounded(n, 0x8CEF64, 0x8CEF6A, 0x404D1C)
        code, shape = d7_opcodes_bounds.bounded(n, 0x8CEF64, 0x8CEF6A, 0x404D1C)
        self.assertEqual(code, bytes.fromhex('84c07401ccc3'))
        self.assertEqual(shape['profile'], 'd7-basm-opcodes-v1')
        bad = native({0x8CEF68: b'\xce'})   # into
        with self.assertRaisesRegex(LinkFailure, 'regex62_opcode'):
            d7_opcodes_bounds.bounded(bad, 0x8CEF64, 0x8CEF6A, 0x404D1C)

    def test_frames_bt_and_copy_tails(self):
        import d7_frames_bounds_v3, d7_opcodes_frames
        n = native()
        for va, size, missing in ((0x8A9310, 0x291, 'bt'), (0x84FC68, 0x7C, 'movsb')):
            with self.assertRaisesRegex(LinkFailure, 'graph_instruction_not_supported: ' + missing):
                d7_frames_bounds_v3.bounded(n, va, va + size, (0x404D1C,))
            code, _, shape = d7_opcodes_frames.bounded(n, va, va + size, (0x404D1C,))
            self.assertEqual(len(code), size)
            self.assertEqual(shape['profile'], 'd7-frames-opcodes-v1')
        # the movsb record-copy tail with an explicit es: override stays a segment reference
        bad = native({0x84FC9A: bytes.fromhex('26a4')})   # es: movsb (explicit override) in place of movsb; pop edi
        with self.assertRaises(LinkFailure):
            d7_opcodes_frames.bounded(bad, 0x84FC68, 0x84FCE4, (0x404D1C,))

    def test_except_bts(self):
        import d7_except_dead_tail_link, d7_opcodes_except
        n = native()
        with self.assertRaisesRegex(LinkFailure, 'opcode_bts'):
            d7_except_dead_tail_link.bounded(n, 0x42AC54, 0x42AC54 + 0xBC, RT)
        body, shape, ins, fields = d7_opcodes_except.bounded(n, 0x42AC54, 0x42AC54 + 0xBC, RT)
        self.assertEqual(len(body), 0xBA)
        # the paired proof and the replay (native against itself, every external field bound to itself)
        binds = {f.target: f.target for f in fields}
        proof = d7_opcodes_except.prove(body, 0x42AC54, n, body, 0x42AC54, n, binds,
                                        compiled_runtimes=RT, native_runtimes=RT)
        self.assertEqual(proof['cfg_profile'], 'd7-except-opcodes-v1')
        self.assertEqual(d7_opcodes_except.replay(body, 0x42AC54, n, 0x42AC54, proof), body)
        external = next(f.target for f in fields if not 0x42AC54 <= f.target < 0x42AC54 + len(body))
        with self.assertRaisesRegex(LinkFailure, 'unbound_operand'):
            d7_opcodes_except.prove(body, 0x42AC54, n, body, 0x42AC54, n, {**binds, external: external + 4},
                                    compiled_runtimes=RT, native_runtimes=RT)
        bad = native({0x42ACC2: b'\x0f\xbb'})   # btc instead of bts
        with self.assertRaisesRegex(LinkFailure, 'opcode_btc'):
            d7_opcodes_except.bounded(bad, 0x42AC54, 0x42AC54 + 0xBC, RT)

    def test_except_fnclex_and_andps(self):
        import d7_opcodes_except
        n = native()
        body = d7_opcodes_except.bounded(n, 0x413890, 0x4138DB, RT)[0]
        self.assertIn(bytes.fromhex('0f54c0'), body)
        bad = native({0x4138A4: b'\x0f\x58'})   # addps
        with self.assertRaisesRegex(LinkFailure, 'opcode_addps'):
            d7_opcodes_except.bounded(bad, 0x413890, 0x4138DB, RT)

    def test_case_finally_bt(self):
        import d7_case_finally_link, d7_opcodes_case
        n = native()
        with self.assertRaisesRegex(LinkFailure, 'case_opcode: bt'):
            d7_case_finally_link.bounded(n, 0x40F438, 0x40F438 + 0x7D8, [0x404D1C])
        code = d7_opcodes_case.bounded(n, 0x40F438, 0x40F438 + 0x7D8, [0x404D1C])[0]
        self.assertEqual(len(code), 0x7B4)
        # the LeadBytes operand without its relocation is refused (the absolute operand must be bound)
        reloc = native({})
        reloc._c3_relocation_types = {k: v for k, v in relocation_types(reloc).items() if k != 0x40F4A6}
        reloc._c3_relocation_addresses = sorted(reloc._c3_relocation_types)
        with self.assertRaises(LinkFailure):
            d7_opcodes_case.bounded(reloc, 0x40F438, 0x40F438 + 0x7D8, [0x404D1C])

    def test_profiles_distinct(self):
        import d7_opcodes_bounds, d7_opcodes_frames, d7_opcodes_except, d7_opcodes_case
        names = {d7_opcodes_bounds.PROFILE, d7_opcodes_frames.PROFILE, d7_opcodes_except.PROFILE, d7_opcodes_case.PROFILE}
        self.assertEqual(names, {'d7-basm-opcodes-v1', 'd7-frames-opcodes-v1', 'd7-except-opcodes-v1',
                                 'd7-guarded-case-opcodes-v1'})


if __name__ == '__main__':
    unittest.main()
