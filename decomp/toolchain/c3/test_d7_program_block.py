"""Tests of d7_program_block (d7-program-block-v1) on the cossacks.dpr program block 008F1A08 (609 B up to the terminal
call @Halt0, PE entry point of decomp/game-g/cossacks.exe) and its program Finalization 008F0B20 (40 B), with near
misses. Fixture: fixtures/d7_program_block/delphi70 = the program carrier's sources (cossacks.dpr, GC008F1A08.pas) and
the link proof (receipt) of dry round 2202's row; setUpClass compiles the carrier with the pinned Delphi 7 compiler exactly as carrier_compile does
(the compile is deterministic: the test checks the receipt's compiled SHA-256). Native: decomp/game/cossacks.exe (the
pipeline image, fixed_image.TARGET) and decomp/game-g/cossacks.exe (entry point reference).

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_program_block   (from decomp/toolchain/c3)
"""
import copy
import hashlib
import json
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
FIX = HERE / 'fixtures/d7_program_block/delphi70'
NATIVE = ROOT / 'decomp/game/cossacks.exe'
DCC = ROOT / 'decomp/recovered/tools/Delphi7/bin/dcc32.exe'
LIB = ROOT / 'decomp/recovered/tools/Delphi7/lib'
READY = FIX.is_dir() and NATIVE.is_file() and DCC.is_file() and (ROOT / 'decomp/game-g/cossacks.exe').is_file()
VA, SIZE, FIN, TABLE, HALT0 = 0x8F1A08, 609, 0x8F0B20, 0x8F0B48, 0x405264


@unittest.skipUnless(READY, 'fixture, compiler or native image missing')
class ProgramBlock(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import address_link as A
        import d7_program_block as P
        cls.A, cls.P = A, P
        cls.tmp = Path(tempfile.mkdtemp(prefix='prog-'))
        for f in ('cossacks.dpr', 'GC008F1A08.pas'):
            shutil.copyfile(FIX / f, cls.tmp / f)
        (cls.tmp / 'build').mkdir()
        r = subprocess.run([str(DCC), '-B', '-Q', '-GD', '-Ebuild', '-Nbuild', '-U' + str(LIB), '-$O+', '-$R-', '-$Q-',
                            '-$B-', '-$C-', 'cossacks.dpr'], cwd=cls.tmp, capture_output=True, text=True, errors='replace')
        assert r.returncode == 0, r.stdout
        cls.cc = A.load_pe((cls.tmp / 'build/cossacks.exe').read_bytes())
        cls.text = (cls.tmp / 'build/cossacks.map').read_text()
        cls.n = A.load_pe(NATIVE.read_bytes())
        cls.receipt = json.loads((FIX / 'receipt.json').read_text())
        cls.P_ = P.map_program(cls.text, 'cossacks', cls.cc)
        cls.at = cls.P_['main']

    @classmethod
    def tearDownClass(cls):
        shutil.rmtree(cls.tmp, ignore_errors=True)

    # bindings exactly as the probe's binders produced them (every pinned pair of the receipt but the InitTable one,
    # which the rule derives itself)
    def bindings(self, drop=()):
        b = {p['compiled_target']: p['native_target'] for p in self.receipt['patches']
             if p['evidence'] == 'pinned_symbol_binding' and p['native_target'] != TABLE}
        for k in drop:
            b = {c: v for c, v in b.items() if v != k}
        return b

    def bodies(self):
        raw = self.P.bounded(self.n, VA, VA + SIZE, HALT0)
        handler = next(p['compiled_target'] for p in self.receipt['patches'] if p['native_target'] == 0x404D1C)
        code = self.P.bounded(self.cc, self.at, self.P_['contribution'][1], self.receipt['program']['halt0']['compiled'],
                              {handler})
        return code, raw

    def prove(self, code=None, raw=None, at=None, va=VA, cc=None, b=None, **kw):
        c0, r0 = self.bodies()
        args = dict(compiled_halt0=self.receipt['program']['halt0']['compiled'],
                    compiled_initexe=self.initexe(), compiled_finalization=self.P_['finalization'],
                    native_finalization=FIN)
        args.update(kw)
        return self.P.prove(code or c0, at or self.at, cc or self.cc, raw or r0, va, self.n,
                            self.bindings() if b is None else b, **args)

    def initexe(self):
        return next(p['compiled_target'] for p in self.receipt['patches'] if p['native_target'] == self.P.INITEXE)

    def refused(self, reason, fn, *a, **kw):
        with self.assertRaisesRegex(self.A.LinkFailure, reason):
            fn(*a, **kw)

    # ------------------------------------------------------------------ positive
    def test_map_symbols_and_entry(self):
        self.assertEqual(self.at, self.P.entry_point(self.cc))
        self.assertLess(self.P_['finalization'], self.at)
        self.assertEqual(self.at, self.receipt['compiled_va'])

    def test_walks(self):
        code, raw = self.bodies()
        self.assertEqual((len(code), len(raw)), (SIZE, SIZE))
        self.assertEqual(hashlib.sha256(code).hexdigest(), self.receipt['compiled_sha256'])
        self.assertEqual(hashlib.sha256(raw).hexdigest(), self.receipt['native_sha256'])
        self.assertEqual(raw[-5], 0xE8)

    def test_prove_and_replay(self):
        code, raw = self.bodies()
        b = self.bindings(drop=(0x8F1D6C,))  # the rule-4 PChar operand is bound by tail_pchar_bindings, as in the build
        tail = self.P.tail_pchar_bindings(self.cc, self.at, code, self.n, VA, raw, b)
        rc = self.prove(b=b, tail_pchars=tail)
        self.assertEqual(b[rc['program']['init_table']['compiled']], TABLE)
        self.assertEqual(rc['program']['init_table']['native_units'], 471)
        self.assertEqual([(p['offset'], p['native_target']) for p in rc['patches']],
                         [(p['offset'], p['native_target']) for p in self.receipt['patches']])
        proof = dict(self.receipt)
        self.assertEqual(self.P.replay(code, self.at, self.cc, VA, proof), raw)
        # the whole-image installer head replays the profile with exactly this function (dedicated-layer extension)
        import d7_case_record_copy_install as head
        self.assertIs(dict(head._RULES_WAVE)[self.P.PROFILE], self.P.replay)
        self.assertEqual(dict(head._RULES_WAVE)[self.P.PROFILE](code, self.at, self.cc, VA, proof, False), raw)
        self.assertEqual(rc['program']['tail_pchars'], self.receipt['program']['tail_pchars'])

    def test_finalization_is_ordinary(self):
        raw = self.A.image_bytes(self.n, FIN, 40)
        code = self.A.image_bytes(self.cc, self.P_['finalization'], 40)
        handler = next(p['compiled_target'] for p in self.receipt['patches'] if p['native_target'] == 0x404D1C)
        patches = self.A.prove_body(code, self.P_['finalization'], self.cc, raw, FIN, self.n, {handler: 0x404D1C},
                                    finally_handlers=[0x404D1C])
        self.assertTrue(all(p['evidence'] in ('pinned_symbol_binding', 'same_internal_instruction') for p in patches))
        self.assertEqual(self.P.finalization_closed(self.n, FIN, TABLE, {0x404D1C}), TABLE)

    def test_literal_tail_is_data(self):
        # post-body literals: identical, no relocation (the literal-pool family's evidence), CODE ends there
        end_n, end_c = VA + SIZE, self.at + SIZE
        tail = 0x8F1DA8 - end_n
        self.assertEqual(self.P._section_end(self.n, end_n), 0x8F1DA8)
        self.assertEqual(self.P._section_end(self.cc, end_c), end_c + tail)
        self.assertEqual(self.A.image_bytes(self.n, end_n, tail), self.A.image_bytes(self.cc, end_c, tail))
        self.assertFalse(self.A.has_relocation(self.n, end_n, tail))

    def test_tail_pchar(self):
        code, raw = self.bodies()
        b = self.bindings(drop=(0x8F1D6C,))
        done = self.P.tail_pchar_bindings(self.cc, self.at, code, self.n, VA, raw, b)
        self.assertEqual(list(done.values()), [0x8F1D6C])
        with self.assertRaises(Exception):  # the accepted 256-byte window crosses the end of CODE
            self.A.image_bytes(self.n, 0x8F1D6C, 256)

    def test_derived_cfg_single_edit(self):
        ns = self.P._derived()
        import inspect
        self.assertEqual(inspect.getsource(self.A.closed_cfg).count(self.P._CFG_OLD), 1)
        self.assertIsNot(ns['closed_cfg'], self.A.closed_cfg)

    # ------------------------------------------------------------------ negatives
    def test_accepted_cfg_refuses_halt0_end(self):
        code, raw = self.bodies()
        self.refused('unterminated_body', self.A.prove_body, code, self.at, self.cc, raw, VA, self.n, self.bindings(),
                     finally_handlers=[0x404D1C])

    def test_halt0_unbound(self):
        self.refused('program_halt0_unbound', self.prove, b=self.bindings(drop=(HALT0,)))

    def test_initexe_unbound(self):
        self.refused('program_initexe_unbound', self.prove, b=self.bindings(drop=(self.P.INITEXE,)))

    def test_not_entry(self):
        code, raw = self.bodies()
        self.refused('program_native_not_entry', self.P.reference_entry, raw, VA + 1)
        self.refused('program_reference_bytes_differ', self.P.reference_entry, raw[:-1] + b'\x90', VA)
        self.refused('program_compiled_not_entry', self.prove, at=self.P_['finalization'])

    def test_no_terminal_in_ordinary_routine(self):
        self.refused('program_block_no_terminal_halt0', self.P.bounded, self.n, FIN, TABLE, HALT0)
        self.refused('program_block_no_terminal_halt0', self.P.bounded, self.n, VA, VA + SIZE - 1, HALT0)

    def test_halt0_not_last(self):
        code, raw = self.bodies()
        self.refused('program_halt0_not_last', self.P._halt0, raw + bytes([0xC3]), VA, HALT0)
        second = bytes([0xE8]) + ((HALT0 - (VA + len(raw) + 5)) & 0xffffffff).to_bytes(4, 'little')
        self.refused('program_halt0_not_last', self.P._halt0, raw + second, VA, HALT0)

    def test_package_info_shape(self):
        P = self.P
        self.assertEqual(P.package_info(self.n, TABLE, VA, FIN, {0x404D1C}), 471)
        self.refused('program_init_table', P.package_info, self.n, TABLE + 8, VA, FIN, {0x404D1C})
        self.refused('program_init_table_not_before_entry', P.package_info, self.n, TABLE, VA + 4, FIN, {0x404D1C})
        self.refused('program_init_table_not_after_finalization', P.package_info, self.n, TABLE, VA, FIN - 4,
                     {0x404D1C})
        self.refused('program_init_table_not_code', P.package_info, self.n, 0x8FC6AC, VA, FIN, {0x404D1C})

    def test_init_table_not_in_prologue(self):
        code, raw = self.bodies()
        # move the frame-zeroing loop count: the bytes differ, the pair is still found; a call before it is refused
        bad_c = bytearray(code)
        bad_n = bytearray(raw)
        bad_n[0] = bad_c[0] = 0xE8  # `push ebp` -> start of a call
        self.refused('incomplete_decode|program_initexe', self.P.init_table, self.cc, self.at, bytes(bad_c), self.n, VA,
                     bytes(bad_n), self.bindings(), self.initexe(), self.P_['finalization'], FIN)

    def test_replay_receipt_changes(self):
        code, raw = self.bodies()
        for change, reason in ((lambda p: p.update(cfg_profile='other'), 'program_profile'),
                               (lambda p: p['program']['halt0'].update(native=HALT0 + 1), 'program_receipt_halt0'),
                               (lambda p: p['program']['init_table'].update(compiled=1), 'program_receipt_init_table'),
                               (lambda p: p['program']['init_table'].update(native=TABLE + 8), 'program_init_table_patch'),
                               (lambda p: p['program']['entry'].update(native=VA + 1), 'program_receipt_entry'),
                               (lambda p: p['program']['halt0'].update(offset=0), 'program_halt0_not_last'),
                               (lambda p: p['patches'][-1].update(native_target=HALT0 + 4), 'program_halt0_patch')):
            proof = copy.deepcopy(self.receipt)
            change(proof)
            self.refused(reason, self.P.replay, code, self.at, self.cc, VA, proof)

    def test_base_pin(self):
        old = dict(self.P.BASE_SHA256)
        saved = self.P._NS
        try:
            self.P._NS = None
            self.P.BASE_SHA256['address_link.py'] = '0' * 64
            self.refused('program_block_base_changed', self.P._derived)
        finally:
            self.P.BASE_SHA256.update(old)
            self.P._NS = saved


if __name__ == '__main__':
    unittest.main()
