"""Tests of d7_rtl_except_handler_v2 (d7-rtl-except-handler-v2, owner decision Q-EXECC-2): the SHA-pinned v1 with a label
entry or a computed jump (instead of both) and the dead end-RET after the final computed jump.

Native walks: System._DoneExcept 00404DD0 (48 B: computed `jmp edx`, dead RET), System._RaiseAgain 00404D7C (81 B: label
entry @@exit, no computed jump), and v1's _HandleAnyException/_HandleOnException (unchanged shapes). v1's fixture rows
(fixtures/d7_rtl_except_handler/delphi71, dry round 2103) prove under v2 with v1's receipt (profile and `dead_ret` aside)
and replay. Round fixture (fixtures/d7_rtl_except_handler_v2/delphi71, the library of round 354 with its proof rows):
the two new rows prove and replay. Negatives: no FS access, neither label nor computed jump, a RET that is not dead after
a computed jump, a changed dead RET, changed receipts.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_rtl_except_handler_v2   (from decomp/toolchain/c3)
"""
import copy
import hashlib
import json
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
ROOT = HERE.parents[2]
NATIVE = ROOT / 'decomp/game/cossacks.exe'
FIX2 = HERE / 'fixtures/d7_rtl_except_handler_v2/delphi71'
DONE, AGAIN, ANY, ON, FINALLY = 0x404DD0, 0x404D7C, 0x404A68, 0x404B94, 0x404D1C

import test_d7_rtl_except_handler as T1  # noqa: E402  (v1's fixture loader, unchanged)


def native():
    from address_link import load_pe
    return load_pe(NATIVE.read_bytes())


@unittest.skipUnless(NATIVE.is_file(), 'native image missing')
class RtlExceptHandlerV2(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_rtl_except_handler_v2 as R
        import d7_rtl_except_handler as V1
        cls.R, cls.V1, cls.n = R, V1, native()

    # ------------------------------------------------------------------------------------------------ the module
    def test_pinned_v1_and_edits(self):
        self.assertEqual(hashlib.sha256(self.R.V1.read_bytes()).hexdigest(), self.R.V1_SHA256)
        text = self.R.source()
        self.assertEqual(self.R.PROFILE, 'd7-rtl-except-handler-v2')
        self.assertNotIn("'no_computed_jump'", text)
        for kept in ('rtl_except_fs_accesses_differ', 'rtl_tls_site_layout_differs',
                     'rtl_except_walk_extent', 'rtl_except_labels_differ', 'rtl_except_computed_jumps_differ',
                     'rtl_except_not_basm_routine', 'rtl_gettls_unbound', 'rtl_tls_normalized_body_changed'):
            self.assertIn(kept, text)  # no check of v1 removed
        self.assertEqual(len(self.R.EDITS), 8)

    def test_installer_head_and_pack_entries(self):
        import d7_case_record_copy_install as head
        self.assertIn(self.R.PROFILE, head.PROFILES)
        self.assertIn((self.R.PROFILE, self.R.replay), head._RULES_WAVE)
        sys.path.insert(0, str(ROOT / 'tools/d7_lifter'))
        import installed_profiles
        import rules_wave
        self.assertIn(self.R.PROFILE, installed_profiles.EXTENSIONS)
        self.assertEqual(rules_wave.RTLX2_PROFILES, (self.R.PROFILE,))
        self.assertEqual(rules_wave.RTLX_PROFILES, (self.V1.PROFILE,))  # v1 rounds unchanged
        base = (ROOT / 'decomp/experiments/game-template-bodies-246-20261123/build.py').read_text(encoding='utf-8')
        build = rules_wave.patch_rtlx2(rules_wave.patch_build(base, rtlx=True))
        compile(build, 'build.py', 'exec')
        self.assertEqual(build.count('            elif L is RTLX or L is RTLX2:\n'), 1)
        self.assertEqual(build.count('RULES_LINK[RTLX2.PROFILE] = RTLX2'), 1)
        self.assertNotIn('RTLX.bounded', build)

    # ------------------------------------------------------------------------------------------------ native walks
    def test_native_walks(self):
        for va, size, labels, computed, dead, fs in ((DONE, 48, [], [45], 47, [[35, '648908']]),
                                                     (AGAIN, 81, [75], [], None, [[63, '648b10']]),
                                                     (ANY, 298, [216, 260], [258], None, [[190, '648b1b']]),
                                                     (ON, 390, [308, 352], [349], None, [[277, '648b1b']])):
            code, shape = self.R.bounded(self.n, va, va + size, FINALLY, self.R.EXCEPT_RUNTIMES)
            self.assertEqual((len(code), shape['labels'], shape['computed'], shape['dead_ret'], shape['seh_fs']),
                             (size, labels, computed, dead, fs), hex(va))

    def test_v1_refuses_both_new_routines(self):
        from address_link import LinkFailure
        with self.assertRaisesRegex(LinkFailure, 'no_label_entry'):
            self.V1.bounded(self.n, DONE, DONE + 48, FINALLY, self.V1.EXCEPT_RUNTIMES)
        with self.assertRaisesRegex(LinkFailure, 'no_computed_jump'):
            self.V1.bounded(self.n, AGAIN, AGAIN + 81, FINALLY, self.V1.EXCEPT_RUNTIMES)

    # ------------------------------------------------------------------------------------------------ negatives
    def view(self, va, raw):
        import d7_tls_link as TLS
        return TLS._View(self.n, va, raw)

    def test_body_without_fs_access_refused(self):
        # Indy IdWinSock2 WS2Stub (005ADD48: mov eax, N; call; jmp eax; ret): computed jump and dead RET, no FS access
        from address_link import LinkFailure
        with self.assertRaisesRegex(LinkFailure, 'no_seh_fs_access'):
            self.R.bounded(self.n, 0x5ADD48, 0x5ADD48 + 13, FINALLY, self.R.EXCEPT_RUNTIMES)

    def test_body_without_label_or_computed_jump_refused(self):
        # _DoneExcept with its `jmp edx` replaced by `ret; nop`: FS access only
        from address_link import LinkFailure, image_bytes
        raw = bytearray(image_bytes(self.n, DONE, 48))
        raw[45:47] = b'\xc3\x90'
        with self.assertRaisesRegex(LinkFailure, 'no_label_entry_or_computed_jump'):
            self.R.bounded(self.view(DONE, bytes(raw)), DONE, DONE + 48, FINALLY, self.R.EXCEPT_RUNTIMES)

    def test_dead_ret_needs_the_c3_inside_the_extent(self):
        from address_link import image_bytes
        code, shape = self.R.bounded(self.n, DONE, DONE + 47, FINALLY, self.R.EXCEPT_RUNTIMES)  # extent ends at the jmp
        self.assertEqual((len(code), shape['dead_ret']), (47, None))
        raw = bytearray(image_bytes(self.n, DONE, 48))
        raw[47] = 0x90  # not a RET
        code, shape = self.R.bounded(self.view(DONE, bytes(raw)), DONE, DONE + 48, FINALLY, self.R.EXCEPT_RUNTIMES)
        self.assertEqual((len(code), shape['dead_ret']), (47, None))

    def test_closed_cfg_admits_only_the_dead_ret_after_a_computed_jump(self):
        from address_link import LinkFailure, decode
        va = 0x1000
        cfg = lambda h: self.R.link.closed_cfg(decode(bytes.fromhex(h), va), va, [])
        cfg('31c0ffe2c3')  # xor eax, eax; jmp edx; ret (dead)
        for h in ('31c0c3c3',            # ret; ret: the second RET follows no computed jump
                  '31c0ffe2c3c3',        # two unreachable RETs
                  '31c0ffe290',          # a dead NOP, not a RET
                  '31c0ffd2c3c3'):       # call edx; ret; ret
            with self.assertRaises(self.R.link.LinkFailure, msg=h):
                cfg(h)
        import address_link
        with self.assertRaises(LinkFailure):  # the pinned closed_cfg itself refuses the dead RET
            address_link.closed_cfg(decode(bytes.fromhex('31c0c3c3'), va), va, [])

    # ------------------------------------------------------------------------------------------------ v1 fixture rows
    @unittest.skipUnless(T1.READY, 'v1 fixture missing')
    def test_v1_rows_prove_and_replay_with_v1_receipts(self):
        from address_link import image_bytes
        F = T1.fixture()
        for va in (ANY, ON):
            row = F['rows'][va]
            at = row['compiled_va']
            code, raw = image_bytes(F['pe'], at, row['size']), image_bytes(F['native'], va, row['size'])
            unit = row['symbol'].split('.')[0]
            got = json.loads(json.dumps(self.R.prove(code, at, F['pe'], raw, va, F['native'], F['bind'], F['tls'],
                                                     source=F['units'][unit], routine=row['symbol'].split('.', 1)[1],
                                                     compiled_finally=F['names']['System.@HandleFinally'])))
            expect = dict(row['receipt'], cfg_profile=self.R.PROFILE, dead_ret=None)
            self.assertEqual(got, expect)
            self.assertEqual(self.R.replay(code, at, F['pe'], va, got), raw)

    # ------------------------------------------------------------------------------------------------ round 354 rows
    @unittest.skipUnless((FIX2 / 'rows.json').is_file(), 'round fixture missing')
    def test_round_rows_prove_and_replay(self):
        from address_link import LinkFailure, image_bytes
        F = round_fixture()
        for va, size, labels, computed, dead in ((AGAIN, 81, [75], [], None), (DONE, 48, [], [45], 47)):
            row = F['rows'][va]
            at = row['compiled_va']
            code, raw = image_bytes(F['pe'], at, size), image_bytes(self.n, va, size)
            unit = row['symbol'].split('.')[0]
            prove = lambda raw_=raw, bind=F['bind']: self.R.prove(code, at, F['pe'], raw_, va, self.n, bind, F['tls'],
                                                                 source=F['units'][unit], routine=row['symbol'].split('.', 1)[1],
                                                                 compiled_finally=F['finally'])
            got = json.loads(json.dumps(prove()))
            self.assertEqual(got, row['receipt'])
            self.assertEqual((got['labels'], got['computed'], got['dead_ret']), (labels, computed, dead))
            self.assertEqual(self.R.replay(code, at, F['pe'], va, got), raw)
            for key, value in (('labels', [1]), ('computed', [3]), ('dead_ret', 5)):
                with self.assertRaisesRegex(LinkFailure, 'rtl_except_walk_changed'):
                    self.R.replay(code, at, F['pe'], va, dict(copy.deepcopy(got), **{key: value}))
            bad = bytearray(raw)
            bad[size - 1] ^= 0x01  # a changed last byte (the dead RET of _DoneExcept, the RET of _RaiseAgain)
            with self.assertRaises(LinkFailure):
                prove(bytes(bad))


_ROUND = {}


def round_fixture():
    """The round 354 library, its MAP-derived bindings and threadvar witness, as v1's fixture() derives them."""
    if not _ROUND:
        import importlib.util
        import re
        import pefile
        from address_link import load_pe
        import d7_tls_link as TLS
        spec = importlib.util.spec_from_file_location('rules3_fixture_for_rtl2', HERE / 'fixtures/d7_rules3/rules3_fixture.py')
        r3 = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(r3)
        data = json.loads((FIX2 / 'rows.json').read_bytes())
        pe = pefile.PE(str(FIX2 / data['image']))
        text = (FIX2 / data['map']).read_text(errors='replace')
        entries = r3._map_entries(text, pe)
        names, bind = {}, {}
        for q in entries:
            names.setdefault(q['symbol'], q['address'])
            m = re.match(r'[\w.]+\.dep_([0-9A-F]{8})$', q['symbol'], re.I)
            if m:
                bind[q['address']] = int(m.group(1), 16)
        bind[names['SysInit.@GetTls']] = 0x407D4C
        bind[names['System.@HandleFinally']] = FINALLY
        tls = TLS.bind_threadvars(pe, text, load_pe(NATIVE.read_bytes()), data['threadvars'], [names['SysInit.@GetTls']])
        _ROUND.update(pe=pe, bind=bind, tls=tls, rows={q['va']: q for q in data['rows']}, units=data['units'],
                      finally_=names['System.@HandleFinally'])
        _ROUND['finally'] = _ROUND.pop('finally_')
    return _ROUND


if __name__ == '__main__':
    unittest.main()
