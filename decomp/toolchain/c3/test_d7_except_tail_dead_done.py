"""Tests of d7_except_tail_dead_done (d7-except-compiler-tail-dead-done-v1) on TDSManager.Compile 00534F30 (1,571 B: six
early `call @TryFinallyExit; jmp` transitions out of the user try/finally in the header part, and the try/except handler
leaving with Break: `call @DoneExcept` 005354D3, `jmp` 005354D8, the unreachable `call @DoneExcept` 005354DA), and near
misses.

Fixture: fixtures/d7_except_tail_dead_done/delphi70 (the dry round library GameTemplateBodies2104.dll/.map of TOOLS2's
scratch round 2104 and its proof row) and the pipeline's native image decomp/game/cossacks.exe (fixed_image.TARGET; the
walks need its relocations). The MAP reader is the RULES3 fixture's (fixtures/d7_rules3/rules3_fixture.py, unchanged).

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_except_tail_dead_done   (from decomp/toolchain/c3)
"""
import copy
import hashlib
import importlib.util
import json
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
FIX = HERE / 'fixtures/d7_except_tail_dead_done/delphi70'
ROOT = HERE.parents[2]
NATIVE = ROOT / 'decomp/game/cossacks.exe'
READY = NATIVE.is_file() and (FIX / 'GameTemplateBodies2104.dll').is_file() and (HERE / 'fixtures/d7_rules3/rules3_fixture.py').is_file()
VA, SIZE = 0x534F30, 1571
DEAD, EXIT_JMP, DONE_CALL = VA + 0x5AA, VA + 0x5A8, VA + 0x5A3   # the dead completion, the Break jmp, the reached completion
NATIVE_RT = {'finally': 0x404D1C, 'any': 0x404A68, 'typed': 0x404B94, 'done': 0x404DD0, 'raise': 0x404D7C, 'exit_finally': 0x404E00}
RT_NAMES = {'finally': 'System.@HandleFinally', 'any': 'System.@HandleAnyException', 'done': 'System.@DoneExcept',
            'raise': 'System.@RaiseAgain', 'exit_finally': 'System.@TryFinallyExit'}
V4_ROW = (0x542D94, 742)     # TTGAImage.LoadFromStream, accepted d7-except-compiler-tail-v4 (round 186)
DEAD_ROW = (0x734DF0, 484)   # TX.sub_00734DF0, accepted d7-except-dead-tail-v1 (round 204)
_CACHE = {}


def fixture():
    if not _CACHE:
        import pefile
        from address_link import load_pe, sha
        from fixed_image import TARGET
        data = NATIVE.read_bytes()
        assert sha(data) == TARGET, 'native image changed'
        spec = importlib.util.spec_from_file_location('rules3_fixture_for_xtdd', HERE / 'fixtures/d7_rules3/rules3_fixture.py')
        r3 = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(r3)
        pe = pefile.PE(str(FIX / 'GameTemplateBodies2104.dll'))
        names = {}
        for q in r3._map_entries((FIX / 'GameTemplateBodies2104.map').read_text(errors='replace'), pe):
            names.setdefault(q['symbol'], q['address'])
        fx = json.loads((FIX / 'row.json').read_bytes())
        _CACHE.update(data=data, native=load_pe(data), pe=pe, names=names, row=fx['row'])
    return _CACHE


def patched(changes):
    """The native image with {va: bytes} written at their file offsets."""
    from address_link import load_pe
    F = fixture()
    data = bytearray(F['data'])
    n = F['native']
    for va, b in changes.items():
        off = n.get_offset_from_rva(va - n.OPTIONAL_HEADER.ImageBase)
        data[off:off + len(b)] = b
    return load_pe(bytes(data))


@unittest.skipUnless(READY, 'fixture or native image missing')
class ExceptTailDeadDone(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_except_tail_dead_done as X
        from address_link import image_bytes
        cls.X, cls.F = X, fixture()
        row = cls.F['row']
        cls.receipt = row['receipt']
        cls.at = row['compiled_va']
        cls.code = image_bytes(cls.F['pe'], cls.at, SIZE)
        cls.raw = image_bytes(cls.F['native'], VA, SIZE)
        # the operand bindings the round used, read back from its receipt (pinned symbols: runtimes, dep_ routines, cells)
        cls.bind = {p['compiled_target']: p['native_target'] for p in cls.receipt['patches'] if p['evidence'] == 'pinned_symbol_binding'}
        cls.crt = dict(cls.receipt['compiled_runtimes'])

    def prove(self, raw=None, native=None, bind=None):
        return self.X.prove(self.code, self.at, self.F['pe'], self.raw if raw is None else raw, VA,
                            native or self.F['native'], self.bind if bind is None else bind,
                            compiled_runtimes=self.crt, native_runtimes=NATIVE_RT)

    # ------------------------------------------------------------------------------------------------ positive
    def test_fixture_is_the_round_library(self):
        from address_link import sha
        row = self.F['row']
        self.assertEqual((row['va'], row['size'], row['bounds'], self.receipt['cfg_profile']),
                         (VA, SIZE, self.X.PROFILE, self.X.PROFILE))
        self.assertEqual(self.F['names']['GB00534F30_CODEB.TDSManager.Compile'], self.at)
        self.assertEqual({k: self.F['names'][RT_NAMES[k]] for k in self.crt}, self.crt)
        self.assertEqual((sha(self.code), sha(self.raw)), (row['compiled_sha256'], row['native_sha256']))

    def test_native_walk(self):
        code, shape, ins, _ = self.X.bounded(self.F['native'], VA, VA + SIZE, NATIVE_RT)
        self.assertEqual(code, self.raw)
        self.assertEqual([f['role'] for f in shape['frames']], ['finally', 'finally', 'any'])
        self.assertEqual(len(shape['early_finally']), 6)           # the header part's Exit transitions
        self.assertEqual(shape['completions'], [[DONE_CALL - VA, 'done']])
        at = {i.address: i for i in ins}
        # the dead completion: call @DoneExcept right after the Break jmp, which follows the reached completion
        self.assertEqual((at[DEAD].mnemonic, at[DEAD].op_str), ('call', hex(NATIVE_RT['done'])))
        self.assertEqual(at[EXIT_JMP].mnemonic, 'jmp')
        self.assertEqual((at[DONE_CALL].mnemonic, at[DONE_CALL].op_str), ('call', hex(NATIVE_RT['done'])))
        self.assertFalse([e for e in shape['edges'] if e[1] == DEAD - VA])  # nothing reaches it
        self.assertEqual(sum(i.size for i in ins), SIZE)

    def test_compiled_walk_has_the_native_shape(self):
        code, shape, ins, _ = self.X.bounded(self.F['pe'], self.at, self.at + SIZE, self.crt)
        self.assertEqual(code, self.code)
        self.assertEqual(json.loads(json.dumps(shape)), self.receipt['native_graph'])
        self.assertEqual(self.receipt['compiled_graph'], self.receipt['native_graph'])

    def test_proof_equals_the_round_receipt_and_replays(self):
        got = json.loads(json.dumps(self.prove()))
        self.assertEqual(got, self.receipt)
        self.assertEqual(self.X.replay(self.code, self.at, self.F['pe'], VA, copy.deepcopy(self.receipt)), self.raw)
        # the dead call's rel32 is an ordinary bound field of the strict proof
        dead = [p for p in got['patches'] if p['offset'] == DEAD - VA + 1]
        self.assertEqual([(p['native_target'], p['evidence']) for p in dead], [(NATIVE_RT['done'], 'pinned_symbol_binding')])

    def test_installer_head_replays_the_profile(self):
        import d7_case_record_copy_install as head
        replay = dict(head._RULES_WAVE)[self.X.PROFILE]
        self.assertEqual(replay(self.code, self.at, self.F['pe'], VA, copy.deepcopy(self.receipt)), self.raw)

    def test_accepted_v4_body_walks_unchanged(self):
        # where no dead completion exists, the composition walks exactly as d7-except-compiler-tail-v4
        import d7_except_link_v4 as V4
        va, size = V4_ROW
        mine = self.X.bounded(self.F['native'], va, va + size, NATIVE_RT)
        theirs = V4.bounded(self.F['native'], va, va + size, NATIVE_RT)
        self.assertEqual((mine[0], mine[1], [i.size for i in mine[2]]), (theirs[0], theirs[1], [i.size for i in theirs[2]]))

    # ------------------------------------------------------------------------------------------------ negative
    def test_accepted_profiles_refuse(self):
        import d7_except_link_v4 as V4, d7_except_dead_tail_link as DT
        from address_link import LinkFailure
        with self.assertRaisesRegex(LinkFailure, 'd7_except_unowned_body_bytes'):
            V4.bounded(self.F['native'], VA, VA + SIZE, NATIVE_RT)       # the dead call's 5 bytes
        with self.assertRaisesRegex(LinkFailure, 'd7_except_wrong_top_frame_unlink'):
            DT.bounded(self.F['native'], VA, VA + SIZE, NATIVE_RT)       # no early finally transitions in cfg_v2

    def test_dead_call_to_another_runtime_refused(self):
        from address_link import LinkFailure
        rel = (NATIVE_RT['raise'] - (DEAD + 5)) & 0xffffffff
        n = patched({DEAD + 1: rel.to_bytes(4, 'little')})
        with self.assertRaisesRegex(LinkFailure, 'd7_except_unowned_body_bytes'):
            self.X.bounded(n, VA, VA + SIZE, NATIVE_RT)

    def test_dead_filler_refused(self):
        from address_link import LinkFailure
        n = patched({DEAD: b'\x90' * 5})   # unreachable NOPs instead of the compiler's DoneExcept completion
        with self.assertRaisesRegex(LinkFailure, 'd7_except_unowned_body_bytes'):
            self.X.bounded(n, VA, VA + SIZE, NATIVE_RT)

    def test_dead_call_after_a_non_jmp_refused(self):
        from address_link import LinkFailure
        n = patched({EXIT_JMP: b'\x90\x90'})   # the Break jmp -> nops: the second DoneExcept is reached, not a dead tail
        with self.assertRaisesRegex(LinkFailure, 'd7_except_catch_done_target'):
            self.X.bounded(n, VA, VA + SIZE, NATIVE_RT)

    def test_changed_non_address_byte_refused(self):
        from address_link import LinkFailure, image_bytes
        n = patched({VA + 0x59B + 2: b'\xf8'})   # mov eax, [ebp-4] -> mov eax, [ebp-8] before the handler's completion
        with self.assertRaisesRegex(LinkFailure, 'non_address_bytes'):
            self.prove(raw=image_bytes(n, VA, SIZE), native=n)

    def test_unbound_done_except_refused(self):
        from address_link import LinkFailure
        bind = {k: v for k, v in self.bind.items() if k != self.crt['done']}
        with self.assertRaisesRegex(LinkFailure, 'unbound_operand'):
            self.prove(bind=bind)

    def test_receipts_are_not_interchangeable(self):
        import d7_except_link_v4 as V4, d7_except_dead_tail_link as DT
        from address_link import LinkFailure
        other = dict(copy.deepcopy(self.receipt), cfg_profile=V4.PROFILE)
        with self.assertRaisesRegex(LinkFailure, 'replay_identity'):
            self.X.replay(self.code, self.at, self.F['pe'], VA, other)
        for M in (V4, DT):
            with self.assertRaisesRegex(LinkFailure, 'replay_identity'):
                M.replay(self.code, self.at, self.F['pe'], VA, copy.deepcopy(self.receipt))

    def test_edited_compiled_body_refused(self):
        from address_link import LinkFailure
        code = bytearray(self.code)
        code[0x59B + 2] ^= 0x04
        with self.assertRaisesRegex(LinkFailure, 'edited_body_requires_fresh_exception_proof'):
            self.X.replay(bytes(code), self.at, self.F['pe'], VA, copy.deepcopy(self.receipt))

    def test_dead_tail_body_stays_with_its_profile(self):
        # an accepted dead-tail row (cfg_v2 with procedure-variable calls) is out of the composition's scope
        from address_link import LinkFailure
        va, size = DEAD_ROW
        with self.assertRaisesRegex(LinkFailure, 'd7_except_compiler_tail_profile_scope'):
            self.X.bounded(self.F['native'], va, va + size, NATIVE_RT)


class PinnedSources(unittest.TestCase):
    """The composition is the pinned texts with exactly the dead-tail edit (walk) and the import/profile edits (link)."""

    @classmethod
    def setUpClass(cls):
        import d7_except_tail_dead_done as X, d7_except_dead_tail_link as DT
        cls.X, cls.DT = X, DT

    def test_pins(self):
        for path, digest in ((self.X.CFG, self.X.CFG_SHA256), (self.X.LINK, self.X.LINK_SHA256), (self.X.DEAD, self.X.DEAD_SHA256)):
            self.assertEqual(hashlib.sha256(path.read_bytes()).hexdigest(), digest, path.name)
        self.assertEqual((self.X.CFG.name, self.X.LINK.name, self.X.DEAD.name),
                         ('d7_except_emitted_tails.py', 'd7_except_link_v4.py', 'd7_except_dead_tail_link.py'))

    def test_walk_is_emitted_tails_plus_the_dead_tail_edit_only(self):
        text = self.X.cfg_text()
        self.assertTrue(text.endswith(self.DT._HELPER))
        body = text[:-len(self.DT._HELPER)]
        self.assertEqual(body.count(self.DT._DEAD_NEW), 1)
        self.assertEqual(body.replace(self.DT._DEAD_NEW, self.DT._DEAD_OLD), self.X.CFG.read_text(encoding='utf-8'))

    def test_link_is_v4_with_import_and_profile_edits_only(self):
        self.assertEqual(self.X._LINK_EDITS, (("from d7_except_emitted_tails import bounded, require\n", ""),
                                              ("PROFILE = 'd7-except-compiler-tail-v4'",
                                               "PROFILE = 'd7-except-compiler-tail-dead-done-v1'")))
        text = self.X.LINK.read_text(encoding='utf-8')
        expected = text.replace("from d7_except_emitted_tails import bounded, require\n", "", 1).replace(
            "PROFILE = 'd7-except-compiler-tail-v4'", "PROFILE = 'd7-except-compiler-tail-dead-done-v1'", 1)
        self.assertEqual(self.X._text(self.X.LINK, self.X.LINK_SHA256, self.X._LINK_EDITS), expected)
        # bounded/require of the link are the edited walk's
        self.assertIs(self.X._impl.bounded, self.X._cfg.bounded)
        self.assertIs(self.X._impl.require, self.X._cfg.require)

    def test_changed_pinned_text_refused(self):
        with self.assertRaises(AssertionError):
            self.X._text(self.X.CFG, '0' * 64, ())
        with self.assertRaises(AssertionError):
            self.X._text(self.X.CFG, self.X.CFG_SHA256, (('no such text in the walk', ''),))

    def test_profile_and_the_pinned_link_module(self):
        import d7_except_link_v4 as V4
        self.assertEqual(self.X.PROFILE, 'd7-except-compiler-tail-dead-done-v1')
        self.assertEqual(V4.PROFILE, 'd7-except-compiler-tail-v4')
        self.assertIsNot(self.X.bounded, V4.bounded)


if __name__ == '__main__':
    unittest.main()
