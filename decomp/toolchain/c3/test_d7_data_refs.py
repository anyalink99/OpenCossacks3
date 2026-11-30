"""Tests of d7_data_refs (d7-data-refs-v1) on the real targets of the rules wave and on near misses.

The compiled side is the probe library of the rules run (GameProbe.dll/.map and targets.json in the fixture directory,
default fixtures/d7_data_refs next to this file, env D7_DATA_REFS_FIXTURE); the native side is
decomp/game-g/cossacks.exe. Both are skipped when absent.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_data_refs   (from decomp/toolchain/c3)
"""
import contextlib
import json
import os
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
ROOT = HERE.parents[2]
FIXTURE = Path(os.environ.get('D7_DATA_REFS_FIXTURE', str(Path(__file__).resolve().parent / 'fixtures/d7_data_refs')))
NATIVE = ROOT / 'decomp/game-g/cossacks.exe'
READY = (FIXTURE / 'GameProbe.dll').is_file() and (FIXTURE / 'targets.json').is_file() and NATIVE.is_file()


@unittest.skipUnless(READY, 'fixture or native image missing')
class DataRefs(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import pefile
        import d7_data_refs as D
        from address_link import image_bytes
        cls.D, cls.ib = D, staticmethod(image_bytes)
        cls.n = pefile.PE(data=NATIVE.read_bytes())
        cls.c = pefile.PE(str(FIXTURE / 'GameProbe.dll'))
        cls.map = (FIXTURE / 'GameProbe.map').read_text(errors='replace')
        cls.layout = D.Layout(cls.map, cls.c)
        spec = json.loads((FIXTURE / 'targets.json').read_text())
        cls.targets = {t['key']: t for t in spec['targets']}
        cls.binds = {int(k): v for k, v in spec['binds'].items()}

    # ------------------------------------------------------------------------------------------------ helpers
    def run_rule(self, key, raw=None, bind=None, unit=None):
        t = self.targets[key]
        code = self.ib(self.c, t['at'], t['size'])
        raw = self.ib(self.n, t['va'], t['size']) if raw is None else raw
        bind = dict(self.binds if bind is None else bind)
        return self.D.bindings(self.c, t['at'], code, self.n, t['va'], raw, bind, self.layout, unit or t['unit'])

    def expected(self, key):
        return {r['compiled_va']: (r['native_va'], r['kind']) for r in self.targets[key]['data_refs']}

    @contextlib.contextmanager
    def native_patch(self, va, data):
        rva = va - self.n.OPTIONAL_HEADER.ImageBase
        old = bytes(self.ib(self.n, va, len(data)))
        self.n.set_bytes_at_rva(rva, data)
        try:
            yield
        finally:
            self.n.set_bytes_at_rva(rva, old)

    def field_offset(self, key, compiled_va):
        t = self.targets[key]
        code = self.ib(self.c, t['at'], t['size'])
        return code.index(compiled_va.to_bytes(4, 'little'))

    def raw_with_target(self, key, compiled_va, native_va):
        t = self.targets[key]
        raw = bytearray(self.ib(self.n, t['va'], t['size']))
        off = self.field_offset(key, compiled_va)
        raw[off:off + 4] = native_va.to_bytes(4, 'little')
        return bytes(raw)

    # ------------------------------------------------------------------------------------------------ positive
    def prior(self, key):
        """What the binders that run before this module in the probe bind (d7_literal_objects, typeinfo v3)."""
        import d7_literal_objects, d7_typeinfo_objects_v3
        t = self.targets[key]
        code, raw = self.ib(self.c, t['at'], t['size']), self.ib(self.n, t['va'], t['size'])
        bind = dict(self.binds)
        d7_literal_objects.bindings(self.c, t['at'], code, self.n, t['va'], raw, bind)
        d7_typeinfo_objects_v3.bindings(self.c, t['at'], code, self.n, t['va'], raw, bind)
        return {k: v for k, v in bind.items() if k not in self.binds}

    def test_every_target_binds_exactly_its_data(self):
        for key in self.targets:
            with self.subTest(key=key):
                got = {k: (v['native_va'], v['kind']) for k, v in self.run_rule(key).items()}
                want = self.expected(key)
                self.assertEqual({k: got.get(k) for k in want}, want)
                # anything more is data the earlier binders bind too, to the same native object, or a post-body GUID
                # copy that the probe's PChar binder takes first (IID_IEnumVARIANT of 006109B4 reads as '04 04 02 00')
                prior = self.prior(key)
                pool = {k for k, v in got.items() if v[1] == 'post_body_pool'}
                for k in set(got) - set(want) - pool:
                    self.assertEqual(prior.get(k), got[k][0], hex(k))
                # after the earlier binders, the module adds exactly the target's data references (and those copies)
                bind = dict(self.binds)
                bind.update(prior)
                got2 = {k: (v['native_va'], v['kind']) for k, v in self.run_rule(key, bind=bind).items()}
                self.assertEqual({k: v for k, v in got2.items() if k not in pool},
                                 {k: v for k, v in want.items() if k not in prior and k not in pool})

    def test_replay_rederives_the_records(self):
        for key, t in self.targets.items():
            with self.subTest(key=key):
                bind = dict(self.binds)
                code = self.ib(self.c, t['at'], t['size'])
                raw = self.ib(self.n, t['va'], t['size'])
                recs = self.D.bindings(self.c, t['at'], code, self.n, t['va'], raw, bind, self.layout, t['unit'])
                self.D.replay(self.c, t['at'], code, self.n, t['va'], raw, bind, self.layout, t['unit'], recs)
                tampered = {k: dict(v, native_va=v['native_va'] + 4) for k, v in recs.items()}
                with self.assertRaises(AssertionError):
                    self.D.replay(self.c, t['at'], code, self.n, t['va'], raw, bind, self.layout, t['unit'], tampered)

    def test_typeinfo_v4_slot_class(self):
        same = self.D.TI.same
        up = (7, b'TObject', b'\0\0', 'nil', ('vmt', 0x401140))
        native = (7, b'TXCastleWallCell', b'\0\0', up, ('vmt', 0x749008))
        self.assertTrue(same(self.n, native, (7, b'TC00748FBC', b'\0\0', up, ('vmt', 0x41a000))))
        self.assertFalse(same(self.n, native, (7, b'TC00748FC0', b'\0\0', up, ('vmt', 0x41a000))))
        self.assertFalse(same(self.n, native, (7, b'TXCastleCell', b'\0\0', up, ('vmt', 0x41a000))))
        self.assertFalse(same(self.n, native, (7, b'TC00748FBC', b'\1\0', up, ('vmt', 0x41a000))))

    # ------------------------------------------------------------------------------------------------ negative
    def test_named_dynarray_against_anonymous_native_is_refused(self):
        # GB0074B1A8_G4c names the 2D array type TCells; the native array type is anonymous
        from graph_link import map_entries
        at = next(q['address'] for q in map_entries(self.map, self.c)
                  if q['symbol'] == 'GB0074B1A8_G4c.TXCastleCollection.sub_0074B1A8')
        t = self.targets['0074B1A8']
        got = self.D.bindings(self.c, at, self.ib(self.c, at, t['size']), self.n, t['va'],
                              self.ib(self.n, t['va'], t['size']), dict(self.binds), self.layout, 'GB0074B1A8_G4c')
        self.assertNotIn(0x74907c, [v['native_va'] for v in got.values()])

    def test_wrong_native_target_is_refused(self):
        for key in self.targets:
            for cva, (nva, kind) in self.expected(key).items():
                with self.subTest(key=key, kind=kind):
                    for delta in (4, -4, 16):
                        got = self.run_rule(key, raw=self.raw_with_target(key, cva, nva + delta))
                        self.assertNotIn(cva, got)

    def test_one_changed_byte_is_refused(self):
        cases = {
            '006068EC': 0x606924 + 15,   # last byte of the IDispatch GUID copy
            '00577DA8': 0x577e10,        # the empty PChar's zero byte
            '00705024': 0x7052ef,        # padding inside the post-body pool
            '0088F7BC': 0x8fb1f4 + 33,   # inside the second local typed constant
            '00875304': 0x8fae84 + 59,   # last byte of the Polygons table
            '0070444C': 0x704424 + 9,    # element size of the dynamic-array TypeInfo
            '00892750': 0x40aef8 + 12,   # TSearchRec size in its record TypeInfo
            '00892270': 0x8921ec,        # Count of the resource-string import table
        }
        for key, va in cases.items():
            with self.subTest(key=key):
                old = self.ib(self.n, va, 1)[0]
                with self.native_patch(va, bytes([old ^ 0x01])):
                    got = self.run_rule(key)
                self.assertFalse(set(self.expected(key)) <= set(got), key)

    def test_class_ref_needs_the_same_class(self):
        D = self.D
        # compiled SysUtils.Exception slot against the native EAbort slot: different class, refused
        eabort = D._vmt_names(self.n)[b'EAbort']
        self.assertEqual(len(eabort), 1)
        self.assertIsNone(D._class_ref(self.c, 0x4060c8, self.n, eabort[0] - 76))
        self.assertIsNotNone(D._class_ref(self.c, 0x4060c8, self.n, 0x40af14))
        # a stand-in class TC<slot> is left to the VMT binder
        import re
        tc = [nm for nm in D._vmt_names(self.c) if re.fullmatch(rb'TC[0-9A-F]{8}', nm)]
        self.assertTrue(tc)
        for nm in tc:
            vmt = D._vmt_names(self.c)[nm][0]
            self.assertIsNone(D._class_ref(self.c, vmt - 76, self.n, int(nm[2:], 16)))

    def test_resource_string_rules_need_bound_module_and_variable(self):
        bind = {k: v for k, v in self.binds.items() if v != 0x8fd668}  # module (HInstance) unbound
        self.assertNotIn(0x417704, self.run_rule('00892270', bind=bind))
        self.assertNotIn(0x41854c, self.run_rule('004D10C8', bind=bind))
        bind = {k: (v + 4 if v == 0x8fb27c else v) for k, v in self.binds.items()}  # variable bound elsewhere
        self.assertNotIn(0x417704, self.run_rule('00892270', bind=bind))

    def test_local_tconst_outside_the_unit_is_refused(self):
        self.assertEqual({}, {k: v for k, v in self.run_rule('0088F7BC', unit='GB00875304_P13L').items()
                              if v['kind'] == 'local_tconst'})


if __name__ == '__main__':
    unittest.main()
