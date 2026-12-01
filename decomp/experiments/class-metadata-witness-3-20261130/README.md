# Class metadata from compiled class witnesses, third route (natural declarations with RTTI-evidenced fields)

Versioned follow-up of [class-metadata-witness-2-20261130](../class-metadata-witness-2-20261130/README.md)
(installed, 798 B). The code is the second route's, unchanged apart from the chunk prefix
(`class_metadata_witness_30c/`) and the `CW3_*` measurement variables; every gate, provenance kind and binding rule
is the second route's. What is new is the description: the `declarations/` group now also holds **game classes
with own fields and published properties**, each field evidenced by the game's own RTTI.

## What the declarations hold

[declarations/](declarations) keeps the second route's 13 units verbatim (classes without own fields) and adds a
second `type` block to units of the same native name, or new units. A class is declared only when
([.local/wave7/DATA7/tools/gen_decls.py] generated, [declarations.json](declarations.json) records the evidence per
class and field):

* **parent**: the native vmtParent, a Delphi 7 library class or another declared class;
* **unit**: the RTTI unit name of the class, else the unique IDR method prefix (never `_UnitNNN`), never a library or
  GLScene unit; the class name itself is not declared by a Delphi 7 library unit or a GLScene unit;
* **own fields**: every byte of [parent InstanceSize, InstanceSize) belongs to a field taken from
  * the published FieldTable (name, offset, class from the field class table), or
  * the field accessor of an own published property (PropInfo GetProc/SetProc `$FF000000 | offset`: offset and the
    property type); the private field is named `F<Property>` (the Delphi convention; the name is not in the image
    and changes no compiled byte);
  holes shorter than 4 bytes that end at an aligned offset or at InstanceSize are left to the compiler's alignment;
* **own published properties**: all with field accessors (or none), with their default/stored specifiers;
* **types**: Delphi 7 library types, System types, or other declared classes/enumerations.

No placeholder, gap or padding member, no view: a class that does not meet every condition is not declared.
Methods are outside this description (as in the second route); they keep their current owners.

New classes: the forms TFormDbgCtrl (dbgctrl, 56 published component fields), TFormHelloScreen (frmHelloScreen),
TProgressForm (frmProgress), and collection items/collections of XBaseActor, XCastleCollection, XCastleGenerator,
XClouds, XCollisionTags, XMapCover, XSedimentInterface and XTown (19 classes in 11 units).

## Result

See [INTEGRATION.md](INTEGRATION.md) for the scratch proof and the byte count. The fresh compile reproduces the
InstanceSize of every new class and the tkClass property count of the three forms; their class names, PropInfo
records and FieldTables are already owned by earlier families.

## Why so few classes (census at the scratch base)

Of the classes whose InstanceSize or ClassName is still unowned (about 5 KB), the generator declares 19. Refusals
by first failing condition: parent not declarable 294 (TPersistentObjectList 49, TOSWBaseSceneObject 46,
TOSWBehaviour 21, TXBaseProperty 21, ...: parents whose own layout is not RTTI-evidenced), no unit evidence 261
(no RTTI and only `_UnitNNN` IDR names), unexplained bytes 147 (private fields without RTTI evidence; 27 of them
covered only by InitTable managed fields, whose names are unknown), GLScene or library class name 57, a published
property with a method accessor 56 (needs the method's real declaration and body), property type not declarable 22.
The remaining class metadata needs real field layouts from code (CL3-style recovery) or owner rules (see the owner
questions in INTEGRATION.md).

## Edit path

Adding a field to `TXCloudItem` in [declarations/XClouds.pas](declarations/XClouds.pas) is refused until
declarations.json records the new SHA-256; with it, exactly the class's InstanceSize field changes (scratch test
`.local/wave7/DATA7/tools/neg_test3.py`). Full EXE, runtime and source-edit build stages are pending.
