"""d7-catch-class-v1 (NEST, wave 8): the typed-handler class cell binder, on the real target and near misses.

Fixture: fixtures/d7_catch_class/delphi70 = the probe library of OSWFileObj GetOrAllocateMaterial (00559D20, nested in
TOSWOBJVectorFile.LoadFromStream; `on E: TC004E91E4 do` = ETexture) and the native image decomp/game-g/cossacks.exe.
"""
import importlib.util
import unittest
from pathlib import Path
from struct import pack

import d7_catch_class as CATCH
import d7_except_cfg as XCFG1
import d7_except_cfg_v2 as XCFG2
import d7_except_cfg_v3 as XCFG3
from address_link import Field, image_bytes

HERE = Path(__file__).resolve().parent
_spec = importlib.util.spec_from_file_location('rules3_fixture_for_catch', HERE / 'fixtures/d7_rules3/rules3_fixture.py')
R3 = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(R3)
LIB = HERE / 'fixtures/d7_catch_class/delphi70'
READY = R3.NATIVE.is_file() and (LIB / 'GameProbe.dll').is_file()
WALKERS = (XCFG3, XCFG2, XCFG1)
VA, SIZE, SYMBOL = 0x559D20, 871, 'GB00559D20_NEST.GetOrAllocateMaterial'
ETEXTURE_CELL = 0x004E91E4
BASEMESH_CELL = 0x004F6BEC  # TOSWBaseMesh: a VMT self-pointer cell of a class that is not an exception


def library():
    import pefile
    pe = pefile.PE(str(LIB / 'GameProbe.dll'))
    entries = R3._map_entries((LIB / 'GameProbe.map').read_text(errors='replace'), pe)
    names = {}
    for q in entries:
        names.setdefault(q['symbol'], q['address'])
    return pe, names


@unittest.skipUnless(READY, 'fixture or native image missing')
class CatchClassTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.c, cls.names = library()
        cls.n = R3.native()
        cls.at = cls.names[SYMBOL]
        cls.crt = {k: cls.names[v] for k, v in R3.RT_NAMES.items() if v in cls.names}
        cls.rt = (cls.crt, R3.NATIVE_RT)
        cls.cfields = XCFG1.bounded(cls.c, cls.at, cls.at + SIZE, cls.crt)[3]
        cls.nfields = XCFG1.bounded(cls.n, VA, VA + SIZE, R3.NATIVE_RT)[3]

    def bind(self, compiled=None, native=None, size=SIZE, nsize=SIZE, bindings=None):
        return CATCH.bindings(compiled or self.c, self.at, size, native or self.n, VA, nsize,
                              {} if bindings is None else bindings, WALKERS, self.rt)

    def test_binds_etexture_cell(self):
        bound = self.bind()
        self.assertEqual(list(bound.values()), [ETEXTURE_CELL])
        cell = next(iter(bound))
        self.assertEqual(CATCH.class_name(self.c, cell), 'TC004E91E4')
        self.assertEqual(CATCH.class_name(self.n, ETEXTURE_CELL), 'ETexture')
        self.assertTrue(CATCH.is_exception_class(self.n, ETEXTURE_CELL))

    def test_same_offset_in_both_bodies(self):
        self.assertEqual([o for o, _ in CATCH.catch_fields(self.cfields)], [o for o, _ in CATCH.catch_fields(self.nfields)])
        self.assertEqual(len(CATCH.catch_fields(self.cfields)), 1)

    def test_agrees_with_existing_binding_only(self):
        cell = next(iter(self.bind()))
        self.assertEqual(self.bind(bindings={cell: ETEXTURE_CELL}), {cell: ETEXTURE_CELL})
        self.assertEqual(self.bind(bindings={cell: BASEMESH_CELL}), {})

    def test_unequal_extents_bind_nothing(self):
        self.assertEqual(self.bind(nsize=SIZE - 1), {})

    def test_native_cell_of_other_class_refused(self):
        # the native table names TOSWBaseMesh's cell: the compiled TC004E91E4 does not name it
        off = CATCH.catch_fields(self.nfields)[0][0]
        native = R3.patched({VA + off: pack('<I', BASEMESH_CELL)})
        nf = XCFG1.bounded(native, VA, VA + SIZE, R3.NATIVE_RT)[3]
        with self.assertRaisesRegex(CATCH.CatchClassRefusal, 'catch_class_name'):
            CATCH.pair(self.c, self.at, self.cfields, native, VA, nf)
        self.assertEqual(self.bind(native=native), {})

    def test_native_class_not_exception_refused(self):
        # a compiled class named after a native non-exception cell (TC004F6BEC = TOSWBaseMesh, in the same library)
        tc = self.names['GB00559D20_NEST.TC004F6BEC'] if 'GB00559D20_NEST.TC004F6BEC' in self.names else None
        cell = next(f.target for f in self.cfields if f.kind == 'd7_catch_class')
        basemesh = next(a for a in self._selfptr_cells() if CATCH.class_name(self.c, a) == 'TC004F6BEC')
        cf = [Field(f.offset, f.width, f.kind, basemesh if f.target == cell else f.target) for f in self.cfields]
        nf = [Field(f.offset, f.width, f.kind, BASEMESH_CELL if f.kind == 'd7_catch_class' else f.target) for f in self.nfields]
        with self.assertRaisesRegex(CATCH.CatchClassRefusal, 'catch_class_not_exception'):
            CATCH.pair(self.c, self.at, cf, self.n, VA, nf)
        self.assertIsNone(tc)  # classes have no MAP name of their own: found through their self-pointer cell

    def test_cell_not_self_pointer_refused(self):
        nf = [Field(f.offset, f.width, f.kind, ETEXTURE_CELL + 4 if f.kind == 'd7_catch_class' else f.target)
              for f in self.nfields]
        with self.assertRaisesRegex(CATCH.CatchClassRefusal, 'catch_cell_not_vmt_self_pointer'):
            CATCH.pair(self.c, self.at, self.cfields, self.n, VA, nf)

    def test_field_offsets_differ_refused(self):
        nf = [Field(f.offset + 8 if f.kind == "d7_catch_class" else f.offset, f.width, f.kind, f.target) for f in self.nfields]
        with self.assertRaisesRegex(CATCH.CatchClassRefusal, 'catch_field_offsets_differ'):
            CATCH.pair(self.c, self.at, self.cfields, self.n, VA, nf)

    def test_stock_class_skipped(self):
        # a compiled catch class that is not TC<hex> (here SysUtils.Exception of the library) is not this rule's
        exc = next(a for a in self._selfptr_cells() if CATCH.class_name(self.c, a) == 'Exception')
        cf = [Field(f.offset, f.width, f.kind, exc if f.kind == 'd7_catch_class' else f.target) for f in self.cfields]
        self.assertEqual(CATCH.pair(self.c, self.at, cf, self.n, VA, self.nfields), [])

    def test_body_without_typed_handler_binds_nothing(self):
        # the parent LoadFromStream of the same library (try/finally only): no exception walker accepts it, no binding
        at = self.names['GB00559D20_NEST.TOSWOBJVectorFile.LoadFromStream']
        upper = min(a for a in self.names.values() if a > at)
        with self.assertRaisesRegex(Exception, 'catch_frame_required'):
            XCFG1.bounded(self.c, at, upper, self.crt)
        self.assertEqual(CATCH.bindings(self.c, at, upper - at, self.c, at, upper - at, {}, WALKERS, (self.crt, self.crt)), {})

    def _selfptr_cells(self):
        code = next(s for s in self.c.sections if s.Characteristics & 0x20)
        base = self.c.OPTIONAL_HEADER.ImageBase + code.VirtualAddress
        data = code.get_data()
        for off in range(0, len(data) - 80, 4):
            cell = base + off
            if int.from_bytes(data[off:off + 4], 'little') == cell + 76:
                try:
                    CATCH.class_name(self.c, cell)
                except Exception:
                    continue
                yield cell


if __name__ == '__main__':
    unittest.main()
