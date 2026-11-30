"""Tests of d7_dep_span_extent (d7-dep-span-extent-v1) on _Unit214.Initialization 005A282C (KeyNames, a 1 KB
`array[Byte] of string`, read past the 256-byte span cap) and near misses. Fixture: fixtures/d7_rules2.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_dep_span_extent   (from decomp/toolchain/c3)
"""
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / 'fixtures/d7_rules2'))
import fixture as F  # noqa: E402


@unittest.skipUnless(F.READY, 'fixture or native image missing')
class DepSpanExtent(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_dep_span_extent as S
        import d7_array_low_bound as A
        cls.S, cls.L = S, F.Library('delphi70')
        cls.at, cls.code, cls.va, cls.raw = cls.L.body('005A282C')
        cls.extents = A.extents(cls.L.entries)

    def run_binder(self, n=None, bind=None):
        n = n or F.native()
        bind = dict(self.L.dep_bindings()) if bind is None else bind
        return self.S.bindings(self.L.pe, self.at, self.code, n, self.va, F.image(n, self.va, len(self.raw)), bind,
                               self.extents), bind

    def test_binds_fields_past_the_cap(self):
        found, bind = self.run_binder()
        self.assertGreater(len(found), 10)
        self.assertTrue(all(r['offset'] >= 256 and r['native_variable'] == 0x9039CC for r in found.values()))
        self.assertIn(0x9039CC + 0x2E8, {r['native_va'] for r in found.values()})  # KeyNames[$BA]
        self.S.replay(self.L.pe, self.at, self.code, F.native(), self.va, self.raw, bind, self.extents, found)

    def test_unbound_variable_refused(self):
        dep = {k: v for k, v in self.L.dep_bindings().items() if v != 0x9039CC}
        self.assertEqual(self.run_binder(bind=dep)[0], {})

    def test_other_native_offset_refused(self):
        found, _ = self.run_binder()
        ct, rec = sorted(found.items())[0]
        # every native field of that compiled target moved by 4: no longer native(X) + k
        fields = [off for off in range(len(self.code) - 3) if int.from_bytes(self.code[off:off + 4], 'little') == ct]
        n = F.patched({self.va + off: (rec['native_va'] + 4).to_bytes(4, 'little') for off in fields})
        again, _ = self.run_binder(n)
        self.assertNotIn(ct, again)

    def test_capped_offsets_left_to_the_accepted_span(self):
        self.assertEqual(self.S.LIMIT, 256)
        found, _ = self.run_binder()
        self.assertFalse(any(r['offset'] < 256 for r in found.values()))


if __name__ == '__main__':
    unittest.main()
