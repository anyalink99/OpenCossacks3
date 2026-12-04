"""PropData route (class-propdata-witness-20261204, wave 13 TINFO, owner question Q-TINFO-1): a versioned copy of the
thirteenth route (class-metadata-witness-13-20261204), chunk prefix class_propdata_witness_32/, measurement variables
CWP_*. Every gate, rule and test of the thirteenth route is kept. This route selects only (1) the published PropInfo
records (PropData, roles pd.*) of declared classes whose ti.props gate passes and (2) enumeration TypeInfo fields
(enum.*); it adds the declared unit OSWContext (four enumerations of the native OSWContext TypeInfo).

Thirteenth route (class-metadata-witness-13-20261204): a versioned copy of the twelfth route (class-metadata-witness-12-20261203),
chunk prefix class_metadata_witness_31j/, measurement variables CW13_*. Every gate, rule and test of the twelfth route is
kept; the thirteenth route adds one unit-evidence source (owner question Q-META10-1): the unit name of the class's own
tkClass TypeInfo record when the VMT does not link it (vmtTypeInfo = nil, a $M- class whose TypeInfo is emitted for a
published property of another class), and the accepted unit XCollisionMask of the XWorldDestroy revision.

Twelfth route (class-metadata-witness-12-20261203): a versioned copy of the tenth route (class-metadata-witness-10-20261203), chunk prefix
class_metadata_witness_31i/, measurement variables CW12_*. Every gate, rule and test of the tenth route (incl. the memberless
type-stub rule, owner decision Q-META6-1 A) is kept unchanged; the twelfth route is parallel to the eleventh (scene objects) and adds
accepted units and declarations of other units only (e.g. the XPattern revision).

Tenth route (class-metadata-witness-10-20261203): a versioned copy of the ninth route (class-metadata-witness-9-20261203), chunk prefix
class_metadata_witness_31g/, measurement variables CW10_*. Every gate, rule and test of the ninth route is kept unchanged;
the tenth route adds declarations only (scene objects of OSWScene and descendants; protected properties of
TOSWBaseSceneObject, V2 slot 14).

Ninth route (class-metadata-witness-9-20261203): a versioned copy of the eighth route (class-metadata-witness-8-20261202), chunk prefix
class_metadata_witness_31f/, measurement variables CW9_*. Every gate, rule and test of the eighth route is kept unchanged;
the ninth route adds the owner decisions of 2026-12-03 (V2 virtual dep_<VA> slot placeholders, V4 fields evidenced by
other classes' methods), WideString/interface InitTable fields and declarations. New tests refuse a V2 slot bound to
another body, a slot the class does not introduce, a wrong installed state, compiled placeholders in swapped slots or
of another class; accept a V4 citation from a descendant's installed method and refuse one of the class itself, of a
class whose routines do not hold it, or under another class's VMT; refuse an InitTable interface field of another
interface type.

Eighth route (class-metadata-witness-8-20261202): a versioned copy of the seventh route (class-metadata-witness-7-20261202), chunk prefix
class_metadata_witness_31e/, measurement variables CW8_*. Every gate, rule and test of the seventh route is kept unchanged;
the eighth route adds declarations only (declarations/, declarations.json): classes whose own fields are evidenced by
installed routines of the class itself (bodies accepted since the seventh route), persistent object lists with own
fields. Owner decisions V2 and V4 are not used.

Negative tests of the seventh-route evidence gates (python tests.py, repository root or scratch root).

Seventh route (class-metadata-witness-7-20261202): the sixth route's tests are kept (the two B2 tests that used
TOSWBaseSceneObject.FChildren, now declared with its real class, use FScene and TOSWCustomSceneObject.FMaterial);
new tests refuse a V1 interface method bound to another body or with another dispatch kind, a missing interface
slot, a resolution clause to a non-dep_ method, a compiled witness whose resolution clauses swap two bodies; a V3
dynamic array of another element type or at an offset without an anonymous InitTable entry; a V5 layout-only field
that installed code accesses, a second layout-only field and a layout-only field whose type has another size; a
field block alignment hole without block_align or with an ancestor that has no 8-aligned field.

Sixth route (class-metadata-witness-6-20261202): the fifth route's tests are kept; new tests refuse a unit routine of
another unit, a unit routine cited as a method, a B2 type that is no ancestor of the real class, a skipped
intermediate class, a class reference load of another class, an InitTable field of another type, B1 segment evidence
for a class with TypeInfo or with an unnamed segment, and B3 names in a non-native unit, in a GLScene unit or of an
official library class.

Tenth route: five tests of evidence.type_stub (memberless accepted-layer classes; owner question Q-META6-1 A).

Each test mutates one input in memory and requires the gate to refuse it; the unmutated inputs must pass. One test
compiles a mutated declaration unit (one DCC32 run).
"""
import copy
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
import evidence as E  # noqa: E402
import witness as W  # noqa: E402

read = lambda p: (ROOT / p).read_bytes()
native = W.Image(read('decomp/game/cossacks.exe'))
meta = json.loads(read('decomp/reference/delphi_metadata.json'))
idr = read('derived/cossacks_idr.map').decode('latin1')
decl = json.loads(read(W.EXP + 'declarations.json'))
results = []


def refuses(name, fn):
    try:
        fn()
    except ValueError as error:
        results.append((name, True, str(error)[:120]))
        return
    results.append((name, False, 'accepted'))


def mutated(cls, change):
    d = copy.deepcopy(decl)
    change(next(c for c in d['classes'] if c['cls'] == cls))
    return lambda: E.declared_fields(read, native, d, meta, idr)


E.declared_fields(read, native, decl, meta, idr)  # baseline passes


def shift(c):
    f = next(f for f in c['fields'] if f['name'] == 'FPlayerRace')
    item = next(i for i in f['code'] if i['va'] == '00613C34')  # mov edx, [ebx+10h]
    item['va'] = '00613C3E'  # mov edx, [ebx+14h]: same routine and mnemonic, another field


def foreign_routine(c):
    c['fields'][0]['code'][0]['routine'] = '004CC92C'  # SetDeferred: not a VMT/dynamic/IDR method of the class


def wrong_width(c):
    c['fields'][0]['size'] = 4


def drop_field(c):
    c['fields'].pop()


def wrong_unit(c):
    c['unit'] = 'OSWObjects'


refuses('cited access reads another offset', mutated('TXPoolBehaviour', shift))
refuses('cited routine is not a method of the class', mutated('TOSWObjectEffect', foreign_routine))
refuses('field width differs from the access width', mutated('TOSWObjectEffect', wrong_width))
refuses('uncovered own bytes', mutated('TXPoolBehaviour', drop_field))
refuses('unit evidence differs', mutated('TXPoolBehaviour', wrong_unit))
refuses('dep_<VA> that is no accessor', lambda: E.declared_methods(
    'unit U; interface type T = class(TObject) procedure dep_0062183C(V: Boolean); end; implementation end.'))
refuses('method other than a dep_<VA> boundary', lambda: E.declared_methods(
    'unit U; interface type T = class(TObject) private F: Boolean; procedure SetF(V: Boolean); published '
    'property P: Boolean read F write SetF; end; implementation end.'))
accepted = E.ledger(read)
results.append(('bound() refuses an address outside the ledger', not E.bound(0x401001, 'T.dep_00401001', 'declared', accepted, {}),
                ''))
results.append(('bound() refuses a dep_ name of another address', not E.bound(0x62183C, 'T.dep_00621840', 'declared', accepted, {}),
                ''))


def compiled_property_gate():
    """TXTurnObjectBehaviour with its setter bound to the wrong address: the property gate refuses it."""
    spec = json.loads(read(W.EXP + 'groups.json'))
    g = spec['groups']['declarations']
    unit = W.EXP + 'declarations/XBehaviours.pas'
    text = read(unit).replace(b'dep_0062183C', b'dep_0062183D')
    reader = lambda p: text if p == unit else read(p)
    import witness
    saved = witness.check_provenance
    witness.check_provenance = lambda *a: None  # the mutated unit is (rightly) no longer pinned
    try:
        image = witness.compile_group(reader, spec, 'declarations')
    finally:
        witness.check_provenance = saved
    vmts = witness.classes_of(image)
    v = int(next(c for c in decl['classes'] if c['cls'] == 'TXTurnObjectBehaviour')['vmt'], 16)
    manifest = json.loads(read('decomp/recovered/project.json'))
    why = E.properties(native, image, v, vmts['XBehaviours.TXTurnObjectBehaviour'], 'declared', accepted,
                       E.accepted_names(manifest))
    E.require(why is None, why)


refuses('published setter bound to another address (compiled)', compiled_property_gate)


# ---- sixth route ----
def item(c, fname, va=None):
    f = next(f for f in c['fields'] if f['name'] == fname)
    return f, (next(i for i in f['code'] if i['va'] == va) if va else (f.get('code') or [None])[0])


def foreign_unit_routine(c):  # OSWFireFX unit routine 0x887184 reads [ebx+0A0h] (4 bytes): not of OSWThorFX
    f, i = item(c, 'FManagerList')
    f['code'] = [dict(i, va='0088719C', routine='00887184', insn='mov esi, dword ptr [ebx + 0xa0]', routine_kind='unit routine')]
    f.pop('type_code', None)


def unit_routine_as_method(c):
    f, i = item(c, 'FAbsoluteMatrix', '004CA174')
    i.pop('routine_kind')


def not_an_ancestor(c):
    f, _ = item(c, 'FScene')
    f['type'] = 'TOSWCoordinates'


def skipped_intermediate(c):  # seventh route: FScene (TOSWScene -> TOSWUpdateAbleComponent), TOSWScene not named
    f, _ = item(c, 'FScene')
    f['not_declarable'] = {}


def other_class_reference(c):  # seventh route: FMaterial's type evidence moved to its store, no class reference load
    f, _ = item(c, 'FMaterial')
    f['type_code'] = [dict(f['type_code'][0], va=f['code'][0]['va'])]


def inittable_type(c):
    f, _ = item(c, 'FResourceName')
    f['type'] = 'Integer'


def segment_with_typeinfo(c):
    c['unit_evidence'] = 'IDR unit segment'


refuses('unit routine of another unit', mutated('TOSWThorFXRenderer', foreign_unit_routine))
refuses('unit routine cited as a method of the class', mutated('TOSWBaseSceneObject', unit_routine_as_method))
refuses('B2 type is no ancestor of the real class', mutated('TOSWBaseSceneObject', not_an_ancestor))
refuses('B2 intermediate class not named', mutated('TOSWBaseSceneObject', skipped_intermediate))
refuses('B2 type evidence that is no class reference load', mutated('TOSWCustomSceneObject', other_class_reference))
refuses('InitTable field of another type', mutated('TDataFile', inittable_type))
refuses('B1 segment evidence for a class with TypeInfo', mutated('TVectorFile', segment_with_typeinfo))
results.append(('B1 unnamed _UnitNNN segment is no evidence (TOSWListHandle)',
                E.segment_unit(native, 0x4BF388, idr) is None, ''))
results.append(('B1 named segment (TOSWTextureImageEditor -> OSWTexture)',
                E.segment_unit(native, next(c['vmt'] for c in meta['classes'] if c['name'] == 'TOSWTextureImageEditor'), idr)
                == 'OSWTexture', ''))


def b3():
    import discover as D
    byvmt = {c['vmt']: c for c in meta['classes'] if native.u32(c['vmt'] - 76) == c['vmt']}
    D.b3_state(native, meta, byvmt, D.native_units(meta, idr), idr)
    return [D.b3_allowed('TDataFile', 'OSWApplicationFileIO'), D.b3_allowed('TDataFile', 'OSWVectorFileObjects'),
            D.b3_allowed('TDataFile', 'ApplicationFileIO'), D.b3_allowed('TPersistentObjectList', 'OSWVectorLists'),
            D.b3_allowed('TList', 'Classes'), D.b3_allowed('EOpenGLError', 'OSWScene')]




# ---- seventh route ----
def intf_other_body(c):
    c['interfaces'][0]['methods'][1]['dep'] = '0089D978'  # _AddRef bound to _Release's body


def intf_other_kind(c):
    c['interfaces'][0]['methods'][3]['native'] = 'static'  # WriteToFiler: the native thunk dispatches virtually


def intf_missing(c):
    c.pop('interfaces')


def layout_accessed(c):
    f, _ = item(c, 'FOwnsItems')
    f.update(evidence='layout')
    f.pop('code')


def layout_twice(c):
    for name in ('FRadius', 'FSlices'):
        f = next(f for f in c['fields'] if f['name'] == name)
        f.update(evidence='layout', type='Integer')


def layout_size(c):
    f = next(f for f in c['fields'] if f['name'] == 'FRadius')
    f.update(evidence='layout', type='Word')


def no_block_align(c):
    c.pop('block_align')


def block_align_other_ancestor(c):
    c['block_align'] = dict(c['block_align'], ancestor='TOSWCustomSceneObject')  # no 8-aligned field of its own


def dyn_element(c):
    f = next(f for f in c['fields'] if f['name'] == 'data')
    f['type'] = 'array of Word'


def dyn_offset(c):
    f = next(f for f in c['fields'] if f['name'] == 'pcmOffset')
    f.update(evidence='InitTable', type='array of Byte')
    f.pop('code')


refuses('V1 interface method bound to another installed body', mutated('TPersistentObject', intf_other_body))
refuses('V1 interface method with another dispatch kind', mutated('TPersistentObject', intf_other_kind))
refuses('V1 interface slot not declared (uncovered layout)', mutated('TPersistentObject', intf_missing))
refuses('V1 resolution clause to a method that is no dep_<VA>', lambda: E.declared_methods(
    'unit U; interface type I = interface procedure M; end; T = class(TObject, I) procedure I.M = DoM; '
    'procedure DoM; end; implementation end.'))
results.append(('V1 resolution clauses to dep_<VA> boundaries are accepted', E.declared_methods(
    'unit U; interface type I = interface procedure M; end; T = class(TObject, I) procedure I.M = dep_0089D868; '
    'procedure dep_0089D868; end; implementation end.') == {0x89D868}, ''))


def compiled_interface_gate():
    """TPersistentObject with _AddRef and _Release resolved to each other's dep_<VA>: interface_methods refuses."""
    spec = json.loads(read(W.EXP + 'groups.json'))
    unit = W.EXP + 'declarations/OSWPersistentClasses.pas'
    text = read(unit).replace(b'_AddRef = dep_0089D96C', b'_AddRef = dep_0089DXXX').replace(
        b'_Release = dep_0089D978', b'_Release = dep_0089D96C').replace(b'_AddRef = dep_0089DXXX', b'_AddRef = dep_0089D978')
    reader = lambda p: text if p == unit else read(p)
    import witness
    saved = witness.check_provenance
    witness.check_provenance = lambda *a: None  # the mutated unit is (rightly) no longer pinned
    try:
        image = witness.compile_group(reader, spec, 'declarations')
    finally:
        witness.check_provenance = saved
    vmts = witness.classes_of(image)
    v = int(next(c for c in decl['classes'] if c['cls'] == 'TPersistentObject')['vmt'], 16)
    why = E.interface_methods(native, image, v, vmts['OSWPersistentClasses.TPersistentObject'], accepted)
    E.require(why is None, why)


refuses('V1 compiled resolution clauses swapping two bodies', compiled_interface_gate)
refuses('V3 dynamic array of another element type', mutated('TOSWWAVFile', dyn_element))
refuses('V3 dynamic array field without an anonymous InitTable entry', mutated('TOSWWAVFile', dyn_offset))
refuses('V5 layout-only field that installed code accesses', mutated('TPersistentObjectList', layout_accessed))
refuses('V5 second layout-only field', mutated('TOSWSphere', layout_twice))
refuses('V5 layout-only field of another size', mutated('TOSWSphere', layout_size))
refuses('field block alignment not declared (hole before FRadius)', mutated('TOSWSphere', no_block_align))
refuses('field block alignment from an ancestor without 8-aligned field', mutated('TOSWSphere', block_align_other_ancestor))
got = b3()
results.append(('B3 accepts TDataFile in its native unit OSWApplicationFileIO', got[0], ''))
results.append(('B3 refuses a GLScene name in another game unit', not got[1], ''))
results.append(('B3 refuses a GLScene unit name (ApplicationFileIO)', not got[2], ''))
results.append(('B3 refuses TPersistentObjectList outside OSWPersistentClasses', not got[3], ''))
results.append(('B3 refuses an official library class (TList)', not got[4], ''))
results.append(('B3 refuses an ambiguous name (two game classes EOpenGLError)', not got[5], ''))


# ---- ninth route (owner decisions V2 and V4 of 2026-12-03)
def v2_other_body(c):
    c['virtual_slots'][1]['dep'] = c['virtual_slots'][0]['dep']  # slot 14 bound to slot 13's body (GetDuration)


def v2_not_introduced(c):
    c['virtual_slots'][0]['slot'] = 12  # slot 12 is TOSWCadenceAbleComponent's, not introduced by the class


def v2_installed_state(c):
    c['virtual_slots'][0]['installed'] = not c['virtual_slots'][0]['installed']


V4_ITEM = dict(va='0079D7E8', routine='0079D4D8', insn='mov dword ptr [ebx + 0x10], eax', routine_kind='other class method',
               other_class='TXFormationLogicBase', other_vmt='0079175C',
               note='slot-3 method of the descendant TXFormationLogicBase writes the first element of FDirection')


def v4_add(change=None):
    def go(c):
        f = next(f for f in c['fields'] if f['name'] == 'FDirection')
        item = dict(V4_ITEM, routine_proof=next(r['proof_sources'][0] for r in json.loads(read('recovery/accepted.json'))
                                                ['functions'] if r['va'] == 0x79D4D8))
        if change:
            change(item)
        f['code'] = [item]
    return go


def v4_same_class(item):
    item.update(other_class='TXStretchLogicBase', other_vmt='00791470')


def v4_not_its_method(item):
    item.update(other_class='TXVideoPlayList', other_vmt='008D1B60')  # 0x79D4D8 is no routine of TXVideoPlayList


def v4_wrong_vmt(item):
    item['other_vmt'] = '00791878'  # TXFormationLogicPointDot's VMT under TXFormationLogicBase's name


def initable_other_interface(c):
    next(f for f in c['fields'] if f['name'] == 'FGraphBuilder')['type'] = 'IMediaControl'


class FakeImage:
    """A compiled witness stub: VMT slot cells and MAP publics (virtual_slot_methods reads only these)."""
    def __init__(self, slots):
        self.cells = {0x1000 + 4 * k: 0x2000 + k for k in slots}
        self.publics = {0x2000 + k: name for k, name in slots.items()}

    def u32(self, va):
        return self.cells[va]


vp = next(c for c in decl['classes'] if c['cls'] == 'TXBaseVideoPlayer')
vpv = int(vp['vmt'], 16)
good = FakeImage({13: 'TXBaseVideoPlayer.dep_008D1CE4', 14: 'TXBaseVideoPlayer.dep_008D1C98', 15: 'TXBaseVideoPlayer.dep_008D1C90'})
swap = FakeImage({13: 'TXBaseVideoPlayer.dep_008D1C98', 14: 'TXBaseVideoPlayer.dep_008D1CE4', 15: 'TXBaseVideoPlayer.dep_008D1C90'})
other = FakeImage({13: 'TXVideoPlayer.dep_008D1CE4', 14: 'TXBaseVideoPlayer.dep_008D1C98', 15: 'TXBaseVideoPlayer.dep_008D1C90'})
refuses('V2 virtual slot bound to another installed body', mutated('TXBaseVideoPlayer', v2_other_body))
refuses('V2 slot the class does not introduce', mutated('TOSWUpdateAbleComponent', v2_not_introduced))
refuses('V2 installed state that the ledger contradicts', mutated('TXBaseVideoPlayer', v2_installed_state))
results.append(('V2 compiled placeholders in native slot order are accepted', E.virtual_slot_methods(native, good, vpv, 0x1000, vp) is None, ''))
results.append(('V2 compiled placeholders in swapped slots are refused', E.virtual_slot_methods(native, swap, vpv, 0x1000, vp) is not None, ''))
results.append(('V2 compiled slot bound to another class\'s method is refused', E.virtual_slot_methods(native, other, vpv, 0x1000, vp) is not None, ''))
results.append(('V2 placeholders are the virtual dep_<VA> methods only', E.virtual_placeholders(
    'unit U; interface type T = class(TObject) procedure dep_00890850; virtual; procedure dep_00890854; '
    'function dep_008D1CE4: Double; virtual; end; implementation end.') == {0x890850, 0x8D1CE4}, ''))
try:
    mutated('TXStretchLogicBase', v4_add())()
    results.append(('V4 a descendant\'s installed method as field evidence is accepted', True, ''))
except ValueError as error:
    results.append(('V4 a descendant\'s installed method as field evidence is accepted', False, str(error)[:120]))
refuses('V4 other class method of the class itself', mutated('TXStretchLogicBase', v4_add(v4_same_class)))
refuses('V4 routine that is no method of the named class', mutated('TXStretchLogicBase', v4_add(v4_not_its_method)))
refuses('V4 other class named with another class\'s VMT', mutated('TXStretchLogicBase', v4_add(v4_wrong_vmt)))
refuses('InitTable interface field of another interface type', mutated('TXVideoPlayer', initable_other_interface))
# ---- tenth route (Q-META6-1 A): memberless type stubs of accepted code layers ----
byname = {c['name']: c['vmt'] for c in meta['classes'] if native.u32(c['vmt'] - 76) == c['vmt']}
bso, uac = byname['TOSWBaseSceneObject'], byname['TOSWUpdateAbleComponent']
results.append(('stub: memberless class whose native class has own fields is no witness', E.type_stub(native, bso, chr(10) + '  ') is True, ''))
results.append(('stub: `class(TParent);` (empty body) likewise', E.type_stub(native, bso, '') is True, ''))
results.append(('stub: a class with a member stays a witness', E.type_stub(native, bso, ' FX: Integer; ') is False, ''))
results.append(('stub: memberless class without native own fields stays a witness', E.type_stub(native, uac, '') is False, ''))
results.append(('stub: a class whose body is not found stays a witness', E.type_stub(native, bso, None) is False, ''))
# ---- thirteenth route (Q-META10-1): unit of a class's own detached tkClass TypeInfo ----
import struct  # noqa: E402
CM, CI = 0x849970, 0x849A98  # XCollisionMask.TXCollisionMask / TXCollisionInterface ($M-, vmtTypeInfo nil)
TM, TI = 0x849998, 0x849AB4  # their class TypeInfo records (PropType of TXCollisionInterface.Mask / TXGroup.CollisionInterface)


def detached(patches=()):
    data = bytearray(native.data)
    for va, value in patches:
        o = native.off(va)
        data[o:o + len(value)] = value
    image = W.Image(bytes(data))
    image.typeinfo_cells_cache = image.typeinfo_cells()
    return E.detached_class_units(image, meta)


base_units = detached()
results.append(('detached TypeInfo: both XCollisionMask classes take unit XCollisionMask',
                base_units.get(CM) == 'XCollisionMask' and base_units.get(CI) == 'XCollisionMask', ''))
linked = [c['vmt'] for c in meta['classes'] if native.u32(c['vmt'] - 76) == c['vmt'] and native.u32(c['vmt'] - 60)]
results.append(('detached TypeInfo: a class with a linked TypeInfo is never re-evidenced',
                not set(linked) & set(base_units), ''))
results.append(('detached TypeInfo: a class with a metadata unit is never re-evidenced',
                not {c['vmt'] for c in meta['classes'] if c['unit']} & set(base_units), ''))
cls_type = lambda ti: ti + 2 + native.u8(ti + 1)
two = detached([(cls_type(TI), struct.pack('<I', CM))])  # TXCollisionInterface's record now names the mask's VMT
results.append(('detached TypeInfo: two records naming one VMT are no evidence', CM not in two and CI not in two, ''))
other_parent = detached([(cls_type(TM) + 4, struct.pack("<I", 0x849AB0))])  # ParentInfo -> TXCollisionInterface cell
results.append(('detached TypeInfo: a ParentInfo cell that reaches another class is no evidence', CM not in other_parent, ''))
bad_unit = detached([(cls_type(TM) + 11, b'9')])  # unit name XCollisionMask -> 9CollisionMask
results.append(('detached TypeInfo: a unit name that is no identifier is no evidence', CM not in bad_unit, ''))
renamed = detached([(TM + 2, b'Y')])  # record name TXCollisionMask -> TYCollisionMask
results.append(('detached TypeInfo: a record whose name differs from the class name is no evidence', CM not in renamed, ''))
# ---- PropData route (Q-TINFO-1): published PropInfo records and enumeration fields only ----
BVP = 0x8D1864  # XVideoPlayer.TXBaseVideoPlayer class TypeInfo
pf = native.prop_fields(BVP)
results.append(('PropData: TXBaseVideoPlayer has 7 PropInfo records laid out to 0x8D198E',
                pf[0] == (0x8D188E, 2, 'count') and len(pf) == 1 + 7 * 8 and pf[-1][0] + pf[-1][1] == 0x8D198E, ''))
selection = json.loads(read(W.EXP + 'selection.json'))
results.append(('PropData: only pd.* and enum.* roles are selected',
                bool(selection) and all(r[2].startswith(('pd.', 'enum.')) for r in selection), ''))
results.append(('PropData: no static method accessor (code address) is selected',
                all(not (r[2].split('#')[0] in ('pd.get', 'pd.set', 'pd.stored')
                         and (native.u32(r[0] + native.delta) >> 24 not in (0xFE, 0xFF)
                              and native.u32(r[0] + native.delta) not in (0, 1))) for r in selection), ''))
results.append(('PropData: every selected PropType is a relocated cell of a unique named TypeInfo',
                all(r[0] + native.delta in native.reloc and len(native.typeinfo_cells().get(
                    W.type_ref(native, native.u32(r[0] + native.delta)), [])) == 1
                    for r in selection if r[2].startswith('pd.type#')), ''))
bindings = json.loads(read(W.EXP + 'bindings.json'))
first_type = next((str(r[0]) for r in selection if r[2].startswith('pd.type#')), None)


def rebound(change):
    b = json.loads(json.dumps(bindings))
    change(b[first_type])
    data = (json.dumps(b, indent=1, sort_keys=True) + chr(10)).encode()
    return lambda: W.fields(lambda p: data if p == W.EXP + 'bindings.json' else read(p))


refuses('PropData: PropType bound to another type name', rebound(lambda x: x.update(item='TypeInfo cell of Single')))
refuses('PropData: PropType bound with another TypeInfo kind', rebound(lambda x: x.update(kind=99)))


def compiled_video_gate(old, new):
    """Compile the declarations group with one XVideoPlayer property changed; E.properties must refuse the class, so
    no PropData row of it can be selected."""
    spec = json.loads(read(W.EXP + 'groups.json'))
    unit = W.EXP + 'declarations/XVideoPlayer.pas'
    text = read(unit).replace(old, new)
    assert text != read(unit)
    import witness
    saved = witness.check_provenance
    witness.check_provenance = lambda *a: None  # the mutated unit is (rightly) no longer pinned
    try:
        image = witness.compile_group(lambda p: text if p == unit else read(p), spec, 'declarations')
    finally:
        witness.check_provenance = saved
    vmts = witness.classes_of(image)
    manifest = json.loads(read('decomp/recovered/project.json'))
    why = E.properties(native, image, 0x8D17F4, vmts['XVideoPlayer.TXBaseVideoPlayer'], 'declared', accepted,
                       E.accepted_names(manifest))
    E.require(why is None, why)


refuses('PropData: compiled Default differs (Width default 1)', lambda: compiled_video_gate(
    b'property Width: Integer read FWidth write dep_008D1CAC;', b'property Width: Integer read FWidth write dep_008D1CAC default 1;'))
refuses('PropData: compiled property name differs (PositionX -> PosX)', lambda: compiled_video_gate(
    b'property PositionX: Integer', b'property PosX: Integer'))
refuses('PropData: compiled stored differs (Height stored False)', lambda: compiled_video_gate(
    b'property Height: Integer read FHeight write dep_008D1CB8;', b'property Height: Integer read FHeight write dep_008D1CB8 stored False;'))
refuses('PropData: compiled virtual getter in another slot (Duration read GetTimePosition)', lambda: compiled_video_gate(
    b'property Duration: Double read dep_008D1CE4;', b'property Duration: Double read dep_008D1C98;'))


for name, ok, why in results:
    print('%-58s %s  %s' % (name, 'OK' if ok else 'FAIL', why))
print(json.dumps(dict(tests=len(results), passed=sum(ok for _, ok, _ in results))))
sys.exit(0 if all(ok for _, ok, _ in results) else 1)
