# Enumeration subrange TypeInfo tails from the declaring unit (wave 13 TINFO2)

A Delphi 7 enumeration subrange such as Classes' `TLeftRight = taLeftJustify..taRightJustify;` gets a tkEnumeration
TypeInfo whose BaseType names the parent enumeration (TAlignment) instead of itself. After the head (self cell, kind,
name; owned by [editor-type-declarations-20261126](../editor-type-declarations-20261126/README.md)) the compiler
writes OrdType, MinValue, MaxValue, BaseType and directly the EnumUnitName (no name list). The enumeration witness of
the class-metadata-witness routes reads only full enumerations (BaseType = self), which is why the TLeftRight tail
was left. This family owns such tails from the accepted declaration:

* [subranges.json](subranges.json) describes each subrange semantically: declaration text, declaring unit and source,
  the accepted layer that compiles it, ordinal type, bounds, parent type key, unit name.
* [witness.py](witness.py) compiles the accepted layer (`0738-pascal-library-delphi-web-actions-20261121`: official
  Classes.pas of pascal-fast-rtl-123, SysUtils, TypInfo; every source SHA-checked against the layer manifest) with
  [witness/SubrangeWitness.dpr](witness/SubrangeWitness.dpr) and reads the compiled record. verify.py requires the
  description to equal it (the declaration must occur verbatim in the source; the record must be a subrange).
* Values ([declare.py](declare.py)): OrdType, bounds and the unit ShortString from the description; BaseType is bound,
  never copied: the placed native cell of the parent (editor-type-declarations placements), whose native record is
  checked (self cell, kind, name) and unique by name.
* Emitter and replay: the accepted editor-type-declarations producer/verifier (chunk prefix `enum_subrange_typeinfo_32/`).

## Selection (inventory v6 of main 082211925, C:/Temp/integ10/inv-m10): 5 fields, 21 B

Classes.TLeftRight at 0x421C70: OrdType otUByte, MinValue 0, MaxValue 1, BaseType -> TAlignment (0x421C14),
EnumUnitName `Classes`. The following code fill (0x421C85, 3 B `8D 40 00`) is not TypeInfo: the typed fill
family takes it after installation. No other subrange tail is unowned (scan of every unowned row after a TypeInfo
head in inv-m10).

## Tests ([tests.py](tests.py), 7/7)

Positive control; refused: wrong maximum, other parent enumeration, other unit name, declaration not in the source,
edited declaring unit (`..taCenter`), a full enumeration probed as a subrange.

Full EXE checkpoint, source-edit and runtime stages are pending.
