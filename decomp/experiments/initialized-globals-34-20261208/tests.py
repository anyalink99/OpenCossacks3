"""initialized-globals-34-20261208 tests: the `slot` type source (slot.py, COORDINATOR 2026-12-08) and, batch 33,
companions bound by an accepted layer's native-bindings.json (NativeBindingCompanionTests).

Fixture: a synthetic image (CODE below 0x500000, DATA above) with the two native accessor bodies of
ScriptMapPlayers (GetOGLTextureLODBias / SetOGLTextureLODBias byte patterns), the pointer cell C and the object T.
python tests.py"""
from pathlib import Path
import struct
import sys
import unittest

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import slot  # noqa: E402

C, T = 0x8FCCE8, 0x8F4C90
GET, SET = 0x401000, 0x401010
GET_CODE = b'\x51\xa1' + struct.pack('<I', C) + b'\x8b\x00\x89\x04\x24\xd9\x04\x24\x5a\xc3'
SET_CODE = b'\x55\x8b\xec\xa1' + struct.pack('<I', C) + b'\x8b\x55\x08\x89\x10\x5d\xc2\x04\x00'
SOURCE = """unit ScriptMapPlayers;
interface
var NativeSlot_008FCCE8:Pointer=Pointer($5359001D);
function GetOGLTextureLODBias():Single;stdcall;
procedure SetOGLTextureLODBias(bias:Single);stdcall;
implementation
function GetOGLTextureLODBias():Single;stdcall;
begin
 Result:=PField0_Single(NativeSlot_008FCCE8)^.Value;
end;
procedure SetOGLTextureLODBias(bias:Single);stdcall;
var Bits0:Integer absolute bias;
begin
 PField0_Integer(NativeSlot_008FCCE8)^.Value:=Bits0;
end;
end.
"""


class Img:
    def __init__(self, get=GET_CODE, set_=SET_CODE, relocs=None, cell=T, extra=()):
        self.mem = {}
        self.put(GET, get)
        self.put(SET, set_)
        self.put(C, struct.pack('<I', cell))
        self.put(T, bytes(4))
        for va, raw in extra:
            self.put(va, raw)
        self.relocs = set(relocs if relocs is not None else (C, GET + 2, SET + 4))

    def put(self, va, raw):
        for i, b in enumerate(raw):
            self.mem[va + i] = b

    def read(self, va, n):
        return bytes(self.mem.get(va + i, 0) for i in range(n))

    def u32(self, va):
        return struct.unpack('<I', self.read(va, 4))[0]

    def secname(self, va):
        return 'CODE' if va < 0x500000 else 'DATA'


def reader(body, offset, at):
    return dict(body=body, offset=offset, form='mem', base=None, index=None, write=False, size=4, disp=C,
                text='mov eax, dword ptr [0x%x]' % C, va=at)


def run(img=None, source=SOURCE, readers=None, entries=None, obj=None):
    img = img or Img()
    refs = {}
    for site in sorted(img.relocs):
        refs.setdefault(img.u32(site), []).append(site)
    readers = readers if readers is not None else {C: [reader(GET, 2, GET + 1), reader(SET, 4, SET + 3)]}
    entries = entries if entries is not None else {
        GET: ('ScriptMapPlayers', 'GetOGLTextureLODBias', 'u.pas', 'm'),
        SET: ('ScriptMapPlayers', 'SetOGLTextureLODBias', 'u.pas', 'm')}
    o = obj or dict(va=T, size=4, cells=[], readers=[])
    return slot.slot_type(o, img, refs, readers, entries, {GET: len(GET_CODE), SET: len(SET_CODE)},
                          lambda src: source)


class SlotTests(unittest.TestCase):
    def test_accepts_native_accessors(self):
        t, evid, problem = run()
        self.assertEqual((t, problem), ('Single', None))
        self.assertEqual([e['deref'] for e in evid], [dict(disp=0, width=4, write=False), dict(disp=0, width=4, write=True)])

    def test_refuses_mixed_width_reader(self):
        code = SET_CODE.replace(b'\x89\x10', b'\x66\x89\x10')  # mov word ptr [eax], dx
        self.assertEqual(run(Img(set_=code))[2], 'slot_mixed_width:2/4')

    def test_refuses_second_target(self):
        code = GET_CODE.replace(b'\x8b\x00', b'\x8b\x40\x04')  # mov eax, [eax + 4]
        self.assertEqual(run(Img(get=code))[2], 'slot_second_target:+4')

    def test_refuses_unrelocated_cell(self):
        self.assertEqual(run(Img(relocs=(GET + 2, SET + 4)))[2], 'slot_no_pointer_cell')

    def test_refuses_cell_with_other_value(self):
        self.assertEqual(run(Img(cell=T + 4))[2], 'slot_no_pointer_cell')

    def test_refuses_second_pointer_cell_without_reader(self):
        img = Img(extra=[(C + 0x10, struct.pack('<I', T))], relocs=(C, C + 0x10, GET + 2, SET + 4))
        self.assertEqual(run(img)[2], 'slot_cell_without_accepted_reader:%08X' % (C + 0x10))

    def test_refuses_no_reader(self):
        self.assertEqual(run(readers={})[2], 'slot_cell_without_accepted_reader:%08X' % C)

    def test_refuses_unaccepted_code_reference(self):
        self.assertEqual(run(readers={C: [reader(GET, 2, GET + 1)]})[2], 'slot_cell_other_reference:%08X' % C)

    def test_refuses_reader_outside_accepted_entries(self):
        self.assertEqual(run(entries={GET: ('ScriptMapPlayers', 'GetOGLTextureLODBias', 'u.pas', 'm')})[2],
                         'slot_reader_not_accepted_entry:%08X' % SET)

    def test_refuses_reader_of_another_type(self):
        source = SOURCE.replace('PField0_Single(NativeSlot_008FCCE8)', 'PField0_Integer(NativeSlot_008FCCE8)')
        self.assertEqual(run(source=source)[2], 'slot_types_disagree:Integer/Single')

    def test_refuses_write_of_unaliased_integer(self):
        source = SOURCE.replace('var Bits0:Integer absolute bias;', 'var Bits0:Integer;')
        self.assertEqual(run(source=source)[2], 'slot_types_disagree:Integer/Single')

    def test_refuses_untyped_source_use(self):
        source = SOURCE.replace(' Result:=PField0_Single(NativeSlot_008FCCE8)^.Value;',
                                ' Result:=PField0_Single(NativeSlot_008FCCE8)^.Value+Integer(NativeSlot_008FCCE8);')
        self.assertEqual(run(source=source)[2], 'slot_source_access_not_typed:ScriptMapPlayers.GetOGLTextureLODBias')

    def test_refuses_register_overwritten(self):
        code = GET_CODE.replace(b'\x8b\x00', b'\x8b\xc1\x8b\x00')  # mov eax, ecx before the dereference
        self.assertEqual(run(Img(get=code))[2], 'slot_register_overwritten')

    def test_refuses_x87_of_other_float(self):
        code = GET_CODE.replace(b'\x8b\x00\x89\x04\x24\xd9\x04\x24', b'\xdd\x00\x90\x90\x90\x90\x90\x90')  # fld qword [eax]
        self.assertEqual(run(Img(get=code))[2], 'slot_mixed_width:4/8')

    def test_refuses_object_with_cells(self):
        self.assertEqual(run(obj=dict(va=T, size=4, cells=[dict(at=T)], readers=[]))[2], 'slot_object_has_cells_or_readers')

    def test_refuses_extent_other_than_type(self):
        self.assertEqual(run(obj=dict(va=T, size=8, cells=[], readers=[]))[2], 'slot_width_differs_from_type:Single')


UTF8 = """unit C3OSWSerialization;
interface
var UTF8BMP,UTF8Replacement,UTF8Shift:Cardinal;
function DecodeUTF8(const s:AnsiString):WideString;
implementation
var Hidden:Cardinal;
function DecodeUTF8(const s:AnsiString):WideString;begin end;
end.
"""
R = 0x8FB43C


class NativeBindingCompanionTests(unittest.TestCase):
    """batch 33: a variable an accepted, installed layer binds by name in native-bindings.json is a companion."""

    def setUp(self):
        import tempfile
        import discover
        self.d = discover
        self.tmp = tempfile.TemporaryDirectory()
        root = Path(self.tmp.name)
        self.saved = discover.ROOT, discover.REC
        discover.ROOT, discover.REC = root, root / 'decomp/recovered'
        discover._IFACE.clear()
        discover.COMPANION_FILE.clear()
        (root / 'decomp/recovered/osw').mkdir(parents=True)
        (root / 'decomp/recovered/osw/C3OSWSerialization.pas').write_text(UTF8, encoding='latin1')
        self.exp = root / 'decomp/experiments/save-replay-x'
        self.exp.mkdir(parents=True)
        self.manifest = dict(pascal_layers=[dict(module='save-replay-x', sources=[dict(path='osw/C3OSWSerialization.pas')])])
        self.ledger = dict(experiments=['decomp/experiments/save-replay-x/proof.json'])

    def tearDown(self):
        self.d.ROOT, self.d.REC = self.saved
        self.d._IFACE.clear()
        self.d.COMPANION_FILE.clear()
        self.tmp.cleanup()

    def write(self, bindings, proof=None):
        import json
        (self.exp / 'native-bindings.json').write_text(json.dumps(bindings), encoding='utf-8')
        (self.exp / 'proof.json').write_text(json.dumps(dict(bindings=bindings) if proof is None else proof), encoding='utf-8')
        return self.d.companions(self.manifest, self.ledger)

    def test_accepts_bound_interface_variable(self):
        comp = self.write({'C3OSWSerialization.UTF8Replacement': R})
        self.assertEqual(comp[R], [('C3OSWSerialization', 'UTF8Replacement', 'osw/C3OSWSerialization.pas', 'save-replay-x')])
        self.assertEqual(self.d.companion_file(comp[R][0]), 'native-bindings.json')
        self.assertEqual(self.d.companion_type(comp[R][0])[1], 'Cardinal')

    def test_word_copy_reader_with_zero_tail_takes_the_declared_cardinal(self):
        comp = self.write({'C3OSWSerialization.UTF8Replacement': R})
        rd = dict(body=0x89D580, name='C3OSWSerialization.DecodeUTF8', va=0x89D62B, text='mov cx, word ptr [0x8fb43c]',
                  evidence='x', form='mem', base=None, index=None, type='Word')
        o = dict(va=R, size=4, raw=bytes.fromhex('fdff0000'), cells=[], readers=[rd], owner='accepted_reader')
        ty, tsrc = self.d.decide(o, comp)[:2]
        self.assertEqual((ty.text, tsrc), ('Cardinal', 'companion'))
        alone = self.d.decide(o, {})[0]  # without the binding: a Word whose 2-byte tail is not the dcc32 fill
        self.assertEqual(alone.text, 'Word')
        self.assertIsNone(self.d.fits(alone, o))

    def test_refuses_binding_not_in_proof(self):
        self.assertNotIn(R, self.write({'C3OSWSerialization.UTF8Replacement': R}, proof={'bindings': {}}))

    def test_refuses_other_va_in_proof(self):
        proof = {'bindings': {'C3OSWSerialization.UTF8Replacement': R + 4}}
        self.assertNotIn(R, self.write({'C3OSWSerialization.UTF8Replacement': R}, proof=proof))

    def test_refuses_unaccepted_experiment(self):
        self.ledger['experiments'] = []
        self.assertNotIn(R, self.write({'C3OSWSerialization.UTF8Replacement': R}))

    def test_refuses_uninstalled_layer(self):
        self.manifest['pascal_layers'] = []
        self.assertNotIn(R, self.write({'C3OSWSerialization.UTF8Replacement': R}))

    def test_refuses_implementation_variable(self):
        self.assertNotIn(R, self.write({'C3OSWSerialization.Hidden': R}))

    def test_refuses_unit_outside_layer(self):
        self.assertNotIn(R, self.write({'OtherUnit.UTF8Replacement': R}))

    def test_refuses_code_address(self):
        self.assertEqual(self.write({'C3OSWSerialization.UTF8Replacement': 0x89D580}), {})


class AnsiStringTests(unittest.TestCase):
    """batch 33: a companion AnsiString typed constant is expressible only as '' (nil: 4 zero bytes, no fill)."""

    def test_empty_literal(self):
        import discover
        self.assertEqual(discover.literal('AnsiString', bytes(4)), "''")

    def test_refuses_non_nil(self):
        import discover
        self.assertIsNone(discover.literal('AnsiString', bytes.fromhex('90178900')))

    def test_companion_types_address_only_reader(self):
        import discover
        o = dict(va=0x8FB27C, size=4, raw=bytes(4), cells=[], readers=[], owner='native_reader_only')
        ty = discover.resolve('AnsiString', {})
        self.assertEqual((ty.text, ty.size, discover.fits(ty, o)), ('AnsiString', 4, 0))
        self.assertFalse(discover.compatible(ty, discover.scalar('Integer')))



class ClassRefTests(unittest.TestCase):
    """batch 34: a companion of a class type is a 4-byte object reference, expressible only as nil."""

    def test_parse_class_types(self):
        import discover
        t = discover.parse_unit_types("unit G;\ninterface\ntype\nTGa = class(TObject) end;\nTGc = class;\nTM = class of TGa;\nimplementation\nend.\n")
        self.assertEqual((t['TGa'].kind, t['TGa'].size, t['TGa'].scalars()), ('classref', 4, ['Pointer']))
        self.assertIn('TGc', t)
        self.assertNotIn('TM', t)

    def test_nil_only(self):
        import discover
        ty = discover.Ty('classref', 'TGa', 4)
        self.assertEqual(discover.values(ty, bytes(4), 0x8F4D4C, {}, {}), 'nil')
        self.assertIsNone(discover.values(ty, bytes.fromhex('10203000'), 0x8F4D4C, {}, {}))
        self.assertIsNone(discover.values(ty, bytes(4), 0x8F4D4C, {0x8F4D4C: 0x8F0000}, {}))

    def test_companion_decides_native_reader_only(self):
        import discover
        o = dict(va=0x8F4D4C, size=4, raw=bytes(4), cells=[], readers=[], owner='native_reader_only')
        entry = ('GC008800D8', 'dep_008F4D4C', 'x/GC008800D8.pas', 'exp')
        saved = discover.companion_type
        discover.companion_type = lambda e: (discover.Ty('classref', 'TGa', 4), 'TGa')
        try:
            ty, tsrc = discover.decide(o, {0x8F4D4C: [entry]})[:2]
        finally:
            discover.companion_type = saved
        self.assertEqual((ty.text, tsrc), ('TGa', 'companion'))


class PointeeTests(unittest.TestCase):
    """batch 34: the pointee type named by the accepted declaration of the cell that holds the object's address."""

    def setUp(self):
        import tempfile
        import discover
        self.d = discover
        self.tmp = tempfile.TemporaryDirectory()
        self.saved = discover.REC
        discover.REC = Path(self.tmp.name)
        (discover.REC / 'u').mkdir()
        self.write('var CurrentSide:array[0..0]of PByte;')

    def tearDown(self):
        self.d.REC = self.saved
        self.tmp.cleanup()

    def write(self, decl):
        (self.d.REC / 'u/C3PlayerGraph.pas').write_text('unit C3PlayerGraph;\ninterface\n' + decl + '\nimplementation\nend.\n')

    def img(self, value=0x8FA5C0, relocs=(0x8FCC08,)):
        class I:
            def __init__(s):
                s.relocs = set(relocs)

            def section(s, name):
                return dict(va=0x8F2000, rsize=0xB000)

            def u32(s, va):
                return value
        return I()

    def run_(self, refs=None, img=None, comp=None):
        o = dict(va=0x8FA5C0, size=4, raw=bytes.fromhex('018d4000'), cells=[], readers=[], owner='native_reader_only')
        comp = comp if comp is not None else {0x8FCC08: [('C3PlayerGraph', 'CurrentSide', 'u/C3PlayerGraph.pas', 'save-replay-13')]}
        return self.d.pointee_of(o, img or self.img(), refs if refs is not None else {0x8FA5C0: [0x8FCC08]}, comp)

    def test_accepts_array_of_pbyte(self):
        t, evid, problem = self.run_()
        self.assertEqual((t, problem), ('Byte', None))
        o = dict(va=0x8FA5C0, size=4, raw=bytes.fromhex('018d4000'), cells=[], readers=[], owner='native_reader_only')
        ty, tsrc = self.d.decide(o, {}, None, (t, evid, problem))[:2]
        self.assertEqual((ty.text, tsrc), ('Byte', 'pointee'))

    def test_plain_alias(self):
        self.write('var CurrentSide:PWord;')
        self.assertEqual(self.run_()[0], 'Word')

    def test_refuses_untyped_pointer(self):
        self.write('var CurrentSide:Pointer;')
        self.assertEqual(self.run_()[2], 'pointee_declarations_disagree')

    def test_refuses_redeclared_alias(self):
        self.write('type PByte=^Integer;\nvar CurrentSide:PByte;')
        self.assertEqual(self.run_()[2], 'pointee_declarations_disagree')

    def test_refuses_other_cell_value(self):
        self.assertEqual(self.run_(img=self.img(value=0x8FA5C4))[2], 'pointee_reference_not_a_cell')

    def test_refuses_unrelocated_cell(self):
        self.assertEqual(self.run_(img=self.img(relocs=()))[2], 'pointee_reference_not_a_cell')

    def test_refuses_code_reference(self):
        self.assertEqual(self.run_(refs={0x8FA5C0: [0x78EFFA]})[2], 'pointee_reference_not_a_cell')

    def test_no_declaration(self):
        self.assertEqual(self.run_(comp={})[2], 'pointee_no_typed_cell')

    def test_extent_must_fit(self):
        o = dict(va=0x8FA5C0, size=4, raw=bytes.fromhex('01000000'), cells=[], readers=[], owner='native_reader_only')
        self.assertEqual(self.d.decide(o, {}, None, ('Byte', [], None))[4], 'pointee_extent_differs:Byte')


if __name__ == '__main__':
    unittest.main()
