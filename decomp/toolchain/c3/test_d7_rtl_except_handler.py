"""Tests of d7_rtl_except_handler (d7-rtl-except-handler-v1) on System._HandleAnyException 00404A68 (298 B) and
System._HandleOnException 00404B94 (390 B), and near misses.

Fixture: fixtures/d7_rtl_except_handler/delphi71 (the dry round library GameTemplateBodies2103.dll/.map, its proof rows
and sources) and the pipeline's native image decomp/game/cossacks.exe (fixed_image.TARGET; the walks need its
relocations). The MAP reader is the RULES3 fixture's (fixtures/d7_rules3/rules3_fixture.py, unchanged).

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_rtl_except_handler   (from decomp/toolchain/c3)
"""
import copy
import importlib.util
import json
import re
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
FIX = HERE / 'fixtures/d7_rtl_except_handler/delphi71'
ROOT = HERE.parents[2]
NATIVE = ROOT / 'decomp/game/cossacks.exe'
READY = NATIVE.is_file() and (FIX / 'GameTemplateBodies2103.dll').is_file() and (HERE / 'fixtures/d7_rules3/rules3_fixture.py').is_file()
ANY, ON, FINALLY = 0x404A68, 0x404B94, 0x404D1C
_CACHE = {}


def fixture():
    if not _CACHE:
        import pefile
        from address_link import load_pe, sha
        from fixed_image import TARGET
        data = NATIVE.read_bytes()
        assert sha(data) == TARGET, 'native image changed'
        spec = importlib.util.spec_from_file_location('rules3_fixture_for_rtl', HERE / 'fixtures/d7_rules3/rules3_fixture.py')
        r3 = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(r3)
        pe = pefile.PE(str(FIX / 'GameTemplateBodies2103.dll'))
        text = (FIX / 'GameTemplateBodies2103.map').read_text(errors='replace')
        entries = r3._map_entries(text, pe)
        names = {}
        for q in entries:
            names.setdefault(q['symbol'], q['address'])
        bind = {}
        for q in entries:
            m = re.match(r'[\w.]+\.dep_([0-9A-F]{8})$', q['symbol'], re.I)
            if m:
                bind[q['address']] = int(m.group(1), 16)
        bind[names['SysInit.@GetTls']] = 0x407D4C
        bind[names['System.@HandleFinally']] = FINALLY
        data_ = json.loads((FIX / 'rows.json').read_bytes())
        import d7_tls_link as TLS
        tls = TLS.bind_threadvars(pe, text, load_pe(data), data_['threadvars'], [names['SysInit.@GetTls']])
        _CACHE.update(native=load_pe(data), pe=pe, names=names, bind=bind, rows={q['va']: q for q in data_['rows']},
                      units=data_['units'], tls=tls)
    return _CACHE


@unittest.skipUnless(READY, 'fixture or native image missing')
class RtlExceptHandler(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_rtl_except_handler as R
        cls.R, cls.F = R, fixture()

    def body(self, va):
        from address_link import image_bytes
        row = self.F['rows'][va]
        at = row['compiled_va']
        return at, image_bytes(self.F['pe'], at, row['size']), image_bytes(self.F['native'], va, row['size']), row

    def prove(self, va, bind=None, tls=None, source=None, raw=None, code=None):
        at, c, r, row = self.body(va)
        unit = row['symbol'].split('.')[0]
        return self.R.prove(code or c, at, self.F['pe'], raw or r, va, self.F['native'], bind or self.F['bind'], tls or self.F['tls'],
                            source=source or self.F['units'][unit], routine=row['symbol'].split('.', 1)[1],
                            compiled_finally=self.F['names']['System.@HandleFinally'])

    # ------------------------------------------------------------------------------------------------ positive
    def test_native_walks(self):
        for va, size, labels, computed, fs in ((ANY, 298, [216, 260], [258], [[190, '648b1b']]),
                                               (ON, 390, [308, 352], [349], [[277, '648b1b']])):
            code, shape = self.R.bounded(self.F['native'], va, va + size, FINALLY, self.R.EXCEPT_RUNTIMES)
            self.assertEqual((len(code), shape['labels'], shape['computed'], shape['seh_fs']), (size, labels, computed, fs))

    def test_proofs_equal_the_round_receipts_and_replay(self):
        for va in (ANY, ON):
            at, code, raw, row = self.body(va)
            got = json.loads(json.dumps(self.prove(va)))
            self.assertEqual(got, row['receipt'])
            self.assertEqual(self.R.replay(code, at, self.F['pe'], va, row['receipt']), raw)
            # two threadvar accesses per @GetTls call, compiled offset of the witness -> native RaiseListPtr offset 0
            self.assertEqual(len(got['tls_sites']), 4)
            self.assertEqual({s['native_tls_offset'] for s in got['tls_sites']}, {0})
            self.assertEqual(len({s['call'] for s in got['tls_sites']}), 2)

    def test_installer_head_replays_the_profile(self):
        import d7_case_record_copy_install as head
        self.assertIn(self.R.PROFILE, head.PROFILES)
        self.assertIn((self.R.PROFILE, self.R.replay), head._RULES_WAVE)
        sys.path.insert(0, str(ROOT / 'tools/d7_lifter'))
        import installed_profiles
        self.assertIn(self.R.PROFILE, installed_profiles.EXTENSIONS)

    def test_tls_site_accesses(self):
        from capstone.x86_const import X86_REG_EAX  # noqa: F401
        target, va = 0x2000, 0x1000
        call = b'\xe8' + (target - (va + 5)).to_bytes(4, 'little', signed=True)
        ok = call + bytes.fromhex('ffb000000000') + bytes.fromhex('89a000000000') + bytes.fromhex('8bc1') + b'\xc3'
        sites = self.R.tls_sites(ok, va, {target})
        self.assertEqual([(a['instruction'], a['offset']) for a in sites[0]['accesses']], [(5, 7), (11, 13)])

    # ------------------------------------------------------------------------------------------------ negative
    def test_tls_eax_read_between_accesses_refused(self):
        from address_link import LinkFailure
        target, va = 0x2000, 0x1000
        call = b'\xe8' + (target - (va + 5)).to_bytes(4, 'little', signed=True)
        for tail in ('50', '8bc8', '0300'):  # push eax / mov ecx, eax / add eax, [eax] (disp8, not a TLS operand)
            with self.assertRaisesRegex(LinkFailure, 'rtl_tls_access_shape'):
                self.R.tls_sites(call + bytes.fromhex('ffb000000000') + bytes.fromhex(tail) + b'\xc3', va, {target})
        with self.assertRaisesRegex(LinkFailure, 'rtl_tls_access_shape'):
            self.R.tls_sites(call + b'\xc3', va, {target})  # no access at all

    def test_computed_jump_forms(self):
        import capstone
        md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
        md.detail = True
        one = lambda h: next(md.disasm(bytes.fromhex(h), 0x1000))
        for h in ('ffe3', 'ff6304'):  # jmp ebx, jmp [ebx+4]
            self.assertTrue(self.R.computed_jump(one(h)), h)
        for h in ('ffa300010000', 'ff249d00104000', 'ff2500104000', '64ff23', 'ffd3', 'e900000000'):
            # jmp [ebx+0x100], jmp [ebx*4+...], jmp [abs], jmp fs:[ebx], call ebx, jmp rel32
            self.assertFalse(self.R.computed_jump(one(h)), h)

    def test_procvar_call_forms(self):
        import capstone
        md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
        md.detail = True
        n = self.F['native']
        call = next(md.disasm(bytes.fromhex('ff1518d08f00'), 0x404B3A))  # call [RtlUnwindProc 008FD018]
        self.assertTrue(self.R.procvar_call(call, n, {0x404B3C: 3}))
        self.assertFalse(self.R.procvar_call(call, n, {}))  # no relocation on the cell
        code_cell = next(md.disasm(bytes.fromhex('ff15004a4000'), 0x404B3A))  # a cell inside CODE
        self.assertFalse(self.R.procvar_call(code_cell, n, {0x404B3C: 3}))
        based = next(md.disasm(bytes.fromhex('ff9318d08f00'), 0x404B3A))  # call [ebx+...]
        self.assertFalse(self.R.procvar_call(based, n, {0x404B3C: 3}))

    def test_handlefinally_continuation_only_with_the_runtime(self):
        from address_link import LinkFailure
        with self.assertRaises(LinkFailure):
            self.R.bounded(self.F['native'], ANY, ANY + 298, FINALLY, (0x404A68, 0x404B94))  # @HandleFinally not a runtime

    def test_body_without_computed_jump_refused(self):
        # System._ClassCreate 004048EC (the label-entry target of RULES3, 77 B): label entry and FS access, no computed jump
        from address_link import LinkFailure
        with self.assertRaisesRegex(LinkFailure, 'no_computed_jump'):
            self.R.bounded(self.F['native'], 0x4048EC, 0x4048EC + 77, FINALLY, self.R.EXCEPT_RUNTIMES)

    def test_not_basm_routine_refused(self):
        from address_link import LinkFailure
        with self.assertRaisesRegex(LinkFailure, 'rtl_except_not_basm_routine'):
            self.prove(ANY, source='unit X;\ninterface\nimplementation\nprocedure _HandleAnyException;\nbegin\nend;\nend.\n')

    def test_tls_binding_differs_refused(self):
        from address_link import LinkFailure
        tls = copy.deepcopy(self.F['tls'])
        for v in tls.values():
            v['native_offset'] = 4
        with self.assertRaisesRegex(LinkFailure, 'rtl_tls_binding_differs'):
            self.prove(ANY, tls=tls)
        with self.assertRaisesRegex(LinkFailure, 'rtl_tls_unbound_offset'):
            self.prove(ANY, tls={0x7777: next(iter(self.F['tls'].values()))})

    def test_gettls_unbound_refused(self):
        from address_link import LinkFailure
        bind = {k: v for k, v in self.F['bind'].items() if v != 0x407D4C}
        with self.assertRaisesRegex(LinkFailure, 'rtl_gettls_unbound'):
            self.prove(ANY, bind=bind)

    def test_other_native_bytes_refused(self):
        from address_link import LinkFailure
        at, code, raw, row = self.body(ANY)
        bad = bytearray(raw)
        bad[1:4] = bytes.fromhex('442408')  # mov eax, [esp+8] instead of [esp+4]
        with self.assertRaises(LinkFailure):
            self.prove(ANY, raw=bytes(bad))

    def test_replay_refuses_changed_receipts(self):
        from address_link import LinkFailure
        at, code, raw, row = self.body(ON)
        for key, value, reason in (('cfg_profile', 'd7-basm-label-entry-v1', 'rtl_except_profile_changed'),
                                   ('labels', [308], 'rtl_except_walk_changed'),
                                   ('computed', [], 'rtl_except_walk_changed')):
            proof = dict(copy.deepcopy(row['receipt']), **{key: value})
            with self.assertRaisesRegex(LinkFailure, reason):
                self.R.replay(code, at, self.F['pe'], ON, proof)
        proof = copy.deepcopy(row['receipt'])
        proof['tls_sites'][0]['compiled_tls_offset'] += 4
        with self.assertRaisesRegex(LinkFailure, 'rtl_tls_sites_changed'):
            self.R.replay(code, at, self.F['pe'], ON, proof)
        proof = copy.deepcopy(row['receipt'])
        proof['tls_sites'][1]['native_tls_offset'] = 4
        with self.assertRaisesRegex(LinkFailure, 'rtl_tls_normalized_body_changed'):
            self.R.replay(code, at, self.F['pe'], ON, proof)


if __name__ == '__main__':
    unittest.main()
