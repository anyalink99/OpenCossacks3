# Compiled TypeInfo, version 2: anonymous element records (owner decision 2026-12-01, elType witness v2)

Version 2 of [compiled-typeinfo-tails-20261130](../compiled-typeinfo-tails-20261130/README.md) (installed). Same
models, encoding and emitter: version 1's plan.py and describe.py are imported unchanged from that directory, and
the accepted editor-type-declarations producer writes the chunk rewrites (prefix `compiled_typeinfo_tails_31/`).
What is new is one placement, the element witness ([elements.py](elements.py)), which lets the family own the
local anonymous `.NN` records that version 1 left out on purpose.

## The element witness

Delphi 7 gives an anonymous type (`set of (a, b, c)`, a static array field, a dynamic-array field) a TypeInfo record
named `.NN`, the unit's running anonymous ordinal with its digits reversed. Such a record has no name of its own
to pair by, and usually no installed body reads it. Its outer record does: the set's `CompType`, the record's
managed field type, the array's element type. The element witness pairs the two records through that field:

* the outer record is paired in an installed layer as in version 1 (a pinned link_proof patch, or a unique name
  declared in a Pascal source of the layer), or is itself an anonymous record paired this way;
* the compiled outer field names a compiled `.NN` record, and the native field of the same role, at the same
  distance and width, names a native record of the same kind and the same name;
* the anonymous record is the layer's own compile of its unit: for an enumeration or dynamic array (they carry
  a unit name), that unit is compiled from a Pascal source of the layer; for a static array or record, the outer
  record is declared in a Pascal source of the layer. A record that comes from a library DCU is not taken;
* whole record: the anonymous record counts only when every field of its native layout is modelled and encodes
  to the native bytes (name, unit, bounds, names, sizes, element types). A reference placed through an element
  counts only when that record does. A compiled record bound to two native ones is dropped.

The same witness also places a **named record whose name is not unique** in the native image (version 1's name
rule needs a unique name): Controls.TCanResizeEvent and ExtCtrls.TCanResizeEvent are told apart by the published
property that names each (TPanel/TScrollBox/TForm.OnCanResize and TSplitter.OnCanResize). Such a record is held to
the whole-record rule too.

This is the approved element-record witness of anonymous-dynarray-typeinfo-2 (ANON2), applied to every type
reference that version 1 models, not only to the elType of a dynamic array. The values still come only from the
fresh compile; the native image is read for the pairing field (as v2 does) and compared, never copied.

## What it owns

Scratch `C:/Temp/anon3/s4`: HEAD b7c9a5eed plus the source revision
[game-template-bodies-RealUnits-20261201](../game-template-bodies-RealUnits-20261201/README.md) (ANON3), which gives
three template bodies their real units. Without that revision the family owns the first 497 B of the table
(`C:/Temp/anon3/s3`, HEAD 31f326b82: guarded inventory 5,576,421 -> 5,576,918).

| Record | Layer | Bytes |
| --- | --- | ---: |
| Classes `.1` (TShiftState's enumeration ssShift..ssDouble) | pascal-library-delphi-web-actions-20261121 (Classes.pas from source) | 83 |
| TShiftState: ordinal type and CompType | same | 5 |
| ComCtrls `.9` (TCustomDrawState's enumeration cdsSelected..cdsIndeterminate) | pascal-commctl (ComCtrls.pas, Grids.pas from source) | 131 |
| ComCtrls `.34` (TTBCustomDrawFlags' enumeration tbNoEdges..tbNoEtchedEffect) | pascal-commctl | 95 |
| Grids `.3` (TGridDrawState's enumeration gdSelected..gdFixed) | pascal-commctl | 56 |
| CompType of TCustomDrawState, TTBCustomDrawFlags, TGridDrawState | pascal-commctl | 12 |
| `.1` (array[..] of string field of TMesh3DS) and TMesh3DS's field type | pascal-3ds-import (C3Types3DS.pas declares TMesh3DS) | 24 |
| TXGridGameObjectMap, TXWorldCells: elSize, varType, elType2 (named, version 1 rules) | game-template-bodies-190 / -236 | 24 |
| Controls.TCanResizeEvent and ExtCtrls.TCanResizeEvent (tkMethod tails), and the OnCanResize PropType of TPanel, TSplitter, TScrollBox, TForm | pascal-commctl | 67 |
| **subtotal without the revision** | 5 layers, 18 records | **497** |
| XWideTable `.2` (TXWideStack's array of TXWideStackItem) | game-template-bodies-RealUnits-20261201 (patch of sub_005DEA50) | 35 |
| XCollisionMask `.3` and its element `.2` (TXCollisionMask's array of array of Boolean) | same (patch of TXCollisionMask.Create; element) | 78 |
| OSWGui `.3` and its element `.2` (TOSWGuiHitMask's array of array of Boolean) | same (patch of TOSWGuiHitMask.Create; element) | 62 |
| **total with the revision** | 6 layers, 23 records | **672** |

The exact numbers of the integration base come from `discover.py` (see INTEGRATION.md).

## Not covered, and why

Measured with `--report` (unpaired targets, refused fields, unfaithful anonymous records):

* **Template units (about 6 KB).** Most game `.NN` records are read only by bodies of game-template layers. A
  template compiles the right ordinal for 37 of them (1,320 B), but its unit is named `GB<VA>`, so DynUnitName
  differs and the whole-record rule refuses them; the others differ in the ordinal too (the template declares stub
  classes of other units before the type). Each needs a source revision that gives the reader its real unit
  (ANON2's XTerrainDataLite/OSWZipFile pattern, 6 records; RealUnits, 5 records); this family then picks the records
  up with no change. The remaining 26 records (911 B) with the right ordinal are blocked by their templates: gap arrays
  and stub classes of other units (XTopology, XAIRegion), parents with published properties (XPatternMask's
  TOSWBaseSceneObject, XStretchBrush, OSWAtmosphere, OSWSpaceText, XDecal), a parent not declared anywhere
  (OSWWin32Context's TOSWContext), a code-generation lever in the template (OSWOctree), a placeholder routine
  (OSWMeshUtils), an unknown first ordinal (OSWScreen), C3 view types (XStateMachine) and a renamed Variants copy.
* **Library DCUs (259 B).** Windows `.1` (TOwnerDrawState's enumeration, 175 B) and SysUtils `.24`/`.34`/`.44`/`.54`
  (TFormatSettings' month and day name arrays, 84 B) are in the compiled images only through the stock
  Windows.dcu/SysUtils.dcu: no installed layer that compiles Windows.pas or SysUtils.pas from source links them.
  The optional module [compiled-typeinfo-library-elements-20261201](../compiled-typeinfo-library-elements-20261201/README.md)
  takes them (279 B with the outer fields) if the owner accepts library-DCU records.
* **System built-in types (Boolean .. OleVariant, IInterface, IDispatch).** No installed layer reads them through
  a patch or declares them; System.pas is compiled from source only by the System probe layers, whose images do
  not link these records. Boolean has no unit name and is not even parseable by version 1's layout. The optional
  family [system-builtin-typeinfo-20261201](../system-builtin-typeinfo-20261201/README.md) takes them (435 B) through
  a witness compile of the accepted System.pas.
* **Template views under other names** (`C3...`, `TC<VA>`): unpaired, as in version 1.
* **VMT class data** (InitTable entries that name anonymous records, class names, instance sizes): not a target
  here; the class-metadata families own it.
* **Ranges of other pending families** are excluded explicitly ([deferred-ranges.json](deferred-ranges.json)):
  compiled-interface-declarations (DATA7, rebased by DATAR), anonymous-dynarray-typeinfo-2 (ANON2) and
  anonymous-dynarray-typeinfo-3 (META).

## Files

* [elements.py](elements.py): the element placement (derive/replay) and the whole-record check (`unfaithful`).
* [discover.py](discover.py): target and layer choice, selection; `--check` reproduces the outputs.
* [verify.py](verify.py): pins, fresh compile witness (no cache), whole-record check, native check, accepted
  replay; `--install`.
* [physical.py](physical.py): inventory adapter (version 1's, own prefix).
* [tests.py](tests.py): element-witness negative tests (name, unit rule, whole record, other element).
* [routes.py](routes.py): the build-route producers (compiled-data-values-20261130's rule, loaded unchanged).
* selection.json, placements.json, pairings.json (with `witness` for outer records that only witness), layers.json,
  recovery-targets.json, excluded-reservations.json, deferred-ranges.json, inputs-sha256.json.

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
