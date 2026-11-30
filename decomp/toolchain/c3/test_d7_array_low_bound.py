"""Tests of d7_array_low_bound (d7-array-low-bound-v1) on StringToVKey 005F9DE8 (`array[1..41] of TSendKey` addressed at
base - 257 and base - 1) and near misses. Fixture: fixtures/d7_rules2 and decomp/game-g/cossacks.exe.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_array_low_bound   (from decomp/toolchain/c3)
"""
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / 'fixtures/d7_rules2'))
import fixture as F  # noqa: E402


@unittest.skipUnless(F.READY, 'fixture or native image missing')
class ArrayLowBound(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_array_low_bound as A
        cls.A, cls.L = A, F.Library('delphi70')
        cls.at, cls.code, cls.va, cls.raw = cls.L.body('005F9DE8')
        cls.extents = A.extents(cls.L.entries)

    def run_binder(self, n=None, bind=None):
        n = n or F.native()
        bind = dict(self.L.dep_bindings()) if bind is None else bind
        return self.A.bindings(self.L.pe, self.at, self.code, n, self.va, F.image(n, self.va, len(self.raw)), bind,
                               self.extents), bind

    def test_binds_both_displacements_below_the_array(self):
        found, bind = self.run_binder()
        self.assertEqual(sorted((r['native_va'], r['below']) for r in found.values()), [(0x8F786B, 257), (0x8F796B, 1)])
        self.assertTrue(all(r['native_variable'] == 0x8F796C for r in found.values()))
        self.A.replay(self.L.pe, self.at, self.code, F.native(), self.va, self.raw, bind, self.extents, found)

    def test_unbound_array_refused(self):
        dep = {k: v for k, v in self.L.dep_bindings().items() if v != 0x8F796C}
        found, _ = self.run_binder(bind=dep)
        self.assertEqual(found, {})

    def test_other_native_distance_refused(self):
        # the native lea and add point one byte further below: not native(X) - d
        n = F.patched({0x5F9E47: (0x8F786A).to_bytes(4, 'little'), 0x5F9E77: (0x8F786A).to_bytes(4, 'little')})
        found, _ = self.run_binder(n)
        natives = {r['native_va'] for r in found.values()}
        self.assertNotIn(0x8F786A, natives)
        self.assertNotIn(0x8F786B, natives)

    def test_absolute_use_of_the_same_address_refused(self):
        # the native and compiled `add edx, imm32` become `lea edx, [disp32]` (an absolute address, no base or index):
        # the compiled target is then also used absolutely and is never bound here
        import pefile
        from address_link import image_bytes
        found, _ = self.run_binder()
        self.assertTrue(found)
        off = 0x5F9E75 - self.va
        self.assertEqual(self.code[off:off + 2], b'\x81\xc2')
        code = bytearray(self.code)
        code[off:off + 2] = b'\x8d\x15'
        n = F.patched({0x5F9E75: b'\x8d\x15'})
        again = self.A.bindings(self.L.pe, self.at, bytes(code), n, self.va, image_bytes(n, self.va, len(self.raw)),
                                dict(self.L.dep_bindings()), self.extents)
        self.assertNotIn(0x8F786B, {r['native_va'] for r in again.values()})

    def test_inside_the_variable_is_not_this_rule(self):
        found, _ = self.run_binder()
        self.assertTrue(all(r['below'] > 0 for r in found.values()))


if __name__ == '__main__':
    unittest.main()
