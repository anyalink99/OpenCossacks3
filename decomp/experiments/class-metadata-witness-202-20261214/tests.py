"""Seventy-second route (class-metadata-witness-72-20261209): a versioned copy of the thirty-eighth route (class-metadata-witness-38-20261207),
chunk prefix class_metadata_witness_202a/, measurement variables CW202_*. Every gate, rule and test of the thirty-eighth route is
kept; the seventy-second route (META19, wave 14) adds declarations and the proved foreign access filler
(evidence kind 'foreign filler', COORDINATOR 2026-12-09: the approved W64-2 / W65-2 / W68-1 rules in the shared module
foreign_filler.py, evidence.load_foreign_filler).

Thirty-eighth route (class-metadata-witness-38-20261207): a versioned copy of the thirty-seventh route (class-metadata-witness-37-20261207),
chunk prefix class_metadata_witness_38a/, measurement variables CW38_*. Every gate, rule and test of the thirty-seventh route is
kept unchanged; the thirty-eighth route (CORE14, wave 14) adds declarations and extends the indexed element items
(scalar / declared class element types; Self after a constructor prologue with System.@ClassCreate).

Thirty-seventh route (class-metadata-witness-37-20261207): a versioned copy of the thirty-sixth route (class-metadata-witness-36-20261207),
chunk prefix class_metadata_witness_37a/, measurement variables CW37_*. Every gate, rule and test of the thirty-sixth route is
kept unchanged; the thirty-seventh route (CORE14, wave 14) adds declarations and the indexed array element access
form of code items (COORDINATOR answer Q-CORE14-3, 2026-12-07).

Thirty-sixth route (class-metadata-witness-36-20261207): a versioned copy of the thirty-fifth route (class-metadata-witness-35-20261207),
chunk prefix class_metadata_witness_36a/, measurement variables CW36_*. Every gate, rule and test of the thirty-fifth route is
kept unchanged; the thirty-sixth route (CORE14, wave 14) adds declarations and the field evidence kind
'filler' (OWNER DECISION 2026-12-07: a never-accessed span declared with FUnknown<OFFSET> Integer / Word / Byte).

Thirty-fifth route (class-metadata-witness-35-20261207): a versioned copy of the thirty-fourth route (class-metadata-witness-34-20261207),
chunk prefix class_metadata_witness_35a/, measurement variables CW35_*. Every gate, rule and test of the thirty-fourth route is
kept unchanged; the thirty-fifth route (CORE14, wave 14) adds declarations (the material chain of OSWTexture) and one parser
fix: a parameterless method pointer type (`procedure of object`) declares no method (declared_methods).

Thirty-fourth route (class-metadata-witness-34-20261207): a versioned copy of the thirty-third route (class-metadata-witness-33-20261207),
chunk prefix class_metadata_witness_34a/, measurement variables CW34_*. Every gate, rule and test of the thirty-third route is
kept; the thirty-fourth route (CORE14, wave 14) adds declarations and one COORDINATOR rule:
* Q-CORE14-1 (extension of Q-META13-4, strict form): a dword pair copy through ONE base register (S = D) is accepted
  when that register holds Self (evidence.self_base: a callee-saved register loaded by `mov S, eax` in the
  routine prologue, eax not written before, S written nowhere else in the installed routine but by the
  epilogue pops), both sides are fields of the same declared class and the two 8-byte ranges do not
  overlap; everything else of the strict form is kept (evidence.dword_pair).
* Q-CORE14-2 alternative (COORDINATOR): field evidence kind "accepted layer": a field of a declared class is named
  and typed by the declaration of the same class in a source unit of a selectable accepted layer (L1, pinned
  by its manifest sources) that declares the class with the same parent and exactly the same field list
  (evidence.layer_field, layer_class).

Thirty-third route (class-metadata-witness-33-20261207): a versioned copy of the thirty-second route (class-metadata-witness-32-20261206),
chunk prefix class_metadata_witness_32d/, measurement variables CW33_*. Every gate, rule and test of the thirty-second route is
kept unchanged; the thirty-third route (CORE14, wave 14) adds selectable accepted layers (L1) and declarations only.

Thirty-second route (class-metadata-witness-32-20261206): a versioned copy of the thirty-first route (class-metadata-witness-31-20261206),
chunk prefix class_metadata_witness_32c/, measurement variables CW32_*. Every gate, rule and test of the thirty-first route is
kept unchanged; the thirty-second route (META14, wave 14) adds selectable accepted layers (L1) and declarations only.

Thirty-first route (class-metadata-witness-31-20261206): a versioned copy of the twenty-eighth route (class-metadata-witness-28-20261205),
chunk prefix class_metadata_witness_32b/, measurement variables CW31_*. Every gate, rule and test of the twenty-eighth route is
kept unchanged; the thirty-first route (META14, wave 14) adds selectable accepted layers (L1) and declarations only.

Twenty-eighth route (class-metadata-witness-28-20261205): a versioned copy of the twenty-seventh route (class-metadata-witness-27-20261205),
chunk prefix class_metadata_witness_31y/, measurement variables CW28_*. Every gate, rule and test of the twenty-seventh route is
kept unchanged; the twenty-eighth route (META19) adds declarations only.

Twenty-seventh route (class-metadata-witness-27-20261205): a versioned copy of the twenty-sixth route (class-metadata-witness-26-20261205),
chunk prefix class_metadata_witness_31x/, measurement variables CW27_*. Every gate, rule and test of the twenty-sixth route is
kept unchanged; the twenty-seventh route (META19) adds declarations and one COORDINATOR rule:
* Q-META19-3 (extension of V3 / V3b, "V3c"): an InitTable cell of an anonymous STATIC array (tkArray `.N`) on both
  sides is compared by Size, ElCount and element (named type: kind and name, the unique native TypeInfo cell;
  anonymous dynamic array: the V3 properties; nested static array: recursively), with the V3b sharing condition
  (witness.static_array, evidence.static_binding, witness.anonymous_witness).

Twenty-sixth route (class-metadata-witness-26-20261205): a versioned copy of the twenty-fifth route (class-metadata-witness-25-20261205),
chunk prefix class_metadata_witness_31w/, measurement variables CW26_*. Every gate, rule and test of the twenty-fifth route is
kept unchanged; the twenty-sixth route (META19) adds declarations and one COORDINATOR rule:
* Q-META19-1 (extension of the B3 / unique-chain gate): a class chain or name that several native classes share is
  paired with the one class whose evidenced native unit is exactly the compiled unit when every other class of
  that name is evidenced in, or placed in the IDR segment of, another unit (discover.pair_by_unit, b3_dup_allowed;
  verify: the selected class of a duplicated name is the declared one).

Twenty-fifth route (class-metadata-witness-25-20261205): a versioned copy of the twenty-fourth route (class-metadata-witness-24-20261205),
chunk prefix class_metadata_witness_31v/, measurement variables CW25_*. Every gate, rule and test of the twenty-fourth route is
kept unchanged; the twenty-fifth route (META19) adds declarations and selectable accepted layers (L1) only.

Twenty-fourth route (class-metadata-witness-24-20261205): a versioned copy of the twenty-third route (class-metadata-witness-23-20261205),
chunk prefix class_metadata_witness_31u/, measurement variables CW24_*. Every gate, rule and test of the twenty-third route is
kept; the twenty-fourth route adds two owner decisions of 2026-12-05 (META17) and their declarations:
* Q-META14-2 (evidence.GLSCENE): a class without other unit evidence in an unnamed IDR segment `_UnitNNN` takes unit U
  when its GLScene counterpart (the same name, or TGL for TOSW) is declared in the GLScene unit G of a pinned
  GLScene archive (citation re-read when the archive is present), U is G with GL -> OSW (or G itself) and a
  free PACKAGEINFO unit name, the counterpart parent is the class parent (same mapping), and the counterparts of
  G cover every class of the segment (evidence.glscene_unit);
* Q-META13-4, strict form (code item kind "dword pair"): an 8-byte Double/Int64 field is evidenced by one copy of
  two dwords [reg+off] / [reg+off+4] through the same base register (four consecutive mov instructions of an
  installed routine) whose other side is a declared 8-byte field of the same type with a real 8-byte access
  among its own code items (evidence.dword_pair).
* Q-META17-3 (COORDINATOR, extension of Q-META14-2 as Q-META14-1 has it for PACKAGE classes): the IDR unit-level
  routines of a GLSCENE class's segment are its unit's routines for the "unit routine" field evidence
  (evidence.package_segment_routines).

Twenty-third route (class-metadata-witness-23-20261205): a versioned copy of the twenty-second route (class-metadata-witness-22-20261205),
chunk prefix class_metadata_witness_31t/, measurement variables CW23_*. Every gate, rule and test of the twenty-second route is
kept unchanged; the twenty-third route adds declarations (META17: further classes of the native units, named after
their installed code) and one binding kind (Q-META17-1, COORDINATOR, extension of owner decision V3, "V3b"):
the PPTypeInfo cell of an anonymous dynamic-array InitTable entry is selected when the V3 comparison holds and
the entries of the class InitTable that share its cell are the same entries in the native and in the compiled
witness InitTable (binding `shared`); witness.fields and verify re-check both sides (witness.anonymous_group,
evidence.anonymous_binding); every V3 row without that binding stays unselected as before. Second extension (Q-META17-2, COORDINATOR, "L1"):
declarations.json `accepted_layers` names accepted game code layers (pascal-game-template-bodies-*, source directory
and manifest bundle pin) whose own witness group is selectable like `declarations`, for classes read from
their accepted-layer units (evidence.selectable_layers, re-checked by verify).

Twenty-second route (class-metadata-witness-22-20261205): a versioned copy of the twenty-first route (class-metadata-witness-21-20261205),
chunk prefix class_metadata_witness_31s/, measurement variables CW22_*. Every gate, rule and test of the twenty-first route is
kept unchanged; the twenty-second route adds declarations only (META16: further classes of the native units, named after
their installed code).

Twenty-first route (class-metadata-witness-21-20261205): a versioned copy of the twentieth route (class-metadata-witness-20-20261204),
chunk prefix class_metadata_witness_31r/, measurement variables CW21_*. Every gate, rule and test of the twentieth route is
kept unchanged; the twenty-first route adds declarations only (META15: further classes of the native units, named after
their installed code).

Twentieth route (class-metadata-witness-20-20261204): a versioned copy of the nineteenth route (class-metadata-witness-19-20261204),
chunk prefix class_metadata_witness_31q/, measurement variables CW20_*. Every gate, rule and test of the nineteenth route is
kept; the twentieth route adds one unit-evidence source (META14, extension of Q-ANONJ2-1, coordinator YES
2026-12-04 21:29): a class without unit evidence in an unnamed IDR segment `_UnitNNN` whose name is T + a unit
name of the PACKAGEINFO unit list that no IDR-named or TypeInfo-evidenced segment has (evidence.PACKAGE); its
segment mates take that unit (evidence.PACKAGE_SEGMENT, as Q-META12-3).

Nineteenth route (class-metadata-witness-19-20261204): a versioned copy of the eighteenth route (class-metadata-witness-18-20261204),
chunk prefix class_metadata_witness_31p/, measurement variables CW19_*. Every gate, rule and test of the eighteenth route is
kept unchanged; the nineteenth route adds declarations only (META14: the dsBase script-object chain and further data classes named after their installed code).

Eighteenth route (class-metadata-witness-18-20261204): a versioned copy of the seventeenth route (class-metadata-witness-17-20261204),
chunk prefix class_metadata_witness_31o/, measurement variables CW18_*. Every gate, rule and test of the seventeenth route is
kept unchanged; the eighteenth route adds declarations only (META13: data classes named after their installed code).

Seventeenth route (class-metadata-witness-17-20261204): a versioned copy of the sixteenth route (class-metadata-witness-16-20261204),
chunk prefix class_metadata_witness_31n/, measurement variables CW17_*. Every gate, rule and test of the sixteenth route is
kept unchanged; the seventeenth route adds declarations only (META13: further XProperty and OSWContext classes).

Sixteenth route (class-metadata-witness-16-20261204): a versioned copy of the fifteenth route (class-metadata-witness-15-20261204),
chunk prefix class_metadata_witness_31m/, measurement variables CW16_*. Every gate, rule and test of the fifteenth route is
kept; the sixteenth route adds one unit-evidence source (coordinator decision 2026-12-04, extension of Q-ANONE-1): a
class without unit evidence in an unnamed IDR segment `_UnitNNN` whose class TypeInfo in a sibling build of the
same unit (another Delphi build of the engine, e.g. the Cossacks 3 editor) names the unit, with the same instance
size and parent (evidence.sibling_rtti_unit).

Fifteenth route (class-metadata-witness-15-20261204): a versioned copy of the fourteenth route (class-metadata-witness-14-20261204),
chunk prefix class_metadata_witness_31l/, measurement variables CW15_*. Every gate, rule and test of the fourteenth route is
kept; the fifteenth route adds one unit-evidence source (Q-META12-1, coordinator decision under the standing
owner rule of 2026-12-04 17:00): a class whose VMT lies in an unnamed IDR unit segment `_UnitNNN` takes the unit
name that the TypeInfo records of that same segment carry (B1 placement check for the VMT and for every record;
all records agree; the class has no other unit evidence than that `_UnitNNN`).

Fourteenth route (class-metadata-witness-14-20261204): a versioned copy of the thirteenth route (class-metadata-witness-13-20261204),
chunk prefix class_metadata_witness_31k/, measurement variables CW14_*. Every gate, rule and test of the thirteenth route is
kept; the fourteenth route adds one field-evidence source (Q-META11-1, approved 2026-12-04): for a class whose unit
comes from its detached tkClass TypeInfo (Q-META10-1), the field accessors of that record's own PropInfo are field
evidence ("PropInfo field accessor"), with the declared name F<Property> and the PropType name and width checked.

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
import re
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
    f, _ = item(c, 'FTrail')  # thirty-fifth route: FMaterial is no B2 field any more (TOSWMaterial declared)
    f['type'] = 'TOSWCoordinates'


def skipped_intermediate(c):  # thirty-third route: FMaterial (TOSWMaterial -> TOSWUpdateAbleObject), TOSWMaterial not named
    f, _ = item(c, 'FTrail')
    f['not_declarable'] = {}


def other_class_reference(c):  # seventh route: FMaterial's type evidence moved to its store, no class reference load
    f, _ = item(c, 'FTrail')
    f['type_code'] = [dict(f['type_code'][0], va=f['code'][0]['va'])]


def inittable_type(c):
    f, _ = item(c, 'FResourceName')
    f['type'] = 'Integer'


def segment_with_typeinfo(c):
    c['unit_evidence'] = 'IDR unit segment'


refuses('unit routine of another unit', mutated('TOSWThorFXRenderer', foreign_unit_routine))
refuses('unit routine cited as a method of the class', mutated('TOSWBaseSceneObject', unit_routine_as_method))
refuses('B2 type is no ancestor of the real class', mutated('TOSWBTrailFX', not_an_ancestor))
refuses('B2 intermediate class not named', mutated('TOSWBTrailFX', skipped_intermediate))
refuses('B2 type evidence that is no class reference load', mutated('TOSWBTrailFX', other_class_reference))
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


# twenty-sixth route (Q-META19-1): duplicated class chains / names paired by evidenced native unit
def _q19():
    import discover as D
    eo = sorted(c['vmt'] for c in meta['classes'] if c['name'] == 'EOpenGLError' and native.u32(c['vmt'] - 76) == c['vmt'])
    units = D.DECL_UNITS
    return D, eo, units


_D, _eo, _units = _q19()
results.append(('Q-META19-1: two native EOpenGLError (0x4AFFD8 unplaced unit, 0x4C93B4 OSWScene segment)',
                _eo == [0x4AFFD8, 0x4C93B4] and not _units.get(0x4AFFD8) and _units.get(0x4C93B4) == {'oswscene'}
                and _D.placed_unit(native, 0x4AFFD8, idr) == '_Unit97', ''))
results.append(('Q-META19-1 pairs EOpenGLError of OSWScene (the other copy lies in the _Unit97 segment)',
                _D.pair_by_unit(_eo, _units, 'OSWScene') == 0x4C93B4, ''))
results.append(('Q-META19-1 refuses EOpenGLError in another unit (OSWContext)',
                _D.pair_by_unit(_eo, _units, 'OSWContext') is None, ''))
results.append(('Q-META19-1 refuses two candidates evidenced in the same unit',
                _D.pair_by_unit(_eo, {0x4AFFD8: {'oswscene'}, 0x4C93B4: {'oswscene'}}, 'OSWScene') is None, ''))
results.append(('Q-META19-1 refuses an other candidate without unit evidence and placement',
                _D.pair_by_unit(_eo, _units, 'OSWScene', placed={0x4AFFD8: None}) is None, ''))
results.append(('Q-META19-1 refuses an other candidate placed in the compiled unit',
                _D.pair_by_unit(_eo, _units, 'OSWScene', placed={0x4AFFD8: 'OSWScene'}) is None, ''))
results.append(('Q-META19-1 refuses when no candidate has the compiled unit',
                _D.pair_by_unit(_eo, {0x4AFFD8: set(), 0x4C93B4: {'oswgui'}}, 'OSWScene', placed={0x4AFFD8: '_Unit97'})
                is None, ''))
results.append(('Q-META19-1 B3 duplicate name: EOpenGLError accepted in OSWScene, refused in OSWContext; b3_allowed '
                'unchanged', _D.b3_dup_allowed('EOpenGLError', 'OSWScene') and not _D.b3_dup_allowed('EOpenGLError', 'OSWContext')
                and not _D.b3_allowed('EOpenGLError', 'OSWScene'), ''))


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
# ---- fourteenth route (Q-META11-1): fields from the PropInfo of a detached class TypeInfo ----
results.append(('detached PropInfo: the XProperty declarations pass (unit XProperty, published fields)',
                detached().get(byname['TXMainProperty']) == 'XProperty' and E.declared_fields(read, native, decl, meta, idr) > 0, ''))


def fld(cls, name):
    def change(c):
        return next(f for f in c['fields'] if f['name'] == name)
    return change


def renamed_field(c):  # FCustomName -> FCustom: not F<Property>
    fld(c['cls'], 'FCustomName')(c)['name'] = 'FCustom'


def other_prop_type(c):  # FPlayerID: Integer -> Cardinal (PropType Integer)
    fld(c['cls'], 'FPlayerID')(c)['type'] = 'Cardinal'


def wider_field(c):  # FDebugShowAxes: Boolean declared 4 bytes wide
    f = fld(c['cls'], 'FDebugShowAxes')(c)
    f['type'], f['size'] = 'Boolean', 4


def detached_unit_other(c):
    c['unit'] = 'XProperties'


def detached_on_rtti_class(c):  # a class with a linked TypeInfo cannot claim the detached unit evidence
    c['unit_evidence'] = 'detached TypeInfo unit'


refuses('detached PropInfo: a field not named F<Property>', mutated('TXMainProperty', renamed_field))
refuses('detached PropInfo: a declared type other than the PropType', mutated('TXMainProperty', other_prop_type))
refuses('detached PropInfo: a field wider than the PropType', mutated('TXDebugProperty', wider_field))
refuses('detached TypeInfo unit: another unit name', mutated('TXDecalProperty', detached_unit_other))
refuses('detached TypeInfo unit: claimed by a class with a linked TypeInfo', mutated('TXVideoPlayer', detached_on_rtti_class))
nprops_main = native.props(E.detached_class_records(native, meta)[byname['TXMainProperty']][0])
dup = [p if p[0] != 'RaceName' else ('RaceAlias',) + tuple(p[1:]) for p in nprops_main] +       [('RaceName2',) + tuple(next(p for p in nprops_main if p[0] == 'RaceName')[1:])]
results.append(('detached PropInfo: an offset without a field accessor is no evidence',
                not E.detached_prop_field(native, nprops_main, dict(name='FPlayerID', offset=0x19, size=4, type='Integer')), ''))
results.append(('detached PropInfo: two properties on one field offset are no evidence',
                not E.detached_prop_field(native, dup, dict(name='FRaceName', offset=0x10, size=4, type='String')), ''))
# ---- fifteenth route (Q-META12-1): unit from the TypeInfo records of the class's own unnamed IDR segment ----


def tiseg(image=native, idr_text=idr):
    E._TISEG.clear()
    out = E.segment_typeinfo_units(image, meta, idr_text)
    E._TISEG.clear()
    return out


base_seg = tiseg()
results.append(('IDR segment TypeInfo unit: XPattern classes take XPattern (_Unit267)',
                all(base_seg.get(byname[n]) == 'XPattern' for n in ('TXPatternObject', 'TXPatternDecal', 'TXPatternWater', 'TXPattern')), ''))
results.append(('IDR segment TypeInfo unit: TOSWPak/TOSWPakFileStream take OSWPak, TOSWListHandle OSWContext',
                base_seg.get(byname['TOSWPak']) == 'OSWPak' and base_seg.get(byname['TOSWPakFileStream']) == 'OSWPak'
                and base_seg.get(0x4BF388) == 'OSWContext', ''))
results.append(('IDR segment TypeInfo unit: a class with a linked TypeInfo, a metadata unit or a detached record is never re-evidenced',
                not (set(linked) | {c['vmt'] for c in meta['classes'] if c['unit']} | set(base_units)) & set(base_seg), ''))
results.append(('IDR segment TypeInfo unit: named IDR segments are not this rule (B1 keeps them)',
                all(re.match(r'_Unit\d+$', E._placed(E._symbols(idr), [a for a, _ in E._symbols(idr)], v - 76) or '')
                    for v in base_seg), ''))
# a second unit name in the segment: XPattern's enumeration/record unit names patched in one record
xp_tis = [ti for (k, n), tis in native.typeinfo_cells().items() for ti in tis
          if E.typeinfo_unit(native, ti) == 'XPattern']
patch = []
for ti in xp_tis[:1]:
    k, n = native.u8(ti), native.u8(ti + 1)
    if k == 7:
        at = ti + 2 + n + 10
    elif k == 17:
        at = ti + 2 + n + 16
    else:
        at = next(a for a, _, r in native.record(ti) if r == 'unit_name')
    patch.append((at + 1, b'Y'))  # XPattern -> YPattern in one record of the segment
data = bytearray(native.data)
for va, value in patch:
    o = native.off(va)
    data[o:o + len(value)] = value
two_units = tiseg(W.Image(bytes(data)), idr)
results.append(('IDR segment TypeInfo unit: two unit names in the segment are no evidence',
                bool(patch) and byname['TXPattern'] not in two_units and byname['TXPatternObject'] not in two_units, ''))
other_prefix = tiseg(native, idr.replace('_Unit88.TOSWPak.Create_0089C250', 'OSWPakX.TOSWPak.Create_0089C250'))
results.append(('IDR segment TypeInfo unit: an IDR method prefix of another unit is no evidence',
                byname['TOSWPak'] not in other_prefix and other_prefix.get(byname['TOSWPakFileStream']) == 'OSWPak', ''))
named_clash = tiseg(native, re.sub(r'(?m)(\s)OSWTexture\.', r'\1OSWPak.', idr))
results.append(('IDR segment TypeInfo unit: a unit name that a named IDR unit also has is no evidence',
                byname['TOSWPak'] not in named_clash and named_clash.get(byname['TXPattern']) == 'XPattern', ''))
moved = tiseg(native, idr.replace(' _Unit267.', ' X267.', 1))  # the symbol after the XPattern VMTs: a named unit
results.append(('IDR segment TypeInfo unit: a VMT placed in a named segment is not this rule (re-read from the IDR map)',
                byname['TXPatternObject'] not in moved and moved.get(byname['TOSWPak']) == 'OSWPak', ''))


def tiseg_wrong_unit(c):
    c['unit_evidence'] = 'IDR segment TypeInfo unit'


refuses('IDR segment TypeInfo unit claimed by a class outside the rule', mutated('TXPoolBehaviour', tiseg_wrong_unit))
# ---- Q-META12-2: the declarations group's unit evidence decides forks in every witness group ----
import discover as D15  # noqa: E402
results.append(('Q-META12-2: TZipFile takes OSWZipFile from its segment (_Unit84) TypeInfo records',
                base_seg.get(0x4A0760) == 'OSWZipFile', ''))
results.append(('Q-META12-2: a renamed template copy of a segment-evidenced class is a fork in a code-layer group',
                D15.is_fork({'oswzipfile'}, 'gb004a1174_p6', 'pascal-game-template-bodies-228-20261123')
                and not D15.is_fork({'oswzipfile'}, 'oswzipfile', 'pascal-game-template-bodies-OSWZipFile-20261130'), ''))
results.append(('Q-META12-2: without unit evidence a code-layer copy stays a witness, a declarations copy is a fork',
                not D15.is_fork(set(), 'gb004a1174_p6', 'pascal-game-template-bodies-228-20261123')
                and D15.is_fork(set(), 'oswzipfile', 'declarations')
                and not D15.is_fork({'oswzipfile'}, 'oswzipfile', 'declarations'), ''))
# ---- sixteenth route: unit from the class TypeInfo of a sibling build (Q-ANONE-1 extension, Q-META12-3) ----
dsib = json.loads((HERE / 'declarations.json').read_bytes())
sib = E.sibling_units(native, meta, idr, dsib)
sib_classes = {c['cls']: c for c in dsib['classes'] if c['unit_evidence'] in (E.SIBLING, E.SIBLING_SEGMENT)}
results.append(('sibling RTTI unit: the declared classes take their cited unit',
                bool(sib_classes) and all(sib.get(int(c['vmt'], 16)) == c['unit'] for c in sib_classes.values()), ''))


def sib_mut(name, fn):
    def run():
        d2 = copy.deepcopy(dsib)
        fn(next(c for c in d2['classes'] if c['cls'] == name))
        E.sibling_units(native, meta, idr, d2)
    return run


def _gl_two_units():  # twenty-fourth route: a segment mate citing another unit (absent archive: citation only)
    d2 = copy.deepcopy(dsib)
    gl = [c for c in d2['classes'] if c['unit_evidence'] == E.GLSCENE and c['cls'].startswith('TOSW')]
    gl[1]['glscene']['path'] = 'C:/nonexistent/glscene.zip'
    gl[1]['glscene']['unit'] = 'GLTextureCombiners'
    gl[1]['unit'] = 'OSWTextureCombiners'
    return d2


def _gl_dds():  # twenty-fourth route: EDDSException with the pinned 2005 archive's DDS.pas (re-read when present)
    return dict(cls='EDDSException', vmt='%08X' % byname['EDDSException'], unit='dds', unit_evidence=E.GLSCENE,
                parent='Exception', fields=[], glscene=dict(
                    archive='https://codeload.github.com/svn2github/glscene/zip/0887d338a2415d3e1aaf2a3a5280c1bb2a4520f6',
                    archive_sha256='1f3f3b350df46af978074a7871624f8986246e0c56eecd8c039869469e5c4be8',
                    path='C:/cossacks-deep/.local/effects-next/glscene2005.zip',
                    file='glscene-0887d338a2415d3e1aaf2a3a5280c1bb2a4520f6/trunk/Source/FileFormats/DDS.pas',
                    file_sha256='0f9537921c37edc804251b6f86a62e46fd15434bb76e466ab6e1c3b1f5d106be', unit='DDS',
                    counterpart='EDDSException',
                    classes={'TDDSImage': 'TGLBitmap', 'EDDSException': 'Exception'}))


def _pair_no_real():  # twenty-fourth route: the other side's own items reduced to its dword pair copy
    d2 = copy.deepcopy(decl)
    c = next(k for k in d2['classes'] for x in k['fields'] for it in x.get('code', []) if it.get('kind') == 'dword pair')
    it = next(it for x in c['fields'] for it in x.get('code', []) if it.get('kind') == 'dword pair')
    oc = next(k for k in d2['classes'] if k['cls'] == it['other_class'])
    of = next(x for x in oc['fields'] if x['name'] == it['other_field'])
    of['code'] = [dict(it, side='destination' if it['side'] == 'source' else 'source', other_class=c['cls'],
                       other_field=next(x['name'] for x in c['fields'] if it in x.get('code', [])))]
    return d2


def sib_refused(label, run):
    try:
        run()
    except ValueError as e:
        results.append((label, True, str(e)[:60]))
    else:
        results.append((label, False, 'accepted'))


first = next(c['cls'] for c in sib_classes.values() if c['unit_evidence'] == E.SIBLING)
mate = next((c['cls'] for c in sib_classes.values() if c['unit_evidence'] == E.SIBLING_SEGMENT), None)
sib_refused('sibling RTTI unit: a citation of another unit', sib_mut(first, lambda c: [x.update(unit='XOther') for x in c['sibling']]))
sib_refused('sibling RTTI unit: a citation with another InstanceSize', sib_mut(first, lambda c: [x.update(instance_size=x['instance_size'] + 4) for x in c['sibling']]))
sib_refused('sibling RTTI unit: a citation with another parent', sib_mut(first, lambda c: [x.update(parent='TPersistent') for x in c['sibling']]))
sib_refused('sibling RTTI unit: no citation', sib_mut(first, lambda c: c.update(sibling=[])))
sib_refused('sibling RTTI unit: a present build re-read with another TypeInfo address',
            sib_mut(first, lambda c: [x.update(typeinfo='%08X' % (int(x['typeinfo'], 16) + 4)) for x in c['sibling']]))
sib_refused('sibling RTTI unit: a declared unit that differs from the citations', sib_mut(first, lambda c: c.update(unit='XOther')))
sib_refused('sibling RTTI unit: claimed by a class with other unit evidence (TXPoolBehaviour)',
            lambda: E.sibling_units(native, meta, idr, dict(dsib, classes=dsib['classes'] + [dict(
                cls='TXPoolBehaviour', vmt='%08X' % byname['TXPoolBehaviour'], unit='XScenario',
                unit_evidence=E.SIBLING, sibling=list(sib_classes[first]['sibling']))])))
if mate:
    sib_refused('sibling segment unit: a mate without a sibling class of its segment',
                lambda: E.sibling_units(native, meta, idr, dict(dsib, classes=[c for c in dsib['classes'] if c['unit_evidence'] != E.SIBLING])))
    sib_refused('sibling segment unit: a mate naming another unit', sib_mut(mate, lambda c: c.update(unit='XOther')))
# ---- twentieth route: unit from the PACKAGEINFO unit list (META14, extension of Q-ANONJ2-1) ----
pk_classes = {c['cls']: c for c in dsib['classes'] if c['unit_evidence'] in (E.PACKAGE, E.PACKAGE_SEGMENT)}
results.append(('PACKAGEINFO unit: the declared classes take T + unit name',
                bool(pk_classes) and all(sib.get(int(c['vmt'], 16)) == c['unit'] for c in pk_classes.values()), ''))
results.append(('PACKAGEINFO unit: package_unit of TOSWKeyboard / TXHash, none for TXHash128',
                E.package_unit(meta, 'TOSWKeyboard') == 'OSWKeyboard' and E.package_unit(meta, 'TXHash') == 'XHash'
                and E.package_unit(meta, 'TXHash128') is None, ''))
pk_first = next(c['cls'] for c in pk_classes.values() if c['unit_evidence'] == E.PACKAGE)
pk_mate = next((c['cls'] for c in pk_classes.values() if c['unit_evidence'] == E.PACKAGE_SEGMENT), None)
sib_refused('PACKAGEINFO unit: a declared unit that is not T + class name', sib_mut(pk_first, lambda c: c.update(unit='XOther')))
sib_refused('PACKAGEINFO unit: a class name without its PACKAGEINFO unit (TXHash128)',
            sib_mut(pk_mate or pk_first, lambda c: c.update(unit_evidence=E.PACKAGE)))
sib_refused('PACKAGEINFO unit: claimed by a class with other unit evidence (TXLan)',
            lambda: E.sibling_units(native, meta, idr, dict(dsib, classes=dsib['classes'] + [dict(
                cls='TXLan', vmt='%08X' % byname['TXLan'], unit='XLan', unit_evidence=E.PACKAGE)])))
sib_refused('PACKAGEINFO unit: a class of a named unit (TOSWScene, RTTI unit OSWScene)',
            lambda: E.sibling_units(native, meta, idr, dict(dsib, classes=dsib['classes'] + [dict(
                cls='TOSWScene', vmt='%08X' % byname['TOSWScene'], unit='OSWScene', unit_evidence=E.PACKAGE)])))
if pk_mate:
    sib_refused('PACKAGEINFO segment unit: a mate without a PACKAGEINFO class of its segment',
                lambda: E.sibling_units(native, meta, idr, dict(dsib, classes=[c for c in dsib['classes'] if c['unit_evidence'] != E.PACKAGE])))
    sib_refused('PACKAGEINFO segment unit: a mate naming another unit', sib_mut(pk_mate, lambda c: c.update(unit='XOther')))
# twenty-fourth route (Q-META14-2): unit of the GLScene counterpart
gl_classes = {c['cls']: c for c in dsib['classes'] if c['unit_evidence'] == E.GLSCENE}
results.append(('GLScene unit: the declared classes take their PACKAGEINFO unit',
                bool(gl_classes) and all(sib.get(int(c['vmt'], 16)) == c['unit'] for c in gl_classes.values()), ''))
results.append(('GLScene unit: glscene_classes skips forward and class-of declarations and the implementation',
                E.glscene_classes('unit GLX; interface type TA = class; TB = class of TA; { TQ = class(TA) }\n'
                                  '  TA = class(TObject) end;\n  TC = class\n end;\n  EX = class(Exception);\n'
                                  'implementation\ntype\n  TZ = class end;\nend.')
                == ('GLX', {'TA': 'TObject', 'TC': 'TObject', 'EX': 'Exception'}), ''))
gl_first = next((n for n in sorted(gl_classes) if n.startswith('TOSW')), None)
gl_present = gl_first is not None and E.glscene_source(gl_classes[gl_first]['glscene']) is not None
results.append(('GLScene unit: the cited archive is present and re-read', gl_present, ''))
if gl_first:
    sib_refused('GLScene unit: an archive that is not pinned',
                sib_mut(gl_first, lambda c: c['glscene'].update(archive=c['glscene']['archive'] + 'x')))
    sib_refused('GLScene unit: another unit file hash (present archive re-read)',
                sib_mut(gl_first, lambda c: c['glscene'].update(file_sha256='0' * 64)))
    sib_refused('GLScene unit: a cited class set that differs from the file',
                sib_mut(gl_first, lambda c: c['glscene']['classes'].update(TGLExtraTIE='TGLTextureImageEditor')))
    sib_refused('GLScene unit: a unit that is not G with GL -> OSW (OSWTextureEditors)',
                sib_mut(gl_first, lambda c: c.update(unit='OSWTextureEditors')))
    sib_refused('GLScene unit: G itself when it is no PACKAGEINFO name (GLTextureImageEditors)',
                sib_mut(gl_first, lambda c: c.update(unit='GLTextureImageEditors')))
    sib_refused('GLScene unit: another counterpart than the name mapping',
                sib_mut(gl_first, lambda c: c['glscene'].update(counterpart='TGLPicFileTIE' if c['cls'] != 'TOSWPicFileTIE'
                                                                else 'TGLBlankTIE')))
    sib_refused('GLScene unit: no citation', sib_mut(gl_first, lambda c: c.pop('glscene')))
    sib_refused('GLScene unit: a counterpart with another parent (absent archive: citation only)',
                sib_mut(gl_first, lambda c: c['glscene'].update(path='C:/nonexistent/glscene.zip', classes=dict(
                    c['glscene']['classes'], **{c['glscene']['counterpart']: 'TGLUpdateAbleObject'}))))
    sib_refused('GLScene unit: two units in one segment (absent archive: citation only)',
                lambda: E.sibling_units(native, meta, idr, _gl_two_units()))
    sib_refused('GLScene unit: claimed by a class with other unit evidence (TOSWTextureImageEditor, B1 OSWTexture)',
                lambda: E.sibling_units(native, meta, idr, dict(dsib, classes=dsib['classes'] + [dict(
                    gl_classes[gl_first], cls='TOSWTextureImageEditor', vmt='%08X' % byname['TOSWTextureImageEditor'],
                    glscene=dict(gl_classes[gl_first]['glscene'], counterpart='TGLTextureImageEditor'))])))
    try:  # EDDSException: _Unit355 also holds TDDSImage32, which the pinned 2005 archive's DDS.pas does not declare
        E.sibling_units(native, meta, idr, dict(dsib, classes=dsib['classes'] + [_gl_dds()]))
        results.append(('GLScene unit: a segment that G does not cover (EDDSException, TDDSImage32)', False, 'accepted'))
    except ValueError as error:
        results.append(('GLScene unit: a segment that G does not cover (EDDSException, TDDSImage32)',
                        'does not cover the segment' in str(error) and 'TDDSImage32' in str(error), str(error)[:60]))


# twenty-fourth route (Q-META17-3): the segment routines of a GLSCENE unit
if 'TOSWBaseMeshConnectivity' in gl_classes:
    _gsr = E.package_segment_routines(native, meta, idr, dsib, 'OSWBaseMeshSilhouette')
    results.append(('GLScene segment routines: OSWBaseMeshSilhouette has sub_004F5594, not OSWSilhouette\'s sub_004C5C94',
                    0x4F5594 in _gsr and 0x4C5C94 not in _gsr
                    and 0x4C5C94 in E.package_segment_routines(native, meta, idr, dsib, 'OSWSilhouette'), ''))

    def _gsr_other(c):
        f = next(x for x in c['fields'] if x['name'] == 'FGLBaseMesh')
        f['code'][0].update(routine='004C5C94')
    refuses('GLScene segment routines: a routine of another GLScene segment (sub_004C5C94 of _Unit103)',
            mutated('TOSWBaseMeshConnectivity', _gsr_other))


# twenty-fourth route (Q-META13-4, strict form): dword pair of an 8-byte field (one refusal through declared_fields,
# the others through evidence.dword_pair, which declared_fields calls for every 'dword pair' item)
pair_items = [(c['cls'], x['name'], it) for c in decl['classes'] for x in c['fields'] for it in x.get('code', [])
              if it.get('kind') == 'dword pair']
results.append(('dword pair: the declared pair items pass (baseline)', bool(pair_items), ''))
if pair_items:
    import capstone  # noqa: E402
    p_cls, p_fld, p_item = pair_items[0]
    _pmd = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    _pmd.detail = True
    _pacc = E.ledger(read)

    def _pair_why(change, d2=None):
        d2 = copy.deepcopy(d2 or decl)
        c = next(k for k in d2['classes'] if k['cls'] == p_cls)
        x = next(x for x in c['fields'] if x['name'] == p_fld)
        it = next(i for i in x['code'] if i.get('kind') == 'dword pair')
        change(c, x, it)
        return E.dword_pair(native, _pmd, d2, c, x, it, _pacc.get(int(it['routine'], 16), ()))

    def pair_refuses(name, change, d2=None):
        why = _pair_why(change, d2)
        results.append((name, why is not None, why or 'accepted'))
    results.append(('dword pair: evidence.dword_pair accepts the declared item', _pair_why(lambda *a: None) is None, ''))
    refuses('dword pair: the other side is the field itself (declared_fields)', mutated(p_cls, lambda c: next(
        i for x in c['fields'] if x['name'] == p_fld for i in x['code'] if i.get('kind') == 'dword pair').update(
        other_class=p_cls, other_field=p_fld)))
    pair_refuses('dword pair: the other side is a 4-byte field', lambda c, x, it: it.update(other_field='FValue'))
    pair_refuses('dword pair: the other side is no declared class field', lambda c, x, it: it.update(
        other_class='TNoSuchClass'))
    pair_refuses('dword pair: another field type than the other side (Int64 vs Double)',
                 lambda c, x, it: x.update(type='Int64'))
    pair_refuses('dword pair: a 4-byte field', lambda c, x, it: x.update(type='Integer', size=4))
    pair_refuses('dword pair: vas from the second instruction', lambda c, x, it: it.update(
        va=it['vas'][1], vas=it['vas'][1:] + ['%08X' % (int(it['vas'][3], 16) + 3)]))
    pair_refuses('dword pair: vas that are not consecutive', lambda c, x, it: it.update(
        vas=it['vas'][:3] + ['%08X' % (int(it['vas'][3], 16) + 1)]))
    pair_refuses('dword pair: no valid side', lambda c, x, it: it.update(side='neither'))
    pair_refuses('dword pair: a copy whose other side is no declared field (TLOSData +$50 at 0x7625EF)',
                 lambda c, x, it: it.update(va='007625EF', routine='00762590', side='destination',
                                            insn='mov eax, dword ptr [ebx + 0x50]',
                                            vas=['007625EF', '007625F2', '007625F5', '007625F8']))
    pair_refuses('dword pair: a copy between two cells of the class (0x762247, TLOSInfo to TLOSInfo)',
                 lambda c, x, it: it.update(va='00762247', routine='00762210', side='source', other_class=p_cls,
                                            other_field=p_fld, insn='mov edi, dword ptr [ecx + 8]',
                                            vas=['00762247', '0076224A', '0076224D', '00762250']))
    pair_refuses('dword pair: an instruction outside the installed routine (cited routine 0x762590)',
                 lambda c, x, it: it.update(routine='00762590'))
    pair_refuses('dword pair: the other side without a real 8-byte access', lambda c, x, it: None, _pair_no_real())


# twenty-third route (L1, Q-META17-2): the named layers and their pins
_l1_man = json.loads((ROOT / 'decomp/recovered/project.json').read_bytes())
_l1_idx = json.loads((ROOT / 'decomp/recovered/project-manifest.json').read_bytes())
_l1_decl = json.loads((HERE / 'declarations.json').read_bytes())


def _l1(change=None):
    d = json.loads(json.dumps(_l1_decl))
    if change:
        change(d)
    return E.selectable_layers(d, _l1_man, _l1_idx)


try:
    W.require(_l1() == {a['layer'] for a in _l1_decl.get('accepted_layers', [])}, 'L1 layers')
    results.append(('L1 named layers with their bundle pins pass', True, ''))
except ValueError as error:
    results.append(('L1 named layers with their bundle pins pass', False, str(error)[:120]))
refuses('L1 layer with another bundle pin', lambda: _l1(lambda d: d['accepted_layers'][0].update(
    pin=d['accepted_layers'][1]['pin'])))
refuses('L1 layer that is no game template-bodies layer', lambda: _l1(lambda d: d['accepted_layers'].append(
    dict(layer='pascal', pin=d['accepted_layers'][0]['pin']))))
refuses('L1 layer named twice', lambda: _l1(lambda d: d['accepted_layers'].append(dict(d['accepted_layers'][0]))))


# twenty-third route (V3b, Q-META17-1): the sharing pattern and both re-checks of an anonymous InitTable pointer
def _v3b_entry(cls, k):
    v = next(c['vmt'] for c in meta['classes'] if c['name'] == cls and native.u32(c['vmt'] - 76) == c['vmt'])
    it = native.u32(v - 64)
    va = {r: a for a, _, r in native.record(it)}['field_type#%d' % k]
    nd = E.anonymous_dynarray(native, native.u32(va))
    b = dict(target=native.u32(va), anonymous=True, item='anonymous dynamic array of %s (%s)' % (nd['element'], nd['name']),
             shared=W.anonymous_group(native, it, k))
    return v, it, va, b


def _v3b(cls, k, change=None, side='native'):
    v, it, va, b = _v3b_entry(cls, k)
    if change:
        change(b)
    why = (E.anonymous_binding(native, it, k, va, b) if side == 'native'
           else W.anonymous_witness(native, v, k, native.u32(va), b))
    W.require(why is None, 'V3b: %s' % why)


def _v3b_pattern():
    _, it, _, _ = _v3b_entry('TOSWLensFlare', 0)
    W.require(W.anonymous_group(native, it, 0) == [0, 1] and W.anonymous_group(native, it, 2) == [2, 3]
              and W.anonymous_group(native, it, 9) is None, 'V3b sharing pattern of TOSWLensFlare')
    _v3b('TOSWLensFlare', 1)
    _v3b('TXTopology', 2)
    _v3b('TXTopology', 2, side='witness')


try:
    _v3b_pattern()
    results.append(('V3b sharing pattern and unmutated bindings pass', True, ''))
except ValueError as error:
    results.append(('V3b sharing pattern and unmutated bindings pass', False, str(error)[:120]))
refuses('V3b binding with another sharing pattern', lambda: _v3b('TOSWLensFlare', 0, lambda b: b.update(shared=[0])))
refuses('V3b binding with another element', lambda: _v3b('TXTopology', 0, lambda b: b.update(
    item=b['item'].replace('of Integer', 'of Single'))))
refuses('V3b binding to another cell than the relocated entry', lambda: _v3b('TXTopology', 0, lambda b: b.update(
    target=b['target'] + 4)))
refuses('V3b binding without the sharing pattern', lambda: _v3b('TOSWWAVFile', 0, lambda b: b.pop('shared')))
refuses('V3b witness side: another sharing pattern', lambda: _v3b('TOSWLensFlare', 2, lambda b: b.update(shared=[2]),
                                                                   side='witness'))
refuses('V3b witness side: another element', lambda: _v3b('TOSWWAVFile', 0, lambda b: b.update(
    item='anonymous dynamic array of Word (.4)'), side='witness'))


# twenty-seventh route (V3c, Q-META19-3): anonymous static-array InitTable cells
def _v3c_entry(cls, k):
    v = next(c['vmt'] for c in meta['classes'] if c['name'] == cls and native.u32(c['vmt'] - 76) == c['vmt'])
    it = native.u32(v - 64)
    va = {r: a for a, _, r in native.record(it)}['field_type#%d' % k]
    ti = native.u32(native.u32(va))
    b = dict(target=native.u32(va), anonymous=True, item='%s (%s)' % (
        W.static_array(native, native.u32(va)), native.raw(ti + 2, native.u8(ti + 1)).decode('latin1')),
        shared=W.anonymous_group(native, it, k))
    return v, it, va, b


def _v3c(cls, k, change=None, side='native'):
    v, it, va, b = _v3c_entry(cls, k)
    if change:
        change(b)
    why = (E.anonymous_binding(native, it, k, va, b) if side == 'native'
           else W.anonymous_witness(native, v, k, native.u32(va), b))
    W.require(why is None, 'V3c: %s' % why)


def _v3c_pass():
    W.require(W.static_array(native, native.u32(0x72E382)) == 'anonymous static array [4] of TXTileCover (kind 14), '
              'size 32', 'V3c shape of TXTileCoverItem')
    W.require(W.static_array(native, native.u32(0x85BC0A)).startswith('anonymous static array [2] of anonymous dynamic '
                                                                     'array of '), 'V3c shape of TXPath')
    W.require(W.static_array(native, native.u32(0x85BC02)) is None, 'V3c: a dynamic-array target is no static array')
    for cls, k in (('TXTileCoverItem', 0), ('TXAngleTileZoneItem', 0), ('TXCliffBlockSet', 1), ('TXCliffBlockSet', 2),
                   ('TXPath', 1)):
        _v3c(cls, k)
        _v3c(cls, k, side='witness')


try:
    _v3c_pass()
    results.append(('V3c static-array shapes and unmutated bindings pass', True, ''))
except ValueError as error:
    results.append(('V3c static-array shapes and unmutated bindings pass', False, str(error)[:120]))
refuses('V3c binding with another element count', lambda: _v3c('TXTileCoverItem', 0, lambda b: b.update(
    item=b['item'].replace('[4]', '[5]'))))
refuses('V3c binding with another size', lambda: _v3c('TXTileCoverItem', 0, lambda b: b.update(
    item=b['item'].replace('size 32', 'size 36'))))
refuses('V3c binding with another named element', lambda: _v3c('TXTileCoverItem', 0, lambda b: b.update(
    item=b['item'].replace('TXTileCover (kind 14)', 'TXTileCoverItem (kind 14)'))))
refuses('V3c binding with a named instead of an anonymous element', lambda: _v3c('TXPath', 1, lambda b: b.update(
    item='anonymous static array [2] of Integer (kind 1), size 8 (.5)')))
refuses('V3c binding with another sharing pattern', lambda: _v3c('TXCliffBlockSet', 1, lambda b: b.update(
    shared=[1, 2])))
refuses('V3c binding without the sharing pattern', lambda: _v3c('TXPath', 1, lambda b: b.pop('shared')))
refuses('V3c binding to another cell than the relocated entry', lambda: _v3c('TXCliffBlockSet', 1, lambda b: b.update(
    target=b['target'] + 4)))
refuses('V3c binding of a dynamic-array entry', lambda: _v3b('TXPath', 0, lambda b: b.update(
    item=_v3c_entry('TXPath', 1)[3]['item'])))
refuses('V3c witness side: another shape', lambda: _v3c('TXCliffBlockSet', 2, lambda b: b.update(
    item=b['item'].replace('[113]', '[112]')), side='witness'))
refuses('V3c witness side: a dynamic-array witness entry', lambda: W.require(W.anonymous_witness(
    native, _v3c_entry('TXPath', 1)[0], 0, native.u32(0x85BC02), _v3c_entry('TXPath', 1)[3]) is None, 'V3c'))


# thirty-fourth route (Q-CORE14-1, COORDINATOR 2026-12-07): a dword pair copy through one base register (S = D)
import capstone as _cs34  # noqa: E402
_md34 = _cs34.Cs(_cs34.CS_ARCH_X86, _cs34.CS_MODE_32)
_md34.detail = True
_acc34 = E.ledger(read)
_FAKE34 = 0x10000000


class _Fake34:
    """The native image with one synthetic routine at _FAKE34 (bytes `code`); every other address reads the image."""
    def __init__(self, code):
        self.code = code

    def raw(self, va, n):
        if _FAKE34 <= va < _FAKE34 + len(self.code):
            k = va - _FAKE34
            return (self.code[k:k + n] + bytes(n))[:n]
        return native.raw(va, n)

    def __getattr__(self, name):
        return getattr(native, name)


def _pair34(change=None, d2=None, image=None, intervals=None):
    d2 = copy.deepcopy(d2 or decl)
    c = next(k for k in d2['classes'] if k['cls'] == 'TOSWCadencer')
    x = next(x for x in c['fields'] if x['name'] == 'FCurrentTime')
    it = next(i for i in x['code'] if i.get('kind') == 'dword pair')
    if change:
        change(d2, c, x, it)
    return E.dword_pair(image or native, _md34, d2, c, x, it,
                        intervals if intervals is not None else _acc34.get(int(it['routine'], 16), ()))


def _pair34_refuses(name, **kw):
    why = _pair34(**kw)
    results.append((name, why is not None, why or 'accepted'))


def _fake_item34(a, b, side, field):
    """Synthetic routine: push ebx; mov ebx, eax; the four movs [ebx+a] -> [ebx+b]; pop ebx; ret."""
    import struct as _st
    pair = (b'\x8b\x83' + _st.pack('<i', a) + b'\x89\x83' + _st.pack('<i', b) +
            b'\x8b\x83' + _st.pack('<i', a + 4) + b'\x89\x83' + _st.pack('<i', b + 4))
    return pair


def _fake34(prologue, a, b, tail=b''):
    code = prologue + _fake_item34(a, b, None, None) + tail + b'\x5b\xc3'
    va = _FAKE34 + len(prologue)
    vas = ['%08X' % (va + 6 * k) for k in range(4)]
    return code, va, vas


results.append(('Q-CORE14-1: the cadencer copy inside Self 0x50AE97 is accepted (S = D = ebx = Self)',
                _pair34() is None, _pair34() or ''))
_code34, _va34, _vas34 = _fake34(b'\x53\x8b\xd8', 0xC8, 0xCC)
_pair34_refuses('Q-CORE14-1: S = D with overlapping 8-byte ranges ([ebx+$C8] -> [ebx+$CC])',
                change=lambda d2, c, x, it: (x.update(offset=0xCC), it.update(
                    va='%08X' % _va34, routine='%08X' % _FAKE34, vas=_vas34, side='destination')),
                image=_Fake34(_code34), intervals=[(_FAKE34, _FAKE34 + len(_code34))])


def _twin34(d2, c, x, it):  # the other side named in a copy of the class under another name
    tw = copy.deepcopy(c)
    tw['cls'] = 'TOSWCadencerTwin'
    d2['classes'].append(tw)
    it.update(other_class='TOSWCadencerTwin')


_pair34_refuses('Q-CORE14-1: S = D with the other side a field of another declared class', change=_twin34)


def _noreal34(d2, c, x, it):  # FNewTime keeps only a 4-byte access (no real 8-byte access)
    nt = next(f for f in c['fields'] if f['name'] == 'FNewTime')
    nt['code'] = [dict(va='0050AE97', routine='0050AE4C', insn='mov eax, dword ptr [ebx + 0xc8]',
                       routine_kind='unit routine')]


_pair34_refuses('Q-CORE14-1: S = D with the other side without a real 8-byte access', change=_noreal34)
for _lbl34, _pro34, _tail34 in (
        ('the base register loaded from memory (mov ebx, [eax+4])', b'\x53\x8b\x58\x04', b''),
        ('the base register written again in the routine (mov ebx, [ebx])', b'\x53\x8b\xd8', b'\x8b\x1b'),
        ('a base register that is not callee-saved (ecx)', b'\x8b\xc8', b'')):
    _c34, _v34, _vs34 = _fake34(_pro34, 0xC8, 0x50, _tail34)
    if _lbl34.endswith('(ecx)'):  # rebuild the movs on ecx: [ecx+a] -> [ecx+b]
        _c34 = _c34.replace(b'\x8b\x83', b'\x8b\x81').replace(b'\x89\x83', b'\x89\x81')
    _pair34_refuses('Q-CORE14-1: S = D with ' + _lbl34,
                    change=lambda d2, c, x, it, v=_v34, vs=_vs34: it.update(
                        va='%08X' % v, routine='%08X' % _FAKE34, vas=vs),
                    image=_Fake34(_c34), intervals=[(_FAKE34, _FAKE34 + len(_c34))])
_c34, _v34, _vs34 = _fake34(b'\x53\x8b\xd8', 0xC8, 0x50)
results.append(('Q-CORE14-1: the synthetic Self copy [ebx+$C8] -> [ebx+$50] itself is accepted (control)',
                _pair34(change=lambda d2, c, x, it: it.update(va='%08X' % _v34, routine='%08X' % _FAKE34, vas=_vs34),
                        image=_Fake34(_c34), intervals=[(_FAKE34, _FAKE34 + len(_c34))]) is None, ''))

# thirty-fourth route (Q-CORE14-2 alternative, COORDINATOR 2026-12-07): field evidence 'accepted layer'


def _layer34(change):
    d2 = copy.deepcopy(decl)
    c = next(k for k in d2['classes'] if k['cls'] == 'TOSWContext')
    f = next(x for x in c['fields'] if x['evidence'] == 'accepted layer')
    change(d2, c, f)
    return E.layer_field(read, d2, c, f)


results.append(('Q-CORE14-2: TOSWContext.FOnDestroyContext named by the accepted OSWWin32Context layer',
                _layer34(lambda *a: None) is None, _layer34(lambda *a: None) or ''))
for _lbl34, _ch34 in (
        ('another field name in the declared class', lambda d2, c, f: next(
            x for x in c['fields'] if x['name'] == 'FManager').update(name='FContextManager')),
        ('another field type in the declared class', lambda d2, c, f: f.update(type='TMethod')),
        ('an extra declared field', lambda d2, c, f: c['fields'].append(dict(f, name='FExtra', offset=0x44))),
        ('another parent', lambda d2, c, f: c.update(parent='TPersistent')),
        ('a layer that accepted_layers does not name', lambda d2, c, f: d2.update(accepted_layers=[
            a for a in d2['accepted_layers'] if a['layer'] != f['layer']])),
        ('a unit outside the layer', lambda d2, c, f: f.update(
            layer_unit='decomp/recovered/pascal-game-template-bodies-XCliff-20261204/OSWContext.pas')),
        ('another unit of the layer', lambda d2, c, f: f.update(layer_unit=f['layer_unit'].replace(
            'OSWContext.pas', 'OSWWin32Context.pas'))),
        ('another class of the same name lookup (TOSWWin32Context in OSWContext)', lambda d2, c, f: c.update(
            cls='TOSWWin32Context'))):
    _why34 = _layer34(_ch34)
    results.append(('Q-CORE14-2 accepted layer: ' + _lbl34, _why34 is not None, _why34 or 'accepted'))
# thirty-fifth route (CORE14, 2026-12-07): a parameterless method pointer type (`procedure of object`) declares no method
results.append(('35: a parameterless method pointer type declares no method', E.declared_methods(
    'unit U; interface type H = procedure of object; F = function of object; T = class(TObject) private '
    'FH: H; end; implementation end.') == set(), ''))
refuses('35: a method next to a parameterless method pointer type', lambda: E.declared_methods(
    'unit U; interface type H = procedure of object; T = class(TObject) private FH: H; procedure DoH; end; '
    'implementation end.'))
refuses('35: a method named like the reserved word (procedure of_)', lambda: E.declared_methods(
    'unit U; interface type T = class(TObject) procedure of_; end; implementation end.'))
# thirty-sixth route (OWNER DECISION 2026-12-07): the never-accessed span filler
def _filler36(cls, fname, typ='Integer', size=4, name=None, comment=None, pad=False):
    def change(c):
        f = next(x for x in c['fields'] if x['name'] == fname)
        if pad:  # a second Word filler after a 2-byte field, so that no hole hides the filler rule's own refusal
            k = c['fields'].index(f)
            c['fields'].insert(k + 1, dict(name='FUnknown%X' % (f['offset'] + 2), offset=f['offset'] + 2, size=2,
                                           type='Word', evidence='filler', comment=E.FILLER_COMMENT))
        for k in ('code', 'name_evidence', 'type_evidence', 'element_size', 'align', 'type_rule', 'native_type',
                  'not_declarable', 'type_code'):
            f.pop(k, None)
        f.update(evidence='filler', type=typ, size=size, name=name or 'FUnknown%X' % f['offset'],
                 comment=comment or E.FILLER_COMMENT)
    return mutated(cls, change)


refuses('36: a filler over an accessed span (TOSWTexture.FTexWidth)', _filler36('TOSWTexture', 'FTexWidth'))
refuses('36: a filler of a managed type (String)', _filler36('TOSWTexture', 'FTexWidth', typ='String'))
refuses('36: a filler of an inconsistent size (Integer of 2 bytes)', _filler36('TOSWTexture', 'FTexHeight', size=2, pad=True))
refuses('36: a filler that is not the simplest field (Word on an aligned dword)',
        _filler36('TOSWTexture', 'FTexHeight', typ='Word', size=2, pad=True))
refuses('36: a filler with another name', _filler36('TOSWTexture', 'FTexWidth', name='FWidth'))
refuses('36: a filler without the owner comment', _filler36('TOSWTexture', 'FTexWidth', comment='unused'))
# thirty-seventh route (Q-CORE14-3, COORDINATOR 2026-12-07): indexed element accesses of an array field
import capstone as _cs37  # noqa: E402
_md37 = _cs37.Cs(_cs37.CS_ARCH_X86, _cs37.CS_MODE_32)
_md37.detail = True
_acc37 = E.ledger(read)
_c37 = next(c for c in decl['classes'] if c['cls'] == 'TOSWParticleFXRenderer')
_f37 = next(x for x in _c37['fields'] if x['name'] == 'FRegions')
_i37 = [i for i in _f37['code'] if i.get('kind') == 'indexed element']
_bl37 = dict(_i37[0], va='00889CBD', routine='008895B8', insn='mov dword ptr [edx + eax*8 + 0xbd], ecx')


def _ix37(f=None, item=None, rd=read):
    it = item or _i37[0]
    return E.indexed_element(native, _md37, decl, rd, _c37, f or _f37, it, _acc37.get(int(it['routine'], 16), ()))


def _no37(**kw):
    def run():
        why = _ix37(**kw)
        if why:
            raise ValueError(why)
    return run


results.append(('37: the FRegions items of TOSWParticleFXRenderer (Destroy, esi = Self) are accepted',
                len(_i37) >= 2 and all(_ix37(item=i) is None for i in _i37), ''))
refuses('37: an indexed access whose displacement lies outside the field', _no37(f=dict(_f37, offset=_f37['offset'] + 16)))
refuses('37: an indexed access on no declared member boundary', _no37(f=dict(_f37, offset=_f37['offset'] - 2)))
refuses('37: an indexed access whose width differs from the member',
        _no37(rd=lambda p: read(p).replace(b'particleRef: Pointer;', b'particleRef, particleRefHigh: Word;')))
refuses('37: an indexed access whose base register is not Self (BuildList, edx)', _no37(item=_bl37))
refuses('37: an element type the group does not declare', _no37(f=dict(_f37, element_type='TPFXRegionX',
                                                                         type='array[0..127] of TPFXRegionX')))
refuses('37: a scale that does not reach the element size (24-byte element, scale 8)',
        _no37(f=dict(_f37, element_size=24, size=24 * 128),
              rd=lambda p: read(p).replace(b'particleOrder: Pointer;', b'particleOrder: Pointer; extra1, extra2: Integer;')))


def _plain37(c):
    f = next(x for x in c['fields'] if x['name'] == 'FRegions')
    for i in f['code']:
        i.pop('kind', None)


refuses('37: an indexed access cited as a plain code item', mutated('TOSWParticleFXRenderer', _plain37))
# thirty-eighth route (extension of Q-CORE14-3 / Q-CORE14-1, CORE14 2026-12-08): scalar / class element types and
# Self after a constructor prologue with System.@ClassCreate
_c38 = next(c for c in decl['classes'] if c['cls'] == 'TXColorTable')
_f38 = next(x for x in _c38['fields'] if x['name'] == 'FItems')
_i38 = _f38['code'][0]


def _ix38(f=None, item=None, rd=read):
    it = item or _i38
    return E.indexed_element38(native, _md37, decl, rd, _c38, f or _f38, it, _acc37.get(int(it['routine'], 16), ()))


def _no38(**kw):
    def run():
        why = _ix38(**kw)
        if why:
            raise ValueError(why)
    return run


results.append(('38: TXColorTable.FItems (constructor, class element type) is accepted', _ix38() is None, ''))
results.append(('38: the route-37 FRegions items stay accepted by indexed_element38',
                all(E.indexed_element38(native, _md37, decl, read, _c37, _f37, i,
                                        _acc37.get(int(i['routine'], 16), ())) is None for i in _i37), ''))
refuses('38: a class element type the group does not declare',
        _no38(f=dict(_f38, element_type='TXColorTableItemX', type='array[0..23] of TXColorTableItemX')))
refuses('38: a scalar element type of another width (Word)',
        _no38(f=dict(_f38, element_type='Word', type='array[0..47] of Word', element_size=2)))


def _other_call38():
    data = bytearray(native.data)
    o = native.off(0x585A82)  # call System.@ClassCreate in TXColorTable's constructor prologue
    assert data[o] == 0xE8
    rel = int.from_bytes(data[o + 1:o + 5], 'little', signed=True) + 0x10  # now calls 0x4048FC
    data[o + 1:o + 5] = rel.to_bytes(4, 'little', signed=True)
    image = W.Image(bytes(data))
    why = E.indexed_element38(image, _md37, decl, read, _c38, _f38, _i38, _acc37.get(int(_i38['routine'], 16), ()))
    if why:
        raise ValueError(why)


refuses('38: a constructor prologue that calls another routine than System.@ClassCreate', _other_call38)
# thirty-eighth route, forms (a) / (b) (COORDINATOR 2026-12-08, strict): block copy, typed parameter, record member
_cair = next(c for c in decl['classes'] if c['cls'] == 'TXAir')


def _sb38(fn, va, off, typ, size, insn='lea', image=None, kind=None):
    f = dict(name='F%X' % off, offset=off, size=size, type=typ)
    routine = next(r for r, v in _acc37.items() if any(a <= va < b for a, b in v))
    it = dict(va='%x' % va, routine='%x' % routine, insn=insn, kind=kind or '')
    return fn(image or native, _md37, decl, read, _cair, f, it, _acc37.get(routine, ()))


def _no_sb38(*a, **kw):
    def run():
        why = _sb38(*a, **kw)
        if why:
            raise ValueError(why)
    return run


def _patched38(va, old, new):
    data = bytearray(native.data)
    o = native.off(va)
    assert bytes(data[o:o + len(old)]) == old, (hex(va), bytes(data[o:o + len(old)]).hex())
    data[o:o + len(new)] = new
    return W.Image(bytes(data))


_air38 = [(f, i) for f in _cair['fields'] for i in f.get('code', ()) if i.get('kind') == 'block copy']
results.append(('38: TXAir FColor18 / FColor28 / FColor48 block copies (4 x movsd) are accepted',
                len(_air38) == 4 and all(E.block_copy38(native, _md37, decl, read, _cair, f, i,
                                         _acc37.get(int(i['routine'], 16), ())) is None for f, i in _air38), ''))
results.append(('38: size_of38 TVector 16, TMatrix 64, TRectangle 16, THmgPlane 16, TAffineVector 12',
                [E.size_of38(read, decl, t) for t in ('TVector', 'TMatrix', 'TRectangle', 'THmgPlane', 'TAffineVector')]
                == [16, 64, 16, 16, 12], ''))
results.append(('38: block copy lea esi, [Self + $28]; mov ecx, $10; rep movsd (TMatrix) is accepted',
                _sb38(E.block_copy38, 0x4D1A38, 0x28, 'TMatrix', 64) is None, ''))
refuses('38: block copy whose rep count (16 dwords) is not SizeOf(TVector) / 4',
        _no_sb38(E.block_copy38, 0x4D1A38, 0x28, 'TVector', 16))
refuses('38: block copy whose movsd run (4) is not SizeOf(TMatrix) / 4',
        _no_sb38(E.block_copy38, 0x58EC14, 0x18, 'TMatrix', 64))
refuses('38: block copy where the lea is not at the field start', _no_sb38(E.block_copy38, 0x58EC14, 0x14, 'TVector', 16))
refuses('38: block copy of a type that cannot be sized', _no_sb38(E.block_copy38, 0x58EC14, 0x18, 'TVectorX', 16))
refuses('38: block copy from a lea register that is not esi / edi (lea edx -> call)',
        _no_sb38(E.block_copy38, 0x4D1ABC, 0x28, 'TMatrix', 64))
results.append(('38: block copy in a frame routine (pop ebx; mov esp, ebp; pop ebp; ret) is accepted (frame epilogue)',
                _sb38(E.block_copy38, 0x4D211D, 0xF0, 'TVector', 16) is None, ''))
refuses('38: block copy whose base is not Self (prologue mov ebx, edx)',
        _no_sb38(E.block_copy38, 0x4D211D, 0xF0, 'TVector', 16, image=_patched38(0x4D201B, bytes.fromhex('8bd8'), bytes.fromhex('8bda'))))
refuses('38: frame routine whose pop ebx is followed by a non-epilogue instruction',
        _no_sb38(E.block_copy38, 0x4D211D, 0xF0, 'TVector', 16,
                 image=_patched38(0x4D2135, bytes.fromhex('5f5e5b8be5'), bytes.fromhex('5f5e5b5b90'))))
refuses('38: block copy where the lea register is written before the copy (mov esi, edx after lea esi)',
        _no_sb38(E.block_copy38, 0x58EC2E, 0x18, 'TVector', 16,
                 image=_patched38(0x58EC31, bytes.fromhex('8d7b48'), bytes.fromhex('8bf290'))))
refuses('38: block copy where a jump precedes the copy',
        _no_sb38(E.block_copy38, 0x58EC27, 0x28, 'TVector', 16,
                 image=_patched38(0x58EC2A, bytes.fromhex('a5a5'), bytes.fromhex('eb00'))))
results.append(('38: typed parameter lea edx, [Self + $F0] -> VectorSubtract(const V1, V2: TVector) is accepted',
                _sb38(E.typed_parameter38, 0x4D1EF7, 0xF0, 'TVector', 16) is None, ''))
refuses('38: typed parameter of another declared type (TMatrix field, const TVector parameter)',
        _no_sb38(E.typed_parameter38, 0x4D1EF7, 0xF0, 'TMatrix', 64))
refuses('38: typed parameter passed to glGetFloatv (no accepted Pascal declaration of type TMatrix)',
        _no_sb38(E.typed_parameter38, 0x4D20AA, 0xB0, 'TMatrix', 64))
refuses('38: typed parameter in a register the callee has no declared parameter for (lea ecx -> VectorSubtract)',
        _no_sb38(E.typed_parameter38, 0x4D1EF7, 0xF0, 'TVector', 16,
                 image=_patched38(0x4D1EF7, bytes.fromhex('8d93'), bytes.fromhex('8d8b'))))
refuses('38: typed parameter whose base is not Self (prologue mov ebx, edx)',
        _no_sb38(E.typed_parameter38, 0x4D1F56, 0xF0, 'TVector', 16,
                 image=_patched38(0x4D1F26, bytes.fromhex('8bd8'), bytes.fromhex('8bda'))))
refuses('38: typed parameter where the lea register is written before the call (mov edx, esp)',
        _no_sb38(E.typed_parameter38, 0x4D1EF1, 0xF0, 'TVector', 16, image=_patched38(
            0x4D1EF1, bytes.fromhex('8d4424108bcc8d93f0000000'), bytes.fromhex('8d93f00000008bd48d442410'))))
results.append(('38: record member read mov eax, [Self + $108] (TRectangle.Width at +8) is accepted',
                _sb38(E.record_member38, 0x4D1860, 0x100, 'TRectangle', 16, insn='mov') is None, ''))
refuses('38: record member write (not a read)', _no_sb38(E.record_member38, 0x4D132E, 0x100, 'TRectangle', 16, insn='mov'))
refuses('38: record member off a declared member boundary', _no_sb38(E.record_member38, 0x4D1860, 0x102, 'TRectangle', 16,
                                                                      insn='mov'))
refuses('38: record member read of another width (byte read of an Integer member)',
        _no_sb38(E.record_member38, 0x4D1860, 0x100, 'TRectangle', 16, insn='mov',
                 image=_patched38(0x4D1860, bytes.fromhex('8b80'), bytes.fromhex('8a80'))))
refuses('38: record member of a field type that is no declared record (TVector)',
        _no_sb38(E.record_member38, 0x4D1860, 0x100, 'TVector', 16, insn='mov'))
refuses('38: record member read whose base is not Self (prologue mov ebx, edx)',
        _no_sb38(E.record_member38, 0x4D20D3, 0x100, 'TRectangle', 16, insn='mov', image=_patched38(0x4D201B, bytes.fromhex('8bd8'), bytes.fromhex('8bda'))))
refuses('38: eax base after an eax write in the prologue (mov eax, edx before lea edi, [eax + $18])',
        _no_sb38(E.block_copy38, 0x58EC14, 0x18, 'TVector', 16,
                 image=_patched38(0x58EC12, bytes.fromhex('8bf2'), bytes.fromhex('8bc2'))))
# thirty-eighth route, Q-CORE14-5 (COORDINATOR 2026-12-08 01:25): gap lea, untyped dynamic arrays; int64 halves (logged)
_csb = next(c for c in decl['classes'] if c['cls'] == 'TOSWSceneBuffer')
_fsb = {x['name']: x for x in _csb['fields']}
_isb = sorted(_csb['fields'], key=lambda x: x['offset'])
_gsb = _fsb['FBaseProjectionMatrix']
_gsbi = _gsb['code'][0]
_lib38 = _gsb['library']


def _gap38(f=None, item=None, image=None, items=None, bodies=frozenset({0x4D200C})):
    f = f or _gsb
    it = item or _gsbi
    its = items or [x if x is not _gsb else f for x in _isb]
    return E.gap_lea38(image or native, _md37, decl, read, _csb, f, it, _acc37.get(int(it['routine'], 16), ()), its,
                       set(bodies), _acc37)


def _no_gap38(**kw):
    def run():
        why = _gap38(**kw)
        if why:
            raise ValueError(why)
    return run


results.append(('38: gap lea TOSWSceneBuffer.FBaseProjectionMatrix (+$B0 .. +$F0, glGetFloatv) is accepted',
                _gap38() is None, ''))
refuses('38: gap lea whose type size differs from the span (TVector over 64 bytes)',
        _no_gap38(f=dict(_gsb, type='TVector')))
refuses('38: gap lea whose field does not reach the next declared field',
        _no_gap38(items=[dict(x, offset=x['offset'] + 4) if x['name'] == 'FCameraAbsolutePosition' else x
                         for x in _isb]))
refuses('38: gap lea with another access inside the span (mov ecx, [ebx + $C0])',
        _no_gap38(image=_patched38(0x4D20D3, bytes.fromhex('8b8b08010000'), bytes.fromhex('8b8bc0000000'))))
refuses('38: gap lea not at the span start', _no_gap38(f=dict(_gsb, offset=0xB4)))
refuses('38: gap lea whose library member has another type (FViewPort is a TRectangle in GLScene)',
        _no_gap38(f=dict(_gsb, name='FViewPort')))
refuses('38: gap lea whose next field is not the library\'s next member (FProjectionMatrix)',
        _no_gap38(f=dict(_gsb, name='FProjectionMatrix')))
refuses('38: gap lea with a library unit that is no pinned layer source',
        _no_gap38(f=dict(_gsb, library=dict(_lib38, unit='decomp/recovered/pascal/OSWScene.pas'))))
refuses('38: gap lea outside the class\'s own methods', _no_gap38(bodies=frozenset({0x4D1F18})))
refuses('38: gap lea whose address is not passed (lea eax replaced by lea edi, then push eax)',
        _no_gap38(image=_patched38(0x4D20AA, bytes.fromhex('8d83'), bytes.fromhex('8dbb'))))


def _dyn38(f=None, c=None, cell=0x4C8B14):
    return E.untyped_dynarray38(native, _md37, decl, read, c or _csb, f or _fsb['FModelViewMatrixStack'], cell, _acc37)


def _no_dyn38(**kw):
    def run():
        why = _dyn38(**kw)
        if why:
            raise ValueError(why)
    return run


results.append(('38: untyped dynamic arrays FModelViewMatrixStack / FProjectionMatrixStack are accepted',
                _dyn38() is None and _dyn38(f=_fsb['FProjectionMatrixStack'], cell=0x4C8B38) is None, ''))
refuses('38: untyped dynamic array whose element size differs (array of TVector)',
        _no_dyn38(f=dict(_fsb['FModelViewMatrixStack'], type='array of TVector')))
refuses('38: untyped dynamic array of a scalar element type with TypeInfo (array of Integer)',
        _no_dyn38(f=dict(_fsb['FModelViewMatrixStack'], type='array of Integer')))
refuses('38: untyped dynamic array of another unit', _no_dyn38(c=dict(_csb, unit='OSWContext')))
refuses('38: untyped dynamic array whose use loads another cell', _no_dyn38(cell=0x4C8B38))
refuses('38: untyped dynamic array the library class does not declare (TGLNonVisualViewer)',
        _no_dyn38(f=dict(_fsb['FModelViewMatrixStack'], library=dict(_lib38, cls='TGLNonVisualViewer'))))
refuses('38: untyped dynamic array with a cell that holds no anonymous dynamic array record',
        _no_dyn38(cell=0x4C8BC6))
_i64 = _fsb['FFirstPerfCounter']
results.append(('38: int64 halves TOSWSceneBuffer.FFirstPerfCounter (mov eax / mov edx; sub / sbb) is accepted',
                E.int64_halves38(native, _md37, decl, read, _csb, _i64, _i64['code'][0],
                                 _acc37.get(int(_i64['code'][0]['routine'], 16), ())) is None, ''))


def _no_i64(f=None, image=None):
    def run():
        it = _i64['code'][0]
        why = E.int64_halves38(image or native, _md37, decl, read, _csb, f or _i64, it,
                               _acc37.get(int(it['routine'], 16), ()))
        if why:
            raise ValueError(why)
    return run


refuses('38: int64 halves of a Double field', _no_i64(f=dict(_i64, type='Double')))
refuses('38: int64 halves whose library class has no such Int64 member',
        _no_i64(f=dict(_i64, name='FFirstPerfCount')))
refuses('38: int64 halves without the 64-bit operation (sbb replaced by sub)',
        _no_i64(image=_patched38(0x4D1904, bytes.fromhex('19'), bytes.fromhex('29'))))
refuses('38: int64 halves with swapped registers (mov edx first)',
        _no_i64(image=_patched38(0x4D18F5, bytes.fromhex('8b83480100008b934c010000'),
                                 bytes.fromhex('8b93480100008b834c010000'))))
# thirty-eighth route, Q-CORE14-6 (B) (COORDINATOR 2026-12-08 02:25): library tail layout
_cnv = next(c for c in decl['classes'] if c['cls'] == 'TOSWNonVisualViewer')
_inv = sorted(_cnv['fields'], key=lambda x: x['offset'])
_tnv = next(x for x in _inv if x['name'] == 'FCubeMapRotIdx')
_bnv = frozenset({int(i['routine'], 16) for x in _inv for i in x.get('code', ())} | {0x4D2AA4, 0x4D29AC})


def _tail38(f=None, items=None, image=None, bodies=_bnv, c=None):
    its = items or _inv
    f = f or _tnv
    its = [f if x['name'] == f['name'] else x for x in its]
    return E.library_tail38(image or native, _md37, decl, read, c or _cnv, f, its, set(bodies), _acc37)


def _no_tail38(**kw):
    def run():
        why = _tail38(**kw)
        if why:
            raise ValueError(why)
    return run


results.append(('38: library tail TOSWNonVisualViewer +$3C..+$57 (GLScene cube map members) is accepted',
                all(_tail38(f=x) is None for x in _inv if x['evidence'] == 'library tail'), ''))
refuses('38: library tail without the comment', _no_tail38(f=dict(_tnv, comment='x')))
refuses('38: library tail with another member name', _no_tail38(f=dict(_tnv, name='FCubeMapIndex')))
refuses('38: library tail with another member type (Single for Integer)', _no_tail38(f=dict(_tnv, type='Single')))
refuses('38: library tail of another library class (TGLMemoryViewer)',
        _no_tail38(f=dict(_tnv, library=dict(_tnv['library'], cls='TGLMemoryViewer'))))
refuses('38: library tail whose span an own routine accesses (mov ecx, [eax + $3C] in 0x4D2AA4)',
        _no_tail38(image=_patched38(0x4D2AA6, bytes.fromhex('8b4834'), bytes.fromhex('8b483c'))))
refuses('38: library tail that does not end the class (a plain field after it)',
        _no_tail38(items=_inv + [dict(name='FX', offset=0x58, size=4, type='Integer', evidence='code')]))
refuses('38: library tail whose evidenced fields differ from the library (FWidth renamed)',
        _no_tail38(items=[dict(x, name='FW') if x['name'] == 'FWidth' else x for x in _inv]))
# seventy-second route (COORDINATOR 2026-12-09): the proved foreign access filler (foreign_filler.py, W64-2 / W65-2 /
# W68-1); real accesses of the game image and their proofs, then one mutation per refusal
FFM = E.load_foreign_filler()
_ffx = FFM.Context(native, _md37, _acc37, meta, decl)
_P = {  # proofs found with foreign_filler.suggest and checked here with Context.value
    'vmt': dict(va='0x5BA6F3', routine='0x5BA6E4', base='ebx', value=dict(
        kind='self', ownership=dict(kind='vmt', slot='0x14', **{'class': 'TXLan'}), **{'class': 'TXLan'})),
    'getter': dict(va='0x5A6597', routine='0x5A62F0', base='eax', value=dict(
        kind='getter', call='0x5A6592', owner='TOSWMaterial', property='Texture', **{'class': 'TOSWTexture'})),
    'constructor': dict(va='0x5D88FD', routine='0x5D88CC', base='esi', value=dict(
        kind='constructor', call='0x5D88F3', **{'class': 'TPersistentObjectList'})),
    'callers': dict(va='0x576FAC', routine='0x576FA8', base='ebx', value=dict(
        kind='self', **{'class': 'TXSeasonSetLibrary'}, ownership=dict(kind='callers', **{'class': 'TXSeasonSetLibrary'},
        sites=[dict(call='0x576F9F', routine='0x576F9C', value=dict(kind='self', **{'class': 'TXSeasonSetLibrary'},
                    ownership=dict(kind='vmt', slot='0x58', **{'class': 'TXSeasonSetLibrary'})))]))),
}
_P['field'] = dict(va='0x5A6B4F', routine='0x5A6B44', base='ebx', value=FFM.suggest(_ffx, 0x5A6B44, 0x5A6B4F, 'ebx'))
_SUBJ = {'vmt': 'TSendDataThread', 'getter': 'TXCursorItem', 'constructor': 'TXGroupSelectionViewer',
         'callers': 'TXSeasonSet', 'field': 'TXCursorLayer'}


def _ffacc(kind, proof=None, subject=None, ctx=None):
    p = proof or _P[kind]
    va = int(p['va'], 16)
    x = (ctx or _ffx).insn(va)
    m = [o for o in x.operands if o.type == _cs37.x86.X86_OP_MEM][0].mem
    f = dict(offset=m.disp, size=4)
    return FFM.foreign_access(ctx or _ffx, subject or _SUBJ[kind], f, p, {int(p['routine'], 16)})


def _ffno(kind, **kw):
    def run():
        why = _ffacc(kind, **kw)
        if why:
            raise ValueError(why)
    return run


for _k in sorted(_P):
    _w = _ffacc(_k)
    results.append(('72: foreign access proved by %s' % _k, _w is None, _w or ''))
_ffc = dict(cls='TSendDataThread', instance_size=0x4C)
_fff = dict(name='FUnknown3C', offset=0x3C, size=4, type='Integer', evidence='foreign filler',
            comment=FFM.FOREIGN_COMMENT, foreign=[_P['vmt']])
_ffits = [_fff, dict(name='FNext', offset=0x40, size=4, type='Integer', evidence='code')]


def _ffspan(f=None, hits=(0x5BA6F3,), its=None):
    f = f or _fff
    its = [f if x['name'] == f['name'] else x for x in (its or _ffits)]
    why = FFM.foreign_filler_field(_ffx, _ffc, f, its, {}, {0x5BA6E4}, lambda *a: list(hits))
    if why:
        raise ValueError(why)


try:
    _ffspan()
    results.append(('72: foreign filler span whose every access is proved', True, ''))
except ValueError as error:
    results.append(('72: foreign filler span whose every access is proved', False, str(error)[:120]))
refuses('72: foreign filler span with an unproved access', lambda: _ffspan(hits=(0x5BA6F3, 0x5B8135)))
refuses('72: foreign filler span with no access (plain filler)', lambda: _ffspan(hits=()))
refuses('72: foreign filler without its comment', lambda: _ffspan(f=dict(_fff, comment='x')))
refuses('72: foreign filler with another name', lambda: _ffspan(f=dict(_fff, name='FSocket')))
_dobj = copy.deepcopy(decl)
_fv = _P['field']['value']
for _cls, _typ in (('TObject', 'TObject'), ('Pointer', 'Pointer'), ('ancestor', 'TOSWBaseSceneObject')):
    _d2 = copy.deepcopy(decl)
    _own = next((c for c in _d2['classes'] if c['cls'] == _fv['owner']), None)
    if _own is not None:
        for _f in _own['fields']:
            if _f['offset'] == int(_fv['offset'], 16):
                _f['type'] = _typ
    _ctx2 = FFM.Context(native, _md37, _acc37, meta, _d2)
    _pv = copy.deepcopy(_P['field'])
    _pv['value']['class'] = _typ
    refuses('72: field typed %s is no proof' % _cls, _ffno('field', proof=_pv, ctx=_ctx2,
            subject='TOSWCoordinates' if _cls != 'ancestor' else 'TXCursorLayer'))
results.append(('72: TObject and an ancestor are related to every subject',
                not _ffx.unrelated('TXCursorLayer', 'TObject') and not _ffx.unrelated('TXCursorLayer', 'TOSWSprite'), ''))
refuses('72: a field typed as an ancestor of the subject (the TOSWCoordinates proof for TOSWCoordinates)',
        _ffno('field', subject='TOSWCoordinates'))
refuses('72: a call result of unknown type (0x5B3408 lookup result as a getter)', _ffno('getter', proof=dict(
    va='0x5B8135', routine='0x5B7F58', base='eax', value=dict(kind='getter', call='0x5B806D', owner='TXLan',
                                                             property='Clients', **{'class': 'TXLan'}))))
refuses('72: a base that is merely not Self (a call result cited as the entry eax)', _ffno('vmt', proof=dict(
    _P['getter'], value=dict(_P['vmt']['value']))))
refuses('72: an address-taken routine as callers ownership (0x5BA6E4 sits in a VMT)', _ffno('vmt', proof=dict(
    _P['vmt'], value=dict(kind='self', **{'class': 'TXLan'}, ownership=dict(kind='callers', sites=[],
                                                                          **{'class': 'TXLan'})))))
refuses('72: a caller passing a different class (TXSeasonSetLibrary call site claimed as TXSeasonSet)',
        _ffno('callers', proof=json.loads(json.dumps(_P['callers']).replace('"class": "TXSeasonSetLibrary", "sites"',
                                                                             '"class": "TXSeasonSet", "sites"')
                                          .replace('"value": {"kind": "self", "class": "TXSeasonSetLibrary", "ownership": {"kind": "callers"',
                                                   '"value": {"kind": "self", "class": "TXSeasonSet", "ownership": {"kind": "callers"')),
              subject='TXGroupSelectionViewer'))
refuses('72: an incomplete caller set', _ffno('callers', proof=json.loads(json.dumps(_P['callers']).replace(
    '"0x576F9F"', '"0x576F00"'))))
_ev = dict(va='0x8C1904', routine='0x8C1900', base='ebx')  # TFormStateMachines.ButtonEditClick: an event handler
refuses('72: an event-cell routine as a VMT method', _ffno('vmt', proof=dict(_ev, value=dict(
    kind='self', **{'class': 'TFormStateMachines'}, ownership=dict(kind='vmt', slot='0x0',
                                                                    **{'class': 'TFormStateMachines'}))),
    subject='TXLan'))
refuses('72: an event-cell routine as callers ownership', _ffno('vmt', proof=dict(_ev, value=dict(
    kind='self', **{'class': 'TFormStateMachines'}, ownership=dict(kind='callers', sites=[],
                                                                    **{'class': 'TFormStateMachines'}))),
    subject='TXLan'))
refuses('72: a constructor proof with another class reference', _ffno('constructor', proof=json.loads(json.dumps(
    _P['constructor']).replace('TPersistentObjectList', 'TXLan'))))
refuses('72: an IDR name is no proof (an ownership class absent from the image)', _ffno('vmt', proof=json.loads(
    json.dumps(_P['vmt']).replace('TXLan', 'TXLanBogus'))))
for name, ok, why in results:
    print('%-58s %s  %s' % (name, 'OK' if ok else 'FAIL', why))
print(json.dumps(dict(tests=len(results), passed=sum(ok for _, ok, _ in results))))
sys.exit(0 if all(ok for _, ok, _ in results) else 1)
