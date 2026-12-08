"""Sixty-ninth route (class-metadata-witness-69-20261209): a versioned copy of the sixty-eighth route (class-metadata-witness-68-20261208),
chunk prefix class_metadata_witness_69a/, measurement variables CW69_*. Every gate, rule and test of the sixty-eighth route is
kept unchanged; the sixty-ninth route (ANON18, wave 14) adds declarations and ports one rule unchanged from FREE20's
class-metadata-witness-80-20261208 (COORDINATOR 2026-12-08, extension of Q-META6-1 A): a memberless stub of an accepted code
layer whose native InstanceSize equals the parent InstanceSize is no witness of a class that has a full declaration in this
route (evidence.equal_size_stub, discover.bad_classes; nine tests "80:").

Sixty-eighth route (class-metadata-witness-68-20261208): a versioned copy of the sixty-seventh route (class-metadata-witness-67-20261208),
chunk prefix class_metadata_witness_68a/, measurement variables CW68_*. Every gate, rule and test of the sixty-seventh route is
kept; the sixty-eighth route (ANON17, wave 14) merges the installed sixtieth route (XManager.TXEditManager with XBrush,
XTerrain, OSWGeometryBB) and adds one COORDINATOR rule extension (2026-12-08):
* Q-ANON17-W67-2, TYPE STUBS IN DECLARED UNITS (the owner's Q-META6-1 A carried over from the accepted code layers):
  declarations.json `type_stubs` lists member-less `class(Parent);` declarations that stand only as property types.
  evidence.type_stubs68 re-checks each: native parent, unit from its evidence (RTTI unit, detached TypeInfo unit, IDR
  unit segment or IDR segment TypeInfo unit; none -> refused), one declaration in that unit, no member, the comment
  "type stub; layout declared elsewhere or pending", not a declarations.json class, native InstanceSize differing
  from the parent's. discover.compare skips them (never compared, never credited). Eleven tests "68: ...".

Sixty-seventh route (class-metadata-witness-67-20261208): a versioned copy of the sixty-sixth route (class-metadata-witness-66-20261208),
chunk prefix class_metadata_witness_67a/, measurement variables CW67_*. Every gate, rule and test of the sixty-sixth route is
kept; the sixty-seventh route (ANON17, wave 14) adds declarations and one COORDINATOR rule extension (2026-12-08):
* Q-ANON17-W66-1, INT64 ARGUMENT (typed-parameter form): a code item of kind 'int64 argument' evidences an 8-aligned
  Int64 field when its two dwords (+0 low, +4 high) are copied by straight-line code (registers and ebp/esp stack
  temporaries) into exactly the two argument pushes (high, then low) of one direct call whose native address binds to
  exactly one accepted routine declaration (routine_params67 = CORE16's routine_params40, overloads by address;
  routine_params67a = CORE14's routine_params38) with exactly one by-value Int64 parameter; the base register is Self
  by self_base67 (self_base whose epilogue also admits the frame restore `mov esp, ebp`, logged rule extension
  Q-ANON17-W67-1). Six tests "67: ..." (accept; refusals: halves into different calls, swapped push order, an overload
  without an Int64 parameter, an Integer field, a restore that writes the Self register).

Sixty-sixth route (class-metadata-witness-66-20261208): a versioned copy of the sixty-fifth route (class-metadata-witness-65-20261208),
chunk prefix class_metadata_witness_66a/, measurement variables CW66_*. Every gate, rule and test of the sixty-fifth route is
kept unchanged; the sixty-sixth route (ANON17, wave 14) adds declarations only.

Sixty-fifth route (class-metadata-witness-65-20261208): a versioned copy of the sixty-fourth route (class-metadata-witness-64-20261208),
chunk prefix class_metadata_witness_65a/, measurement variables CW65_*. Every gate, rule and test of the sixty-fourth route is
kept; the sixty-fifth route (ANON17, wave 14) adds declarations and two COORDINATOR rule extensions (2026-12-08):
* Q-ANON17-W65-1, LIBRARY BLOCK ALIGNMENT: `block_align` may name a library ancestor (`library_unit`) that is in the
  native parent chain and not declared by the group; its InstanceSize and a descendant's block start come from a
  probe compile of the pinned library with the witness compiler (witness.library_block: `TProbe = class(<Unit>.
  <Ancestor>) Probe: Byte; end;`). The compiled InstanceSize must equal the native ancestor's, and the block start
  must equal the parent InstanceSize rounded up to 8 (parent InstanceSize not a multiple of 8).
* Q-ANON17-W64-1, NAMED DYNAMIC ARRAYS: an InitTable field with `named_dynarray` is typed with a named tkDynArray of
  the class's unit (evidence.named_dynarray_field: native name = field type, unmanaged element, DynUnitName = unit, the
  unit declares `T = array of E` once and E as a record); the witness TypeInfo must equal the native one byte for
  byte (evidence.named_dynarray_equal in discover.compare).

Sixty-fourth route (class-metadata-witness-64-20261208): a versioned copy of the sixty-third route (class-metadata-witness-63-20261208),
chunk prefix class_metadata_witness_64a/, measurement variables CW64_*. Every gate, rule and test of the sixty-third route is
kept unchanged; the sixty-fourth route (ANON17, wave 14) adds declarations only.

Sixty-third route (class-metadata-witness-63-20261208): a versioned copy of the sixty-second route (class-metadata-witness-62-20261208),
chunk prefix class_metadata_witness_63a/, measurement variables CW63_*. Every gate, rule and test of the sixty-second route is
kept unchanged; the sixty-third route (ANON17, wave 14) adds declarations only.

Sixty-second route (class-metadata-witness-62-20261208): a versioned copy of the sixty-first route (class-metadata-witness-61-20261208),
chunk prefix class_metadata_witness_62a/, measurement variables CW62_*. Every gate, rule and test of the sixty-first route is
kept; the sixty-second route (ANON17, wave 14) adds declarations and one strict extension of the thirty-seventh
route's indexed element form (a scalar element type; COORDINATOR 2026-12-08, Q-ANON17-W61).

Sixty-first route (class-metadata-witness-61-20261208): a versioned copy of the thirty-seventh route (class-metadata-witness-37-20261207),
chunk prefix class_metadata_witness_61a/, measurement variables CW61_*. Every gate, rule and test of the thirty-seventh route is
kept unchanged; the sixty-first route (ANON17, wave 14) adds declarations only (XLightShader classes; a sibling of the
sixtieth route, which it neither contains nor needs).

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
other classes' methods) and declarations.

Eighth route (class-metadata-witness-8-20261202): a versioned copy of the seventh route (class-metadata-witness-7-20261202), chunk prefix
class_metadata_witness_31e/, measurement variables CW8_*. Every gate, rule and test of the seventh route is kept unchanged;
the eighth route adds declarations only (declarations/, declarations.json): classes whose own fields are evidenced by
installed routines of the class itself (bodies accepted since the seventh route), persistent object lists with own
fields. Owner decisions V2 and V4 are not used.

Class metadata produced by freshly compiled Delphi 7 class witnesses (seventh route, class-metadata-witness-7-20261202:
a versioned copy of the sixth route's witness.py; only PREFIX differs, class_metadata_witness_31d/).

Fifth route: a versioned copy of the third
route's witness.py, class-metadata-witness-3-20261130). Changes: PREFIX; the detailed MAP publics are read
(Image.publics) and the own PropInfo records of a tkClass TypeInfo can be listed (Image.props), so that the fifth
route's discover/verify can compare every published property of a declared class, including method accessors bound
to installed bodies.

Third route: a versioned copy of the second route's witness.py; only PREFIX differed.

Second route notes:

Changes against class-metadata-witness-20261130/witness.py: each group names its own compiler and library (Delphi
7.1 layers); declarations carry a provenance kind that check_provenance re-checks (upstream / official-interface /
accepted-layer / declared); class InitTables (tkRecord) are read as records; and init-table TypeInfo pointers are
bound like the other pointer fields.

Each witness group compiles the units of one accepted upstream-pinned Pascal layer together with a generated
ClassWitness library that only references classes (`Refs[i] := Unit.TClass`). The pinned DCC32 lays out every
referenced class from its accepted declaration: the class-name ShortString, InstanceSize, the tkClass TypeInfo
header (kind, name, total published count, unit name) and enumeration TypeInfo come out of the compiled VMT/RTTI.
Only classes and enumerations whose detailed-MAP module is compiled from a .pas of the group are read.

Pointer fields are bound, never copied: the compiled image must show the same structural relation (ClassType ->
own VMT, ParentInfo -> parent's TypeInfo cell, BaseType -> own TypeInfo cell, vmtIntfTable -> interface table with
the same GUIDs and offsets) and bindings.json supplies the native address of the counterpart.
"""
from hashlib import sha256
import json
import os
from pathlib import Path
import re
import struct
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix() + '/'
IDENT = re.compile(rb'[A-Za-z_][A-Za-z_0-9]*\Z')
FLAGS = ['-B', '-Q', '-GD', '-Ebuild', '-Nbuild', '-$O+', '-$R-', '-$Q-', '-$B-']  # fixed_image.compile_pascal
POINTER_ROLES = {'ti.class_type', 'ti.parent_info', 'enum.base_type', 'hdr.IntfTable'}


def anonymous_group(image, it, k):
    """Twenty-third route (V3b): sorted indices of the entries of the InitTable record `it` whose PPTypeInfo cell is
    the cell of entry k (the entries that share one compiler-generated type), None when there is no entry k."""
    cells = {int(r.split('#')[1]): image.u32(a) for a, _, r in image.record(it) or () if r.startswith('field_type#')}
    if k not in cells:
        return None
    return sorted(i for i, c in cells.items() if c == cells[k])


def anonymous_element(image, cell):
    """Twenty-third route (V3b): element type name of the anonymous tkDynArray TypeInfo (name `.N`, relocated self
    cell) at the PPTypeInfo `cell` ('?' without element TypeInfo), else None (the evidence.anonymous_dynarray reading)."""
    try:
        ti = image.u32(cell)
        name = image.raw(ti + 2, image.u8(ti + 1)).decode('latin1')
        if image.u8(ti) != 17 or not re.fullmatch(r'\.\d+', name) or image.u32(ti - 4) != ti:
            return None
        el2 = image.u32(ti + 2 + image.u8(ti + 1) + 12)
        if not el2:
            return '?'
        et = image.u32(el2)
        return image.raw(et + 2, image.u8(et + 1)).decode('latin1')
    except (ValueError, IndexError, struct.error):
        return None


def static_array(image, cell, depth=0):
    """Twenty-seventh route (V3c, Q-META19-3): the shape of the anonymous static array whose tkArray TypeInfo (name
    `.N`, relocated self cell) the PPTypeInfo `cell` designates, as text: 'anonymous static array [ElCount] of
    <element>, size <Size>'; the element is a named type ('<name> (kind <k>)'), an anonymous dynamic array (its V3
    properties) or a nested anonymous static array. None for any other target."""
    try:
        ti = image.u32(cell)
        name = image.raw(ti + 2, image.u8(ti + 1)).decode('latin1')
        if depth > 4 or image.u8(ti) != 13 or not re.fullmatch(r'\.\d+', name) or image.u32(ti - 4) != ti:
            return None
        p = ti + 2 + image.u8(ti + 1)
        size, count, el = image.u32(p), image.u32(p + 4), image.u32(p + 8)
        if not el:
            return None
        et = image.u32(el)
        ename = image.raw(et + 2, image.u8(et + 1))
        if IDENT.match(ename):
            element = '%s (kind %d)' % (ename.decode('latin1'), image.u8(et))
        elif image.u8(et) == 17 and image.u32(et - 4) == et and re.fullmatch(rb'\.\d+', ename):
            q = et + 2 + image.u8(et + 1)
            inner = anonymous_element(image, el)
            unit = image.raw(q + 17, image.u8(q + 16)).decode('latin1')
            element = 'anonymous dynamic array of %s (element size %d, varType %d, unit %s, %s)' % (
                inner, image.u32(q), struct.unpack('<i', struct.pack('<I', image.u32(q + 8)))[0], unit,
                'managed' if image.u32(q + 4) else 'plain')
        else:
            element = static_array(image, el, depth + 1)
            if element is None:
                return None
        return 'anonymous static array [%d] of %s, size %d' % (count, element, size)
    except (ValueError, IndexError, struct.error):
        return None


def anonymous_witness(image, vmt, k, raw, binding):
    """Twenty-third route (V3b), witness side: the compiled entry k points to an anonymous dynamic array of the
    binding's element and shares its cell with exactly the binding's entries. Returns None or the reason.
    Twenty-seventh route (V3c): a binding of an anonymous static array requires the same static-array shape."""
    if binding.get('item', '').startswith('anonymous static array '):  # twenty-seventh route (V3c, Q-META19-3)
        shape = static_array(image, raw)
        if shape is None or not binding['item'].startswith(shape + ' ('):
            return 'witness entry %d is no anonymous static array of the bound shape' % k
        if 'shared' not in binding or anonymous_group(image, image.u32(vmt - 64), k) != binding['shared']:
            return 'witness entry %d shares its type with other entries than the native one' % k
        return None
    element = anonymous_element(image, raw)
    if element is None or not binding.get('item', '').startswith('anonymous dynamic array of %s (' % element):
        return 'witness entry %d is no anonymous dynamic array of the bound element' % k
    if 'shared' not in binding or anonymous_group(image, image.u32(vmt - 64), k) != binding['shared']:
        return 'witness entry %d shares its type with other entries than the native one' % k
    return None
PREFIX = 'class_metadata_witness_69a/chunk_'
REFERENCE = ['decomp/reference/delphi7/manifest.json', 'decomp/reference/delphi7-update1/manifest.json']


def require(ok, why):
    if not ok:
        raise ValueError(why)


class Image:
    """Delphi 7 PE image (game EXE or witness DLL) with relocations and optional detailed MAP."""

    def __init__(self, data, map_text=None):
        import pefile
        self.data = data
        pe = pefile.PE(data=data, fast_load=True)
        self.base = pe.OPTIONAL_HEADER.ImageBase
        self.secs = [(self.base + s.VirtualAddress, s.SizeOfRawData, s.PointerToRawData, s.Name.rstrip(b'\0').decode())
                     for s in pe.sections]
        code = next(s for s in self.secs if s[3] == 'CODE')
        self.lo, self.hi = code[0], code[0] + code[1]
        self.delta = code[0] - code[2]
        rel = next(s for s in pe.sections if s.Name.rstrip(b'\0') == b'.reloc')
        pos, end = rel.PointerToRawData, rel.PointerToRawData + pe.OPTIONAL_HEADER.DATA_DIRECTORY[5].Size
        self.reloc = set()
        while pos < end:
            page, size = struct.unpack_from('<II', data, pos)
            require(size >= 8 and size % 4 == 0 and page % 4096 == 0, 'Bad relocation block')
            for (w,) in struct.iter_unpack('<H', data[pos + 8:pos + size]):
                if w:
                    require(w >> 12 == 3, 'Non-HIGHLOW relocation')
                    self.reloc.add(self.base + page + (w & 4095))
            pos += size
        self.modules = []
        self.publics = {}
        if map_text:
            for off, name in re.findall(r'^\s*0001:([0-9A-F]{8})\s+(\S+)\s*$', map_text, re.M):
                self.publics.setdefault(self.lo + int(off, 16), name)
            for off, size, mod in re.findall(r'^\s*0001:([0-9A-F]{8}) ([0-9A-F]{8}) C=CODE\s+S=\.text\s+G=\S+\s+M=(\S+)',
                                             map_text, re.M):
                a = self.lo + int(off, 16)
                self.modules.append((a, a + int(size, 16), mod))

    def off(self, va):
        for a, n, raw, _ in self.secs:
            if a <= va < a + n:
                return raw + va - a
        raise ValueError('unmapped %x' % va)

    def code(self, va):
        return self.lo <= va < self.hi

    def u8(self, va):
        return self.data[self.off(va)]

    def u16(self, va):
        return struct.unpack_from('<H', self.data, self.off(va))[0]

    def u32(self, va):
        return struct.unpack_from('<I', self.data, self.off(va))[0]

    def raw(self, va, n):
        o = self.off(va)
        return self.data[o:o + n]

    def sstr(self, va):
        return self.raw(va + 1, self.u8(va)).decode('latin1')

    def module(self, va):
        for a, b, m in self.modules:
            if a <= va < b:
                return m
        return None

    def vmts(self):
        """VMT address -> class name, for every relocated vmtSelfPtr cell with a relocated class-name pointer."""
        out = {}
        for s in sorted(self.reloc):
            if self.lo <= s and s + 80 <= self.hi and self.u32(s) == s + 76 and s + 32 in self.reloc:
                cn = self.u32(s + 32)
                if self.code(cn):
                    name = self.raw(cn + 1, self.u8(cn))
                    if name and IDENT.match(name):
                        out[s + 76] = name.decode()
        return out

    def chain(self, vmt):
        names, seen = [], set()
        while vmt and vmt not in seen:
            seen.add(vmt)
            names.append(self.sstr(self.u32(vmt - 44)))
            cell = self.u32(vmt - 36)
            vmt = self.u32(cell) if cell else 0
        return tuple(names)

    def parent(self, vmt):
        cell = self.u32(vmt - 36)
        return self.u32(cell) if cell else 0

    def record(self, ti):
        """Fields of a tkClass (to the unit name) or tkEnumeration TypeInfo: [(va, width, role)]."""
        k, n = self.u8(ti), self.u8(ti + 1)
        p = ti + 2 + n
        f = [(ti, 1, 'kind'), (ti + 1, 1 + n, 'name')]
        if k == 7:
            u = self.u8(p + 10)
            f += [(p, 4, 'class_type'), (p + 4, 4, 'parent_info'), (p + 8, 2, 'prop_count'), (p + 10, 1 + u, 'unit_name')]
        elif k == 14:
            cnt = self.u32(p + 4)
            if cnt > 4096:
                return None
            f += [(p, 4, 'rec_size'), (p + 4, 4, 'field_count')]
            for i in range(cnt):
                f += [(p + 8 + 8 * i, 4, 'field_type#%d' % i), (p + 12 + 8 * i, 4, 'field_offset#%d' % i)]
        elif k == 3:
            mn, mx = struct.unpack('<ii', self.raw(p + 1, 8))
            f += [(p, 1, 'ord_type'), (p + 1, 4, 'min'), (p + 5, 4, 'max'), (p + 9, 4, 'base_type')]
            q = p + 13
            if self.u32(p + 9) and self.u32(self.u32(p + 9)) == ti and 0 <= mx - mn < 4096:
                for i in range(mx - mn + 1):
                    m = self.u8(q)
                    f.append((q, 1 + m, 'enum_name#%d' % i))
                    q += 1 + m
                unit = self.raw(q + 1, self.u8(q))
                if unit and IDENT.match(unit):  # EnumUnitName (absent for the System intrinsics)
                    f.append((q, 1 + len(unit), 'unit_name'))
        else:
            return None
        return f

    def props(self, ti):
        """Own PropInfo records of a tkClass TypeInfo: [(name, PropType cell, GetProc, SetProc, StoredProc, Index,
        Default, NameIndex)]."""
        n = self.u8(ti + 1)
        p = ti + 2 + n
        q = p + 11 + self.u8(p + 10)
        out = []
        count = self.u16(q)
        q += 2
        for _ in range(count):
            pt, gp, sp, st, idx, de, ni = struct.unpack('<IIIIiiH', self.raw(q, 26))
            out.append((self.raw(q + 27, self.u8(q + 26)).decode('latin1'), pt, gp, sp, st, idx, de, ni))
            q += 27 + self.u8(q + 26)
        return out

    def typeinfo_cells(self):
        """(kind, name) -> TypeInfo addresses that have a relocated self cell (PPTypeInfo) just before them."""
        out = {}
        for c in self.reloc:
            if self.code(c) and c + 8 < self.hi and self.u32(c) == c + 4:
                k = self.u8(c + 4)
                raw = self.raw(c + 6, self.u8(c + 5))
                if k <= 21 and raw and IDENT.match(raw):
                    out.setdefault((k, raw.decode()), []).append(c + 4)
        return out


NL = chr(10)
_LIBRARY_BLOCKS = {}


def library_block(unit, ancestor):
    """Sixty-fifth route (Q-ANON17-W65-1, COORDINATOR 2026-12-08): (InstanceSize of the library class `ancestor`,
    start of a descendant's own field block) as the pinned library of groups.json compiles them: a probe library
    `uses <unit>` declares `TProbe = class(<ancestor>) Probe: Byte; end;` with the witness compiler, flags and
    library path; the block start is TProbe's InstanceSize - 4 (one Byte padded to the dword InstanceSize). Raises
    ValueError when the probe does not compile or either class is not in the probe's image."""
    key = (unit, ancestor)
    if key in _LIBRARY_BLOCKS:
        return _LIBRARY_BLOCKS[key]
    require(re.fullmatch(r'[A-Za-z_]\w*', unit or '') and re.fullmatch(r'[A-Za-z_]\w*', ancestor or ''),
            'Library block probe names')
    spec = json.loads((HERE / 'groups.json').read_bytes())
    source = NL.join(['library ClassWitness;', 'uses %s;' % unit, 'type', '  TProbe = class(%s.%s)' % (unit, ancestor),
                      '    Probe: Byte;', '  end;', 'function Keep: TClass;', 'begin', '  Result := TProbe;', 'end;',
                      'exports Keep;', 'begin', 'end.', ''])
    with tempfile.TemporaryDirectory(prefix='cwlb-', dir=os.environ.get('C3_CLASS_WITNESS_STORAGE')) as tmp:
        work = Path(tmp)
        (work / 'ClassWitness.dpr').write_text(source, encoding='latin1', newline=NL)
        (work / 'build').mkdir()
        flags = FLAGS + ['-U' + str(ROOT / spec['library'])]
        run = subprocess.run([str(ROOT / spec['compiler']), *flags, 'ClassWitness.dpr'], cwd=work,
                             capture_output=True, text=True, errors='replace',
                             creationflags=getattr(subprocess, 'CREATE_NO_WINDOW', 0))
        require(run.returncode == 0, 'Library block probe does not compile: %s.%s: %s' % (unit, ancestor, run.stdout[-600:]))
        image = Image((work / 'build/ClassWitness.dll').read_bytes(),
                      (work / 'build/ClassWitness.map').read_text(encoding='latin1'))
    vm = {n: v for v, n in image.vmts().items()}
    require('TProbe' in vm and ancestor in vm, 'Library block probe classes: %s.%s' % (unit, ancestor))
    probe = vm['TProbe']
    require(image.u32(image.u32(probe - 36)) == vm[ancestor], 'Library block probe parent: %s.%s' % (unit, ancestor))
    _LIBRARY_BLOCKS[key] = (image.u32(vm[ancestor] - 40), image.u32(probe - 40) - 4)
    return _LIBRARY_BLOCKS[key]


def compile_group(reader, spec, group):
    """Fresh DCC32 compile of one witness group; returns the parsed Image with its detailed MAP."""
    g = spec['groups'][group]
    # Delphi 7 needs short paths: C3_CLASS_WITNESS_STORAGE may name a short existing parent directory.
    with tempfile.TemporaryDirectory(prefix='cw30-', dir=os.environ.get('C3_CLASS_WITNESS_STORAGE')) as tmp:
        work = Path(tmp) / 'w'
        work.mkdir()
        for path in g['files']:
            (work / Path(path).name).write_bytes(reader(path))
        dirs = []
        for i, (directory, files) in enumerate(sorted(g.get('unit_dirs', {}).items())):
            d = Path(tmp) / ('u%d' % i)
            d.mkdir()
            for path in files:
                (d / Path(path).name).write_bytes(reader(path))
            dirs.append(str(d))
        (work / 'ClassWitness.dpr').write_bytes(reader(EXP + g['dpr']))
        (work / 'build').mkdir()
        search = [str(ROOT / g.get('library', spec['library']))] + dirs
        flags = FLAGS + ['-U' + ';'.join(search)]
        if dirs:
            flags += ['-I' + ';'.join(dirs), '-R' + ';'.join(dirs)]
        run = subprocess.run([str(ROOT / g.get('compiler', spec['compiler'])), *flags, 'ClassWitness.dpr'], cwd=work,
                             capture_output=True, text=True, errors='replace')
        require(run.returncode == 0, 'Witness compile failed: %s\n%s' % (group, run.stdout[-2000:]))
        image = Image((work / 'build/ClassWitness.dll').read_bytes(),
                      (work / 'build/ClassWitness.map').read_text(encoding='latin1'))
    # Only units whose exact bytes are pinned by an upstream.json of the accepted layer provide declarations.
    image.source_modules = {Path(p).stem.lower() for p in g['declarations']}
    for path in g['declarations']:
        check_provenance(reader, path, g['provenance'][path])
    return image


def interface(data):
    """Interface section of a unit (LF-normalized text before `implementation`), or None."""
    text = data.decode('latin1').replace('\r\n', '\n')
    m = re.search(r'^\s*implementation\b', text, re.I | re.M)
    return text[:m.start()] if m else None


def reference_path(manifest, path):
    """Repository path of a file listed by a Delphi reference manifest."""
    base = Path(manifest).parent.as_posix()
    return '%s/%s' % (base, path) if path.startswith('Source/') else '%s/Source/%s' % (base, path)


def check_provenance(reader, path, prov):
    """A declaration is used only while its provenance still holds."""
    pinned = set(re.findall(r'[0-9a-f]{64}', reader(prov['pin']).decode('utf-8', 'replace')))
    kind = prov['kind']
    if kind == 'official-interface':
        official = reader(prov['official'])
        require(sha256(official).hexdigest() in pinned and prov['pin'] in REFERENCE, 'Not an official reference unit: ' + path)
        require(interface(reader(path)) is not None and interface(reader(path)) == interface(official),
                'Declaration interface differs from the official unit: ' + path)
    else:
        require(kind in ('upstream', 'accepted-layer', 'declared'), 'Unknown declaration provenance: ' + path)
        require(sha256(reader(path)).hexdigest() in pinned, 'Declaration is not a pinned file (%s): %s' % (kind, path))


def type_ref(image, cell):
    """(kind, name) of the TypeInfo a PPTypeInfo cell designates, or None for anonymous/unreadable types."""
    try:
        ti = image.u32(cell)
        name = image.raw(ti + 2, image.u8(ti + 1))
    except (ValueError, IndexError, struct.error):
        return None
    return (image.u8(ti), name.decode('latin1')) if IDENT.match(name) else None


def classes_of(image):
    """'Unit.Class' -> VMT for classes laid out by a source module of the witness."""
    out = {}
    for vmt, name in image.vmts().items():
        mod = image.module(vmt)
        if mod and mod.lower() in image.source_modules:
            key = '%s.%s' % (mod, name)
            require(key not in out, 'Ambiguous witness class ' + key)
            out[key] = vmt
    return out


def enums_of(image):
    out = {}
    for (k, name), tis in image.typeinfo_cells().items():
        if k == 3 and len(tis) == 1:
            mod = image.module(tis[0])
            if mod and mod.lower() in image.source_modules:
                out['%s.%s' % (mod, name)] = tis[0]
    return out


def located(image, vmts, enums, key, role):
    """(va, width) of one role in the compiled witness record, plus the record anchor."""
    if role.startswith('enum.'):
        ti = enums[key]
        f = {r: (a, n) for a, n, r in image.record(ti)}
        return f[role[5:]], ti
    vmt = vmts[key]
    if role == 'instance_size':
        return (vmt - 40, 4), vmt
    if role == 'class_name':
        cn = image.u32(vmt - 44)
        return (cn, 1 + image.u8(cn)), vmt
    if role == 'hdr.IntfTable':
        return (vmt - 72, 4), vmt
    if role.startswith('init.'):
        it = image.u32(vmt - 64)
        require(it, 'Witness class has no InitTable: ' + key)
        f = {r: (a, n) for a, n, r in image.record(it)}
        return f[role[5:]], vmt
    ti = image.u32(vmt - 60)
    require(ti, 'Witness class has no TypeInfo: ' + key)
    f = {r: (a, n) for a, n, r in image.record(ti)}
    return f[role[3:]], vmt


def assembly(role, data):
    tail = role.split('.')[-1].split('#')[0]
    if tail in ('class_name', 'name', 'unit_name', 'enum_name'):
        n = data[0]
        if n == 0 and len(data) == 1:
            return 'db 0'
        require(len(data) == n + 1 and IDENT.match(data[1:]), 'Not a Pascal identifier')
        return 'db %d, "%s"' % (n, data[1:].decode('ascii'))
    if len(data) == 1:
        return 'db %d' % data[0]
    if len(data) == 2:
        return 'dw %d' % struct.unpack('<H', data)[0]
    require(len(data) == 4, 'Unexpected field width')
    if tail in ('min', 'max'):
        return 'dd %d' % struct.unpack('<i', data)[0]
    return 'dd %d' % struct.unpack('<I', data)[0]


_CACHE = {}


def fields(reader):
    """(file_offset, symbol, role, data, asm) for every selected field, sorted by file offset."""
    spec = json.loads(reader(EXP + 'groups.json'))
    rows = json.loads(reader(EXP + 'selection.json'))
    bindings = json.loads(reader(EXP + 'bindings.json'))
    key = sha256(b''.join([reader(EXP + 'groups.json')] + [reader(EXP + g['dpr']) for g in spec['groups'].values()]
                          + [reader(p) for g in spec['groups'].values() for p in g['files']])).hexdigest()
    if key not in _CACHE:
        _CACHE.clear()
        built = {}
        for group in spec['groups']:
            image = compile_group(reader, spec, group)
            built[group] = (image, classes_of(image), enums_of(image))
        _CACHE[key] = built
    built = _CACHE[key]
    out = []
    for off, size, role, cls, group in rows:
        image, vmts, enums = built[group]
        (va, width), anchor = located(image, vmts, enums, cls, role)
        require(width == size, 'Witness field width differs: %s %s' % (cls, role))
        symbol = '%s.%s' % (cls, role)
        if role in POINTER_ROLES or role.startswith('init.field_type#'):
            raw = image.u32(va)
            if role == 'ti.class_type':
                require(raw == anchor, 'Witness ClassType is not its own VMT')
            elif role == 'ti.parent_info':
                parent = image.parent(anchor)
                require(raw and image.u32(raw) == image.u32(parent - 60), 'Witness ParentInfo is not the parent TypeInfo')
            elif role == 'enum.base_type':
                require(image.u32(raw) == anchor, 'Witness BaseType is not its own TypeInfo cell')
            elif role == 'hdr.IntfTable':
                require(raw and va in image.reloc, 'Witness has no interface table')
            elif role.startswith('init.field_type#') and bindings[str(off)].get('anonymous'):  # 23rd route (V3b)
                why = anonymous_witness(image, anchor, int(role.split('#')[1]), raw, bindings[str(off)])
                require(va in image.reloc and why is None, 'Witness anonymous InitTable type differs from the binding: %s'
                        % why)
            elif role.startswith('init.field_type#'):
                ref = type_ref(image, raw)
                require(va in image.reloc and ref and bindings[str(off)]['item'] == 'TypeInfo cell of ' + ref[1],
                        'Witness InitTable type differs from the binding')
            target = bindings[str(off)]['target']
            data = struct.pack('<I', target)
            out.append((off, symbol, role, data, 'dd %#x ; %s' % (target, bindings[str(off)]['item'])))
            continue
        data = image.raw(va, width)
        out.append((off, symbol, role, data, assembly(role, data)))
    out.sort()
    return out
