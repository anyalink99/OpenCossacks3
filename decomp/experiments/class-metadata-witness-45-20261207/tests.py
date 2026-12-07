"""Forty-fifth route (class-metadata-witness-45-20261207): a versioned copy of the route class-metadata-witness-44-20261207,
chunk prefix class_metadata_witness_45a/, measurement variables CW45_*. Every gate, rule and test of the earlier route is
kept unchanged; the route (META15W, wave 14) adds one code-item kind and declarations:

ACCESSOR RESULT (COORDINATOR Q-META15W-2, 2026-12-07, extension of V4): a field of a declared class may be evidenced
by an access in an accepted unit routine of another unit (routine_kind "other unit routine", item kind "accessor
result") when the accessing register provably holds an object of the class: the return value of a call to the
class's list accessor in the same routine. Re-checked by evidence.accessor_result:
  * the routine is an IDR unit routine (Unit.sub_<VA>) of a unit other than the class's unit, with an accepted body
    that contains the access; it is no method or unit routine of the class (those keep the earlier kinds);
  * the accessor is an accepted body; it is a routine of the unit of the declared list class (`list_class`), and
    that class's declaration declares its return type: an indexed property of the list class whose type is the
    evidenced class and whose read accessor is the dep_<VA> boundary of exactly the accessor;
  * the element type is evidenced in the list's own unit: `element` cites an instruction of an accepted routine of
    the list unit (or a method of the list class) that loads the class reference (VMT self cell) of the class;
  * the register proof: a forward must-dataflow over the routine's accepted ranges (all decoded instructions;
    entries: the routine start, every pushed address inside the ranges (exception and finally frames) and every
    instruction without a decoded predecessor start empty; joins intersect) tracks the registers that hold the
    accessor's result: a call of the accessor defines eax, `mov r32, r32` copies, every other register write and
    every call (eax, ecx, edx) kill; an indirect jump refuses the routine. At the cited instruction the base
    register of its single memory operand must hold the result (no intervening write on any path), without index,
    with the displacement inside the field and the field's access width;
  * the field's role (name and type) is taken from that routine's use and stated in name_evidence / type_evidence.

Forty-fourth route (class-metadata-witness-44-20261207): a versioned copy of the route class-metadata-witness-43-20261207,
chunk prefix class_metadata_witness_44a/, measurement variables CW44_*. Every gate, rule and test of the earlier route is
kept unchanged; the route (META15W, wave 14) adds declarations only.

Forty-third route (class-metadata-witness-43-20261207): a versioned copy of the route class-metadata-witness-42-20261207,
chunk prefix class_metadata_witness_43a/, measurement variables CW43_*. Every gate, rule and test of the earlier route is
kept unchanged; the route (META15W, wave 14) adds declarations only.

Forty-second route (class-metadata-witness-42-20261207): a versioned copy of the route class-metadata-witness-41-20261207,
chunk prefix class_metadata_witness_42a/, measurement variables CW42_*. Every gate, rule and test of the earlier route is
kept unchanged; the route (META15W, wave 14) adds declarations only.

Forty-first route (class-metadata-witness-41-20261207): a versioned copy of the route class-metadata-witness-40-20261207,
chunk prefix class_metadata_witness_41a/, measurement variables CW41_*. Every gate, rule and test of the earlier route is
kept unchanged; the route (META15W, wave 14) adds declarations only.

Fortieth route (class-metadata-witness-40-20261207): a versioned copy of the thirty-second route (class-metadata-witness-32-20261206),
chunk prefix class_metadata_witness_40a/, measurement variables CW40_*. Every gate, rule and test of the thirty-second route is
kept unchanged; the fortieth route (META15W, wave 14) adds declarations only.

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
# forty-fifth route (COORDINATOR Q-META15W-2): accessor-result items in another unit's unit routines
ar_items = [(c['cls'], x['name'], it) for c in decl['classes'] for x in c['fields'] for it in x.get('code', [])
            if it.get('kind') == E.ACCESSOR_RESULT]
results.append(('accessor result: the declared items pass (baseline)', bool(ar_items), ''))
if ar_items:
    import capstone  # noqa: E402
    _amd = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    _amd.detail = True
    _aacc = E.ledger(read)
    a_cls = ar_items[0][0]

    def ar_mut(fname, change):
        def go(c):
            x = next(x for x in c['fields'] if x['name'] == fname)
            it = next(i for i in x['code'] if i.get('kind') == E.ACCESSOR_RESULT)
            change(c, x, it)
        return mutated(a_cls, go)

    def _overwritten():  # the accessor's result copied to esi at 0x723FDE: patched to a copy of ebx
        data = bytearray(native.data)
        pat = native.raw(0x723FD9, 12)
        k = data.find(pat)
        W.require(k >= 0 and data.find(pat, k + 1) < 0 and pat[5:7] in (b'\x8b\xf0', b'\x89\xc6'), 'patch site')
        data[k + 5:k + 7] = b'\x8b\xf3'  # mov esi, ebx
        E.declared_fields(read, W.Image(bytes(data)), decl, meta, idr)

    def _state():
        st, why = E.result_registers(native, _amd, 0x723E48, _aacc[0x723E48], 0x730944)
        W.require(why is None and {'eax', 'edx'} <= st[0x72416C] and 'edx' in st[0x724170]
                  and 'eax' not in st[0x724170] and 'esi' in st[0x7241ED] and 'ebx' not in st[0x7241ED],
                  'result registers around 0x72416A')
    try:
        _state()
        results.append(('accessor result: the copy to edx survives, eax is overwritten (0x72416E)', True, ''))
    except ValueError as error:
        results.append(('accessor result: the copy to edx survives, eax is overwritten (0x72416E)', False,
                        str(error)[:120]))
    refuses('accessor result: the register is overwritten on the path (patched 0x723FDE mov esi, ebx)', _overwritten)
    refuses('accessor result: the base register holds the routine\'s Self (0x724663 [ebx+54h])', ar_mut(
        'FMaxCellFrequency', lambda c, x, it: it.update(va='00724663', insn='mov eax, dword ptr [ebx + 0x54]')))
    refuses('accessor result: the object comes from another accessor (0x723DA7, call 0x78E3E8)', ar_mut(
        'FMapQuota', lambda c, x, it: it.update(va='00723DA7', routine='00723748',
                                                insn='mov eax, dword ptr [eax + 0x44]')))
    refuses('accessor result: the accessor is not accepted (0x730945)', ar_mut(
        'FMapQuota', lambda c, x, it: it.update(accessor='00730945')))
    refuses('accessor result: another accepted routine as the accessor (0x7313E8)', ar_mut(
        'FMapQuota', lambda c, x, it: it.update(accessor='007313E8')))
    refuses('accessor result: a list class without the declared return type (TXLightPatternList)', ar_mut(
        'FMapQuota', lambda c, x, it: it.update(list_class='TXLightPatternList')))
    refuses('accessor result: a list class that is not declared', ar_mut(
        'FMapQuota', lambda c, x, it: it.update(list_class='TXNoSuchList')))
    results.append(('accessor result: a property typed TObject is no declared return type',
                    E.declared_element_property('type L = class(TPersistentObjectList) private function dep_00730944('
                                                'I: Integer): TObject; public property Items[I: Integer]: TObject '
                                                'read dep_00730944; end; implementation', 'L', 0x730944) != a_cls, ''))
    refuses('accessor result: element evidence loading another class (0x730427, TXPatternLocalZonesList)', ar_mut(
        'FMapQuota', lambda c, x, it: it['element'].update(routine='0073036C', va='00730427')))
    refuses('accessor result: element evidence outside the list unit (0x723FD9 in the generator)', ar_mut(
        'FMapQuota', lambda c, x, it: it['element'].update(routine='00723E48', va='00723FD9')))
    refuses('accessor result: a routine of the class\'s own unit (XMapCover 0x7316D4)', mutated(a_cls, lambda c: next(
        x for x in c['fields'] if x['name'] == 'FPattern')['code'][0].update(
        routine_kind=E.OTHER_UNIT, kind=E.ACCESSOR_RESULT, accessor='00730944', list_class='TXPatternCoverList',
        element=dict(routine='00730968', va='0073096E'))))
    refuses('accessor result: the item kind without the routine kind', ar_mut(
        'FMapQuota', lambda c, x, it: it.update(routine_kind='unit routine')))
    refuses('accessor result: the routine kind without the item kind', ar_mut(
        'FMapQuota', lambda c, x, it: it.pop('kind')))
    refuses('accessor result: an access of another field (0x723836 cited for FBorderQuota)', ar_mut(
        'FBorderQuota', lambda c, x, it: it.update(va='00723836', routine='00723748',
                                                   insn='cmp esi, dword ptr [eax + 0x44]')))
for name, ok, why in results:
    print('%-58s %s  %s' % (name, 'OK' if ok else 'FAIL', why))
print(json.dumps(dict(tests=len(results), passed=sum(ok for _, ok, _ in results))))
sys.exit(0 if all(ok for _, ok, _ in results) else 1)
