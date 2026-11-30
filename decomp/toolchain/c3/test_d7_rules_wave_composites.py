"""Composed profiles of the rules wave (2026-11-30), each built on two SHA-pinned rule modules:

* d7-basm-indirect-condjump-v1 (d7_basm_indirect_condjump): asm jump table + conditional jump into another routine
  (SysUtils.FormatBuf 0040D9E8, WideFormatBuf 0040DF78);
* d7-basm-inline-data-loop-v1 (d7_basm_inline_data_loop): inline data + `loop` (SysUtils.FloatToText 0040E45C);
* d7-threadvar-tls-inline-data-v1 (d7_tls_inline_data): inline data (with a conditional external jump) + threadvar
  access (System._WriteSpaces 00403DEC, Delphi 7.1).

Run from decomp/toolchain/c3:  python -m unittest test_d7_rules_wave_composites
Positive cases are the real native bodies proved against a relocated copy; negative cases change one byte, one binding,
one TLS offset, or use a construct outside the composed rule.
"""
import hashlib
import json
import struct
import unittest

from address_link import LinkFailure, image_bytes, relocation_types, sha
from test_d7_basm_condjump_bounds import DELTA, HANDLER, ImagePE, native, shifted
import test_d7_basm_indirect_link as TI
import d7_basm_indirect_link as BI
import d7_basm_indirect_condjump as BIC
import d7_basm_condjump_data as DATA
import d7_basm_inline_data_loop as LOOP
import d7_tls_link as TLS
import d7_tls_inline_data as TD

FORMAT = {0x40D9E8: 886, 0x40DF78: 951}          # SysUtils.FormatBuf, WideFormatBuf
FLOAT_TO_TEXT, FLOAT_TO_TEXT_SIZE = 0x40E45C, 723
WRITE_SPACES, WRITE_SPACES_SIZE = 0x403DEC, 121
GETTLS = TLS.GETTLS_NATIVE


def roundtrip(receipt):
    return json.loads(json.dumps(receipt))


class Pins(unittest.TestCase):
    def test_pins_and_names(self):
        for module in (BIC, LOOP, TD):
            for name, digest in module.PINS.items():
                with self.subTest(module=module.__name__, pin=name):
                    self.assertEqual(hashlib.sha256((module.HERE / name).read_bytes()).hexdigest(), digest)
        self.assertEqual((BIC.PROFILE, LOOP.PROFILE, TD.PROFILE),
                         ('d7-basm-indirect-condjump-v1', 'd7-basm-inline-data-loop-v1', 'd7-threadvar-tls-inline-data-v1'))
        self.assertEqual(len({BIC.PROFILE, LOOP.PROFILE, TD.PROFILE, BI.PROFILE, DATA.PROFILE, TLS.PROFILE}), 6)


# ------------------------------------------------------------------------------------- indirect + conditional jump

def indirect_body(module, va, size):
    n = native()
    code, shape, ins, fields = module.bounded(n, va, va + size, [HANDLER])
    relocs = sorted(r for r in relocation_types(n) if va <= r < va + len(code))
    return code, shape, fields, relocs


def indirect_relocated(va, size, at, external=lambda t: t + 0x1000):
    code, shape, fields, relocs = indirect_body(BIC, va, size)
    out, bindings = bytearray(code), {}
    for f in fields:
        inside = va <= f.target < va + len(code)
        target = at + f.target - va if inside else external(f.target)
        if not inside:
            bindings[target] = f.target
        if f.relative:
            end = f.offset + f.width
            out[f.offset:end] = (target - (at + end)).to_bytes(f.width, 'little', signed=True)
        else:
            out[f.offset:f.offset + 4] = struct.pack('<I', target)
    return bytes(out), TI.FakePE({at: bytes(out)}, [at + r - va for r in relocs]), bindings


def indirect_receipt(code, at, pe, raw, va, n, bindings):
    patches, cshape, _ = BIC.prove(code, at, pe, raw, va, n, bindings, finally_handlers=[HANDLER])
    return dict(schema=1, cfg_profile=BIC.PROFILE, compiled_va=at, native_va=va, size=len(code), compiled_sha256=sha(code),
                native_sha256=sha(raw), compiled_finally_handlers=[], compiled_case_shape=cshape, patches=patches)


class IndirectCondjump(unittest.TestCase):
    def test_each_rule_alone_refuses(self):
        n = native()
        for va, size in FORMAT.items():
            with self.subTest(va=hex(va)):
                with self.assertRaisesRegex(LinkFailure, 'case_external_condition'):
                    BI.bounded(n, va, va + size, [HANDLER])

    def test_native_walks(self):
        n = native()
        for va, size in FORMAT.items():
            with self.subTest(va=hex(va)):
                code, shape, ins, fields = BIC.bounded(n, va, va + size, [HANDLER])
                self.assertEqual((len(code), shape['profile']), (size, BIC.PROFILE))
                self.assertTrue(shape['tables'])
                external_jcc = [i for i in ins if i.mnemonic in BIC.CJ.CONDITIONAL
                                and not va <= int(i.op_str, 16) < va + size]
                self.assertTrue(external_jcc)

    def test_relocated_copy_proves_and_replays(self):
        n = native()
        for va, size in FORMAT.items():
            with self.subTest(va=hex(va)):
                raw = image_bytes(n, va, size)
                at = 0x700000 + (va & 0xffff) // 4 * 4
                code, pe, bindings = indirect_relocated(va, size, at)
                proof = roundtrip(indirect_receipt(code, at, pe, raw, va, n, bindings))
                self.assertEqual(BIC.replay(code, at, pe, va, proof), raw)
                self.assertTrue({p['evidence'] for p in proof['patches']} <= {'same_internal_instruction',
                                                                            'pinned_symbol_binding'})

    def test_wrong_binding_of_a_jcc_target(self):
        n = native()
        va, size = 0x40D9E8, FORMAT[0x40D9E8]
        raw = image_bytes(n, va, size)
        at = 0x70D9E8
        code, pe, bindings = indirect_relocated(va, size, at)
        _, _, ins, _ = BIC.bounded(n, va, va + size, [HANDLER])
        jcc = next(int(i.op_str, 16) for i in ins if i.mnemonic in BIC.CJ.CONDITIONAL
                   and not va <= int(i.op_str, 16) < va + size)
        wrong = {k: (v + 4 if v == jcc else v) for k, v in bindings.items()}
        with self.assertRaisesRegex(LinkFailure, 'unresolved_address_identity'):
            BIC.prove(code, at, pe, raw, va, n, wrong, finally_handlers=[HANDLER])

    def test_one_changed_non_address_byte(self):
        n = native()
        va, size = 0x40DF78, FORMAT[0x40DF78]
        raw = image_bytes(n, va, size)
        at = 0x70DF78
        code, pe, bindings = indirect_relocated(va, size, at)
        _, shape, _, _ = BIC.bounded(n, va, va + size, [HANDLER])
        cmp_at = next(o for o, s in shape['instructions'] if raw[o] == 0x83 and s == 3)  # an imm8 compare/arith
        bad = bytearray(code)
        bad[cmp_at + 2] ^= 0x01
        pe = TI.FakePE({at: bytes(bad)}, [at + r - va for r in indirect_body(BIC, va, size)[3]])
        with self.assertRaisesRegex(LinkFailure, 'non_address_bytes_differ|case_layout_differs'):
            BIC.prove(bytes(bad), at, pe, raw, va, n, bindings, finally_handlers=[HANDLER])

    def test_conditional_jump_into_data_is_refused(self):
        va, size = 0x40D9E8, FORMAT[0x40D9E8]
        # every external target sent into the copy's data section (non-executable): the jcc admission refuses
        code, pe, _ = indirect_relocated(va, size, 0x70D9E8, external=lambda t: 0x8F1000 + (t & 0xfff))
        with self.assertRaisesRegex(LinkFailure, 'case_external_condition'):
            BIC.bounded(pe, 0x70D9E8, 0x70D9E8 + size, [HANDLER])

    def test_bodies_without_tables_stay_with_their_profiles(self):
        with self.assertRaisesRegex(LinkFailure, 'basm_indirect_required'):
            BIC.bounded(native(), 0x413E00, 0x413E2B, [HANDLER])


# ------------------------------------------------------------------------------------------- inline data + loop

class InlineDataLoop(unittest.TestCase):
    def test_each_rule_alone_refuses(self):
        n = native()
        with self.assertRaisesRegex(LinkFailure, 'regex62_unrelocated_image_immediate'):
            DATA.bounded(n, FLOAT_TO_TEXT, FLOAT_TO_TEXT + FLOAT_TO_TEXT_SIZE + 1, HANDLER)

    def test_native_walk(self):
        code, shape = LOOP.bounded(native(), FLOAT_TO_TEXT, FLOAT_TO_TEXT + FLOAT_TO_TEXT_SIZE + 1, HANDLER)
        self.assertEqual((len(code), shape['data'], shape['profile']),
                         (FLOAT_TO_TEXT_SIZE, [[220, 26], [617, 100]], LOOP.PROFILE))
        loops = [o for o, s in shape['instructions'] if code[o] in (0xE0, 0xE1, 0xE2)]
        self.assertTrue(loops)

    def test_prove_and_replay_against_a_relocated_copy(self):
        n = native()
        va = FLOAT_TO_TEXT
        raw, shape = LOOP.bounded(n, va, va + FLOAT_TO_TEXT_SIZE, HANDLER)
        code, relocs, bindings = shifted(va, raw, shape)
        compiled = ImagePE(relocs, {va + DELTA: code})
        receipt = roundtrip(LOOP.prove(code, va + DELTA, compiled, raw, va, n, bindings, finally_handlers=[HANDLER]))
        self.assertEqual((receipt['cfg_profile'], receipt['data_bytes']), (LOOP.PROFILE, 126))
        self.assertEqual(LOOP.replay(code, va + DELTA, compiled, va, receipt), raw)
        with self.assertRaisesRegex(LinkFailure, 'inline_data_profile_version'):
            DATA.replay(code, va + DELTA, compiled, va, receipt)       # the base profile refuses this receipt

    def test_one_changed_data_byte_and_loop_displacement(self):
        n = native()
        va = FLOAT_TO_TEXT
        raw, shape = LOOP.bounded(n, va, va + FLOAT_TO_TEXT_SIZE, HANDLER)
        code, relocs, bindings = shifted(va, raw, shape)
        loop_at = next(o for o, s in shape['instructions'] if raw[o] in (0xE0, 0xE1, 0xE2))
        in_cells = {c + k for c in shape['cells'] for k in range(4)}
        plain_data = next(o + k for o, m in shape['data'] for k in range(m) if o + k not in in_cells)
        for offset, pattern in ((plain_data, 'non_address_bytes_differ'), (loop_at + 1, 'inline_data|non_address|regex62')):
            with self.subTest(offset=offset):
                bad = bytearray(code)
                bad[offset] ^= 0x01
                compiled = ImagePE(relocs, {va + DELTA: bytes(bad)})
                with self.assertRaisesRegex(LinkFailure, pattern):
                    LOOP.prove(bytes(bad), va + DELTA, compiled, raw, va, n, bindings, finally_handlers=[HANDLER])

    def test_external_loop_target_is_refused(self):
        # loop to a routine outside the body: only ja..jnp are admitted as external conditional jumps
        at = 0x401000
        body = b'\xe2' + struct.pack('<b', -0x40) + b'\xc3' + b'\x00'
        pe = ImagePE((), {at: body})
        with self.assertRaisesRegex(LinkFailure, 'external_jump'):
            LOOP.bounded(pe, at, at + len(body), HANDLER)


# ------------------------------------------------------------------------------------- TLS + inline data

WITNESS_VA, SLOT_VA, COMPILED_OFFSET = 0x700000, 0x900000, 0x20


def witness():
    call = b'\xe8' + struct.pack('<i', GETTLS - (WITNESS_VA + 5))
    return call + b'\x8d\x80' + struct.pack('<I', COMPILED_OFFSET) + b'\xa3' + struct.pack('<I', SLOT_VA)


def tls_copy(native_offset=4, compiled_offset=COMPILED_OFFSET, data_flip=None):
    """_WriteSpaces relocated by DELTA with its InOutRes displacement set to the compiled link set's offset."""
    n = native()
    va = WRITE_SPACES
    raw, shape = DATA.bounded(n, va, va + WRITE_SPACES_SIZE, HANDLER)
    code, relocs, bindings = shifted(va, raw, shape)
    site = TLS.tls_sites(TD._code_view(raw, shape), va, {GETTLS}, n)
    assert len(site) == 1 and site[0]['value'] == native_offset, site
    out = bytearray(code)
    out[site[0]['offset']:site[0]['offset'] + 4] = struct.pack('<I', compiled_offset)
    if data_flip is not None:
        out[data_flip] ^= 0x01
    at = va + DELTA
    pe = ImagePE(list(relocs) + [WITNESS_VA + 12], {at: bytes(out), WITNESS_VA: witness()})
    tls = {COMPILED_OFFSET: dict(symbol='GB00403DEC.InOutRes', native_offset=native_offset, native_va=0x90D004,
                                 witness_va=WITNESS_VA, slot_va=SLOT_VA)}
    return bytes(out), at, pe, raw, va, n, bindings, tls, shape


class TlsInlineData(unittest.TestCase):
    def test_each_rule_alone_refuses(self):
        code, at, pe, raw, va, n, bindings, tls, _ = tls_copy()
        with self.assertRaisesRegex(LinkFailure, 'non_address_bytes_differ'):
            DATA.prove(code, at, pe, raw, va, n, bindings, finally_handlers=[HANDLER])
        # the TLS profile proves bodies the ordinary/condjump walks bound; those refuse the inline buffer
        with self.assertRaisesRegex(LinkFailure, 'regex62_unowned_bytes'):
            TD.DATA.CJ.bounded(n, va, va + WRITE_SPACES_SIZE, HANDLER)

    def test_prove_and_replay(self):
        code, at, pe, raw, va, n, bindings, tls, shape = tls_copy()
        receipt = roundtrip(TD.prove(code, at, pe, raw, va, n, bindings, tls, finally_handlers=[HANDLER]))
        self.assertEqual(receipt['cfg_profile'], TD.PROFILE)
        self.assertEqual([(s['compiled_tls_offset'], s['native_tls_offset']) for s in receipt['tls_sites']], [(0x20, 4)])
        self.assertEqual(receipt['data_bytes'], sum(k for _, k in shape['data']))
        self.assertEqual(TD.replay(code, at, pe, va, receipt), raw)

    def test_wrong_and_unbound_offsets(self):
        code, at, pe, raw, va, n, bindings, tls, _ = tls_copy()
        wrong = {k: dict(v, native_offset=8) for k, v in tls.items()}
        with self.assertRaisesRegex(LinkFailure, 'tls_binding_differs'):
            TD.prove(code, at, pe, raw, va, n, bindings, wrong, finally_handlers=[HANDLER])
        with self.assertRaisesRegex(LinkFailure, 'tls_unbound_offset'):
            TD.prove(code, at, pe, raw, va, n, bindings, {0x24: tls[COMPILED_OFFSET]}, finally_handlers=[HANDLER])

    def test_one_changed_data_byte(self):
        code, at, pe, raw, va, n, bindings, tls, shape = tls_copy()
        data_at = shape['data'][0][0] + 3
        code, at, pe, raw, va, n, bindings, tls, _ = tls_copy(data_flip=data_at)
        with self.assertRaisesRegex(LinkFailure, 'non_address_bytes_differ'):
            TD.prove(code, at, pe, raw, va, n, bindings, tls, finally_handlers=[HANDLER])

    def test_replay_refuses_changed_witness_and_body(self):
        code, at, pe, raw, va, n, bindings, tls, _ = tls_copy()
        receipt = roundtrip(TD.prove(code, at, pe, raw, va, n, bindings, tls, finally_handlers=[HANDLER]))
        moved = dict(receipt, tls_witness=[dict(w, compiled_tls_offset=0x24) for w in receipt['tls_witness']])
        with self.assertRaisesRegex(LinkFailure, 'tls_witness_changed'):
            TD.replay(code, at, pe, va, moved)
        bad = bytearray(code)
        bad[0] ^= 0x01
        with self.assertRaisesRegex(LinkFailure, 'compiled_body_changed'):
            TD.replay(bytes(bad), at, pe, va, receipt)
        with self.assertRaisesRegex(LinkFailure, 'tls_inline_data_profile_version'):
            TD.replay(code, at, pe, va, dict(receipt, cfg_profile=DATA.PROFILE))


if __name__ == '__main__':
    unittest.main()
