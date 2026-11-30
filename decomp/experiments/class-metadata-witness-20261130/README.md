# Class metadata from compiled class witnesses

522 fields (3,319 bytes) of Delphi 7 class metadata of 397 classes and one enumeration come from accepted
upstream-pinned Pascal declarations compiled by the pinned DCC32: InstanceSize cells (1,588 B, 397 classes),
class-name ShortStrings (1,638 B), interface-table header pointers (64 B), tkClass TypeInfo property counts (16 B)
and enumeration TypeInfo fields (13 B). No byte value is copied from the game image.

## Description and producer

The description is the class declaration itself. [groups.json](groups.json) lists eleven witness groups, one per
accepted layer whose directory carries an `upstream.json` (official Delphi 7 ISO VCL/RTL/Indy/JPEG, Tnt Unicode 2.3.0,
SynEdit 2.0.3). Each group compiles the layer's units with a generated [witness library](witness) that only references
classes (`Refs[i] := Unit.TClass`). The compiler lays out every class from its declaration: the class-name
ShortString, InstanceSize, the tkClass TypeInfo header and enumeration TypeInfo come out of the compiled VMT/RTTI.
[witness.py](witness.py) reads a class only when the detailed-MAP module that holds its VMT is a `.pas` whose exact
SHA-256 an `upstream.json` of the layer pins (`declarations`); units from stock DCUs never provide a value.

Pointer fields are bound, not copied. The compiled image must show the same relation as the native one
(vmtIntfTable -> interface table with equal GUIDs and IOffsets, ClassType -> own VMT, ParentInfo -> parent TypeInfo
cell, BaseType -> own TypeInfo cell); [bindings.json](bindings.json) gives the native counterpart's address.
[selection.json](selection.json) records file offset, width, role, `Unit.Class` and group for each field. The mixed
assembly writes `dd 12 ; SysUtils.Exception.instance_size` or `db 18, "ESafecallException"` into the opaque reads
through the accepted field producer of
[editor-type-declarations-20261126](../editor-type-declarations-20261126/README.md) (chunk prefix
`class_metadata_witness_30/`).

## Selection rule ([discover.py](discover.py))

For each witness class: the native class with the same complete parent-name chain is unique among the
`delphi_metadata.json` VMTs (self cell checked); the native unit (RTTI unit, else IDR method prefix), when known,
equals the witness module; InstanceSize, class name and every non-pointer TypeInfo byte equal the native record in
every group that compiles the class from a pinned declaration, otherwise the whole class is excluded; every ancestor
up to System passes the same gate. A field is taken only when all its bytes are unowned in the inventory and lie in
one opaque read. GLScene-declared classes are kept out: the game links renamed OSW* fork units. Of 408 witnessed
classes, 1 differs (TSynEditMark as the older SynEdit layer declares it), 9 have a different native unit (for example
TCustomVariantType from the renamed `VariantView98af` copy), 1 has an unwitnessed ancestor;
397 are accepted. No gap arrays or dummy members exist anywhere: a class is either the accepted declaration or out.

## Run

```powershell
python decomp/experiments/class-metadata-witness-20261130/discover.py --inventory INVENTORY_DIR --check
python decomp/experiments/class-metadata-witness-20261130/verify.py            # installed view
python decomp/experiments/class-metadata-witness-20261130/verify.py --install  # once, before installation
```

`discover.py --check` recompiles all 34 candidate layers and requires the committed selection (it peels the
installed chunks first). `verify.py` pins every input (inputs-sha256.json), recompiles the eleven witnesses, checks
each value and binding against the native class records, then inverts all selected bytes and reassembles the 19
affected chunks. Set `C3_CLASS_WITNESS_STORAGE` to a short directory if `%TEMP%` is long (Delphi 7 path limits).

## Editing

Editing an accepted declaration changes the generated metadata. Adding `FEditWitness: Integer` to `TJPEGData` in
`jpeg.pas` changed exactly one field (`jpeg.TJPEGData.instance_size`, 0x18 -> 0x1C) of the 522. A declaration that
is no longer the upstream-pinned file is refused until its provenance records the edit (as `VariantView98af.pas`
records its unit rename), and the byte-exact verifier then reports the differing field. Full EXE, runtime and
source-edit stages are pending; methods, PropInfo records, DMT and other class bytes keep their current owners.
