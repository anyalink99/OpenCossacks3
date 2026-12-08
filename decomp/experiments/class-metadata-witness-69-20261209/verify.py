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

Check every witness field against the native class records, then replay each complete affected NASM chunk.

Seventh route (class-metadata-witness-7-20261202): a versioned copy of the sixth route's verify.py; it also re-checks
the V1 interface method bindings of every selected class whose declarations.json entry lists interfaces
(evidence.interface_methods) and, through evidence.declared_fields, the V1 interface slots, V3 anonymous dynamic
array InitTable fields and V5 layout-only fields.

Sixth route (class-metadata-witness-6-20261202): a versioned copy of the fifth route's verify.py; the evidence gates
it re-checks now include the sixth route's (evidence.py: B1 IDR unit segment, unit routines, InitTable fields, B2
ancestor-typed fields with their class reference loads).

Fifth route (class-metadata-witness-5-20261201): the third route's verify.py plus the fifth route's evidence gates,
re-checked here independently of discover.py: the code evidence of every declared field (evidence.declared_fields),
the method rule of the declared units (evidence.declared_methods), the accepted-unit pins, and every own published
property of each selected class, method accessors bound to installed bodies (evidence.properties).

The witness fields are recomputed from a fresh DCC32 compile of every group (witness.fields). Independently of the
selection, the native side is re-checked: each class row resolves to the unique delphi_metadata VMT whose parent
chain and self cell match, each emitted value equals the native bytes, and each bound pointer carries a PE HIGHLOW
record and has the declared structural relation in the native image. The accepted type-declaration verifier then
inverts all selected bytes, reassembles the affected chunks and (with --install) installs them.
"""
import argparse
from collections import Counter
import json
import sys
from unittest.mock import patch

import physical

W = physical.witness
E = physical.load('evidence', physical.HERE)


def native_checks(read):
    manifest = json.loads(read('decomp/recovered/project.json'))
    native = W.Image(read('decomp/game/cossacks.exe'))
    W.require(W.sha256(native.data).hexdigest() == manifest['original_sha256'], 'Wrong game image')
    meta = json.loads(read('decomp/reference/delphi_metadata.json'))
    vmts = {}
    for c in meta['classes']:
        if native.u32(c['vmt'] - 76) == c['vmt']:
            vmts.setdefault(c['name'], []).append(c['vmt'])
    cells = native.typeinfo_cells()
    bindings = json.loads(read(W.EXP + 'bindings.json'))
    entries = W.fields(read)
    rows = {r[0]: r for r in json.loads(read(W.EXP + 'selection.json'))}
    decl = json.loads(read(W.EXP + 'declarations.json'))
    evidence_items = E.declared_fields(read, native, decl, meta, read('derived/cossacks_idr.map').decode('latin1'))
    spec = json.loads(read(W.EXP + 'groups.json'))
    index = json.loads(read('decomp/recovered/project-manifest.json'))
    bundle = [r['path'] for r in [index['pascal'], *index['pascal_layers']]]
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    dirs = [str(x.get('source_directory', 'pascal')) for x in layers]
    for unit in decl['accepted_units']:
        i = dirs.index(unit['layer'])
        W.require(unit['pin'] == 'decomp/recovered/' + bundle[i] and {'decomp/recovered/' + s['path']: s['sha256'] for s in
                  layers[i].get('sources', [])}.get(unit['path']) == W.sha256(read(unit['path'])).hexdigest(),
                  'Accepted unit pin: ' + unit['path'])
    layers_l1 = E.selectable_layers(decl, manifest, index)  # twenty-third route (L1)
    for name, g in spec['groups'].items():
        if name != 'declarations':  # L1: only a named layer's own group, at its own directory and bundle pin
            W.require(name in layers_l1 and g['layer'] == 'decomp/recovered/' + name, 'Unexpected selected group: ' + name)
            pin = next(a['pin'] for a in decl['accepted_layers'] if a['layer'] == name)
            W.require(all(v['kind'] != 'accepted-layer' or v['pin'] == pin for v in g['provenance'].values())
                      and all(v['kind'] != 'declared' for v in g['provenance'].values()), 'Layer group provenance: ' + name)
            continue
        for path in g['declarations']:
            if g['provenance'][path]['kind'] == 'declared':
                E.declared_methods(read(path).decode('latin1'))
                W.require(E.virtual_placeholders(read(path).decode('latin1')) <= {
                    int(s['dep'], 16) for c in decl['classes'] for s in c.get('virtual_slots', [])},
                    'Virtual dep_<VA> placeholder without a declarations.json slot: ' + path)  # ninth route (V2)
            else:
                W.require(g['provenance'][path]['kind'] == 'accepted-layer'
                          and path in {u['path'] for u in decl['accepted_units']}, 'Unexpected provenance: ' + path)
    accepted, names = E.ledger(read), E.accepted_names(manifest)
    built = next(iter(W._CACHE.values()))
    checked_props = set()
    counts = Counter()
    for off, symbol, role, data, asm in entries:
        _, size, _, cls, _ = rows[off]
        va = off + native.delta
        W.require(native.data[off:off + size] == data, 'Witness value differs from native: ' + symbol)
        name = cls.split('.', 1)[1]
        if role.startswith('enum.'):
            W.require(name in {e['name'] for e in decl.get('enums', [])}, 'No declared enumeration: ' + symbol)
            ti, = cells[(3, name)]
            fields = {r: a for a, _, r in native.record(ti)}
            W.require(fields[role[5:]] == va, 'Enum field placement: ' + symbol)
        else:
            candidates = [v for v in vmts.get(name, ()) if va in (v - 40, v - 72, native.u32(v - 44))
                          or (native.u32(v - 60) and va in {a for a, _, _ in native.record(native.u32(v - 60))})
                          or (native.u32(v - 64) and va in {a for a, _, _ in native.record(native.u32(v - 64)) or ()})]
            W.require(len(candidates) == 1, 'Class field placement: ' + symbol)
            if len(vmts.get(name, ())) > 1:  # twenty-sixth route (Q-META19-1): a duplicated name only as declared
                dup = [c for c in decl['classes'] if c['cls'] == name]
                W.require(rows[off][4] == 'declarations' and len(dup) == 1 and int(dup[0]['vmt'], 16) == candidates[0],
                          'Duplicated class name not paired with its declared class: ' + symbol)
            group = rows[off][4]
            kind = spec['groups'][group]['provenance'][next(p for p in spec['groups'][group]['declarations']
                                                            if p.rsplit('/', 1)[-1][:-4].lower() == cls.split('.')[0].lower())]['kind']
            W.require(kind == 'accepted-layer' or name in {c['cls'] for c in decl['classes']}, 'No declared evidence: ' + symbol)
            W.require(group == 'declarations' or kind == 'accepted-layer', 'Layer group class of another unit: ' + symbol)
            if (cls, group) not in checked_props:
                image, wvmts, _ = built[group]
                why = E.properties(native, image, candidates[0], wvmts[cls], kind, accepted, names)
                W.require(why is None, 'Published properties of %s: %s' % (cls, why))
                v2 = [c for c in decl['classes'] if c['cls'] == name and c.get('virtual_slots')]
                if v2:  # ninth route (V2)
                    why = E.virtual_slot_methods(native, image, candidates[0], wvmts[cls], v2[0])
                    W.require(why is None, 'Virtual slots of %s: %s' % (cls, why))
                if name in {c['cls'] for c in decl['classes'] if c.get('interfaces')}:  # seventh route (V1)
                    why = E.interface_methods(native, image, candidates[0], wvmts[cls], accepted)
                    W.require(why is None, 'Interface methods of %s: %s' % (cls, why))
                checked_props.add((cls, group))
        if role in W.POINTER_ROLES or role.startswith('init.field_type#'):
            target = bindings[str(off)]['target']
            W.require(va in native.reloc and native.u32(va) == target, 'Native pointer binding: ' + symbol)
            if role == 'ti.class_type':
                W.require(native.u32(target - 76) == target and native.sstr(native.u32(target - 44)) == name, 'ClassType')
            elif role == 'ti.parent_info':
                v, = candidates
                W.require(native.u32(target) == native.u32(native.parent(v) - 60), 'ParentInfo')
            elif role == 'enum.base_type':
                W.require(native.u32(target) == ti, 'BaseType')
            elif role.startswith('init.field_type#') and bindings[str(off)].get('anonymous'):  # 23rd route (V3b)
                v, = candidates
                why = E.anonymous_binding(native, native.u32(v - 64), int(role.split('#')[1]), va, bindings[str(off)])
                W.require(why is None, 'Anonymous InitTable TypeInfo cell: %s (%s)' % (symbol, why))
            elif role.startswith('init.field_type#'):
                ref = W.type_ref(native, target)
                W.require(ref and native.u32(target) == target + 4 and cells.get(ref) == [target + 4]
                          and bindings[str(off)]['item'] == 'TypeInfo cell of ' + ref[1], 'InitTable TypeInfo cell')
        counts[role.split('.')[0] if '.' in role else role] += size
    counts['evidence_items'] = evidence_items
    counts['property_checked_classes'] = len(checked_props)
    return counts


def main(install):
    counts = native_checks(physical.producer.read)
    with patch.dict(sys.modules, {'producer': physical.producer, 'physical': physical}):
        verifier = physical.load('verify')
    verifier.main(install)
    checks = {k: counts.pop(k) for k in ('evidence_items', 'property_checked_classes')}
    print(json.dumps(dict(witness_bytes=sum(counts.values()), parts=dict(counts), checks=checks)))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    main(parser.parse_args().install)
