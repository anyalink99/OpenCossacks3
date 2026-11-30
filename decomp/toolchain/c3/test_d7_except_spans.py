"""Tests of d7_except_spans (d7-except-spans-v1) on SysUtils.ScanDate 0040FF6C (Delphi 7.1, d7-except-combo-jmp-v1:
`SysLocale.FarEast` = dep_008FF964 + 0Ch) and near misses. Fixture: fixtures/d7_rules2 and decomp/game-g/cossacks.exe.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_except_spans   (from decomp/toolchain/c3)
"""
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / 'fixtures/d7_rules2'))
sys.path.insert(0, str(HERE.parents[2] / 'tools/d7_lifter'))
import fixture as F  # noqa: E402

COMBO_RT = {'raise_except': ('System.@RaiseExcept', 0x404D54), 'class_create': ('System.@ClassCreate', 0x4048EC),
            'after_construction': ('System.@AfterConstruction', 0x404944)}


def view(b, shape):
    keep = bytearray(len(b))
    for o, s in shape['instructions']:
        keep[o:o + s] = b'\x01' * s
    return bytes(x if keep[i] else 0x90 for i, x in enumerate(b))


@unittest.skipUnless(F.READY, 'fixture or native image missing')
class ExceptSpans(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_except_spans as X
        import d7_except_combo_jmp as L
        from dep_spans import dep_spans
        cls.X, cls.Lk, cls.L = X, L, F.Library('delphi71')
        cls.at, cls.code, cls.va, cls.raw = cls.L.body('0040FF6C')
        names = cls.L.names
        cls.crt = {k: names[v] for k, v in F.RT_NAMES.items() if v in names}
        cls.nrt = dict(F.NATIVE_RT)
        for k, (s, v) in COMBO_RT.items():
            if s in names:
                cls.crt[k], cls.nrt[k] = names[s], v
        cls.spans = dep_spans(cls.L.entries)

    def views(self, n):
        from address_link import image_bytes
        raw = image_bytes(n, self.va, len(self.raw))
        vc = view(self.code, self.Lk.bounded(self.L.pe, self.at, self.at + len(self.code), self.crt)[1])
        vr = view(raw, self.Lk.bounded(n, self.va, self.va + len(raw), self.nrt)[1])
        return vc, vr

    def test_binds_the_interior_field(self):
        vc, vr = self.views(F.native())
        bind = dict(self.L.dep_bindings())
        found = self.X.bindings(self.L.pe, self.at, vc, F.native(), self.va, vr, bind, self.spans)
        far_east = [r for r in found.values() if r['native_va'] == 0x8FF970]
        self.assertEqual(len(far_east), 1)
        self.assertEqual((far_east[0]['span_native'], far_east[0]['offset']), (0x8FF964, 0x0C))
        self.X.replay(self.L.pe, self.at, vc, F.native(), self.va, vr, bind, self.spans, found)

    def test_no_spans_no_binding(self):
        vc, vr = self.views(F.native())
        self.assertEqual(self.X.bindings(self.L.pe, self.at, vc, F.native(), self.va, vr, dict(self.L.dep_bindings()), []), {})

    def test_other_native_offset_refused(self):
        vc, vr = self.views(F.native())
        found = self.X.bindings(self.L.pe, self.at, vc, F.native(), self.va, vr, dict(self.L.dep_bindings()), self.spans)
        ct = next(k for k, r in found.items() if r['native_va'] == 0x8FF970)
        fields = [off for off in range(len(self.code) - 3) if int.from_bytes(self.code[off:off + 4], 'little') == ct]
        n = F.patched({self.va + off: (0x8FF971).to_bytes(4, 'little') for off in fields})
        vc2, vr2 = self.views(n)
        again = self.X.bindings(self.L.pe, self.at, vc2, n, self.va, vr2, dict(self.L.dep_bindings()), self.spans)
        self.assertNotIn(ct, again)

    def test_bound_targets_left_alone(self):
        vc, vr = self.views(F.native())
        bind = dict(self.L.dep_bindings())
        found = self.X.bindings(self.L.pe, self.at, vc, F.native(), self.va, vr, bind, self.spans)
        again = self.X.bindings(self.L.pe, self.at, vc, F.native(), self.va, vr, bind, self.spans)
        self.assertTrue(found)
        self.assertEqual(again, {})


if __name__ == '__main__':
    unittest.main()
