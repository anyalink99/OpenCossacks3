# Enumeration subrange TypeInfo tails, version 2: VCL subranges placed by the descriptor bindings (wave 14 LIT15)

Versioned successor of [enum-subrange-typeinfo-20261204](../enum-subrange-typeinfo-20261204/README.md) (frozen; its
README explains the layout: a Delphi 7 enumeration subrange's tkEnumeration TypeInfo has OrdType, MinValue, MaxValue,
BaseType and then directly the EnumUnitName, no name list). Chunk prefix `enum_subrange_typeinfo_2_33/`.

## Why

[delphi-type-descriptors-20261124](../delphi-type-descriptors-20261124/README.md) owns the heads and the BaseType of
the VCL subranges Forms.TBorderStyle (`bsNone..bsSingle`, 0x471064) and Menus.TMenuAutoFlag (`maAutomatic..maManual`,
0x47FCE8), but its model reads the unit name only after a name list (BaseType = the type itself). Their EnumUnitName
(`Forms` 0x471083, `Menus` 0x47FD08) stayed unowned. Version 1 places types only through editor-type-declarations
placements, which has neither VCL type.

## Changes against version 1 (an extension of the accepted rule; no relaxation)

* [declare.py](declare.py) `places`: a key is placed by editor-type-declarations-20261126 placements.json or, if absent
  there, by the accepted delphi-type-descriptors-20261124 bindings.json (`types`: kind, case-folded name, TypeInfo
  address; cell = address - 4). verify.py still checks every placed native record (self cell holds cell + 4, kind
  tkEnumeration, exact name) and the uniqueness of the parent's name.
* [witness.py](witness.py): one probe per declaring layer (`probe` in subranges.json,
  [witness/SubrangeWitnessForms.dpr](witness/SubrangeWitnessForms.dpr) with layer 0227-pascal-vcl-142 (official Forms.pas),
  [witness/SubrangeWitnessMenus.dpr](witness/SubrangeWitnessMenus.dpr) with layer 0194-pascal-fast-vcl-117 (Menus.pas));
  a compile failure of the layer is a refusal; DCC32 runs without a console window.
* Everything else (description = fresh compiled record, values from the description, BaseType bound, the accepted
  editor-type-declarations emitter and replay) is version 1 unchanged.

## Selection (guarded inventory v7 of main 1f3749e9d, C:/Temp/w14-ANON14-inv/inv-main-base2): 2 fields, 12 B

| record | VA | field | bytes |
|---|---|---|---:|
| Forms.TBorderStyle | 0x471083 | EnumUnitName `Forms` | 6 |
| Menus.TMenuAutoFlag | 0x47FD08 | EnumUnitName `Menus` | 6 |

The other four tail fields of each record are owned by delphi-type-descriptors-20261124 (discover selects only unowned
bytes). The code fills behind them (0x471089 3 B `8D 40 00`, 0x47FD0E 2 B `8B C0`) stay for the typed fill family.
Witness (fresh DCC32 7.0 compile of each accepted layer): both records are subranges (otUByte, 0..1) of
TFormBorderStyle / TMenuItemAutoFlag with unit names Forms / Menus; 0 mismatches. Shared claim 11660373.

## Tests ([tests.py](tests.py), 9/9)

Positive control; refused: wrong maximum, other parent enumeration, other unit name, declaration not in the source,
a key neither placement source knows, edited declaring unit Forms or Menus (bound widened: the layer no longer
compiles), a full enumeration (TFormBorderStyle) described as a subrange.

## Commands

    python decomp/experiments/enum-subrange-typeinfo-2-20261207/discover.py INVENTORY_DIR [--check]
    python decomp/experiments/enum-subrange-typeinfo-2-20261207/tests.py
    python tools/recovery.py run --claim CLAIM --batch decomp/experiments/enum-subrange-typeinfo-2-20261207/recovery-targets.json -- python decomp/experiments/enum-subrange-typeinfo-2-20261207/verify.py --install

Full EXE checkpoint, source-edit and runtime stages are pending.
