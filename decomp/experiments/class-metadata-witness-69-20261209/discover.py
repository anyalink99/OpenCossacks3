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
The fifteenth route also applies this unit evidence of the declarations group (RTTI unit, IDR method prefix, B1 named
segment, Q-META12-1 segment TypeInfo unit) to the fork test of every witness group (Q-META12-2, coordinator decision):
a declaration of the class in another unit than that native unit (e.g. a renamed template-harness copy) is no witness
of the class in any group; before, the other groups used the RTTI / IDR method prefix units only.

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

Select class metadata fields that freshly compiled witnesses of evidenced declarations reproduce (seventh route).

Seventh route (class-metadata-witness-7-20261202): a versioned copy of class-metadata-witness-6-20261202/discover.py
(chunk prefix class_metadata_witness_31d/, measurement variables CW7_*); every sixth-route gate is kept. The owner
decisions of 2026-12-02 (second round) add, for this route's `declarations` group:

* V1: a declared class whose declarations.json entry lists `interfaces` is witnessed only when every interface
  vtable thunk of the witness jumps to the dep_<VA> boundary of the installed body that the native thunk of the same
  slot reaches (evidence.interface_methods; role hdr.intf_methods, never selected);
* V3: an InitTable field type that is an anonymous dynamic array (TypeInfo name `.N`) in both images is compared by
  its element type, element size, varType and unit name; such a row witnesses the InitTable but is never selected
  (its binding names no TypeInfo cell);
* V5 (layout-only fields) is an evidence kind of evidence.py.

Usage (repository root):
  python discover.py --inventory INVENTORY_DIR          # compile the witness, write the selection
  python discover.py --inventory INVENTORY_DIR --check  # recompute and require the committed selection

Sixth route: a versioned copy of class-metadata-witness-5-20261201/discover.py (installed; this route composes on top
of it, chunk prefix class_metadata_witness_31d/, measurement variables CW7_*). Every gate of the fifth route is kept;
the owner decisions of 2026-12-02 add, for this route's `declarations` group only:

* B1, UNIT EVIDENCE BY IDR UNIT SEGMENT (the rule of class-metadata-witness-4-20261201, segment_units): a class
  without TypeInfo and without IDR method prefix may take the IDR unit whose code segment holds its VMT; `_UnitNNN`
  segments are never evidence;
* B3, GLSCENE-NAMED CLASSES OF THE OSW FORK: a class whose name a GLScene unit also declares (TDataFile,
  TVectorFile, EOpenGLError, ...) is no longer refused as a mirrored library class when it is declared in its
  native unit (the unique game class of that name has that RTTI unit, or B1 segment unit) and that unit is a game unit
  (not a GLScene, library or official unit name); names of official Delphi units and accepted upstream libraries are
  still refused;
* B2 (field typed as its nearest declarable ancestor), unit routines as field evidence and InitTable fields are
  evidence kinds of evidence.py (re-checked by discover and verify).

Fifth route (class-metadata-witness-5-20261201): a versioned copy of class-metadata-witness-3-20261130/discover.py,
independent of class-metadata-witness-4-20261201. Every gate of the third route is kept. Changes:

* the `declarations` group holds the declared units of declarations/ (provenance `declared`, pinned by
  declarations.json) plus the accepted game units that declarations.json names under `accepted_units` (provenance
  `accepted-layer`: the exact SHA-256 is pinned by that layer's manifest bundle and listed by the layer's sources;
  e.g. the base Pascal layer's OSWCollection unit, whose methods are the installed bodies). The accepted layer
  groups are still compiled (ancestors, cross-group consistency) but fields are selected only from `declarations`
  (the layer groups' own fields belong to the first three routes);
* fields evidenced by code (evidence.declared_fields: each cited instruction of an installed routine of the class
  accesses [reg + offset] with the field's width; full coverage of [parent InstanceSize, InstanceSize));
* published properties with method accessors (evidence.properties): every own PropInfo of the witness equals the
  native one, and each method accessor is bound to an installed body (dep_<VA> boundary of exactly that address in
  a declared unit, or the accepted layer's own method compiled to that address); a class whose properties differ
  is not witnessed (role ti.props, never selected); declared units declare no other methods
  (evidence.declared_methods).

Third route notes (gates kept):
A .pas of a group is a declaration only with one of these provenances (witness.check_provenance re-checks each at
every compile):
  upstream            its exact SHA-256 is pinned by an upstream.json of any accepted layer, or by the Delphi 7 /
                      Delphi 7.1 reference manifest (official ISO / update files);
  official-interface  its interface section (LF-normalized) equals the interface section of the official reference
                      unit of the same name (implementation-only edits, e.g. ZLib without the .obj links);
  accepted-layer      a game unit (not a library unit name) whose exact SHA-256 the layer's manifest bundle file pins;
                      each class read from it must be a natural declaration (natural(): no placeholder/gap members);
  declared            a unit of declarations/ in this experiment, pinned by declarations.json.
Library-named units and GLScene-named units (the game links the renamed OSW fork) are never declarations. Per-class
gates are those of the first route: unique native class with the same complete parent-name chain; native unit
(RTTI, else IDR prefix), when known, equals the witness module; InstanceSize, class name, every non-pointer TypeInfo
and InitTable byte equal; every ancestor passes the same gate. Pointer fields are bound (same structural relation).
A field is selected only when all its bytes are unowned in the inventory and lie inside one opaque read of the
current mixed assembly, and no other selected key claims the same offset.
"""
import argparse
import bisect
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
import csv
import json
import os
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = ROOT / 'decomp/recovered'
sys.path.insert(0, str(HERE))
import witness as W
import evidence as E

LIBSPLIT, FORK_UNITS, LIBSTEMS, GROUPS = (set(), set()), {}, set(), {}

SUFFIX = ('.pas', '.inc', '.res', '.obj', '.dfm')
DECL = re.compile(r'^\s*(\w+)\s*=\s*class\b(?!\s+of\b)(\s*\(([\w.,\s]*)\))?(?P<tail>[^\n]*)', re.I | re.M)
ENUM = re.compile(r'^\s*(\w+)\s*=\s*\(\s*\w+\s*[,)]', re.I | re.M)
SYSTEM = {'TObject', 'TInterfacedObject', 'TAggregatedObject', 'TContainedObject'}
GROUP = {'instance_size': 'vmt_header:InstanceSize', 'class_name': 'class_name', 'ti': 'typeinfo_k7',
         'enum': 'typeinfo_k3', 'hdr': 'vmt_header:IntfTable', 'init': 'typeinfo_k14'}
PROFILES = (None, 'd7-save-closure-no-carrier-assert-literals-v1')
# member names that stand for unknown native bytes instead of a declared field
PLACEHOLDER = re.compile(r'^(pad|opaque|unknown|unk|reserved|native|gap|dummy|filler|spare|unused|hole|_)'
                         r'|^[a-z]{0,5}_?(?=[0-9a-f]*[0-9])[0-9a-f]{2,4}$', re.I)


def rel(path):
    return Path(os.path.relpath(path, ROOT)).as_posix()


def strip(text):
    return re.sub(r"\{[^}]*\}|//[^\n]*|\(\*.*?\*\)|'[^'\n]*'", ' ', text, flags=re.S)


def class_body(text, name):
    """Member text of `name = class(...) ... end` in stripped text ('' for `class(TParent);`)."""
    for m in re.finditer(r'^\s*%s\s*=\s*class\b(?!\s+of\b)(\s*\([^)]*\))?' % re.escape(name), text, re.I | re.M):
        rest = text[m.end():]
        if not re.match(r'\s*;', rest):
            break
        if m.group(1):
            return ''  # `name = class(TParent);` declares no members
    else:
        return None  # only forward declarations
    depth = 1
    for t in re.finditer(r'\b(record|end)\b', rest, re.I):
        depth += 1 if t.group(1).lower() == 'record' else -1
        if depth == 0:
            return rest[:t.start()]
    return None


def natural(body):
    """True when every data member of a class body is a named, typed field (no placeholder or gap member)."""
    if body is None:
        return False
    body = re.sub(r'\b(private|protected|public|published|automated)\b', ';\0;', body, flags=re.I)
    fields, in_fields = [], True
    for stmt in body.split(';'):
        s = stmt.strip()
        if s == '\0':
            in_fields = True
        elif re.match(r'(class\s+)?(procedure|function|constructor|destructor|property)\b', s, re.I):
            in_fields = False
        elif in_fields and (m := re.match(r'([\w\s,]+):(.+)$', s, re.S)):
            fields += [(n.strip(), m.group(2).strip()) for n in m.group(1).split(',')]
    return all(n and not PLACEHOLDER.match(n) for n, _ in fields)


def provenance_index():
    """sha256 -> pin file (accepted upstream.json or reference manifest); GLScene hashes/stems; official units."""
    pins, forks, fork_stems, libnames = {}, set(), set(), set()
    for up in sorted(list(REC.glob('*/upstream.json')) + list(REC.glob('*/*/upstream.json'))):
        text = up.read_text(encoding='utf-8')
        stems = {Path(p).stem.lower() for p in re.findall(r'"path":\s*"([^"]+\.pas)"', text, re.I)}
        if re.search(r'"(?:url|repository)":\s*"[^"]*glscene', text, re.I):
            forks |= set(re.findall(r'[0-9a-f]{64}', text))
            fork_stems |= stems | {f.stem.lower() for f in up.parent.rglob('*.pas')}
            continue
        libnames |= stems
        for h in re.findall(r'[0-9a-f]{64}', text):
            pins.setdefault(h, rel(up))
    # GLScene distribution units (the game links the renamed OSW fork): pinned stems, every unit of a GLScene layer
    for d in REC.iterdir():
        if d.is_dir() and 'glscene' in d.name.lower():
            fork_stems |= {f.stem.lower() for f in d.rglob('*.pas')}
    official = defaultdict(list)
    for m in W.REFERENCE:
        data = json.loads((ROOT / m).read_bytes())
        for f in data['files']:
            pins.setdefault(f['sha256'], m)
            path = W.reference_path(m, f['path'])
            if path.lower().endswith('.pas') and (ROOT / path).exists():
                official[Path(path).stem.lower()].append((path, m))
    libnames |= set(official)
    return pins, forks, fork_stems - set(official), libnames, official


def library_classes(split=False):
    """Class names declared by official Delphi units, accepted upstream archives or GLScene units: a game unit that
    declares one of them mirrors a library (or fork) class and is not a witness of it. With split=True: (names of
    official/upstream library units, names declared only by GLScene units) for the sixth route's B3 rule."""
    names, gl, seen = set(), set(), set()
    pins, forks, fork_stems, libnames, official = provenance_index()
    paths = [(p, False) for v in official.values() for p, _ in v]
    for f in REC.rglob('*.pas'):
        stem = f.stem.lower()
        if stem in fork_stems or (stem in libnames and stem not in seen):
            paths.append((rel(f), stem in fork_stems))
            seen.add(stem)
    for path, fork in paths:
        head = W.interface((ROOT / path).read_bytes()) or ''
        found = {d.group(1) for d in DECL.finditer(strip(head))}
        (gl if fork else names).update(found)
    return (names, gl - names) if split else names | gl


def candidate_groups(manifest, bundle):
    pins, forks, fork_stems, libnames, official = provenance_index()
    layers = {}
    for i, layer in enumerate([manifest['pascal'], *manifest['pascal_layers']]):
        if not str(layer.get('entry_point', '')).lower().endswith('.dpr') or 'DCC32' not in str(layer.get('compiler')):
            continue
        if layer.get('compiler_profile') not in PROFILES:
            continue  # the System-unit and C producers need their own build commands
        layers.setdefault(layer.get('source_directory', 'pascal'), (layer, bundle[i]))
    out = {}
    for name, (layer, pin) in sorted(layers.items()):
        d = REC / name
        if not (d / layer['entry_point']).exists():
            continue
        probe = strip((d / layer['entry_point']).read_text(encoding='latin1'))
        m = re.search(r'\buses\b(.*?);', probe, re.S | re.I)
        units = [re.split(r'\s+in\b', u.strip(), flags=re.I)[0].strip() for u in m.group(1).split(',')] if m else []
        extra = {Path(s['path']).parent.as_posix() for s in layer.get('sources', [])}
        unit_dirs = [REC / u for u in sorted(set(layer.get('unit_directories', [])) | extra) if u not in (name, '.')]
        files = sorted(rel(f) for f in d.iterdir() if f.is_file() and f.suffix.lower() in SUFFIX)
        udirs = {rel(u): sorted(rel(f) for f in u.iterdir() if f.is_file() and f.suffix.lower() in SUFFIX)
                 for u in unit_dirs if u.is_dir()}
        layer_pins = {'decomp/recovered/' + s['path']: s['sha256'] for s in layer.get('sources', [])}
        provenance, declared = {}, []
        for f in [*files, *(p for v in udirs.values() for p in v)]:
            if not f.lower().endswith('.pas'):
                continue
            data = (ROOT / f).read_bytes()
            h = W.sha256(data).hexdigest()
            stem = Path(f).stem.lower()
            if h in forks or stem in fork_stems:
                continue
            if h in pins:
                provenance[f] = dict(kind='upstream', pin=pins[h])
            elif stem in official:
                same = [(o, mf) for o, mf in official[stem]
                        if W.interface(data) is not None and W.interface(data) == W.interface((ROOT / o).read_bytes())]
                if not same:
                    continue
                provenance[f] = dict(kind='official-interface', pin=same[0][1], official=same[0][0])
            elif stem not in libnames and layer_pins.get(f) == h:
                provenance[f] = dict(kind='accepted-layer', pin='decomp/recovered/' + pin)
            else:
                continue
            declared.append(f)
        out[name] = dict(layer=rel(d), units=units, files=files, unit_dirs=udirs, declarations=declared,
                         provenance=provenance, compiler='decomp/recovered/' + layer['compiler'],
                         library='decomp/recovered/' + (layer.get('library_directory') or 'tools/Delphi7/lib'))
    out['declarations'] = declarations_group(manifest, bundle, pins, forks, fork_stems, libnames)
    return out


def declarations_group(manifest, bundle, pins, forks, fork_stems, libnames):
    """The fifth route's own group: declared units plus the accepted game units named by declarations.json."""
    decl = json.loads((HERE / 'declarations.json').read_bytes())
    files, provenance = [], {}
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    dirs = [str(x.get('source_directory', 'pascal')) for x in layers]
    for unit in decl['accepted_units']:
        path, i = unit['path'], dirs.index(unit['layer'])
        data = (ROOT / path).read_bytes()
        h = W.sha256(data).hexdigest()
        stem = Path(path).stem.lower()
        W.require(h not in forks and stem not in fork_stems and stem not in libnames and h not in pins,
                  'Accepted unit is a library, upstream or GLScene unit: ' + path)
        W.require({'decomp/recovered/' + s['path']: s['sha256'] for s in layers[i].get('sources', [])}.get(path) == h
                  and unit['pin'] == 'decomp/recovered/' + bundle[i], 'Accepted unit is not pinned by its layer: ' + path)
        files.append(path)
        provenance[path] = dict(kind='accepted-layer', pin=unit['pin'])
    dd = HERE / 'declarations'
    declared = sorted(rel(f) for f in dd.iterdir() if f.suffix.lower() == '.pas')
    for f in declared:
        W.require(Path(f).stem.lower() not in fork_stems | libnames, 'Declared unit has a library or GLScene name: ' + f)
        E.declared_methods((ROOT / f).read_text(encoding='latin1'))
        W.require(E.virtual_placeholders((ROOT / f).read_text(encoding='latin1')) <= {
            int(s['dep'], 16) for c in decl['classes'] for s in c.get('virtual_slots', [])},
            'Virtual dep_<VA> placeholder without a declarations.json slot: ' + f)  # ninth route (V2)
        provenance[f] = dict(kind='declared', pin=W.EXP + 'declarations.json')
    files += declared
    return dict(layer=rel(dd), units=[Path(f).stem for f in files], files=files, unit_dirs={},
                                 declarations=files, provenance=provenance,
                                 compiler='decomp/recovered/tools/Delphi7/bin/DCC32.EXE',
                                 library='decomp/recovered/tools/Delphi7/lib')


def witness_source(group, native_names, enum_names, drop=()):
    refs, infos = [], []
    paths = {Path(f).stem.lower(): f for f in [*group['files'], *(p for v in group['unit_dirs'].values() for p in v)]
             if f.lower().endswith('.pas')}
    for unit in group['units']:
        path = paths.get(unit.lower())
        if not path:
            continue
        text = strip((ROOT / path).read_text(encoding='latin1'))
        head = text[:m.start()] if (m := re.search(r'^\s*implementation\b', text, re.I | re.M)) else text
        for d in DECL.finditer(head):
            if d.group(2) is None and d.group('tail').strip().startswith(';'):
                continue
            if d.group(1) in native_names and (unit, d.group(1)) not in refs:
                refs.append((unit, d.group(1)))
        if path in group['declarations']:
            for e in ENUM.finditer(head):
                if e.group(1) in enum_names and (unit, e.group(1)) not in infos and (unit, e.group(1)) not in drop:
                    infos.append((unit, e.group(1)))
    if not refs and not infos:
        return None
    lines = ['library ClassWitness;', '{ Generated by discover.py: references accepted declarations only. }',
             'uses ' + ', '.join(group['units']) + ';']
    if refs:
        lines.append('var Refs: array[0..%d] of TClass;' % (len(refs) - 1))
    if infos:
        lines.append('var Infos: array[0..%d] of Pointer;' % (len(infos) - 1))
    lines += ['procedure Keep;', 'begin']
    lines += ['  Refs[%d] := %s.%s;' % (i, u, c) for i, (u, c) in enumerate(refs)]
    lines += ['  Infos[%d] := TypeInfo(%s.%s);' % (i, u, c) for i, (u, c) in enumerate(infos)]
    lines += ['end;', 'exports Keep;', 'begin', 'end.']
    return ('\n'.join(lines) + '\n').encode('ascii'), infos


def native_units(meta, idr_text, native=None):
    """VMT -> native unit names: the RTTI unit, else (thirteenth route, Q-META10-1) the unit of the class's own detached
    tkClass TypeInfo (evidence.detached_class_units, only when `native` is given), else the IDR method prefixes."""
    idr = defaultdict(set)
    for unit, cls in re.findall(r'^\s*0001:[0-9A-Fa-f]+\s+(\w+)\.(\w+)\.\w+_[0-9A-Fa-f]{8}\s*$', idr_text, re.M):
        idr[cls].add(unit.lower())
    detached = E.detached_class_units(native, meta) if native is not None else {}
    return {c['vmt']: ({c['unit'].lower()} if c['unit'] else {detached[c['vmt']].lower()} if c['vmt'] in detached
                       else set(idr.get(c['name'], ()))) for c in meta['classes']}


def segment_units(native, meta, idr_text):
    """VMT -> {unit} for classes without TypeInfo, from the IDR unit segment that holds the VMT (B1; the rule of
    class-metadata-witness-4-20261201, evidence.segment_unit)."""
    return {c['vmt']: {u.lower()} for c in meta['classes'] if (u := E.segment_unit(native, c['vmt'], idr_text))}


def opaque_reads(manifest):
    reads = []
    for row in manifest['chunks']:
        text = (REC / row['source']).read_bytes()
        for start, size in re.findall(rb'^opaque 0x[0-9a-f]+, (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', text, re.M):
            reads.append((int(start, 16), int(start, 16) + int(size, 16)))
    return sorted(reads)


FULL_VMTS = set()  # eightieth route (ported by the sixty-ninth route): set by main (VMTs of declarations.json classes)


def is_fork(units, mod, group):
    """A declaration of a class in unit `mod` is no witness of the class (a fork) when the native unit evidence `units`
    names other units; in the declarations group also when there is no unit evidence at all."""
    return (bool(units) and mod not in units) or (group == 'declarations' and not units)


STUBS68 = set()  # sixty-eighth route: 'Unit.Class' of the declarations.json type_stubs (main() fills it)


def compare(native, by_chain, nunits, image, group, unnatural, kinds, bodies=None):
    """All field observations of one witness group. bodies: 'Unit.Class' -> member text of the accepted-layer classes
    (tenth route: memberless type stubs, evidence.type_stub, are not compared)."""
    rows = []
    vmts, enums = W.classes_of(image), W.enums_of(image)
    for cls, wv in vmts.items():
        if cls in unnatural:
            continue
        cands = by_chain.get(image.chain(wv), [])
        if len(cands) > 1:  # twenty-sixth route (Q-META19-1): a shared chain paired by evidenced native unit
            one = pair_by_unit(cands, nunits, cls.split('.')[0])
            cands = [one] if one else []
        if len(cands) != 1:
            continue
        v = cands[0]
        mod = cls.split('.')[0].lower()
        if kinds[mod] == 'accepted-layer' and bodies is not None and E.type_stub(native, v, bodies.get(cls)):
            continue  # tenth route (Q-META6-1 A): a memberless type stub of a code layer is no layout witness
        if kinds[mod] == 'accepted-layer' and bodies is not None and E.equal_size_stub(native, v, bodies.get(cls), FULL_VMTS):
            continue  # eightieth route (COORDINATOR 2026-12-08, ported): an equal-size stub beside a full declaration is no witness
        if kinds[mod] == 'declared' and cls in STUBS68:
            continue  # sixty-eighth route (Q-ANON17-W67-2): a declared-unit type stub is never compared
        fork = is_fork(nunits[v], mod, group)

        def add(va, size, role, ok, binding=None):
            rows.append(dict(cls=cls, vmt=v, va=va, size=size, role=role, ok=bool(ok), binding=binding, fork=fork,
                             group=group, kind=kinds[mod]))
        add(v - 40, 4, 'instance_size', native.raw(v - 40, 4) == image.raw(wv - 40, 4))
        ncn, wcn = native.u32(v - 44), image.u32(wv - 44)
        add(ncn, native.u8(ncn) + 1, 'class_name', native.raw(ncn, native.u8(ncn) + 1) == image.raw(wcn, image.u8(wcn) + 1))
        nti, wti = native.u32(v - 60), image.u32(wv - 60)
        if bool(nti) != bool(wti):
            add(v - 60, 4, 'ti.presence', False)
        elif nti:
            nf, wf = native.record(nti), image.record(wti)
            shape = [(r, n) for _, n, r in nf] == [(r, n) for _, n, r in wf]
            for (na, n, r), (wa, _, _) in zip(nf, wf):
                if r == 'class_type':
                    add(na, 4, 'ti.' + r, shape and native.u32(na) == v and image.u32(wa) == wv,
                        dict(target=v, item='VMT of ' + cls))
                elif r == 'parent_info':
                    nc, wc = native.u32(na), image.u32(wa)
                    np_, wp = native.parent(v), image.parent(wv)
                    ok = shape and nc and wc and na in native.reloc and native.u32(nc) == native.u32(np_ - 60) \
                        and image.u32(wc) == image.u32(wp - 60)
                    add(na, 4, 'ti.' + r, ok, dict(target=nc, item='TypeInfo cell of ' + native.sstr(native.u32(np_ - 44))))
                else:
                    add(na, n, 'ti.' + r, shape and native.raw(na, n) == image.raw(wa, n))
        if kinds[mod] in ('declared', 'accepted-layer'):  # fifth route: every own published property, bound accessors
            add(v - 60, 4, 'ti.props', E.properties(native, image, v, wv, kinds[mod], ACCEPTED, NAMES) is None)
        nit, wit = native.u32(v - 64), image.u32(wv - 64)
        if bool(nit) != bool(wit):
            add(v - 64, 4, 'init.presence', False)
        elif nit:
            nf, wf = native.record(nit), image.record(wit)
            if nf is None or wf is None or [(r, n) for _, n, r in nf] != [(r, n) for _, n, r in wf]:
                add(nit, 1, 'init.shape', False)
            else:
                for (na, n, r), (wa, _, _) in zip(nf, wf):
                    nd = E.anonymous_dynarray(native, native.u32(na)) if r.startswith('field_type') else None
                    wd = E.anonymous_dynarray(image, image.u32(wa)) if nd else None
                    if nd and wd:  # seventh route (V3): anonymous dynamic arrays compared by element type
                        same = all(nd[k] == wd[k] for k in ('element_size', 'element', 'element_kind', 'var_type', 'unit')) \
                            and (nd['managed'] == 0) == (wd['managed'] == 0)
                        ok = same and na in native.reloc and native.u32(native.u32(na)) == native.u32(na) + 4
                        binding = dict(target=native.u32(na), anonymous=True,
                                       item='anonymous dynamic array of %s (%s)' % (nd['element'], nd['name']))
                        k = int(r.split('#')[1])  # twenty-third route (V3b): the same sharing pattern on both sides
                        shared = W.anonymous_group(native, nit, k)
                        if ok and shared == W.anonymous_group(image, wit, k) \
                                and E.anonymous_binding(native, nit, k, na, dict(binding, shared=shared)) is None:
                            binding['shared'] = shared
                        add(na, 4, 'init.' + r, ok, binding)
                    elif r.startswith('field_type') and W.static_array(native, native.u32(na)) is not None:
                        # twenty-seventh route (V3c, Q-META19-3): anonymous static arrays compared by their shape
                        ns, ws = W.static_array(native, native.u32(na)), W.static_array(image, image.u32(wa))
                        sti = native.u32(native.u32(na))
                        ok = ns == ws and na in native.reloc and sti == native.u32(na) + 4
                        binding = dict(target=native.u32(na), anonymous=True, item='%s (%s)' % (
                            ns, native.raw(sti + 2, native.u8(sti + 1)).decode('latin1')))
                        k = int(r.split('#')[1])
                        shared = W.anonymous_group(native, nit, k)
                        if ok and shared == W.anonymous_group(image, wit, k) \
                                and E.anonymous_binding(native, nit, k, na, dict(binding, shared=shared)) is None:
                            binding['shared'] = shared
                        add(na, 4, 'init.' + r, ok, binding)
                    elif r.startswith('field_type') and E.named_dynarray(native, native.u32(na)) is not None:
                        # sixty-fifth route (Q-ANON17-W64-1): a named dynamic array, TypeInfo equal byte for byte
                        nn = E.named_dynarray(native, native.u32(na))
                        ok = na in native.reloc and E.named_dynarray_equal(native, native.u32(na), image, image.u32(wa)) is None \
                            and native.typeinfo_cells_cache.get((17, nn['name']), []) == [nn['ti']]
                        add(na, 4, 'init.' + r, ok, dict(target=native.u32(na), item='TypeInfo cell of ' + nn['name']))
                    elif r.startswith('field_type'):
                        nr, wr = W.type_ref(native, native.u32(na)), W.type_ref(image, image.u32(wa))
                        ok = na in native.reloc and nr is not None and nr == wr \
                            and native.typeinfo_cells_cache.get(nr, []) == [native.u32(native.u32(na))] \
                            and native.u32(na) + 4 == native.u32(native.u32(na))
                        add(na, 4, 'init.' + r, ok, dict(target=native.u32(na), item='TypeInfo cell of ' + (nr[1] if nr else '?')))
                    else:
                        add(na, n, 'init.' + r, native.raw(na, n) == image.raw(wa, n))
        nit, wit = native.u32(v - 72), image.u32(wv - 72)
        if nit and wit:
            cnt = native.u32(nit)
            ok = v - 72 in native.reloc and cnt == image.u32(wit) and cnt < 64 and all(
                native.raw(nit + 4 + 28 * i, 16) == image.raw(wit + 4 + 28 * i, 16)
                and native.u32(nit + 24 + 28 * i) == image.u32(wit + 24 + 28 * i) for i in range(cnt))
            add(v - 72, 4, 'hdr.IntfTable', ok, dict(target=nit, item='interface table of ' + cls))
        if group == 'declarations' and cls.split('.', 1)[1] in V2_CLASSES:  # ninth route (V2)
            add(v, 4, 'hdr.v2_slots', E.virtual_slot_methods(native, image, v, wv, V2_CLASSES[cls.split('.', 1)[1]]) is None)
        if group == 'declarations' and cls.split('.', 1)[1] in INTF_CLASSES:  # seventh route (V1)
            add(v - 72, 4, 'hdr.intf_methods', E.interface_methods(native, image, v, wv, ACCEPTED) is None)
    for key, wt in enums.items():
        name = key.split('.', 1)[1]
        unit = [image.sstr(a) for a, _, r in image.record(wt) if r == 'unit_name']
        nt = native.typeinfo_cells_cache.get((3, name), [])
        if len(nt) != 1:
            continue
        nt = nt[0]
        nf, wf = native.record(nt), image.record(wt)
        native_unit = [native.sstr(a) for a, _, r in nf if r == 'unit_name']
        if [u.lower() for u in unit] != [key.split('.')[0].lower()] or [u.lower() for u in native_unit] != [u.lower() for u in unit]:
            continue  # an enumeration declared in another unit than its native EnumUnitName is not a witness
        shape = [(r, n) for _, n, r in nf] == [(r, n) for _, n, r in wf]
        for (na, n, r), (wa, _, _) in zip(nf, wf):
            if r == 'base_type':
                ok = shape and na in native.reloc and native.u32(native.u32(na)) == nt and image.u32(image.u32(wa)) == wt
                rows.append(dict(cls=key, vmt=None, va=na, size=4, role='enum.' + r, ok=bool(ok), fork=False, group=group,
                                 binding=dict(target=native.u32(na), item='TypeInfo cell of ' + name)))
            else:
                rows.append(dict(cls=key, vmt=None, va=na, size=n, role='enum.' + r, fork=False, group=group, binding=None,
                                 ok=bool(shape and native.raw(na, n) == image.raw(wa, n))))
    return rows


SIB_DECL = None  # sixteenth route: declarations.json of main() (sibling build RTTI units)


def b3_state(native, meta, byvmt, nunits, idr_text):
    """Unit evidence of the witness groups (RTTI / IDR method prefix, else the B1 IDR unit segment; Q-META12-1 segment
    TypeInfo unit; since Q-META12-2 the fork test of every group, before the declarations group only) and the B3
    state: library and GLScene-only class names, GLScene/library unit stems, native unit of each unique class name."""
    global LIBSPLIT, FORK_UNITS, LIBSTEMS, DUP_VMTS, DECL_UNITS, PLACE
    segments = segment_units(native, meta, idr_text)
    tiseg = E.segment_typeinfo_units(native, meta, idr_text)  # fifteenth route (Q-META12-1): unnamed `_UnitNNN` segment
    decl_units = {v: ({tiseg[v].lower()} if v in tiseg else (nunits[v] or segments.get(v, set()))) for v in nunits}
    sib_decl = SIB_DECL if SIB_DECL is not None else json.loads((HERE / 'declarations.json').read_bytes())
    for v, u in E.sibling_units(native, meta, idr_text, sib_decl).items():  # sixteenth route (sibling build RTTI unit)
        decl_units[v] = {u.lower()}
    LIBSPLIT = library_classes(split=True)
    _, _, fork_stems, libstems, _ = provenance_index()
    LIBSTEMS = fork_stems | libstems
    named = defaultdict(list)
    for v, c in byvmt.items():
        named[c['name']].append(v)
    FORK_UNITS = {n: next(iter(decl_units[vs[0]])) for n, vs in named.items()
                  if len(vs) == 1 and len(decl_units.get(vs[0], ())) == 1}
    DUP_VMTS = {n: sorted(vs) for n, vs in named.items() if len(vs) > 1}  # twenty-sixth route (Q-META19-1)
    DECL_UNITS = decl_units
    PLACE = lambda v: placed_unit(native, v, idr_text)  # noqa: E731
    return decl_units


DUP_VMTS, DECL_UNITS, PLACE = {}, {}, None


def placed_unit(native, v, idr_text):
    """Twenty-sixth route (Q-META19-1): the IDR unit whose code segment holds the VMT block of v by the B1 placement
    (the symbol after the block, with the symbol before it of the same unit or the preceding unit's
    Initialization/Finalization), also an unnamed `_UnitNNN`; None when not placed."""
    syms = E._symbols(idr_text)
    vas = [a for a, _ in syms]
    i = bisect.bisect_right(vas, v - 76)
    if native.u32(v - 76) != v or i == 0 or i >= len(syms):
        return None
    unit, before = syms[i][1].split('.')[0], syms[i - 1][1]
    if not (before.split('.')[0] == unit or re.search(r'\.(Initialization|Finalization)_[0-9A-F]{8}$', before)):
        return None
    return unit


def pair_by_unit(cands, units, mod, placed=None):
    """Twenty-sixth route (Q-META19-1, COORDINATOR): of several native classes that share a chain (or name), the one
    whose evidenced native unit set `units[v]` is exactly {mod}, when every other candidate is evidenced in other units
    only or, without unit evidence, is placed (placed_unit) in another unit; else None. `placed` overrides the
    placement (tests)."""
    mod = mod.lower()
    place = (lambda v: placed.get(v)) if placed is not None else PLACE
    hits = [v for v in cands if set(units.get(v) or ()) == {mod}]
    if len(hits) != 1:
        return None
    for v in cands:
        if v == hits[0]:
            continue
        u = set(units.get(v) or ())
        if u:
            if mod in u:
                return None
            continue
        p = place(v) if place else None
        if not p or p.lower() == mod:
            return None
    return hits[0]


def b3_dup_allowed(name, mod):
    """Twenty-sixth route (Q-META19-1): B3 for a GLScene-only name that several game classes share - accepted in `mod`
    when pair_by_unit finds the one class of `mod` and `mod` is no GLScene, library or official unit name (b3_allowed
    itself, for unique names, is unchanged)."""
    libnames, glnames = LIBSPLIT
    return (name in glnames and name not in libnames and name in DUP_VMTS and mod.lower() not in LIBSTEMS
            and pair_by_unit(DUP_VMTS[name], DECL_UNITS, mod) is not None)


def b3_allowed(name, mod):
    """B3: a GLScene-only class name declared in `mod` is a witness when `mod` is the native unit (RTTI, IDR method
    prefix or B1 segment) of the unique game class of that name and no GLScene, library or official unit name."""
    libnames, glnames = LIBSPLIT
    return name in glnames and name not in libnames and FORK_UNITS.get(name) == mod.lower() and mod.lower() not in LIBSTEMS


def layer_bodies(group, image):
    """Tenth route: 'Unit.Class' -> member text (class_body) of every class of an accepted-layer unit of the group."""
    out, texts = {}, {}
    kinds = {Path(p).stem.lower(): (p, group['provenance'][p]['kind']) for p in group['declarations']}
    for vmt, name in image.vmts().items():
        mod = image.module(vmt)
        if not mod or mod.lower() not in kinds or kinds[mod.lower()][1] != 'accepted-layer':
            continue
        path = kinds[mod.lower()][0]
        if path not in texts:
            texts[path] = strip((ROOT / path).read_text(encoding='latin1'))
        out['%s.%s' % (mod, name)] = class_body(texts[path], name)
    return out


def bad_classes(rows):
    """(observations, VMTs of mismatching classes): a class is bad when one of its unbound rows fails or differs from
    another observation of the same (va, role) (the seventieth route's inline rule, factored out by the eightieth route
    so that tests.py checks it on synthetic rows; ported unchanged by the sixty-ninth route)."""
    obs = defaultdict(set)
    for r in rows:
        obs[(r['va'], r['role'])].add((r['ok'], json.dumps(r['binding'], sort_keys=True)))
    return obs, {r['vmt'] for r in rows if r['vmt'] and r['binding'] is None and (not r['ok'] or len(obs[(r['va'], r['role'])]) > 1)}


def unnatural_classes(group, image, libclasses):
    """'Unit.Class' keys read from accepted-layer or declared units that are not natural declarations of game classes.
    Sixth route (B3): in the `declarations` group a GLScene-only name is accepted when the unit is the native unit
    of the unique game class of that name (FORK_UNITS) and is no GLScene, library or official unit name."""
    out, texts = set(), {}
    kinds = {Path(p).stem.lower(): (p, group['provenance'][p]['kind']) for p in group['declarations']}
    for vmt, name in image.vmts().items():
        mod = image.module(vmt)
        if not mod or mod.lower() not in kinds or kinds[mod.lower()][1] not in ('accepted-layer', 'declared'):
            continue
        path = kinds[mod.lower()][0]
        if path not in texts:
            texts[path] = strip((ROOT / path).read_text(encoding='latin1'))
        fork_ok = group is GROUPS.get('declarations') and (b3_allowed(name, mod) or b3_dup_allowed(name, mod))  # Q-META19-1
        if (name in libclasses and not fork_ok) or not natural(class_body(texts[path], name)):
            out.add('%s.%s' % (mod, name))
    return out


def main(inventory, check, workers, only=None, rows_from=None):
    global ACCEPTED, NAMES
    manifest = json.loads((REC / 'project.json').read_bytes())
    index = json.loads((REC / 'project-manifest.json').read_bytes())
    read = lambda p: (ROOT / p).read_bytes()
    ACCEPTED, NAMES = E.ledger(read), E.accepted_names(manifest)
    bundle = [r['path'] for r in [index['pascal'], *index['pascal_layers']]]
    if any(r['source'].startswith(W.PREFIX) for r in manifest['chunks']):
        import physical  # installed: discover against the peeled predecessor manifest
        manifest = physical.prior_manifest(physical.producer.read, manifest)
    native = W.Image((ROOT / 'decomp/game/cossacks.exe').read_bytes())
    W.require(W.sha256(native.data).hexdigest() == manifest['original_sha256'], 'Wrong game image')
    native.typeinfo_cells_cache = native.typeinfo_cells()
    meta = json.loads((ROOT / 'decomp/reference/delphi_metadata.json').read_bytes())
    byvmt = {c['vmt']: c for c in meta['classes'] if native.u32(c['vmt'] - 76) == c['vmt']}
    by_chain = defaultdict(list)
    for v in byvmt:
        by_chain[native.chain(v)].append(v)
    nunits = native_units(meta, (ROOT / 'derived/cossacks_idr.map').read_text(encoding='latin1'), native)  # Q-META10-1
    decl = json.loads((HERE / 'declarations.json').read_bytes())
    global SIB_DECL
    SIB_DECL = decl
    layers_l1 = E.selectable_layers(decl, manifest, index)  # twenty-third route (L1)
    E.declared_fields(read, native, decl, meta, (ROOT / 'derived/cossacks_idr.map').read_text(encoding='latin1'))
    global GROUPS
    global DECLARED, DECLARED_ENUMS
    DECLARED, DECLARED_ENUMS = {c['cls'] for c in decl['classes']}, {e['name'] for e in decl.get('enums', [])}
    global FULL_VMTS  # eightieth route (ported): VMTs of the full declarations (evidence.equal_size_stub)
    FULL_VMTS = {int(c['vmt'], 16) for c in decl['classes']}
    global STUBS68
    STUBS68 = {'%s.%s' % (t['unit'], t['cls']) for t in decl.get('type_stubs', [])}
    global INTF_CLASSES
    INTF_CLASSES = {c['cls'] for c in decl['classes'] if c.get('interfaces')}
    global V2_CLASSES
    V2_CLASSES = {c['cls']: c for c in decl['classes'] if c.get('virtual_slots')}
    idr_text = (ROOT / 'derived/cossacks_idr.map').read_text(encoding='latin1')
    decl_units = b3_state(native, meta, byvmt, nunits, idr_text)  # sixth route (B1/B3); fork test of every group (Q-META12-2)
    names = {c['name'] for c in meta['classes']}
    enum_names = {n for (k, n), tis in native.typeinfo_cells_cache.items() if k == 3 and len(tis) == 1}
    groups = candidate_groups(manifest, bundle)
    GROUPS = groups
    libclasses = library_classes()
    if only:
        groups = {k: v for k, v in groups.items() if k in only}
    spec = dict(compiler='decomp/recovered/tools/Delphi7/bin/DCC32.EXE', library='decomp/recovered/tools/Delphi7/lib',
                groups={})

    def build(name):
        g, drop = groups[name], set()
        for _ in range(8):
            made = witness_source(g, names, enum_names, drop)
            if not made:
                return name, None, None, None
            dpr, infos = made
            entry = dict(layer=g['layer'], files=g['files'], unit_dirs=g['unit_dirs'], declarations=g['declarations'],
                         provenance=g['provenance'], dpr='witness/%s.dpr' % name, compiler=g['compiler'],
                         library=g['library'])
            reader = lambda p: dpr if p == W.EXP + entry['dpr'] else (ROOT / p).read_bytes()
            try:
                return name, entry, dpr, W.compile_group(reader, dict(spec, groups={name: entry}), name)
            except ValueError as error:
                text = str(error)
                bad = {(u, t) for u, t in infos if re.search(r"'%s'[^\n]*(no type info)" % re.escape(t), text, re.I)}
                if not bad:
                    return name, None, None, text[-400:]
                drop |= bad
        return name, None, None, 'retries'
    rows, failures, sources = [], {}, {}
    if rows_from:  # measurement only: reuse the observations of an earlier CW69_DUMP, write nothing
        dump = json.loads(Path(rows_from).read_bytes())
        rows, failures = dump['rows'], dump['failures']
        for name in dump['groups']:
            if name in groups:
                spec['groups'][name] = dict(groups[name], dpr='witness/%s.dpr' % name)
                sources[name] = b''
    with ThreadPoolExecutor(max_workers=workers) as pool:
        for name, entry, dpr, image in pool.map(build, [] if rows_from else sorted(groups)):
            if entry is None:
                if image:
                    failures[name] = image
                continue
            sources[name] = dpr
            spec['groups'][name] = entry
            kinds = defaultdict(lambda: None, {Path(p).stem.lower(): v['kind'] for p, v in groups[name]['provenance'].items()})
            rows += compare(native, by_chain, decl_units, image, name,  # Q-META12-2: one unit evidence, every group
                            unnatural_classes(groups[name], image, libclasses), kinds, layer_bodies(groups[name], image))
    if os.environ.get('CW69_DUMP'):
        Path(os.environ['CW69_DUMP']).write_text(json.dumps(dict(rows=rows, failures=failures,
                                                                 groups=sorted(spec['groups']))))
    free = bytearray(len(native.data))
    with (Path(inventory) / 'physical-ranges.csv').open(encoding='utf-8-sig') as stream:
        for r in csv.DictReader(stream):
            if r['source_availability'] == 'no_accepted_pascal':
                a, b = int(r['file_start'], 16), int(r['file_end'], 16)
                free[a:b] = b'\1' * (b - a)
    reads = opaque_reads(manifest)
    starts = [a for a, _ in reads]

    def placeable(off, size):
        i = bisect.bisect_right(starts, off) - 1
        return i >= 0 and off + size <= reads[i][1] and all(free[off:off + size])
    # a class laid out in another unit than its native unit (RTTI, else IDR) is not a witness of that class; as in
    # the first route, such a library declaration (upstream / official) still excludes the class (renamed copies)
    forks = {r['vmt'] for r in rows if r['fork']}
    veto = {r['vmt'] for r in rows if r['fork'] and r['kind'] in ('upstream', 'official-interface')}
    witnessed = {r['vmt'] for r in rows if r['vmt']}
    rows = [r for r in rows if not r['fork']]
    obs, bad = bad_classes(rows)
    good = {r['vmt'] for r in rows if r['vmt']} - bad - veto

    def ancestry(v):
        p = byvmt[v]['parent']
        while p and byvmt[p]['name'] not in SYSTEM:
            if p not in good:
                return False
            p = byvmt[p]['parent']
        return True
    before = good
    while True:  # an excluded ancestor excludes its descendants
        good = {v for v in before if ancestry(v)}
        if good == before:
            break
        before = good
    only_fork = (forks - {r['vmt'] for r in rows if r['vmt']}) | (veto - bad)
    classes_seen = dict(witnessed=len(witnessed), mismatch=len(bad), native_unit_differs=len(only_fork),
                        ancestor_not_witnessed=len(witnessed - bad - only_fork - good), accepted=len(good))
    bad_enum = {r['cls'] for r in rows if r['role'].startswith('enum.') and (not r['ok'] or len(obs[(r['va'], r['role'])]) > 1)}
    fields = {}

    def kind_of(r):  # twenty-third route (L1): provenance of the unit a row's class is read from
        prov = groups[r['group']]['provenance']
        return next((v['kind'] for p, v in prov.items() if Path(p).stem.lower() == r['cls'].split('.')[0].lower()), None)
    for r in rows:
        if r['group'] != 'declarations' and r['group'] not in layers_l1:  # fifth route; 23rd route (L1): named layers
            continue
        if r['group'] != 'declarations' and kind_of(r) != 'accepted-layer':  # L1: classes of the layer's own units only
            continue
        name = r['cls'].split('.', 1)[1]
        if (r['vmt'] and r.get('kind') == 'declared' and name not in DECLARED) or (not r['vmt'] and name not in DECLARED_ENUMS):
            continue  # a class or enumeration of a declared unit is selected only with its declarations.json evidence
        if (r['vmt'] and r['vmt'] not in good) or (not r['vmt'] and r['cls'] in bad_enum):
            continue
        if not r['ok'] or len(obs[(r['va'], r['role'])]) > 1 or r['role'] in ('ti.presence', 'init.presence',
                                                                                    'init.shape', 'ti.props',
                                                                                    'hdr.intf_methods', 'hdr.v2_slots') \
                or ((r['binding'] or {}).get('anonymous') and 'shared' not in r['binding']):  # V3b: with `shared`
            continue
        off = native.off(r['va'])
        if placeable(off, r['size']):
            fields.setdefault((off, r['size'], r['role'], r['cls']), []).append(r)
    # one key per file offset: a class declared alike in two units (all observations agree) is read from the
    # preferred provenance (upstream, official-interface, declared, accepted-layer), then the first unit name
    rank = dict(upstream=0, **{'official-interface': 1}, declared=2, **{'accepted-layer': 3})

    def kind(key, rs):
        mod = key[3].split('.')[0].lower()
        prov = groups[rs[0]['group']]['provenance']
        return rank[next(v['kind'] for p, v in prov.items() if Path(p).stem.lower() == mod)], key[3]
    best = {}
    for k, rs in fields.items():
        if k[0] not in best or kind(k, rs) < kind(best[k[0]], fields[best[k[0]]]):
            best[k[0]] = k
    fields = {k: fields[k] for k in best.values()}
    cover = defaultdict(set)
    for k, rs in fields.items():
        for r in rs:
            cover[r['group']].add(k)
    order, left = [], set(fields)
    while left:
        best = max(sorted(cover), key=lambda g: len(cover[g] & left))
        if not cover[best] & left:
            break
        order.append(best)
        left -= cover[best]
    selection, bindings, counts = [], {}, Counter()
    for k, rs in sorted(fields.items()):
        r = min((r for r in rs if r['group'] in order), key=lambda r: order.index(r['group']))
        selection.append([k[0], k[1], k[2], k[3], r['group']])
        if r['binding']:
            bindings[str(k[0])] = r['binding']
        counts[GROUP[k[2].split('.')[0]] if not k[2].startswith('hdr.') else GROUP['hdr']] += k[1]
    spec['groups'] = {g: spec['groups'][g] for g in order}
    ranges = []
    for off, size, *_ in selection:
        va = off + native.delta
        if ranges and ranges[-1][1] == va:
            ranges[-1][1] = va + size
        else:
            ranges.append([va, va + size])
    outputs = {'groups.json': spec, 'selection.json': selection, 'bindings.json': bindings,
               'recovery-targets.json': {'targets': [{'va': ranges[0][0], 'ranges': ranges}] if ranges else []}}
    kinds = Counter()
    for off, size, role, cls, g in selection:
        mod = cls.split('.')[0].lower()
        kinds[next((v['kind'] for p, v in spec['groups'][g]['provenance'].items() if Path(p).stem.lower() == mod), '?')] += size
    summary = dict(bytes=sum(counts.values()), parts=dict(counts), provenance=dict(kinds), fields=len(selection),
                   classes=len({r[3] for r in selection if not r[2].startswith('enum.')}),
                   enums=len({r[3] for r in selection if r[2].startswith('enum.')}), groups=order,
                   witness_classes=classes_seen, compile_failures=sorted(failures))
    if rows_from:
        print(json.dumps(summary))
        if os.environ.get('CW69_SELECTION'):
            Path(os.environ['CW69_SELECTION']).write_text(json.dumps(selection))
        return
    for name, value in outputs.items():
        data = (json.dumps(value, indent=1, sort_keys=True) + '\n').encode()
        if check:
            W.require((HERE / name).read_bytes() == data, 'Changed witness selection: ' + name)
        else:
            (HERE / name).write_bytes(data)
    for g in order:
        path = HERE / spec['groups'][g]['dpr']
        if check:
            W.require(path.read_bytes() == sources[g], 'Changed witness source ' + g)
        else:
            path.parent.mkdir(exist_ok=True)
            path.write_bytes(sources[g])
    print(json.dumps(summary))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('--inventory', type=Path, required=True)
    parser.add_argument('--check', action='store_true')
    parser.add_argument('--workers', type=int, default=4)
    parser.add_argument('--only', nargs='*', help='measure a subset of groups (never with --check)')
    parser.add_argument('--rows-from', help='measure from an earlier CW69_DUMP (writes nothing)')
    args = parser.parse_args()
    main(args.inventory, args.check, args.workers, set(args.only) if args.only else None, args.rows_from)
