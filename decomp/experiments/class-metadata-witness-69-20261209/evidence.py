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

Ninth-route evidence kinds (owner decisions of 2026-12-03, re-checked at every discover and verify run):

* V2, VIRTUAL dep_<VA> SLOT PLACEHOLDERS: a declared class may introduce virtual methods named dep_<VA>
  (`procedure dep_00890850; virtual;`, empty bodies) that stand for the native virtual method the class introduces at
  that VMT slot, so that the slots below a published virtual accessor of a descendant line up. declarations.json lists
  them per class (`virtual_slots`: slot, dep, installed, note): virtual_slots() requires the native class to introduce
  exactly these slots (consecutive from the parent's slot count, each native VMT entry equal to the dep VA) and records
  whether the real body is installed (ledger); virtual_slot_methods() requires the compiled witness VMT slot to be the
  class's own dep_<VA> method (role hdr.v2_slots, never selected). Every virtual dep_<VA> of a declared unit must be
  such a listed slot (virtual_placeholders()).
* V4, FIELDS EVIDENCED BY OTHER CLASSES' METHODS: a code item may cite an installed routine of another game class
  (`routine_kind: "other class method"`, `other_class`, `other_vmt`): the routine is a VMT/dynamic/IDR method of that
  class (not of the declared class), the instruction lies in its accepted range and accesses [reg + offset] with
  exactly the field's width (the same access check as for the class's own routines). The note of the item states why
  the register holds the declared class.
* INITTABLE FIELDS OF OTHER MANAGED TYPES: an InitTable field may also be a WideString or interface field whose
  native InitTable entry names a tkWString/tkInterface TypeInfo of exactly the declared type name (the sixth-route
  InitTable rule for strings, same check; the witness compile compares the InitTable entry).

Evidence gates of the seventh class-witness route (class-metadata-witness-7-20261202).

Versioned copy of class-metadata-witness-6-20261202/evidence.py. Every sixth-route gate is kept unchanged; the owner
decisions of 2026-12-02 (second round, V1/V3/V5) add, re-checked at every discover and verify run:

* V1, INTERFACE METHODS BOUND TO INSTALLED BODIES (method resolution clauses): a declared class may implement its
  native interfaces through method resolution clauses `function IFace.Method = dep_<VA>;` to dep_<VA> boundaries
  (declared_methods). declarations.json lists each interface slot (`interfaces`: offset, methods with their dep_<VA>);
  interface_slots() requires the native IntfTable to hold exactly these entries (IOffset = slot offset, vtables
  contiguous and ending at the IntfTable) and each native vtable thunk to reach exactly the cited installed body
  (static thunk: its jmp target; virtual-dispatch thunk: the class's own VMT entry at the dispatched slot), an entry
  of the accepted ledger; interface_methods() requires the witness thunk of the same slot to jump to the
  dep_<VA> boundary of that body. The interface slot counts as 4 bytes of the class layout.
* V3, INITTABLE FIELDS OF ANONYMOUS DYNAMIC ARRAYS: a field `array of T` whose offset the native InitTable lists
  with an anonymous tkDynArray TypeInfo (name `.N`) whose element type (elType2) is the named type T and whose
  element size is T's; the witness compile's anonymous TypeInfo is compared by element type (discover.compare).
* V5, LAYOUT-ONLY FIELDS: a field that no installed routine of the class reads or writes (no memory operand with a
  displacement inside the field in any installed VMT/dynamic/IDR method or published accessor body of the class),
  of a plain ordinal type of exactly its size, followed by an evidenced field (or ending at InstanceSize); at most
  one per class. Its name is descriptive (recorded in declarations.json). No class of this selection needs it (the
  TOSWSphere case it was approved for is the next rule); it is implemented and tested for later declarations.
* FIELD BLOCK ALIGNMENT (measured compiler rule, block_start): Delphi 7 starts a class's own field block at the
  parent InstanceSize rounded up to the largest field alignment of its ancestors (8 under $A8 with a method pointer
  field); a declarations.json entry may name that ancestor (`block_align`), and the field-hole check then starts at
  the aligned offset. TOSWSphere: parent InstanceSize $AC, first own field FRadius at $B0 (the witness with an extra
  Integer at $AC compiles to InstanceSize $C8 instead of the native $C4, without it to $C4 with every PropInfo field
  offset equal).

Sixth route (class-metadata-witness-6-20261202):

Versioned copy of class-metadata-witness-5-20261201/evidence.py (installed). Every fifth-route gate is kept
unchanged; four evidence kinds are added (owner decisions of 2026-12-02 B1/B2 and the lead's ruling on unit
routines), each re-checked against the native image, the IDR map and the accepted ledger at every discover and verify
run:

* UNIT EVIDENCE BY IDR UNIT SEGMENT (B1, the rule of class-metadata-witness-4-20261201): a class without TypeInfo
  (vmtTypeInfo = nil) and without IDR method prefix may take the IDR unit whose code segment holds its VMT: the IDR
  symbol right after the VMT block names the unit and the symbol right before it is of the same unit or is the
  preceding unit's Initialization/Finalization. Unnamed `_UnitNNN` segments are never evidence.
* UNIT ROUTINES AS FIELD EVIDENCE: a cited instruction may lie in an installed routine that the IDR map names as a
  unit-level routine (`Unit.Name_XXXXXXXX`, no class part, at exactly that address) of the class's own native unit;
  the access must still be [reg + offset] with exactly the field's width (routine_kind "unit routine").
* INITTABLE FIELDS: a managed (string) field whose offset and type the native InitTable of the class lists (game RTTI,
  like a FieldTable entry); the witness compile compares the InitTable bytes as before.
* FIELD TYPED AS ITS NEAREST DECLARABLE ANCESTOR (B2): a pointer field whose real class (`native_type`, a unique class
  of the game metadata) is not declarable in the witness group may be declared with an ancestor of that class
  (`type_rule: "nearest declarable ancestor"`); every class strictly between the two is named in `not_declarable`
  with its reason and is not declared by the group; `type_code` items (optional) cite an installed instruction of a
  cited routine that loads the real class reference (mov reg, [VMT self cell]).

Fifth-route notes:

The third route accepted a declared field only from the game RTTI (FieldTable, PropInfo field accessor) and no
published property with a method accessor. This route keeps every third-route gate and adds two evidence kinds,
both re-checked against the native image and the accepted ledger at every discover and verify run:

* the third-route evidence kinds (FieldTable published field, PropInfo field accessor) are re-checked too;
* code-evidenced fields (declarations.json `evidence: "code"`): each cited instruction lies inside the accepted
  range of an installed routine (recovery/accepted.json), decodes to a memory access [reg + offset] of exactly the
  field's width, and the routine belongs to the class (an entry of its VMT / dynamic table or an IDR method name of
  the class); the field list of each declared class covers [parent InstanceSize, InstanceSize) with only compiler alignment
  holes (shorter than the next field's alignment, ending at its aligned offset; a tail shorter than 4 bytes);
* published properties with method accessors: every own PropInfo record of the compiled witness equals the native
  one (name, PropType name, Index, Default, NameIndex; field accessors by offset; virtual accessors by VMT offset;
  the stored constant); a method accessor must be bound to an installed body: the native accessor (static code
  address, or the native VMT entry of a virtual accessor) is an accepted ledger entry, and the witness method at the
  same place is either the dep_<VA> boundary naming exactly that address (declared units) or the accepted layer's
  own method compiled to that address (accepted-layer units: project.json function name Class_Method at that VA).

Declared units may declare no methods other than such dep_<VA> accessor boundaries (empty bodies, as the code
layers' dep_<VA> boundaries); fields keep the third-route naming (RTTI name, or F<Property>; code-evidenced fields
carry the name the game's own strings or the evidence give, recorded in declarations.json).
"""
import bisect
import json
import re
import struct

DEP = re.compile(r'\bdep_([0-9A-F]{8})\b')


def require(ok, why):
    if not ok:
        raise ValueError(why)


def ledger(read):
    """Accepted entry VA -> accepted ranges."""
    data = json.loads(read('recovery/accepted.json'))
    return {r['va']: [tuple(x) for x in r['ranges']] for r in data['functions']}


def accepted_names(manifest):
    """VA -> names of the accepted Pascal functions compiled to it (every layer of the manifest)."""
    out = {}
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        for f in layer.get('functions', []):
            out.setdefault(f['va'], set()).add(f['name'])
    return out


def type_name(image, cell):
    try:
        ti = image.u32(cell)
        return image.u8(ti), image.raw(ti + 2, image.u8(ti + 1)).decode('latin1')
    except (ValueError, IndexError, struct.error):
        return None


def bound(target, symbol, kind, accepted, names):
    """A method accessor of the witness is bound to the installed native body at `target`."""
    if target not in accepted or not symbol:
        return False
    if symbol.endswith('.dep_%08X' % target):
        return True
    parts = symbol.split('.')
    return kind == 'accepted-layer' and len(parts) >= 2 and '%s_%s' % (parts[-2], parts[-1]) in names.get(target, ())


def properties(native, image, v, wv, kind, accepted, names):
    """None when every own published property of the witness class equals the native one, else the reason."""
    nt, wt = native.u32(v - 60), image.u32(wv - 60)
    if not nt or not wt:
        return None if not nt and not wt else 'TypeInfo presence'
    nps, wps = native.props(nt), image.props(wt)
    if len(nps) != len(wps):
        return 'own published property count %d != %d' % (len(wps), len(nps))
    for a, b in zip(nps, wps):
        if a[0] != b[0] or a[5:] != b[5:]:
            return 'property %s: name/index/default/nameindex' % a[0]
        ta, tb = type_name(native, a[1]), type_name(image, b[1])
        if ta is None or ta != tb:
            return 'property %s: type %s != %s' % (a[0], tb, ta)
        for i, role in ((2, 'read'), (3, 'write'), (4, 'stored')):
            x, y = a[i], b[i]
            if x >> 24 == 0xFF or x in (0, 1):
                if x != y:
                    return 'property %s: %s accessor %#x != %#x' % (a[0], role, y, x)
            elif x >> 24 == 0xFE:
                if x != y:
                    return 'property %s: %s virtual slot %#x != %#x' % (a[0], role, y, x)
                target = native.u32(v + (x & 0xFFFF))
                symbol = image.publics.get(image.u32(wv + (y & 0xFFFF)))
                if not bound(target, symbol, kind, accepted, names):
                    return 'property %s: %s slot method %s not bound to installed %#x' % (a[0], role, symbol, target)
            else:
                if y >> 24 in (0xFE, 0xFF) or y in (0, 1) or not bound(x, image.publics.get(y), kind, accepted, names):
                    return 'property %s: %s method %s not bound to installed %#x' % (a[0], role, image.publics.get(y), x)
    return None


def _routines(native, meta_class, idr_methods):
    out = {s['address'] for s in meta_class['virtual_methods']} | {d['address'] for d in meta_class['dynamic_methods']}
    return out | idr_methods.get(meta_class['name'], set())


def idr_methods(idr_text):
    out = {}
    for off, cls in re.findall(r'^\s*0001:([0-9A-Fa-f]{8})\s+\w+\.(\w+)\.\w+_[0-9A-Fa-f]{8}\s*$', idr_text, re.M):
        out.setdefault(cls, set()).add(int(off, 16) + 0x401000)
    return out


def declared_fields(read, native, decl, meta, idr_text):
    """Re-check the declarations.json evidence of every declared class; returns the number of checked items."""
    import capstone
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    accepted = ledger(read)
    byvmt = {c['vmt']: c for c in meta['classes']}
    methods = idr_methods(idr_text)
    units = {}
    for unit, cls in re.findall(r'^\s*0001:[0-9A-Fa-f]+\s+(\w+)\.(\w+)\.\w+_[0-9A-Fa-f]{8}\s*$', idr_text, re.M):
        units.setdefault(cls, set()).add(unit)
    checked = 0
    for c in decl['classes']:
        v = int(c['vmt'], 16)
        mc = byvmt[v]
        require(mc['name'] == c['cls'] and native.u32(v - 40) == c['instance_size'], 'Class record: ' + c['cls'])
        parent = byvmt[mc['parent']]
        require(parent['name'] == c['parent'] and parent['size'] == c['parent_instance_size'], 'Parent: ' + c['cls'])
        if c['unit_evidence'] == 'IDR method prefix':  # third-route rule: no RTTI unit, one IDR unit prefix
            require(not mc['unit'] and units.get(c['cls']) == {c['unit']} and not re.match(r'_Unit\d+$', c['unit']),
                    'Unit evidence: ' + c['cls'])
        elif c['unit_evidence'] == 'IDR unit segment':  # sixth route (B1): no TypeInfo, no IDR method prefix
            require(not mc['unit'] and not units.get(c['cls']) and segment_unit(native, v, idr_text) == c['unit'],
                    'Unit evidence: ' + c['cls'])
        elif c['unit_evidence'] == 'detached TypeInfo unit':  # fourteenth route (Q-META10-1 unit, Q-META11-1 fields)
            rec = detached_class_records(native, meta).get(v)
            require(rec is not None and rec[1] == c['unit'], 'Unit evidence: ' + c['cls'])
        elif c['unit_evidence'] == 'IDR segment TypeInfo unit':  # fifteenth route (Q-META12-1)
            require(segment_typeinfo_units(native, meta, idr_text).get(v) == c['unit'], 'Unit evidence: ' + c['cls'])
        elif c['unit_evidence'] in (SIBLING, SIBLING_SEGMENT, PACKAGE, PACKAGE_SEGMENT, GLSCENE):  # 16th/20th/24th route
            require(sibling_units(native, meta, idr_text, decl).get(v) == c['unit'], 'Unit evidence: ' + c['cls'])
        else:
            require(c['unit_evidence'] == 'RTTI unit name' and mc['unit'] == c['unit'], 'Unit evidence: ' + c['cls'])
        pos = c['parent_instance_size']
        detached = c['unit_evidence'] == 'detached TypeInfo unit'
        nprops = (native.props(native.u32(v - 60)) if native.u32(v - 60) else
                  native.props(detached_class_records(native, meta)[v][0]) if detached else [])
        readers = {}
        for p in nprops:
            for acc in (p[2], p[3]):
                if acc >> 24 == 0xFF:
                    readers.setdefault(acc & 0xFFFFFF, set()).add(p[0])
        routines = _routines(native, mc, methods)
        local = unit_routines(idr_text).get(c['unit'].lower(), set())  # sixth route: unit-level routines
        local = local | segment_unit_routines(native, idr_text, c['unit'])  # fifteenth route (Q-META12-1)
        if c['unit_evidence'] in (PACKAGE, PACKAGE_SEGMENT, GLSCENE):  # twentieth route; 24th route (Q-META17-3)
            local = local | package_segment_routines(native, meta, idr_text, decl, c['unit'])
        nit, init, init_cells = native.u32(v - 64), {}, {}
        if nit and native.u8(nit) == 14:  # InitTable: managed field offset -> type name
            for a, _, r in native.record(nit):
                if r.startswith('field_type#'):
                    init[native.u32(a + 4)] = type_name(native, native.u32(a))
                    init_cells[native.u32(a + 4)] = native.u32(a)
        checked += virtual_slots(native, c, v, byvmt, accepted)  # ninth route (V2)
        slots = interface_slots(native, c, v, accepted)  # seventh route (V1): interface slots of the layout
        checked += sum(len(s['methods']) for s in c.get('interfaces', []))
        items = sorted(c['fields'] + slots, key=lambda f: f['offset'])
        layout = [f for f in items if f['evidence'] == 'layout']
        require(len(layout) <= 1, 'More than one layout-only field: ' + c['cls'])
        for i, f in enumerate(items):
            if f['evidence'] == 'layout':
                require((i + 1 == len(items) and c['instance_size'] - (f['offset'] + f['size']) < 4)
                        or (i + 1 < len(items) and items[i + 1]['evidence'] != 'layout'),
                        'Layout-only field not followed by evidence: ' + c['cls'])
        if c.get('block_align'):  # seventh route: own field block aligned to the ancestors' largest field alignment
            pos = block_start(c, decl, byvmt, mc, pos)
        for f in items:
            gap = f['offset'] - pos
            align = f.get('align', min(4, f['size']))  # compiler alignment of the field (8 for a method pointer under $A8)
            require(align in (1, 2, 4, 8) and 0 <= gap < align and f['offset'] % align == 0 or gap == 0,
                    'Field hole before %s.%s' % (c['cls'], f['name']))
            if f['evidence'] == 'PropInfo field accessor':
                require(f['offset'] in readers, 'No PropInfo field accessor: %s.%s' % (c['cls'], f['name']))
                if detached:  # fourteenth route (Q-META11-1): name, PropType and width from the detached record
                    require(detached_prop_field(native, nprops, f), 'Detached PropInfo field: %s.%s' % (c['cls'], f['name']))
            elif f['evidence'] == 'FieldTable':
                require(field_table(native, v).get(f['offset']) == f['name'], 'No FieldTable entry: %s.%s' % (c['cls'], f['name']))
            elif f['evidence'] == 'InitTable' and f['type'].lower().startswith('array of '):  # seventh route (V3)
                dyn = anonymous_dynarray(native, init_cells.get(f['offset']))
                require(dyn is not None and f['size'] == 4 and dyn['element'].lower() == f['type'][9:].strip().lower()
                        and dyn['element_size'] == ORDINAL_SIZE.get(dyn['element'].lower()),
                        'No anonymous dynamic array InitTable entry: %s.%s' % (c['cls'], f['name']))
            elif f['evidence'] == 'InitTable' and f.get('named_dynarray'):  # sixty-fifth route (Q-ANON17-W64-1)
                why = named_dynarray_field(read, native, decl, c, f, init_cells.get(f['offset']))
                require(why is None, 'Named dynamic array %s.%s: %s' % (c['cls'], f['name'], why))
                checked += 1
            elif f['evidence'] == 'InitTable':  # sixth route: a managed field that the native InitTable lists
                tn = init.get(f['offset'])
                require(tn is not None and f['size'] == 4 and (tn[1].lower() == MANAGED.get(f['type'].lower(), '?')
                        or (tn[0] in (11, 15) and tn[1].lower() == f['type'].lower())),  # ninth route: WideString, interfaces
                        'No InitTable entry: %s.%s' % (c['cls'], f['name']))
            elif f['evidence'] == 'IntfTable':  # seventh route (V1): checked by interface_slots
                pass
            elif f['evidence'] == 'accepted layer':  # thirty-fourth route (Q-CORE14-2 alternative, COORDINATOR)
                why = layer_field(read, decl, c, f)
                require(why is None, 'Accepted layer field %s.%s: %s' % (c['cls'], f['name'], why))
                checked += 1
            elif f['evidence'] == 'filler':  # thirty-sixth route (OWNER DECISION 2026-12-07)
                why = filler_field(native, md, accepted, c, f, items, init, routines | local | {
                    acc for p in nprops for acc in (p[2], p[3]) if acc >> 24 not in (0xFE, 0xFF) and acc > 1})
                require(why is None, 'Filler field %s.%s: %s' % (c['cls'], f['name'], why))
                checked += 1
            elif f['evidence'] == 'layout':  # seventh route (V5)
                require(ORDINAL_SIZE.get(f['type'].lower()) == f['size'], 'Layout-only field type: %s.%s' % (c['cls'], f['name']))
                bodies = routines | {acc for p in nprops for acc in (p[2], p[3]) if acc >> 24 not in (0xFE, 0xFF) and acc > 1}
                hits = layout_accesses(native, bodies, accepted, f['offset'], f['size'], md)
                require(not hits, 'Layout-only field %s.%s is accessed at %s' % (c['cls'], f['name'], [hex(h) for h in hits]))
                checked += 1
            else:
                require(f['evidence'] == 'code' and f['code'], 'Unknown field evidence: %s.%s' % (c['cls'], f['name']))
                for item in f['code']:
                    va, routine = int(item['va'], 16), int(item['routine'], 16)
                    kind = item.get('routine_kind', 'method')
                    require(kind in ('method', 'unit routine', 'other class method'), 'Routine kind at %#x' % va)
                    if kind == 'other class method':  # ninth route (V4): a method of another game class
                        other = byvmt.get(int(item['other_vmt'], 16))
                        require(other is not None and other['name'] == item['other_class'] != c['cls']
                                and native.u32(other['vmt'] - 76) == other['vmt']
                                and routine in _routines(native, other, methods) and routine not in routines,
                                'Routine %#x is not a method of %s only' % (routine, item.get('other_class')))
                    else:
                        require(routine in (routines if kind == 'method' else local),
                                'Routine %#x is not a %s of %s' % (routine, kind, c['cls']))
                    require(any(a <= va < b for a, b in accepted.get(routine, ())), 'Not inside an installed routine: %#x' % va)
                    if item.get('kind') == 'dword pair':  # twenty-fourth route (Q-META13-4, owner 2026-12-05, strict)
                        why = dword_pair(native, md, decl, c, f, item, accepted.get(routine, ()))
                        require(why is None, 'Dword pair at %#x (%s.%s): %s' % (va, c['cls'], f['name'], why))
                        checked += 1
                        continue
                    if item.get('kind') == 'indexed element':  # thirty-seventh route (Q-CORE14-3, COORDINATOR 2026-12-07)
                        why = indexed_element(native, md, decl, read, c, f, item, accepted.get(routine, ()))
                        require(why is None, 'Indexed element at %#x (%s.%s): %s' % (va, c['cls'], f['name'], why))
                        checked += 1
                        continue
                    if item.get('kind') == 'int64 argument':  # sixty-seventh route (Q-ANON17-W66-1, COORDINATOR)
                        why = int64_argument67(native, md, decl, read, c, f, item, accepted.get(routine, ()))
                        require(why is None, 'Int64 argument at %#x (%s.%s): %s' % (va, c['cls'], f['name'], why))
                        checked += 1
                        continue
                    require('kind' not in item, 'Unknown code item kind at %#x' % va)
                    ins = next(md.disasm(native.raw(va, 16), va), None)
                    require(ins is not None and ins.mnemonic == item['insn'].split()[0], 'Instruction at %#x' % va)
                    mem = [op for op in ins.operands if op.type == capstone.x86.X86_OP_MEM]
                    width = f.get('element_size', f['size'])  # array fields: element accesses inside the field
                    require(len(mem) == 1 and f['offset'] <= mem[0].mem.disp < f['offset'] + f['size']
                            and (mem[0].mem.disp - f['offset']) % width == 0 and mem[0].mem.index == 0
                            and mem[0].size == width and f['size'] % width == 0, 'Field access at %#x' % va)
                    checked += 1
            if f.get('type_rule') or f.get('native_type'):
                checked += ancestor_type(native, f, c, decl, byvmt, accepted, md)
            pos = f['offset'] + f['size']
        require(0 <= c['instance_size'] - pos < 4, 'Unexplained tail bytes: ' + c['cls'])
    checked += type_stubs68(read, native, decl, meta, idr_text)  # sixty-eighth route (Q-ANON17-W67-2)
    return checked


FILLER_TYPES = {'integer': 4, 'word': 2, 'byte': 1}  # thirty-sixth route: the simplest unmanaged field of each size
FILLER_COMMENT = 'no access in any build; type not evidenced; owner decision 2026-12-07'


def filler_field(native, md, accepted, c, f, items, init, bodies):
    """Thirty-sixth route (OWNER DECISION 2026-12-07): a never-accessed field span declared with the simplest unmanaged
    fields of its exact size. Field f (evidence 'filler') must be an Integer per aligned dword, a Word or Byte for the
    remainders (the greedy choice at its offset within the span of consecutive filler fields that ends at the next
    declared item or at InstanceSize), named FUnknown<OFFSET> (hex), carry the comment FILLER_COMMENT, lie outside
    every InitTable field and be accessed by no instruction (any base register but esp / ebp, any width, any
    displacement inside [offset, offset + size)) of the class's own methods, the unit-level routines of its unit and
    its property accessor bodies. None or the reason."""
    size = FILLER_TYPES.get(f['type'].lower())
    if size is None:
        return 'type %s is not Integer, Word or Byte' % f['type']
    if f['size'] != size or f['offset'] % size:
        return 'size or alignment inconsistent with %s' % f['type']
    if f['name'] != 'FUnknown%X' % f['offset']:
        return 'name is not FUnknown%X' % f['offset']
    if f.get('comment') != FILLER_COMMENT:
        return 'comment differs'
    if any(f['offset'] - 3 <= o < f['offset'] + size for o in init):
        return 'overlaps an InitTable field'
    i = items.index(f)
    end = i
    while end + 1 < len(items) and items[end + 1]['evidence'] == 'filler':
        end += 1
    stop = items[end + 1]['offset'] if end + 1 < len(items) else c['instance_size']
    left = stop - f['offset']
    want = 4 if f['offset'] % 4 == 0 and left >= 4 else 2 if f['offset'] % 2 == 0 and left >= 2 else 1
    if size != want:
        return 'not the simplest field of the span (%d bytes expected)' % want
    hits = layout_accesses(native, bodies, accepted, f['offset'], size, md)
    if hits:
        return 'accessed at %s' % [hex(h) for h in hits]
    return None


SCALAR_SIZES = {'integer': 4, 'cardinal': 4, 'longint': 4, 'longword': 4, 'pointer': 4, 'single': 4, 'word': 2,
                'smallint': 2, 'byte': 1, 'shortint': 1, 'boolean': 1, 'double': 8, 'int64': 8}  # thirty-seventh route


def record_layout(read, decl, name):
    """Thirty-seventh route (Q-CORE14-3): (SizeOf, [(member, offset, size)]) of the record type `name` as the group's
    declaration units declare it, exactly once, in their interface parts: `name = [packed] record ... end;` whose
    members are all of the scalar types of SCALAR_SIZES or of pointer types (`P = ^T`) declared in the same unit (no
    variant part, no nested record). Unpacked members are aligned to their size ($A8), the record to its largest member;
    packed members are not aligned. None when the declaration is missing, repeated or not of that form."""
    found = []
    for path in sorted(p for p in decl['files'] if p.endswith('.pas')):
        text = read(path)
        text = text.decode('latin1') if isinstance(text, bytes) else text
        head = re.split(r'^\s*implementation\b', text, flags=re.I | re.M)[0]
        head = re.sub(r'\{[^}]*\}|\(\*.*?\*\)|//[^\n]*', ' ', head, flags=re.S)
        for m in re.finditer(r'(?<![\w.])%s\s*=\s*(packed\s+)?record\b(.*?)\bend\s*;' % re.escape(name), head, re.I | re.S):
            found.append((bool(m.group(1)), m.group(2), head))
    if len(found) != 1:
        return None
    packed, body, head = found[0]
    members, pos, largest = [], 0, 1
    for statement in body.split(';'):
        statement = statement.strip()
        if not statement:
            continue
        if statement.count(':') != 1 or re.search(r'\b(case|record)\b', statement, re.I):
            return None
        names, typ = [x.strip() for x in statement.split(':')]
        size = SCALAR_SIZES.get(typ.lower())
        if size is None and re.fullmatch(r'\w+', typ) and re.search(r'(?<![\w.])%s\s*=\s*\^\s*\w+\s*;' % re.escape(typ), head, re.I):
            size = 4
        if size is None:
            return None
        for member in names.split(','):
            if not re.fullmatch(r'\w+', member.strip()):
                return None
            align = 1 if packed else min(size, 8)
            pos = (pos + align - 1) // align * align
            members.append((member.strip(), pos, size))
            pos += size
            largest = max(largest, align)
    if not members:
        return None
    return (pos if packed else (pos + largest - 1) // largest * largest), members


SCALAR_ELEMENTS = ('integer', 'cardinal')  # sixty-second route: 4-byte scalar element types (native width)


BEFORE_DESTRUCTION = 0x404954  # thirty-seventh route: System.@BeforeDestruction (returns the instance in eax)


def self_base37(native, md, routine, intervals, reg, va):
    """Thirty-seventh route: self_base (Q-CORE14-1), where a destructor's prologue may call System.@BeforeDestruction
    (0x404954, which returns the instance in eax): when the routine starts with register pushes followed by that call,
    self_base is applied to the routine from the instruction after the call (the installed intervals cut there), so
    the load `mov reg, eax` must follow it before any jump, call or write of eax. Otherwise exactly self_base. None or
    the reason."""
    import capstone
    first = list(md.disasm(native.raw(routine, 32), routine))
    k = 0
    while k < len(first) and first[k].mnemonic == 'push' and first[k].operands[0].type == capstone.x86.X86_OP_REG:
        k += 1
    if k < len(first) and first[k].mnemonic == 'call' and first[k].operands[0].type == capstone.x86.X86_OP_IMM and (
            first[k].operands[0].imm == BEFORE_DESTRUCTION):
        after = first[k].address + first[k].size
        return self_base(native, md, after, [(max(a, after), b) for a, b in intervals if b > after], reg, va)
    return self_base(native, md, routine, intervals, reg, va)


def indexed_element(native, md, decl, read, c, f, item, intervals):
    """Thirty-seventh route (Q-CORE14-3, COORDINATOR 2026-12-07, strict): `item` (kind 'indexed element') cites one
    access [base + index * scale + disp] of the array field f (type `array[...] of T`, f['element_type'] = T): T is a
    record the group declares (record_layout) of size E = f['element_size'] with f['size'] a multiple of E; scale * 2^k
    = E (k >= 0); disp - f's offset lies inside the first element on a declared member boundary, and the access width
    equals that member's size (lea: the boundary only, it accesses nothing); base and index differ and base holds Self
    (self_base37 in the installed routine). None or the reason.
    Sixty-second route (COORDINATOR 2026-12-08, Q-ANON17-W61, strict): T may instead be Integer or Cardinal
    (SCALAR_ELEMENTS) when f's type is `array[lo..hi] of T` with literal bounds, f['size'] = (hi - lo + 1) * 4,
    f['element_size'] = 4 and scale = 4; the displacement is then taken relative to the address of element 0
    (f's offset - lo * 4, the compiler's folded low bound) and must equal it exactly (a whole 4-byte element access);
    no record type is declared for it."""
    import capstone
    X = capstone.x86
    va, routine = int(item['va'], 16), int(item['routine'], 16)
    ins = next(md.disasm(native.raw(va, 16), va), None)
    if ins is None or ins.mnemonic != item['insn'].split()[0]:
        return 'instruction differs'
    mem = [o for o in ins.operands if o.type == X.X86_OP_MEM]
    if len(mem) != 1 or mem[0].mem.index == 0 or mem[0].mem.base == 0 or mem[0].mem.segment != 0:
        return 'not one [base + index * scale + disp] operand'
    m = mem[0].mem
    if m.base == m.index:
        return 'base and index are one register'
    typ = f.get('element_type')
    if not typ or not re.fullmatch(r'array\s*\[[^\]]+\]\s*of\s+%s' % re.escape(typ), f['type'].strip(), re.I):
        return 'the field is not an array of its element type'
    first = f['offset']
    if typ.lower() in SCALAR_ELEMENTS:  # sixty-second route (COORDINATOR 2026-12-08, Q-ANON17-W61): scalar elements
        bounds = re.fullmatch(r'array\s*\[\s*(\d+)\s*\.\.\s*(\d+)\s*\]\s*of\s+\w+', f['type'].strip(), re.I)
        if bounds is None or int(bounds.group(1)) > int(bounds.group(2)):
            return 'the scalar element array has no literal bounds'
        low, high = int(bounds.group(1)), int(bounds.group(2))
        if f['size'] != (high - low + 1) * 4:
            return 'field size differs from its bounds'
        layout = (4, [(typ, 0, 4)])
        first = f['offset'] - low * 4  # address of element 0: the compiler folds the low bound into the displacement
        if m.scale != 4:
            return 'scale %d is not the scalar element size 4' % m.scale
        if ins.mnemonic == 'lea' or mem[0].size != 4:
            return 'not a 4-byte scalar element access'
    else:
        layout = record_layout(read, decl, typ)
    if layout is None:
        return 'element type %s is not a declared record of scalar members' % typ
    size, members = layout
    if f.get('element_size') != size or f['size'] % size:
        return 'element size %d differs or does not divide the field' % size
    k = m.scale
    while k < size:
        k *= 2
    if k != size:
        return 'scale %d * 2^k is not the element size %d' % (m.scale, size)
    rel = m.disp - first
    if not 0 <= rel < size:
        return 'displacement outside the first element of the field'
    member = [x for x in members if x[1] == rel]
    if not member:
        return 'not a declared member boundary (+%d)' % rel
    if ins.mnemonic != 'lea' and mem[0].size != member[0][2]:
        return 'access width %d differs from member %s (%d)' % (mem[0].size, member[0][0], member[0][2])
    why = self_base37(native, md, routine, intervals, m.base, va)
    return None if why is None else 'base register: ' + why


PAIR_TYPES = ('double', 'int64')  # twenty-fourth route (Q-META13-4): the 8-byte field types of the owner decision


def dword_pair(native, md, decl, c, f, item, intervals):
    """Twenty-fourth route (Q-META13-4, owner 2026-12-05, strict form): `item` (kind 'dword pair') cites one copy of the
    8-byte field f as two dwords - the four consecutive instructions item['vas'] of one installed routine (inside its
    accepted `intervals`): mov r1, [S+a]; mov [D+b], r1; mov r2, [S+a+4]; mov [D+b+4], r2 (dword operands without index,
    S <> D, r1 and r2 neither S nor D). item['side'] ('source' or 'destination') is f's side (a or b = f's offset); the
    other side is the declared field item['other_class'].item['other_field'] (not f itself) of 8 bytes, of f's type
    (Double or Int64) and at the other offset, with a real 8-byte access among its own code items (a plain item whose
    memory operand is 8 bytes wide at that field; those items are re-checked with their own class). None or the reason."""
    import capstone
    MEM, REG = capstone.x86.X86_OP_MEM, capstone.x86.X86_OP_REG
    if f['size'] != 8 or f['type'].lower() not in PAIR_TYPES:
        return 'not an 8-byte Double / Int64 field'
    va = int(item['va'], 16)
    vas = [int(x, 16) for x in item.get('vas', [])]
    ins = list(md.disasm(native.raw(va, 64), va))[:4]
    if len(ins) != 4 or [x.address for x in ins] != vas or vas[0] != va:
        return 'item vas are not four consecutive instructions from va'
    if not all(any(a <= x.address and x.address + x.size <= b for a, b in intervals) for x in ins):
        return 'an instruction outside the installed routine'
    if [x.mnemonic for x in ins] != ['mov'] * 4 or any(len(x.operands) != 2 for x in ins):
        return 'not four mov instructions'
    (r1, s1), (d1, t1), (r2, s2), (d2, t2) = [tuple(x.operands) for x in ins]
    if [o.type for o in (r1, s1, d1, t1, r2, s2, d2, t2)] != [REG, MEM, MEM, REG, REG, MEM, MEM, REG]:
        return 'not load / store / load / store'
    if t1.reg != r1.reg or t2.reg != r2.reg:
        return 'the stores do not store the loaded registers'
    mems = (s1, d1, s2, d2)
    if any(m.size != 4 or m.mem.index != 0 or m.mem.segment != 0 or m.mem.base == 0 for m in mems):
        return 'not dword operands [base + displacement]'
    src, dst = s1.mem.base, d1.mem.base
    if s2.mem.base != src or d2.mem.base != dst or {r1.reg, r2.reg} & {src, dst}:
        return 'not one copy through the same base registers'
    if src == dst:  # thirty-fourth route (Q-CORE14-1): one base register only when it holds Self
        why = self_base(native, md, int(item['routine'], 16), intervals, src, va)
        if why is not None:
            return 'one base register for both sides: ' + why
    a, b = s1.mem.disp, d1.mem.disp
    if s2.mem.disp != a + 4 or d2.mem.disp != b + 4:
        return 'the dwords are not adjacent'
    if src == dst and abs(a - b) < 8:  # thirty-fourth route (Q-CORE14-1)
        return 'one base register for both sides: the two 8-byte ranges overlap'
    sides = {'source': (a, b), 'destination': (b, a)}
    if item.get('side') not in sides or sides[item['side']][0] != f['offset']:
        return 'the cited side is not the field'
    other = sides[item['side']][1]
    oc = next((k for k in decl['classes'] if k['cls'] == item.get('other_class')), None)
    of = next((x for x in (oc or {}).get('fields', []) if x['name'] == item.get('other_field')), None)
    if of is None or (oc['cls'], of['name']) == (c['cls'], f['name']) or of['size'] != 8 or of['offset'] != other \
            or of['type'].lower() != f['type'].lower() or of['evidence'] != 'code':
        return 'the other side is no other declared 8-byte field of the same type'
    if src == dst and oc['cls'] != c['cls']:  # thirty-fourth route (Q-CORE14-1)
        return 'one base register for both sides: the other side is a field of another class'
    for it in of['code']:
        if 'kind' in it:
            continue
        x = next(md.disasm(native.raw(int(it['va'], 16), 16), int(it['va'], 16)), None)
        mem = [o for o in x.operands if o.type == MEM] if x else []
        if len(mem) == 1 and mem[0].size == 8 and mem[0].mem.disp == of['offset'] and mem[0].mem.index == 0:
            return None
    return 'the other side has no real 8-byte access'


def layer_class(text, cls):
    """Thirty-fourth route: (parent, [(field name, field type)]) of the declaration `cls = class(Parent)` in the interface
    part of a Pascal unit text (comments and parenthesised parameter lists removed; method, property and directive
    statements skipped; `a, b: T` gives two fields); None when the unit does not declare the class."""
    head = re.split(r'^\s*implementation\b', text, flags=re.I | re.M)[0]
    head = re.sub(r'\{[^}]*\}|\(\*.*?\*\)|//[^\n]*', ' ', head, flags=re.S)
    m = re.search(r'^\s*%s\s*=\s*class\s*\(\s*(\w+)\s*\)(.*?)^\s*end\s*;' % re.escape(cls), head, re.I | re.M | re.S)
    if not m:
        return None
    out = []
    for st in re.sub(r'\([^()]*\)', ' ', m.group(2)).split(';'):
        st = ' '.join(st.split())
        while True:
            k = re.match(r'(private|protected|public|published)\b\s*', st, re.I)
            if not k:
                break
            st = st[k.end():]
        if not st or re.match(r'(procedure|function|property|constructor|destructor|class)\b', st, re.I):
            continue
        fm = re.fullmatch(r'(\w+(?:\s*,\s*\w+)*)\s*:\s*(.+)', st)
        if fm:
            out += [(n.strip(), fm.group(2).strip()) for n in fm.group(1).split(',')]
    return m.group(1), out


def layer_field(read, decl, c, f):
    """Thirty-fourth route (Q-CORE14-2 alternative, COORDINATOR 2026-12-07): field f of the declared class c (evidence
    'accepted layer') is named and typed by the declaration of the same class in a unit of an accepted game code
    layer that declarations.json names under accepted_layers (L1, selectable; its own witness group compiles that
    class): f['layer'] is that layer, f['layer_unit'] its source file of the class's evidenced unit, pinned by the
    layer's manifest sources (SHA-256), and the layer declares the class with c's parent and exactly c's field list
    (names and types in declaration order, which the coverage and the other fields' evidence place at their
    offsets). None or the reason."""
    import hashlib
    manifest = json.loads(read('decomp/recovered/project.json'))
    index = json.loads(read('decomp/recovered/project-manifest.json'))
    if f.get('layer') not in selectable_layers(decl, manifest, index):
        return 'not a selectable accepted layer (accepted_layers)'
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    layer = next(x for x in layers if str(x.get('source_directory', 'pascal')) == f['layer'])
    path = f.get('layer_unit', '')
    pins = {'decomp/recovered/' + s['path']: s['sha256'] for s in layer.get('sources', [])}
    if not path.startswith('decomp/recovered/%s/' % f['layer']) or pins.get(path) is None:
        return 'the unit is no source of the layer'
    data = read(path)
    if hashlib.sha256(data).hexdigest() != pins[path]:
        return 'the unit differs from the layer pin'
    if path.rsplit('/', 1)[-1][:-4].lower() != c['unit'].lower():
        return 'the unit is not the class unit'
    got = layer_class(data.decode('latin1'), c['cls'])
    if got is None:
        return 'the layer unit does not declare the class'
    mine = [(x['name'].lower(), x['type'].lower()) for x in sorted(c['fields'], key=lambda x: x['offset'])]
    if got[0].lower() != c['parent'].lower() or [(a.lower(), b.lower()) for a, b in got[1]] != mine:
        return 'the layer declaration differs (parent or field list)'
    if (f['name'].lower(), f['type'].lower()) not in mine:
        return 'not a field of the class'
    return None


def self_base(native, md, routine, intervals, reg, va):
    """Thirty-fourth route (Q-CORE14-1): None when the base register `reg` holds Self at `va` in the installed routine
    `routine` (eax = Self on entry, register calling convention): reg is callee-saved (ebx, esi, edi), the routine's
    prologue (its instructions before the first jump, call or return) loads it with `mov reg, eax` and writes eax
    nowhere before that, and no other instruction of the routine's installed intervals (each decoded up to its last
    ret) writes reg except the pops of an epilogue (pop / add esp / ret only up to the ret) and the pushes; `va` lies
    after the load. Else the reason."""
    import capstone
    X = capstone.x86
    if reg not in (X.X86_REG_EBX, X.X86_REG_ESI, X.X86_REG_EDI):
        return 'not a callee-saved register'
    if not any(a <= routine < b for a, b in intervals):
        return 'the routine is not installed'
    ins = []
    for a, b in sorted(intervals):  # each installed interval up to its last ret (data after it is not code)
        part = list(md.disasm(native.raw(a, b - a), a))
        rets = [k for k, x in enumerate(part) if x.mnemonic == 'ret']
        ins += part[:rets[-1] + 1] if rets else part
    ins = [x for x in ins if x.address >= routine]
    if not ins or ins[0].address != routine:
        return 'the routine does not decode from its start'
    load, eax = None, False
    for k, x in enumerate(ins):
        if x.group(capstone.CS_GRP_JUMP) or x.group(capstone.CS_GRP_CALL) or x.group(capstone.CS_GRP_RET):
            break
        w = x.regs_access()[1]
        if x.mnemonic == 'mov' and len(x.operands) == 2 and x.operands[0].type == X.X86_OP_REG \
                and x.operands[0].reg == reg and x.operands[1].type == X.X86_OP_REG \
                and x.operands[1].reg == X.X86_REG_EAX:
            load = k
            break
        if X.X86_REG_EAX in w or reg in w:
            eax = True
    if load is None or eax:
        return 'no prologue load mov %s, eax' % md.reg_name(reg)
    if not ins[load].address < va:
        return 'the copy precedes the load'
    for k, x in enumerate(ins):
        if k == load or reg not in x.regs_access()[1] or x.mnemonic == 'push':
            continue
        tail = ins[k:]
        end = next((j for j, y in enumerate(tail) if y.mnemonic not in ('pop', 'add')), None)
        if x.mnemonic == 'pop' and end is not None and tail[end].mnemonic == 'ret' \
                and all(y.mnemonic == 'pop' or (y.operands[0].type == X.X86_OP_REG
                        and y.operands[0].reg == X.X86_REG_ESP) for y in tail[:end]):
            continue
        return 'another write of %s at %#x' % (md.reg_name(reg), x.address)
    return None


def self_base67(native, md, routine, intervals, reg, va):
    """Sixty-seventh route (ANON17, rule-extension log Q-ANON17-W67-1): self_base (thirty-fourth route, Q-CORE14-1)
    whose epilogue also admits the frame restore `mov esp, ebp` between the pops and the ret (the standard Delphi
    frame epilogue `pop ebx; mov esp, ebp; pop ebp; ret`); it writes esp only, so the Self register's single load is
    still the only other write. Used by the int64 argument form only. Original text: Thirty-fourth route (Q-CORE14-1): None when the base register `reg` holds Self at `va` in the installed routine
    `routine` (eax = Self on entry, register calling convention): reg is callee-saved (ebx, esi, edi), the routine's
    prologue (its instructions before the first jump, call or return) loads it with `mov reg, eax` and writes eax
    nowhere before that, and no other instruction of the routine's installed intervals (each decoded up to its last
    ret) writes reg except the pops of an epilogue (pop / add esp / ret only up to the ret) and the pushes; `va` lies
    after the load. Else the reason."""
    import capstone
    X = capstone.x86
    if reg not in (X.X86_REG_EBX, X.X86_REG_ESI, X.X86_REG_EDI):
        return 'not a callee-saved register'
    if not any(a <= routine < b for a, b in intervals):
        return 'the routine is not installed'
    ins = []
    for a, b in sorted(intervals):  # each installed interval up to its last ret (data after it is not code)
        part = list(md.disasm(native.raw(a, b - a), a))
        rets = [k for k, x in enumerate(part) if x.mnemonic == 'ret']
        ins += part[:rets[-1] + 1] if rets else part
    ins = [x for x in ins if x.address >= routine]
    if not ins or ins[0].address != routine:
        return 'the routine does not decode from its start'
    load, eax = None, False
    for k, x in enumerate(ins):
        if x.group(capstone.CS_GRP_JUMP) or x.group(capstone.CS_GRP_CALL) or x.group(capstone.CS_GRP_RET):
            break
        w = x.regs_access()[1]
        if x.mnemonic == 'mov' and len(x.operands) == 2 and x.operands[0].type == X.X86_OP_REG \
                and x.operands[0].reg == reg and x.operands[1].type == X.X86_OP_REG \
                and x.operands[1].reg == X.X86_REG_EAX:
            load = k
            break
        if X.X86_REG_EAX in w or reg in w:
            eax = True
    if load is None or eax:
        return 'no prologue load mov %s, eax' % md.reg_name(reg)
    if not ins[load].address < va:
        return 'the copy precedes the load'
    for k, x in enumerate(ins):
        if k == load or reg not in x.regs_access()[1] or x.mnemonic == 'push':
            continue
        tail = ins[k:]
        fr = lambda y: y.mnemonic == 'mov' and len(y.operands) == 2 and y.operands[0].type == X.X86_OP_REG \
            and y.operands[0].reg == X.X86_REG_ESP and y.operands[1].type == X.X86_OP_REG \
            and y.operands[1].reg == X.X86_REG_EBP
        end = next((j for j, y in enumerate(tail) if y.mnemonic not in ('pop', 'add') and not fr(y)), None)
        if x.mnemonic == 'pop' and end is not None and tail[end].mnemonic == 'ret' \
                and all(y.mnemonic == 'pop' or fr(y) or (y.operands[0].type == X.X86_OP_REG
                        and y.operands[0].reg == X.X86_REG_ESP) for y in tail[:end]):
            continue
        return 'another write of %s at %#x' % (md.reg_name(reg), x.address)
    return None


def prop_type_size(native, cell):
    """Field width of a PropType (PPTypeInfo cell): ordinal/enumeration/set/char by OrdType, float by FloatType,
    4 for strings, classes and other 32-bit references, 8 for method pointers and Int64; None when unknown."""
    t = native.u32(cell)
    k = native.u8(t)
    p = t + 2 + native.u8(t + 1)
    if k in (1, 2, 3, 6, 9):
        return {0: 1, 1: 1, 2: 2, 3: 2, 4: 4, 5: 4}.get(native.u8(p))
    if k == 4:
        return {0: 4, 1: 8, 2: 10, 3: 8, 4: 8}.get(native.u8(p))
    return {7: 4, 10: 4, 11: 4, 15: 4, 17: 4, 8: 8, 16: 8}.get(k)


def detached_prop_field(native, nprops, f):
    """Fourteenth route (Q-META11-1): a field of a class whose unit comes from its detached class TypeInfo is evidenced
    by that record's own PropInfo when exactly one published property reads or writes the field (field accessor at the
    field's offset), the field is named F<Property>, its declared type is the PropType's type name and its size is the
    PropType's width."""
    hits = [p for p in nprops if any(a >> 24 == 0xFF and a & 0xFFFFFF == f['offset'] for a in (p[2], p[3]))]
    if len({p[0] for p in hits}) != 1:
        return False
    name, cell = hits[0][0], hits[0][1]
    tname = native.sstr(native.u32(cell) + 1)
    return (f['name'] == 'F' + name and f['type'].lower() == tname.lower()
            and prop_type_size(native, cell) == f['size'])


MANAGED = {'string': 'string', 'ansistring': 'string'}
ORDINAL_SIZE = {'byte': 1, 'shortint': 1, 'boolean': 1, 'word': 2, 'smallint': 2, 'integer': 4, 'cardinal': 4,
                'longint': 4, 'longword': 4}


def block_start(c, decl, byvmt, mc, pos):
    """Seventh route: offset of the first own field when Delphi 7 aligns a class's own field block to the largest
    field alignment of its ancestors (8 under $A8 when an ancestor has a method pointer field): the named ancestor
    is in the native parent chain and its declarations.json entry has a field of alignment 8; the parent
    InstanceSize is not a multiple of 8 (else nothing changes). The witness compile re-checks the layout
    (InstanceSize, PropInfo field offsets)."""
    ba = c['block_align']
    chain, p = [], mc['parent']
    while p in byvmt:
        chain.append(byvmt[p]['name'])
        p = byvmt[p]['parent']
    if ba.get('library_unit'):  # sixty-fifth route (Q-ANON17-W65-1): a library ancestor, layout from the compiled library
        import witness
        native_size = [byvmt[v]['size'] for v in byvmt if byvmt[v]['name'] == ba.get('ancestor')
                       and byvmt[v]['name'] in chain]
        require(ba.get('align') == 8 and ba.get('ancestor') in chain and len(set(native_size)) == 1
                and not any(x['cls'] == ba['ancestor'] for x in decl['classes']) and pos % 8,
                'Block alignment of %s' % c['cls'])
        size, start = witness.library_block(ba['library_unit'], ba['ancestor'])
        require(size == native_size[0] and start == (pos + 7) // 8 * 8 and size <= pos,
                'Library block alignment of %s: %s.%s compiles to InstanceSize %#x, block start %#x'
                % (c['cls'], ba['library_unit'], ba['ancestor'], size, start))
        return start
    anc = [x for x in decl['classes'] if x['cls'] == ba.get('ancestor')]
    require(ba.get('align') == 8 and ba.get('ancestor') in chain and len(anc) == 1
            and any(f.get('align') == 8 for f in anc[0]['fields']) and pos % 8,
            'Block alignment of %s' % c['cls'])
    return (pos + 7) // 8 * 8


def named_dynarray(image, cell):
    """Sixty-fifth route (Q-ANON17-W64-1): the named tkDynArray TypeInfo at the PPTypeInfo `cell` (its own TypeInfo
    cell, a name that is an identifier): dict(name, ti, length (bytes up to the end of DynUnitName), element_size,
    el_type, var_type, el_type2, unit), else None."""
    try:
        ti = image.u32(cell)
        n = image.u8(ti + 1)
        name = image.raw(ti + 2, n).decode('latin1')
        p = ti + 2 + n
        if image.u8(ti) != 17 or not re.fullmatch(r'[A-Za-z_]\w*', name) or image.u32(ti - 4) != ti:
            return None
        un = image.u8(p + 16)
        return dict(name=name, ti=ti, length=p + 17 + un - ti, element_size=image.u32(p), el_type=image.u32(p + 4),
                    var_type=image.u32(p + 8), el_type2=image.u32(p + 12),
                    unit=image.raw(p + 17, un).decode('latin1'))
    except (ValueError, IndexError, struct.error, TypeError):
        return None


def named_dynarray_equal(native, ncell, image, wcell):
    """Sixty-fifth route (Q-ANON17-W64-1): None when the witness compile's named tkDynArray TypeInfo at `wcell` equals
    the native one at `ncell` byte for byte (kind, name, elSize, elType, varType, elType2, DynUnitName) and both
    elements are unmanaged (elType and elType2 nil); else the reason."""
    nn, wn = named_dynarray(native, ncell), named_dynarray(image, wcell)
    if nn is None or wn is None:
        return 'not a named tkDynArray on both sides'
    if nn['el_type'] or nn['el_type2'] or wn['el_type'] or wn['el_type2']:
        return 'managed element'
    if nn['length'] != wn['length'] or native.raw(nn['ti'], nn['length']) != image.raw(wn['ti'], wn['length']):
        return 'TypeInfo differs (%s / %s)' % (native.raw(nn['ti'], nn['length']).hex(), image.raw(wn['ti'], wn['length']).hex())
    return None


def named_dynarray_field(read, native, decl, c, f, cell):
    """Sixty-fifth route (Q-ANON17-W64-1, COORDINATOR 2026-12-08): an InitTable field (`named_dynarray`: true) typed
    with a NAMED dynamic array. The native InitTable lists a tkDynArray TypeInfo at the field offset whose name is the
    field type, whose element is unmanaged (elType and elType2 nil) and whose DynUnitName is the class's unit; the
    unit's declaration file declares, in its interface part, exactly once `<Type> = array of <Element>;` and
    `<Element> = [packed] record ... end;` (a real record). The witness compile's TypeInfo must equal the native one
    byte for byte (name, elSize, elType, varType, elType2, DynUnitName; discover.compare). None or the reason."""
    nd = named_dynarray(native, cell) if cell else None
    if nd is None:
        return 'no named tkDynArray InitTable entry at %#x' % f['offset']
    if f['size'] != 4 or nd['name'].lower() != f['type'].lower():
        return 'type %s differs from the native %s' % (f['type'], nd['name'])
    if nd['el_type'] or nd['el_type2']:
        return 'managed element'
    if nd['unit'].lower() != c['unit'].lower():
        return 'DynUnitName %s is not the unit %s' % (nd['unit'], c['unit'])
    path = next((p for p in decl['files'] if p.endswith('/%s.pas' % c['unit'])), None)
    if path is None:
        return 'no declaration file of %s' % c['unit']
    text = read(path)
    text = text.decode('latin1') if isinstance(text, bytes) else text
    head = re.split(r'^\s*implementation\b', text, flags=re.I | re.M)[0]
    head = re.sub(r'\{[^}]*\}|\(\*.*?\*\)|//[^\n]*', ' ', head, flags=re.S)
    arr = re.findall(r'(?<![\w.])%s\s*=\s*array\s+of\s+(\w+)\s*;' % re.escape(nd['name']), head, re.I)
    if len(arr) != 1:
        return 'no single declaration %s = array of <Element>' % nd['name']
    if len(re.findall(r'(?<![\w.])%s\s*=\s*(packed\s+)?record\b' % re.escape(arr[0]), head, re.I)) != 1:
        return 'the element %s is not a record declared once' % arr[0]
    return None


def anonymous_dynarray(image, cell):
    """Seventh route (V3): element type of an anonymous tkDynArray TypeInfo at the PPTypeInfo `cell`, else None."""
    try:
        ti = image.u32(cell)
        name = image.raw(ti + 2, image.u8(ti + 1)).decode('latin1')
        p = ti + 2 + image.u8(ti + 1)
        if image.u8(ti) != 17 or not re.fullmatch(r'\.\d+', name) or image.u32(ti - 4) != ti:
            return None
        el2 = image.u32(p + 12)
        el = type_name(image, el2) if el2 else None
        unit = image.raw(p + 17, image.u8(p + 16)).decode('latin1')
        return dict(name=name, element_size=image.u32(p), element=el[1] if el else '?', element_kind=el[0] if el else None,
                    var_type=image.u32(p + 8), managed=image.u32(p + 4), unit=unit)
    except (ValueError, IndexError, struct.error, TypeError):
        return None


def selectable_layers(decl, manifest, index):
    """Twenty-third route (L1, Q-META17-2): source directories of the accepted game code layers that declarations.json
    names under `accepted_layers`; each entry is a game template-bodies layer of the project manifest and pins that
    layer's manifest bundle file (the same pin that `accepted_units` entries carry). Raises on any other entry."""
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    bundle = [r['path'] for r in [index['pascal'], *index['pascal_layers']]]
    dirs = [str(x.get('source_directory', 'pascal')) for x in layers]
    out = set()
    for a in decl.get('accepted_layers', []):
        require(a['layer'].startswith('pascal-game-template-bodies-') and a['layer'] in dirs
                and a['pin'] == 'decomp/recovered/' + bundle[dirs.index(a['layer'])]
                and a['layer'] not in out, 'Selectable layer: %s' % a['layer'])
        out.add(a['layer'])
    return out


def static_binding(native, it, k, va, binding):
    """Twenty-seventh route (V3c, Q-META19-3), native side of a selected anonymous static-array InitTable pointer: entry
    k of the native InitTable record `it` is at va, its relocated cell is the binding target, the target is the self
    cell of an anonymous tkArray TypeInfo whose shape and name the binding item states, a named element is the unique
    TypeInfo of its name, and the entries of the record that share the cell are exactly the binding's `shared`.
    Returns None or the reason."""
    import witness as WT
    f = {r: a for a, _, r in native.record(it) or ()}
    cells = {int(r.split('#')[1]): native.u32(a) for r, a in f.items() if r.startswith('field_type#')}
    group = sorted(i for i, c in cells.items() if c == cells[k]) if k in cells else None
    target = binding.get('target')
    if f.get('field_type#%d' % k) != va or va not in native.reloc or native.u32(va) != target:
        return 'entry %d is not the bound relocated cell' % k
    shape = WT.static_array(native, target)
    if shape is None or native.u32(target) != target + 4:
        return 'target %#x is no self cell of an anonymous static-array TypeInfo' % (target or 0)
    ti = native.u32(target)
    name = native.raw(ti + 2, native.u8(ti + 1)).decode('latin1')
    el = native.u32(ti + 2 + native.u8(ti + 1) + 8)
    ref = WT.type_ref(native, el)
    if ref is not None:
        if getattr(native, 'typeinfo_cells_cache', None) is None:
            native.typeinfo_cells_cache = native.typeinfo_cells()
        if native.typeinfo_cells_cache.get(ref, []) != [native.u32(el)] or native.u32(el) != el + 4:
            return 'element %s is not the unique TypeInfo of its name' % (ref,)
    if binding.get('item') != '%s (%s)' % (shape, name):
        return 'binding item differs from the native TypeInfo'
    if 'shared' not in binding or group != binding['shared']:
        return 'native entries sharing the cell differ from the binding'
    return None


def anonymous_binding(native, it, k, va, binding):
    """Twenty-third route (V3b), native side of a selected anonymous InitTable pointer: entry k of the native InitTable
    record `it` is at va, its relocated cell is the binding target, the target is the self cell of an anonymous
    tkDynArray TypeInfo whose element and name the binding item states, and the entries of the record that share the
    cell are exactly the binding's `shared`. Returns None or the reason. Twenty-seventh route (V3c): a binding of
    an anonymous static array is checked by static_binding."""
    if binding.get('item', '').startswith('anonymous static array '):  # twenty-seventh route (V3c, Q-META19-3)
        return static_binding(native, it, k, va, binding)
    f = {r: a for a, _, r in native.record(it) or ()}
    cells = {int(r.split('#')[1]): native.u32(a) for r, a in f.items() if r.startswith('field_type#')}
    group = sorted(i for i, c in cells.items() if c == cells[k]) if k in cells else None
    target = binding.get('target')
    if f.get('field_type#%d' % k) != va or va not in native.reloc or native.u32(va) != target:
        return 'entry %d is not the bound relocated cell' % k
    nd = anonymous_dynarray(native, target)
    if nd is None or native.u32(target) != target + 4:
        return 'target %#x is no self cell of an anonymous dynamic-array TypeInfo' % (target or 0)
    if binding.get('item') != 'anonymous dynamic array of %s (%s)' % (nd['element'], nd['name']):
        return 'binding item differs from the native TypeInfo'
    if 'shared' not in binding or group != binding['shared']:
        return 'native entries sharing the cell differ from the binding'
    return None


def layout_accesses(native, routines, accepted, off, size, md):
    """Seventh route (V5): instructions of the installed routines with a memory displacement inside [off, off+size)
    (any base register but esp/ebp, any width)."""
    import capstone
    hits = []
    for routine in sorted(routines):
        for a, b in accepted.get(routine, ()):
            if a != routine:
                continue
            for ins in md.disasm(native.raw(a, b - a), a):
                for op in ins.operands:
                    if op.type == capstone.x86.X86_OP_MEM and op.mem.base not in (
                            0, capstone.x86.X86_REG_ESP, capstone.x86.X86_REG_EBP) and off <= op.mem.disp < off + size:
                        hits.append(ins.address)
    return hits


def thunk_body(image, t, vmt):
    """(kind, body, IOffset) of an interface vtable thunk: static (add [esp+4]/eax, -IOffset; jmp body) or virtual
    dispatch (add eax, -IOffset; push eax; mov eax, [eax]; mov eax, [eax+slot]; xchg [esp], eax; ret) resolved
    through the class's own VMT `vmt`."""
    try:
        raw = image.raw(t, 24)
    except (ValueError, IndexError, struct.error):
        return None, None, None
    if raw[:4] == b'\x83\x44\x24\x04' and raw[5] == 0xE9:
        return 'static', (t + 10 + struct.unpack('<i', raw[6:10])[0]) & 0xFFFFFFFF, -struct.unpack('<b', raw[4:5])[0]
    if raw[:2] == b'\x83\xC0' and raw[3] == 0xE9:
        return 'static', (t + 8 + struct.unpack('<i', raw[4:8])[0]) & 0xFFFFFFFF, -struct.unpack('<b', raw[2:3])[0]
    if raw[:2] == b'\x83\xC0' and raw[3:7] == b'\x50\x8b\x00\x8b' and raw[7] in (0x40, 0x80):
        slot = raw[8] if raw[7] == 0x40 else struct.unpack('<I', raw[8:12])[0]
        tail = raw[9:13] if raw[7] == 0x40 else raw[12:16]
        if tail == b'\x87\x04\x24\xc3':
            return 'virtual', image.u32(vmt + slot), -struct.unpack('<b', raw[2:3])[0]
    return None, None, None


def interface_slots(native, c, v, accepted):
    """Seventh route (V1): the declared interface slots of a class, checked against its native IntfTable; returns
    them as 4-byte layout items (evidence 'IntfTable')."""
    decl = c.get('interfaces', [])
    if not decl:
        return []
    nit = native.u32(v - 72)
    require(nit and native.u32(nit) == len(decl), 'Interface entries: ' + c['cls'])
    end = nit
    for i, s in reversed(list(enumerate(decl))):
        e = nit + 4 + 28 * i
        vt, io = native.u32(e + 16), native.u32(e + 20)
        require(io == s['offset'] and vt + 4 * len(s['methods']) == end, 'Interface slot/vtable: %s %s' % (c['cls'], s['interface']))
        end = vt
        for k, m in enumerate(s['methods']):
            kind, body, adj = thunk_body(native, native.u32(vt + 4 * k), v)
            require(kind == m['native'] and adj == io and body == int(m['dep'], 16) and body in accepted,
                    'Interface method %s.%s is not bound to installed %s' % (s['interface'], m['method'], m['dep']))
    return [dict(name=s['interface'], offset=s['offset'], size=4, evidence='IntfTable') for s in decl]


def interface_methods(native, image, v, wv, accepted):
    """Seventh route (V1): None when every witness interface vtable thunk jumps to the dep_<VA> boundary of the body
    the native thunk of the same slot reaches (static target or the class's own VMT entry), else the reason."""
    nit, wit = native.u32(v - 72), image.u32(wv - 72)
    if not nit or not wit:
        return None if not nit and not wit else 'IntfTable presence'
    if native.u32(nit) != image.u32(wit):
        return 'interface count'
    for i in range(native.u32(nit)):
        nvt, wvt = native.u32(nit + 4 + 28 * i + 16), image.u32(wit + 4 + 28 * i + 16)
        nend = native.u32(nit + 4 + 28 * (i + 1) + 16) if i + 1 < native.u32(nit) else nit
        wend = image.u32(wit + 4 + 28 * (i + 1) + 16) if i + 1 < image.u32(wit) else wit
        if (nend - nvt) != (wend - wvt) or nend <= nvt:
            return 'interface %d: vtable length' % i
        for k in range((nend - nvt) // 4):
            kind, body, _ = thunk_body(native, native.u32(nvt + 4 * k), v)
            wkind, wbody, _ = thunk_body(image, image.u32(wvt + 4 * k), wv)
            if kind is None or body not in accepted or wkind != 'static':
                return 'interface %d slot %d: thunk' % (i, k)
            if not str(image.publics.get(wbody, '')).endswith('.dep_%08X' % body):
                return 'interface %d slot %d: %s is not dep_%08X' % (i, k, image.publics.get(wbody), body)
    return None
_SYMS = {}


def _symbols(idr_text):
    if idr_text not in _SYMS:
        _SYMS.clear()
        _SYMS[idr_text] = sorted((int(a, 16) + 0x401000, s)
                                 for a, s in re.findall(r'^\s*0001:([0-9A-Fa-f]{8})\s+(\S+)\s*$', idr_text, re.M))
    return _SYMS[idr_text]


def segment_unit(native, v, idr_text):
    """B1: the IDR unit whose code segment holds the VMT of a class without TypeInfo (None when not evidenced)."""
    syms = _symbols(idr_text)
    vas = [a for a, _ in syms]
    if native.u32(v - 76) != v or native.u32(v - 60):
        return None
    i = bisect.bisect_right(vas, v - 76)
    if i == 0 or i >= len(syms):
        return None
    unit = syms[i][1].split('.')[0]
    before = syms[i - 1][1]
    if re.match(r'_Unit\d+$', unit) or not (before.split('.')[0] == unit
                                             or re.search(r'\.(Initialization|Finalization)_[0-9A-F]{8}$', before)):
        return None
    return unit


def _placed(syms, vas, item):
    """B1 placement of an item (VMT block or TypeInfo self cell): the IDR unit of the symbol right after it when the
    symbol right before it is of the same unit or the preceding unit's Initialization/Finalization, else None."""
    i = bisect.bisect_right(vas, item)
    if i == 0 or i >= len(syms):
        return None
    unit = syms[i][1].split('.')[0]
    before = syms[i - 1][1]
    if not (before.split('.')[0] == unit or re.search(r'\.(Initialization|Finalization)_[0-9A-F]{8}$', before)):
        return None
    return unit


def typeinfo_unit(native, ti):
    """Fifteenth route: the unit name a TypeInfo record carries - tkClass UnitName and tkEnumeration EnumUnitName (the
    `unit_name` field of Image.record), tkDynArray DynUnitName, tkInterface IntfUnit - else None."""
    try:
        k, n = native.u8(ti), native.u8(ti + 1)
        p = ti + 2 + n
        if k in (3, 7):
            a = [a for a, _, r in native.record(ti) or () if r == 'unit_name']
            unit = native.sstr(a[0]) if len(a) == 1 else None
        elif k == 17:  # elSize, elType, varType, elType2, DynUnitName
            unit = native.sstr(p + 16)
        elif k == 18:  # IntfParent, IntfFlags, Guid, IntfUnit
            unit = native.sstr(p + 21)
        else:
            return None
    except (ValueError, IndexError, struct.error, TypeError):
        return None
    return unit if unit and re.match(r'[A-Za-z_]\w*$', unit) else None


_TISEG = {}


def segment_typeinfo_units(native, meta, idr_text):
    """Fifteenth route (Q-META12-1, coordinator decision under the standing owner rule of 2026-12-04 17:00; extends
    the B1 IDR unit segment rule and the TypeInfo unit evidence of Q-META10-1): VMT -> unit name for a class whose VMT
    lies in an unnamed IDR unit segment `_UnitNNN`. Conditions, all re-checked against the native image and the IDR map:
      * the VMT self cell holds the VMT, vmtTypeInfo is nil, the metadata has no RTTI unit and no detached class
        TypeInfo names the VMT (those classes keep their earlier evidence);
      * the VMT block is placed (B1 check of segment_unit) in an IDR segment whose unit is `_UnitNNN`, and every IDR
        method prefix of the class name is that same `_UnitNNN`;
      * the TypeInfo records of the image (relocated self cell, named or anonymous `.N`) whose self cell is placed by
        the same B1 check in that segment carry a unit name (tkClass, tkEnumeration, tkDynArray, tkInterface): at
        least one does, and all of them carry the same identifier U;
      * U is not the unit of any named IDR segment or IDR symbol (one unit occurs once in an image).
    The unit name is the compiler's own record of the unit that emitted those TypeInfo records into its code
    segment; Delphi lays out each unit's code (type information, VMTs, routines) contiguously."""
    key = (id(native), len(idr_text))
    if key in _TISEG:
        return _TISEG[key]
    syms = _symbols(idr_text)
    vas = [a for a, _ in syms]
    names = segment_typeinfo_names(native, idr_text)
    prefixes = {}
    for unit, cls in re.findall(r'^\s*0001:[0-9A-Fa-f]+\s+(\w+)\.(\w+)\.\w+_[0-9A-Fa-f]{8}\s*$', idr_text, re.M):
        prefixes.setdefault(cls, set()).add(unit)
    detached = detached_class_units(native, meta)
    out = {}
    for c in meta['classes']:
        v = c['vmt']
        if c['unit'] or v in detached or native.u32(v - 76) != v or native.u32(v - 60):
            continue
        seg = _placed(syms, vas, v - 76)
        if seg in names and prefixes.get(c['name'], {seg}) <= {seg}:
            out[v] = names[seg]
    _TISEG[key] = out
    return out


def segment_typeinfo_names(native, idr_text):
    """Fifteenth route (Q-META12-1): unnamed IDR segment `_UnitNNN` -> the one unit name U that every unit-named
    TypeInfo record placed in it (B1 placement of its self cell) carries, when U is no named IDR unit."""
    key = ('names', id(native), len(idr_text))
    if key in _TISEG:
        return _TISEG[key]
    syms = _symbols(idr_text)
    vas = [a for a, _ in syms]
    named = {s.split('.')[0].lower() for _, s in syms if not re.match(r'_Unit\d+$', s.split('.')[0])}
    seg_units = {}
    for c in native.reloc:
        if not (native.code(c) and c + 8 < native.hi and native.u32(c) == c + 4):
            continue
        ti = c + 4
        try:
            name = native.raw(ti + 2, native.u8(ti + 1))
        except (ValueError, IndexError):
            continue
        if not (re.match(rb'[A-Za-z_]\w*$', name) or re.match(rb'\.\d+$', name)) or native.u8(ti) > 21:
            continue
        unit = typeinfo_unit(native, ti)
        seg = _placed(syms, vas, c) if unit else None
        if seg and re.match(r'_Unit\d+$', seg):
            seg_units.setdefault(seg, set()).add(unit)
    out = {seg: next(iter(us)) for seg, us in seg_units.items() if len(us) == 1 and next(iter(us)).lower() not in named}
    _TISEG[key] = out
    return out


def segment_unit_routines(native, idr_text, unit):
    """Fifteenth route (Q-META12-1): the IDR unit-level routines (`_UnitNNN.Name_XXXXXXXX`, no class part, at exactly
    that address) of the unnamed segments whose TypeInfo records name `unit` - the unit's routines for the sixth
    route's "unit routine" field evidence."""
    segs = {seg.lower() for seg, u in segment_typeinfo_names(native, idr_text).items() if u.lower() == unit.lower()}
    out = set()
    for off, seg, name, va in re.findall(r'^\s*0001:([0-9A-Fa-f]{8})\s+(\w+)\.(\w+)_([0-9A-F]{8})\s*$', idr_text, re.M):
        a = int(off, 16) + 0x401000
        if seg.lower() in segs and a == int(va, 16) and name not in ('Initialization', 'Finalization'):
            out.add(a)
    return out


def package_segment_routines(native, meta, idr_text, decl, unit):
    """Twentieth route: the IDR unit-level routines (`_UnitNNN.Name_XXXXXXXX`, no class part, at exactly that
    address) of the unnamed segment that sibling_units assigns to `unit` through its PACKAGE / PACKAGE_SEGMENT
    classes - the unit's routines for the "unit routine" field evidence (as segment_unit_routines, Q-META12-1).
    Twenty-fourth route (Q-META17-3): also through its GLSCENE classes (Q-META14-2)."""
    units = sibling_units(native, meta, idr_text, decl)
    byvmt = {c['vmt']: c for c in meta['classes']}
    segs = {_no_other_unit(native, meta, idr_text, byvmt[int(c['vmt'], 16)], int(c['vmt'], 16)).lower()
            for c in decl['classes'] if c['unit_evidence'] in (PACKAGE, PACKAGE_SEGMENT, GLSCENE)  # 24th route: GLSCENE
            and units.get(int(c['vmt'], 16)) == unit == c['unit']}
    out = set()
    for off, seg, name, va in re.findall(r'^\s*0001:([0-9A-Fa-f]{8})\s+(\w+)\.(\w+)_([0-9A-F]{8})\s*$', idr_text, re.M):
        a = int(off, 16) + 0x401000
        if seg.lower() in segs and a == int(va, 16) and name not in ('Initialization', 'Finalization'):
            out.add(a)
    return out


def detached_class_records(native, meta):
    """Fourteenth route: VMT -> (TypeInfo address, unit name) of the detached class TypeInfo, under exactly the
    checks of detached_class_units (Q-META10-1)."""
    return detached_class_units(native, meta, records=True)


def detached_class_units(native, meta, records=False):
    """Thirteenth route (owner question Q-META10-1): VMT -> unit name of the class's own tkClass TypeInfo record for a
    class whose VMT does not link it (vmtTypeInfo = nil: a $M- class whose class TypeInfo the compiler emitted for a
    published property of another class, e.g. XCollisionMask.TXCollisionInterface for XGroup.TXGroup.CollisionInterface).
    The record must be the only tkClass TypeInfo of the image (relocated self cell, typeinfo_cells) whose relocated
    ClassType cell holds the VMT; its name equals the class name, its relocated ParentInfo cell reaches the TypeInfo of
    the native parent (the parent's vmtTypeInfo), and its unit name is an identifier. Classes with a linked TypeInfo or
    with a metadata unit keep their earlier evidence unchanged."""
    cells = getattr(native, 'typeinfo_cells_cache', None) or native.typeinfo_cells()
    found = {}
    for (kind, name), tis in cells.items():
        if kind != 7:
            continue
        for ti in tis:
            f = native.record(ti)
            roles = {r: a for a, _, r in f or ()}
            if 'class_type' in roles and 'unit_name' in roles and roles['class_type'] in native.reloc:
                found.setdefault(native.u32(roles['class_type']), []).append((ti, name, roles))
    out = {}
    for c in meta['classes']:
        v = c['vmt']
        if c['unit'] or native.u32(v - 76) != v or native.u32(v - 60):
            continue
        recs = found.get(v, [])
        if len(recs) != 1:
            continue
        ti, name, roles = recs[0]
        cell, parent = roles['parent_info'], native.parent(v)
        unit = native.sstr(roles['unit_name'])
        if name != c['name'] or name != native.sstr(native.u32(v - 44)) or cell not in native.reloc or not parent                 or not re.match(r'[A-Za-z_]\w*$', unit):
            continue
        target = native.u32(native.u32(cell))  # the parent's TypeInfo: linked from its VMT, else its own tkClass record
        if native.u32(parent - 60):
            if target != native.u32(parent - 60):
                continue
        else:
            pf = {r: a for a, _, r in native.record(target) or ()} if native.code(target) and native.u8(target) == 7 else {}
            if 'class_type' not in pf or native.u32(pf['class_type']) != parent:
                continue
        out[v] = (ti, unit) if records else unit
    return out


def unit_routines(idr_text):
    """Unit (lower case) -> entry VAs of the IDR unit-level routines `Unit.Name_XXXXXXXX` (no class part) whose suffix
    is their own address."""
    out = {}
    for off, unit, name, va in re.findall(r'^\s*0001:([0-9A-Fa-f]{8})\s+(\w+)\.(\w+)_([0-9A-F]{8})\s*$', idr_text, re.M):
        a = int(off, 16) + 0x401000
        if a == int(va, 16) and not re.match(r'_Unit\d+$', unit) and name not in ('Initialization', 'Finalization'):
            out.setdefault(unit.lower(), set()).add(a)
    return out


def ancestor_type(native, f, c, decl, byvmt, accepted, md):
    """B2: the declared class type of a pointer field is an ancestor of its real class; returns the checked items."""
    require(f.get('type_rule') == 'nearest declarable ancestor' and f['size'] == 4 and f.get('native_type'),
            'Type rule: %s.%s' % (c['cls'], f['name']))
    real = [m for m in byvmt.values() if m['name'] == f['native_type'] and native.u32(m['vmt'] - 76) == m['vmt']]
    require(len(real) == 1, 'Native type is not a unique game class: ' + f['native_type'])
    chain, p = [], real[0]['vmt']
    while p in byvmt:
        chain.append(byvmt[p]['name'])
        p = byvmt[p]['parent']
    require(f['type'] in chain[1:], 'Declared type %s is not an ancestor of %s' % (f['type'], f['native_type']))
    between = chain[:chain.index(f['type'])]
    declared = {x['cls'] for x in decl['classes']}
    require(set(between) == set(f.get('not_declarable', {})) and not set(between) & declared,
            'Classes between %s and %s: %s' % (f['native_type'], f['type'], between))
    n = 0
    routines = {int(x['routine'], 16) for x in f.get('code', [])}
    for item in f.get('type_code', []):  # mov reg, [VMT self cell of the real class] in a cited routine
        va, routine = int(item['va'], 16), int(item['routine'], 16)
        require(routine in routines and any(a <= va < b for a, b in accepted.get(routine, ())),
                'Type evidence routine at %#x' % va)
        ins = next(md.disasm(native.raw(va, 16), va), None)
        mem = [op for op in (ins.operands if ins else []) if op.type == 3]
        require(ins is not None and ins.mnemonic == 'mov' and len(mem) == 1 and mem[0].mem.base == 0
                and mem[0].mem.index == 0 and native.u32(mem[0].mem.disp & 0xFFFFFFFF) == real[0]['vmt'],
                'Class reference load at %#x' % va)
        n += 1
    return n


def field_table(native, v):
    """Published fields of a class (FieldTable): offset -> name."""
    ft = native.u32(v - 56)
    out = {}
    if ft:
        p = ft + 6
        for _ in range(native.u16(ft)):
            out[native.u32(p)] = native.raw(p + 7, native.u8(p + 6)).decode('latin1')
            p += 7 + native.u8(p + 6)
    return out


VIRTUAL = re.compile(r'\b(?:procedure|function)\s+(dep_[0-9A-F]{8})\s*(?:\([^)]*\))?\s*(?::\s*\w+\s*)?;\s*virtual\s*;', re.I)


def virtual_placeholders(text):
    """Ninth route (V2): VAs of the dep_<VA> methods a declared unit declares `virtual` (interface section)."""
    head = re.split(r'^\s*implementation\b', text, flags=re.I | re.M)[0]
    head = re.sub(r"\{[^}]*\}|//[^\n]*|\(\*.*?\*\)", ' ', head, flags=re.S)
    return {int(n[4:], 16) for n in VIRTUAL.findall(head)}


def type_stub(native, v, body):
    """Tenth route (owner question Q-META6-1, option A): a class of an accepted code layer declared without any member
    (`class(TParent);` or `class(TParent) end;`) is a type reference of that layer, not a layout witness, when the
    native class has own fields (its InstanceSize differs from its parent's). Such a stub is not compared at all (as
    a fork row is not); a memberless class whose native InstanceSize equals its parent's stays a witness, and a stub
    with any member stays a witness (and vetoes on a mismatch)."""
    p = native.parent(v)
    return body is not None and body.strip() == '' and bool(p) and native.u32(v - 40) != native.u32(p - 40)


def equal_size_stub(native, v, body, full):
    """Eightieth route (COORDINATOR ruling 2026-12-08, extension of Q-META6-1 A, which defines a memberless
    `class(TParent);` as a type stub): a class of an accepted code layer declared without any member whose native
    InstanceSize EQUALS its parent's is a type reference of that layer, not a witness of the class, when the class has
    a full declaration in this route's declarations.json (`full`: VMTs of the declared classes; that declaration is
    compiled in the declarations group and compared on every witness row). Such a stub is then not compared at all.
    Without a full declaration nothing changes (the stub stays a witness, tenth route); a stub with any member and a
    stub whose native class has own fields keep their tenth-route treatment (compared, resp. evidence.type_stub).
    Ported unchanged from FREE20's class-metadata-witness-80-20261208 by the sixty-ninth route."""
    p = native.parent(v)
    return (body is not None and body.strip() == '' and bool(p) and native.u32(v - 40) == native.u32(p - 40)
            and v in full)


def virtual_slots(native, c, v, byvmt, accepted):
    """Ninth route (V2): the declarations.json `virtual_slots` of a class are the virtual methods it introduces in the
    native VMT: consecutive slots from the parent's slot count, each native entry equal to the dep VA; `installed`
    states whether the real body is an accepted ledger entry. Returns the number of checked slots."""
    vs = c.get('virtual_slots', [])
    if not vs:
        return 0
    mc = byvmt[v]
    first = len(byvmt[mc['parent']]['virtual_methods'])
    require([s['slot'] for s in vs] == list(range(first, first + len(vs))) and first + len(vs) <= len(mc['virtual_methods']),
            'Virtual slots of %s are not the ones it introduces' % c['cls'])
    for s in vs:
        dep = int(s['dep'], 16)
        require(mc['virtual_methods'][s['slot']]['address'] == dep and native.u32(v + 4 * s['slot']) == dep
                and v + 4 * s['slot'] in native.reloc, 'Virtual slot %d of %s is not %s' % (s['slot'], c['cls'], s['dep']))
        require(bool(s['installed']) == (dep in accepted), 'Installed state of %s' % s['dep'])
    return len(vs)


def virtual_slot_methods(native, image, v, wv, c):
    """Ninth route (V2): None when every declared placeholder slot of the compiled witness class is the class's own
    dep_<VA> method and the native VMT holds VA at the same slot, else the reason."""
    for s in c.get('virtual_slots', []):
        dep = int(s['dep'], 16)
        symbol = str(image.publics.get(image.u32(wv + 4 * s['slot']), ''))
        if native.u32(v + 4 * s['slot']) != dep or symbol.split('.')[-2:] != [c['cls'], 'dep_%08X' % dep]:
            return 'slot %d: %s is not %s.dep_%08X' % (s['slot'], symbol, c['cls'], dep)
    return None


def declared_methods(text):
    """Method names declared by a declared unit: only dep_<VA> accessor boundaries are allowed (seventh route, V1:
    or dep_<VA> boundaries named by an interface method resolution clause; interface types declare their methods)."""
    head = re.split(r'^\s*implementation\b', text, flags=re.I | re.M)[0]
    head = re.sub(r"\{[^}]*\}|//[^\n]*|\(\*.*?\*\)", ' ', head, flags=re.S)
    resolution = re.compile(r'\b(?:procedure|function)\s+\w+\s*\.\s*\w+\s*=\s*(\w+)\s*;', re.I)
    resolved = set(resolution.findall(head))
    for n in resolved:
        require(DEP.fullmatch(n), 'Method resolution clause names a method other than a dep_<VA> boundary: ' + n)
    head = resolution.sub(' ', head)
    head = re.sub(r'\b\w+\s*=\s*interface\b\s*(\([^)]*\))?.*?\bend\s*;', ' ', head, flags=re.I | re.S)
    # thirty-fifth route: `procedure of object` / `function of object` (a parameterless method pointer type) declares
    # no method: the reserved word `of` is never a method name
    names = re.findall(r'\b(?:procedure|function|constructor|destructor)\s+(?!of\b)(\w+)', head, re.I)
    for n in names:
        require(DEP.fullmatch(n), 'Declared unit declares a method other than a dep_<VA> boundary: ' + n)
    used = set(re.findall(r'\b(?:read|write|stored)\s+(dep_[0-9A-F]{8})\b', head)) | resolved
    used |= {'dep_%08X' % a for a in virtual_placeholders(text)}  # ninth route (V2)
    require(set(names) == used, 'A dep_<VA> boundary is not a property accessor: %s' % sorted(set(names) - used))
    return {int(DEP.fullmatch(n).group(1), 16) for n in names}


SIBLING = 'sibling build RTTI unit'
SIBLING_SEGMENT = 'sibling build segment unit'
PACKAGE = 'PACKAGEINFO unit of the class name'  # twentieth route (META14, extension of Q-ANONJ2-1)
PACKAGE_SEGMENT = 'PACKAGEINFO segment unit'
GLSCENE = 'GLScene counterpart unit'  # twenty-fourth route (Q-META14-2, owner 2026-12-05)
GLSCENE_ARCHIVES = {  # sha256 -> url: decomp/experiments/glscene-scene-batch-20261025/history-archives.json (pinned)
    '7174f5078ac5ee56bc7c6ed9186d6426765311f86ac6b867c34eb8e37774be0e':
        'https://codeload.github.com/svn2github/glscene/zip/d38129ac337c4c1c7228aecfc9bc0dba7ef2ee65',
    '0e9fa529db975a73e58907c07075b3a4cbe0071d48259f807aefacd43663a451':
        'https://codeload.github.com/svn2github/glscene/zip/dff14200aa4d761a9bffe068a6c0e464f471f9ef',
    '9448a579dac7b6712938a8b5c83103a6bfa405cd77b6cb120e6ec9254cc040da':
        'https://codeload.github.com/svn2github/glscene/zip/f78614b6d550224a4e206ca603b32ae428ce886e',
    '1f3f3b350df46af978074a7871624f8986246e0c56eecd8c039869469e5c4be8':
        'https://codeload.github.com/svn2github/glscene/zip/0887d338a2415d3e1aaf2a3a5280c1bb2a4520f6',
}
_GLSCENE_CACHE = {}


def glscene_classes(text):
    """Twenty-fourth route: (unit name, {class: parent}) of a GLScene unit's interface section; a class without a
    parent list has the parent TObject; forward declarations (`= class;`) and class references (`= class of`) are no
    class declarations."""
    text = re.sub(r'\{[^}]*\}|\(\*.*?\*\)|//[^\n]*', '', text, flags=re.S)
    unit = re.search(r'^\s*unit\s+(\w+)\s*;', text, re.I | re.M)
    k = re.search(r'^\s*implementation\b', text, re.I | re.M)
    head = text[:k.start()] if k else text
    out = {}
    for m in re.finditer(r'^\s*(\w+)\s*=\s*class\b(?!\s*of\b)\s*(\(\s*(\w+)[^)]*\))?\s*(;)?', head, re.I | re.M):
        if m.group(4) and not m.group(2):
            continue
        out[m.group(1)] = m.group(3) or 'TObject'
    return (unit.group(1) if unit else None), out


def glscene_source(cite):
    """Twenty-fourth route: the cited archive must be a pinned GLScene archive (GLSCENE_ARCHIVES); when it is present at
    the cited path it is re-read (archive and unit file SHA-256) and the unit file parsed (glscene_classes). Returns
    (unit, classes) or None when the archive is absent (the citation is then the recorded evidence, as for the
    sixteenth route's sibling builds)."""
    import hashlib
    import io
    import zipfile
    from pathlib import Path as _P
    require(GLSCENE_ARCHIVES.get(cite['archive_sha256']) == cite['archive'], 'GLScene archive not pinned: ' + cite['archive'])
    p = _P(cite['path'])
    if not p.is_file():
        return None
    key = (str(p), cite['archive_sha256'], cite['file'], cite['file_sha256'])
    if key not in _GLSCENE_CACHE:
        data = p.read_bytes()
        require(hashlib.sha256(data).hexdigest() == cite['archive_sha256'], 'GLScene archive hash: ' + cite['path'])
        with zipfile.ZipFile(io.BytesIO(data)) as z:
            require(cite['file'] in z.namelist(), 'GLScene unit file not in the archive: ' + cite['file'])
            raw = z.read(cite['file'])
        require(hashlib.sha256(raw).hexdigest() == cite['file_sha256'], 'GLScene unit file hash: ' + cite['file'])
        _GLSCENE_CACHE[key] = glscene_classes(raw.decode('latin1'))
    return _GLSCENE_CACHE[key]


def glscene_counterpart(name, classes):
    """Twenty-fourth route: the GLScene counterpart of a game class name among `classes` - the same name, else TGL +
    rest for a TOSW name; None when there is none."""
    if name in classes:
        return name
    if name.startswith('TOSW') and 'TGL' + name[4:] in classes:
        return 'TGL' + name[4:]
    return None


def glscene_unit(native, meta, idr_text, c, seg, byvmt):
    """Twenty-fourth route (Q-META14-2, owner 2026-12-05): re-check the `glscene` citation of a GLSCENE class whose VMT
    lies in the unnamed segment `seg` (no other unit evidence, checked by sibling_units): archive, path, archive_sha256,
    file, file_sha256, unit (G), counterpart, classes ({class: parent} of G's interface section)."""
    cite = c.get('glscene') or {}
    require(cite, 'No GLScene citation: ' + c['cls'])
    got = glscene_source(cite)
    require(got is None or got == (cite['unit'], cite['classes']), 'GLScene unit differs from the citation: ' + c['cls'])
    g, classes = cite['unit'], cite['classes']
    cp = glscene_counterpart(c['cls'], classes)
    require(cp is not None and cp == cite['counterpart'], 'No GLScene counterpart: ' + c['cls'])
    mapped = {g.lower()} | ({('OSW' + g[2:]).lower()} if g[:2].lower() == 'gl' else set())
    units = [u['name'] for u in (meta.get('package') or {}).get('contains') or []]
    require(c['unit'].lower() in mapped and c['unit'] in units and sum(u.lower() == c['unit'].lower() for u in units) == 1,
            'Unit is no PACKAGEINFO name of the GLScene unit: ' + c['cls'])
    mc = byvmt[int(c['vmt'], 16)]
    parent = byvmt[mc['parent']]['name'] if mc['parent'] in byvmt else ''
    require(classes[cp] == parent or (parent.startswith('TOSW') and classes[cp] == 'TGL' + parent[4:]),
            'GLScene counterpart parent differs: ' + c['cls'])
    syms = _symbols(idr_text)
    addrs = [a for a, _ in syms]
    mates = [k['name'] for k in meta['classes']
             if native.u32(k['vmt'] - 76) == k['vmt'] and _placed(syms, addrs, k['vmt'] - 76) == seg]
    cps = [glscene_counterpart(n, classes) for n in mates]
    require(c['cls'] in mates and all(cps) and len(set(cps)) == len(cps),
            'GLScene unit does not cover the segment %s: %s' % (seg, [n for n, x in zip(mates, cps) if not x]))


def package_unit(meta, name):
    """Twentieth route: the unit U of the PACKAGEINFO unit list (metadata package.contains) with 'T' + U = name
    (case-insensitive), when exactly one unit matches; else None."""
    units = [u['name'] for u in (meta.get('package') or {}).get('contains') or []]
    hits = [u for u in units if ('t' + u).lower() == name.lower()]
    return hits[0] if len(hits) == 1 else None


def _pe_reader(data):
    """Minimal PE32 reader of a sibling build: VA -> bytes (sections only)."""
    require(data[:2] == b'MZ', 'Sibling build is no PE image')
    pe = struct.unpack_from('<I', data, 0x3C)[0]
    require(data[pe:pe + 4] == b'PE\0\0', 'Sibling build is no PE image')
    nsec, opt = struct.unpack_from('<H', data, pe + 6)[0], struct.unpack_from('<H', data, pe + 20)[0]
    base = struct.unpack_from('<I', data, pe + 24 + 28)[0]
    secs = []
    for i in range(nsec):
        o = pe + 24 + opt + 40 * i
        vsize, va, rsize, raw = struct.unpack_from('<IIII', data, o + 8)
        secs.append((base + va, base + va + min(vsize or rsize, rsize), raw))

    def raw(va, n):
        for a, b, r in secs:
            if a <= va and va + n <= b:
                return data[r + va - a:r + va - a + n]
        raise ValueError('VA %#x outside the sibling build' % va)
    return raw


def sibling_record(cite, path_root=None):
    """Sixteenth route: re-read the cited tkClass TypeInfo record of a sibling build when the build is present at the
    cited path with the cited SHA-256: returns (name, unit, vmt, instance size, parent name) or None when the build is
    absent (the citation is then the recorded evidence, as for the Q-ANONE-1 declarations)."""
    import hashlib
    from pathlib import Path as _P
    p = _P(cite['path'])
    if not p.is_file():
        return None
    data = p.read_bytes()
    require(hashlib.sha256(data).hexdigest() == cite['sha256'], 'Sibling build hash: ' + cite['path'])
    raw = _pe_reader(data)
    u8 = lambda a: raw(a, 1)[0]
    u32 = lambda a: struct.unpack('<I', raw(a, 4))[0]
    ss = lambda a: raw(a + 1, u8(a)).decode('latin1')
    ti = int(cite['typeinfo'], 16)
    require(u32(ti - 4) == ti, 'Sibling TypeInfo self cell: ' + cite['typeinfo'])
    require(u8(ti) == 7, 'Sibling TypeInfo is no tkClass record: ' + cite['typeinfo'])
    p2 = ti + 2 + u8(ti + 1)
    vmt = u32(p2)
    unit = ss(p2 + 4 + 4 + 2)
    parent = u32(vmt - 36)
    pname = ss(u32(u32(parent) - 44)) if parent else ''
    return ss(ti + 1), unit, vmt, u32(vmt - 40), pname


def _no_other_unit(native, meta, idr_text, c, v):
    """The class has none of the earlier unit evidence: no metadata (RTTI) unit, vmtTypeInfo nil, no detached class
    TypeInfo, no Q-META12-1 segment TypeInfo unit; its VMT is placed (B1) in an unnamed segment `_UnitNNN` and every
    IDR method prefix of the class is that segment. Returns the segment or None."""
    if c['unit'] or native.u32(v - 76) != v or native.u32(v - 60) or v in detached_class_units(native, meta) \
            or v in segment_typeinfo_units(native, meta, idr_text):
        return None
    syms = _symbols(idr_text)
    seg = _placed(syms, [a for a, _ in syms], v - 76)
    if not seg or not re.match(r'_Unit\d+$', seg):
        return None
    prefixes = {u for u, cl in re.findall(r'^\s*0001:[0-9A-Fa-f]+\s+(\w+)\.(\w+)\.\w+_[0-9A-Fa-f]{8}\s*$', idr_text, re.M)
                if cl == c['name']}
    return seg if prefixes <= {seg} else None


def sibling_units(native, meta, idr_text, decl):
    """Sixteenth route (coordinator decision 2026-12-04: extension of Q-ANONE-1; Q-META12-3 for the segment mates):
    VMT -> unit for the declarations.json classes with unit_evidence SIBLING or SIBLING_SEGMENT, all re-checked:
      * SIBLING: the class has no other unit evidence (_no_other_unit: unnamed segment `_UnitNNN`, method prefixes);
        at least one `sibling` citation (build, path, sha256, typeinfo, vmt, unit, instance_size, parent) names the
        declared unit with the game class's name, InstanceSize and parent name; a citation whose build is present is
        re-read (sibling_record) and must equal the citation;
      * SIBLING_SEGMENT (Q-META12-3): a class without other unit evidence whose VMT lies in the same unnamed segment as
        at least one SIBLING class takes that unit; every SIBLING class of the segment names the same unit;
      * the unit is no named IDR unit and no Q-META12-1 segment unit (one unit occurs once in an image);
      * twentieth route (META14, extension of Q-ANONJ2-1): PACKAGE classes take the PACKAGEINFO unit U with 'T' + U =
        the class name (package_unit), PACKAGE_SEGMENT classes the unit of a PACKAGE class of their segment; one
        segment per unit;
      * twenty-fourth route (Q-META14-2): GLSCENE classes take the PACKAGEINFO unit of their GLScene counterpart's unit
        (glscene_unit)."""
    byvmt = {c['vmt']: c for c in meta['classes']}
    named = {s.split('.')[0].lower() for _, s in _symbols(idr_text) if not re.match(r'_Unit\d+$', s.split('.')[0])}
    named |= {u.lower() for u in segment_typeinfo_names(native, idr_text).values()}
    seg_units, out, mates = {}, {}, []
    for c in decl['classes']:
        if c['unit_evidence'] not in (SIBLING, SIBLING_SEGMENT, PACKAGE, PACKAGE_SEGMENT, GLSCENE):
            continue
        v = int(c['vmt'], 16)
        mc = byvmt[v]
        seg = _no_other_unit(native, meta, idr_text, mc, v)
        require(seg is not None and c['unit'].lower() not in named, 'Unit evidence: ' + c['cls'])
        if c['unit_evidence'] in (SIBLING_SEGMENT, PACKAGE_SEGMENT):
            mates.append((c, v, seg))
            continue
        if c['unit_evidence'] == GLSCENE:  # twenty-fourth route (Q-META14-2): the unit of the GLScene counterpart
            glscene_unit(native, meta, idr_text, c, seg, byvmt)
            seg_units.setdefault(seg, set()).add(c['unit'])
            out[v] = c['unit']
            continue
        if c['unit_evidence'] == PACKAGE:  # twentieth route: T + a free PACKAGEINFO unit name
            require(package_unit(meta, c['cls']) == c['unit'], 'No PACKAGEINFO unit of the class name: ' + c['cls'])
            seg_units.setdefault(seg, set()).add(c['unit'])
            out[v] = c['unit']
            continue
        cites = c.get('sibling') or []
        require(cites, 'No sibling citation: ' + c['cls'])
        parent = byvmt[mc['parent']]['name'] if mc['parent'] in byvmt else ''
        for cite in cites:
            require(cite['unit'] == c['unit'] and cite['instance_size'] == mc['size'] and cite['parent'] == parent,
                    'Sibling citation differs: ' + c['cls'])
            got = sibling_record(cite)
            require(got is None or got == (c['cls'], cite['unit'], int(cite['vmt'], 16), cite['instance_size'],
                                           cite['parent']), 'Sibling record differs: %s %s' % (c['cls'], cite['build']))
        seg_units.setdefault(seg, set()).add(c['unit'])
        out[v] = c['unit']
    for seg, us in seg_units.items():
        require(len(us) == 1, 'Two sibling units in one segment: ' + seg)
    for u in {u for us in seg_units.values() for u in us}:  # twentieth route: one segment per unit
        require(sum(u in us for us in seg_units.values()) == 1, 'One unit in two segments: ' + u)
    for c, v, seg in mates:
        require(seg_units.get(seg) == {c['unit']}, 'No sibling class of the segment names the unit: ' + c['cls'])
        out[v] = c['unit']
    return out


def routine_params67a(read, target):
    """Sixty-seventh route (ANON17): a verbatim copy of CORE14's routine_params38 (class-metadata-witness-38-20261207,
    precedent; via CORE16's route 40 copy). Thirty-eighth route: (name, [(modifier, parameter, type)]) of the accepted unit-level routine at `target` as its
    accepted Pascal source declares it: the routine is an entry of the accepted ledger (recovery/accepted.json), the
    manifest layers (project.json) compile exactly one function name N of unit U to it, the layer's source
    <dir>/U.pas is pinned by that layer (SHA-256 equal), and every declaration `function|procedure N(...)` of that unit
    (interface and implementation, not a method) has the same parameter list of `[const|var|out] a, b: T` groups (T one
    identifier; a default value is ignored) and no overload, stdcall, cdecl, pascal or safecall directive. Else the reason (a str)."""
    import hashlib
    if target not in ledger(read):
        return 'the callee is no accepted ledger entry'
    manifest = json.loads(read('decomp/recovered/project.json'))
    hits = set()
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        d = str(layer.get('source_directory', 'pascal'))
        pins = {s['path']: s['sha256'] for s in layer.get('sources', [])}
        for fn in layer.get('functions', []):
            if fn['va'] == target:
                hits.add((fn['name'], fn['unit'], d + '/' + fn['unit'] + '.pas', pins.get(d + '/' + fn['unit'] + '.pas')))
    if len(hits) != 1:
        return 'the callee is not one accepted function'
    name, unit, path, pin = hits.pop()
    if not re.fullmatch(r'[A-Za-z_]\w*', name) or pin is None:
        return 'the callee name or its unit pin is missing'
    data = read('decomp/recovered/' + path)
    if hashlib.sha256(data).hexdigest() != pin:
        return 'the callee unit differs from its layer pin'
    text = re.sub(r'\{[^}]*\}|\(\*.*?\*\)|//[^\n]*', ' ', data.decode('latin1'), flags=re.S)
    heads = re.findall(r'(?<![\w.])(?:function|procedure)\s+%s\s*\(([^)]*)\)\s*(?::\s*\w+\s*)?;([^\n]*)' % re.escape(name),
                       text, re.I)
    if not heads:
        return 'the callee has no declaration'
    if re.search(r'(?<![\w.])%s\s*\.\s*%s' % (r'\w+', re.escape(name)), text) or any(
            re.search(r'(overload|stdcall|cdecl|pascal|safecall|register)', h[1], re.I) for h in heads):
        return 'the callee is a method, overloaded or not of the default register convention'
    lists = []
    for head in heads:
        params = []
        for group in head[0].split(';'):
            m = re.fullmatch(r'\s*(?:(const|var|out)\s+)?([\w\s,]+?)\s*:\s*([A-Za-z_]\w*)\s*(?:=\s*[^;=]+?)?\s*', group,
                             re.I)
            if not m:
                return 'unparsed parameter group %r' % group.strip()
            for q in m.group(2).split(','):
                if not re.fullmatch(r'[A-Za-z_]\w*', q.strip()):
                    return 'unparsed parameter %r' % q
                params.append(((m.group(1) or '').lower(), q.strip().lower(), m.group(3).lower()))
        lists.append(params)
    if any(x != lists[0] for x in lists):
        return 'the callee declarations differ'
    params = lists[0]
    return name, params


def routine_params67(read, target):
    """Sixty-seventh route (ANON17): a verbatim copy of CORE16's routine_params40 (class-metadata-witness-40-20261208,
    precedent; overload by native address). Fortieth route (CORE16 2026-12-08; COORDINATOR 2026-12-08 14:44, logged extension of the thirty-eighth route's
    routine_params38): (name, [(modifier, parameter, type)]) of the accepted unit-level routine at `target`.
    routine_params38 first. When it refuses only because the name has no plain declaration or the unit declares it
    overloaded, the native-address binding may identify exactly one overload declaration instead:
    * the manifest layers compile exactly one function to `target` (layer module M, unit U, source directory S, the
      layer's pin of S/U.pas), and the pinned unit's SHA-256 equals that pin;
    * the accepted ledger entry of `target` lists exactly one proof whose `module` is M (the proof of the installing
      layer, a ledger experiment with its verifier), and that proof has exactly one function at `target` with status
      full_pascal_exact, symbol `U.N` and a source_owner (MAP line evidence of the body) whose file is U.pas, whose
      line_start line of the pinned unit is exactly its prototype `procedure|function N(...);` (a plain routine: N an
      identifier, not a method) and whose interface_line is exactly that prototype followed by `overload;` - one
      implementation declaration and its one interface declaration;
    * the prototype has the default register convention and parses like routine_params38's declarations (groups
      `[const|var|out] a, b: T`, T one identifier, a default value ignored).
    That prototype's parameter list is used. Else the reason (routine_params38's for other refusals)."""
    import hashlib
    got = routine_params67a(read, target)
    if not isinstance(got, str) or got not in (
            'the callee has no declaration', 'the callee is a method, overloaded or not of the default register convention'):
        return got
    manifest = json.loads(read('decomp/recovered/project.json'))
    hits = set()
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        d = str(layer.get('source_directory', 'pascal'))
        pins = {s['path']: s['sha256'] for s in layer.get('sources', [])}
        for fn in layer.get('functions', []):
            if fn['va'] == target:
                hits.add((layer.get('module'), fn['unit'], d + '/' + fn['unit'] + '.pas', pins.get(d + '/' + fn['unit'] + '.pas')))
    if len(hits) != 1:
        return 'the callee is not one accepted function'
    module, unit, path, pin = hits.pop()
    if not module or pin is None:
        return 'the callee layer module or its unit pin is missing'
    data = read('decomp/recovered/' + path)
    if hashlib.sha256(data).hexdigest() != pin:
        return 'the callee unit differs from its layer pin'
    entry = [r for r in json.loads(read('recovery/accepted.json'))['functions'] if r['va'] == target]
    if len(entry) != 1:
        return 'the callee is no accepted ledger entry'
    proofs = []
    for src in entry[0]['proof_sources']:
        if src.endswith('.json') and not src.startswith('recovered/'):
            try:
                proof = json.loads(read(src))
            except Exception:  # an unreadable proof source cannot bind the overload
                continue
            if isinstance(proof, dict) and proof.get('module') == module:
                proofs.append(proof)
    if len(proofs) != 1:
        return 'no single proof of the installing layer %s in the ledger entry' % module
    rows = [q for q in proofs[0].get('functions', []) if q.get('va') == target]
    if len(rows) != 1 or rows[0].get('status') != 'full_pascal_exact' or not isinstance(rows[0].get('source_owner'), dict):
        return 'the layer proof has no single exact body with a source owner at the callee'
    row, owner = rows[0], rows[0]['source_owner']
    lines = data.decode('latin1').split('\n')
    try:
        proto, iface = owner['prototype'], owner['interface_line']
        at, ia = int(owner['line_start']), int(iface)
    except (KeyError, TypeError, ValueError):
        return 'the source owner lacks prototype, line_start or interface_line'
    if owner.get('file') != unit + '.pas' or not 1 <= at <= len(lines) or not 1 <= ia <= len(lines):
        return 'the source owner names another file or a line outside the unit'
    if lines[at - 1].strip() != proto or lines[ia - 1].strip() != proto + ' overload;':
        return 'the source owner lines are not the prototype and its overload interface declaration'
    head = data.decode('latin1').split('\nimplementation', 1)
    if len(head) != 2 or not ia <= head[0].count('\n') + 1 < at:
        return 'the interface declaration is not in the interface part'
    m = re.fullmatch(r'(?:function|procedure)\s+([A-Za-z_]\w*)\s*\(([^)]*)\)\s*(?::\s*\w+\s*)?;', proto, re.I)
    if not m or row.get('symbol') != unit + '.' + m.group(1):
        return 'the prototype is no plain routine of the proved symbol'
    name = m.group(1)
    params = []
    for group in m.group(2).split(';'):
        g = re.fullmatch(r'\s*(?:(const|var|out)\s+)?([\w\s,]+?)\s*:\s*([A-Za-z_]\w*)\s*(?:=\s*[^;=]+?)?\s*', group, re.I)
        if not g:
            return 'unparsed parameter group %r' % group.strip()
        for q in g.group(2).split(','):
            if not re.fullmatch(r'[A-Za-z_]\w*', q.strip()):
                return 'unparsed parameter %r' % q
            params.append(((g.group(1) or '').lower(), q.strip().lower(), g.group(3).lower()))
    return name, params


def int64_argument67(native, md, decl, read, c, f, item, intervals):
    """Sixty-seventh route (COORDINATOR 2026-12-08, Q-ANON17-W66-1, logged extension of the typed-parameter form; the
    overload binding is routine_params67 = CORE16's routine_params40): `item` (kind 'int64 argument') cites
    `mov r, [B + off]` (dword, no index; off = f's offset, B = Self by self_base67) from which straight-line code (no jump,
    at most 24 instructions, B unwritten) carries the two dwords [B + off] (low) and [B + off + 4] (high) - through
    registers and [ebp / esp + d] stack temporaries - into exactly the two argument pushes of the first following call:
    `push high` then `push low`, no other push. The call is direct, inside the cited routine's installed intervals, and
    its native address binds to exactly one accepted routine declaration (routine_params67, overloads by address) that
    has exactly one by-value Int64 parameter. f is an 8-aligned 8-byte Int64 field. None or the reason."""
    import capstone
    X = capstone.x86
    va, routine = int(item['va'], 16), int(item['routine'], 16)
    if f['size'] != 8 or f['type'].lower() != 'int64' or f['offset'] % 8:
        return 'not an 8-aligned Int64 field'
    seq = list(md.disasm(native.raw(va, 24 * 15), va))[:25]
    if not seq:
        return 'no instruction'
    first = seq[0]
    mem = [o for o in first.operands if o.type == X.X86_OP_MEM]
    if not (first.mnemonic == 'mov' and len(first.operands) == 2 and first.operands[0].type == X.X86_OP_REG
            and len(mem) == 1 and mem[0].size == 4 and mem[0].mem.index == 0 and mem[0].mem.disp == f['offset']
            and mem[0].mem.base not in (0, X.X86_REG_ESP, X.X86_REG_EBP)):
        return 'the cited instruction is not mov r, [B + off]'
    base = mem[0].mem.base
    halves = {f['offset']: 'low', f['offset'] + 4: 'high'}
    regs, slots, pushes, call = {}, {}, [], None
    for x in seq:
        if x.mnemonic == 'call':
            call = x
            break
        if x.group(capstone.CS_GRP_JUMP) or x.group(capstone.CS_GRP_RET) or x.group(capstone.CS_GRP_INT):
            return 'the code branches before the call'
        if base in x.regs_access()[1]:
            return 'the base register is written before the call'
        ops = x.operands
        if x.mnemonic == 'push' and len(ops) == 1:
            pushes.append(regs.get(ops[0].reg) if ops[0].type == X.X86_OP_REG else None)
            continue
        if x.mnemonic == 'mov' and len(ops) == 2:
            d, s = ops
            if d.type == X.X86_OP_REG and s.type == X.X86_OP_MEM and s.mem.index == 0 and s.size == 4:
                if s.mem.base == base:
                    regs[d.reg] = halves.get(s.mem.disp)
                elif s.mem.base in (X.X86_REG_EBP, X.X86_REG_ESP):
                    regs[d.reg] = slots.get((s.mem.base, s.mem.disp))
                else:
                    regs[d.reg] = None
                continue
            if d.type == X.X86_OP_MEM and s.type == X.X86_OP_REG and d.mem.index == 0 and d.size == 4                     and d.mem.base in (X.X86_REG_EBP, X.X86_REG_ESP):
                slots[(d.mem.base, d.mem.disp)] = regs.get(s.reg)
                continue
        for w in x.regs_access()[1]:
            regs[w] = None
        for o in ops:
            if o.type == X.X86_OP_MEM and o.mem.base in (X.X86_REG_EBP, X.X86_REG_ESP) and x.mnemonic != 'lea':
                slots.pop((o.mem.base, o.mem.disp), None)
    if call is None or call.operands[0].type != X.X86_OP_IMM:
        return 'no direct call after the loads'
    if pushes != ['high', 'low']:
        return 'the call does not receive exactly push high, push low (%s)' % pushes
    if not any(a <= va and call.address + call.size <= b for a, b in intervals):
        return 'the call is not inside the installed interval of the load'
    got = routine_params67(read, call.operands[0].imm)
    if isinstance(got, str):
        return got
    name, params = got
    int64s = [p for p in params if p[2] == 'int64']
    if len(int64s) != 1 or int64s[0][0] != '':
        return '%s has no single by-value Int64 parameter (%s)' % (name, params)
    why = self_base67(native, md, routine, intervals, base, va)
    return None if why is None else 'base register: ' + why


STUB_COMMENT68 = 'type stub; layout declared elsewhere or pending'
STUB_UNITS68 = ('RTTI unit name', 'detached TypeInfo unit', 'IDR unit segment', 'IDR segment TypeInfo unit')


def stub_unit68(native, meta, idr_text, mc, kind):
    """Sixty-eighth route: the unit a type stub's evidence names (None when that evidence is absent): the RTTI unit
    name, the class's detached TypeInfo unit (fourteenth route), the B1 IDR unit segment (sixth route) or the IDR
    segment TypeInfo unit (fifteenth route, Q-META12-1)."""
    v = mc['vmt']
    if kind == 'RTTI unit name':
        return mc['unit'] or None
    if kind == 'detached TypeInfo unit':
        return None if mc['unit'] else detached_class_units(native, meta).get(v)
    if kind == 'IDR unit segment':
        return None if mc['unit'] else segment_unit(native, v, idr_text)
    if kind == 'IDR segment TypeInfo unit':
        return None if mc['unit'] else segment_typeinfo_units(native, meta, idr_text).get(v)
    return None


def stub_decls68(read, decl, name):
    """Sixty-eighth route: [(path, unit, parent list, body or None, comment before)] of every `name = class...`
    declaration in the interface parts of the declaration files (declarations.json `files`, .pas). body is the
    member text between `class(...)` and `end;` ('' for `class(P);`), None for forward / class-of declarations."""
    out = []
    for path in sorted(p for p in decl['files'] if p.endswith('.pas')):
        text = read(path)
        text = text.decode('latin1') if isinstance(text, bytes) else text
        unit = re.search(r'^\s*unit\s+(\w+)\s*;', text, re.I | re.M)
        head = re.split(r'^\s*implementation\b', text, flags=re.I | re.M)[0]
        for m in re.finditer(r'^[ \t]*%s\s*=\s*class\b(?!\s+of\b)\s*(\(\s*([\w.]+)\s*\))?\s*(;)?' % re.escape(name), head,
                             re.I | re.M):
            before = head[:m.start()].rstrip()
            comment = before[before.rfind('{'):] if before.endswith('}') else ''
            if m.group(3):
                body = '' if m.group(1) else None
            else:
                e = re.search(r'^\s*end\s*;', head[m.end():], re.I | re.M)
                body = head[m.end():m.end() + e.start()] if e else None
                if body is not None:
                    body = re.sub(r'\{[^}]*\}|\(\*.*?\*\)|//[^\n]*', ' ', body, flags=re.S)
            out.append((path, unit.group(1) if unit else None, m.group(2), body, comment))
    return out


def type_stubs68(read, native, decl, meta, idr_text):
    """Sixty-eighth route (COORDINATOR 2026-12-08, Q-ANON17-W67-2: the owner's Q-META6-1 A type stub carried from the
    accepted code layers over to declared units): each declarations.json `type_stubs` entry is a class that the
    published properties (or the stub chain) of a declared class name as a type and that has no full declaration in
    the declared units, the installed routes (declarations.json `classes`) or the group's accepted layers. Re-checked:
    the VMT names the class; `parent` is its native parent (VMT/RTTI); the unit is the one its evidence names
    (STUB_UNITS68; with no evidence the stub is refused); the class has exactly one declaration in the declaration
    files, in that unit, of the form `class(Parent);` or a member-less `class(Parent) end;` (no field, no method,
    no property), directly preceded by a comment that contains STUB_COMMENT68; the class is no declarations.json
    class; its native InstanceSize differs from its parent's (a member-less class without own fields is a witness,
    not a stub). A stub is never compared and never credited (discover.compare skips it). Returns the number of
    checked stubs."""
    byvmt = {c['vmt']: c for c in meta['classes']}
    classes = {c['cls'] for c in decl['classes']}
    seen = set()
    for t in decl.get('type_stubs', []):
        v = int(t['vmt'], 16)
        mc = byvmt.get(v)
        require(mc is not None and mc['name'] == t['cls'] and native.u32(v - 76) == v, 'Type stub class: %s' % t['cls'])
        require(t['cls'] not in seen and t['cls'] not in classes, 'Type stub of a declared class: ' + t['cls'])
        seen.add(t['cls'])
        parent = byvmt.get(mc['parent'])
        require(parent is not None and parent['name'] == t['parent'] and native.parent(v) == mc['parent'],
                'Type stub parent: ' + t['cls'])
        require(native.u32(v - 40) != native.u32(mc['parent'] - 40), 'Type stub without own fields: ' + t['cls'])
        require(t['unit_evidence'] in STUB_UNITS68 and stub_unit68(native, meta, idr_text, mc, t['unit_evidence'])
                == t['unit'], 'Type stub unit evidence: ' + t['cls'])
        found = stub_decls68(read, decl, t['cls'])
        require(len(found) == 1, 'Type stub declared %d times: %s' % (len(found), t['cls']))
        path, unit, par, body, comment = found[0]
        require(unit is not None and unit.lower() == t['unit'].lower(), 'Type stub in another unit: ' + t['cls'])
        require(par is not None and par.split('.')[-1].lower() == t['parent'].lower(), 'Type stub parent list: ' + t['cls'])
        require(body is not None and body.strip() == '', 'Type stub with members: ' + t['cls'])
        require(STUB_COMMENT68 in comment, 'Type stub comment: ' + t['cls'])
    return len(seen)
