# Library-DCU TypeInfo module, version 2: name+unit pairing (compiled-typeinfo-library-elements-2-20261207)

Wave 14 THUNK14. Coordinator decision Q-THUNK14-1 option B (`.local/wave13/THUNK14/QUESTIONS.md`), an extension of
owner decision B4 ("anonymous records from stock DCUs"). Versioned successor of
[compiled-typeinfo-library-elements-20261201](../compiled-typeinfo-library-elements-20261201/README.md): its discover.py,
verify.py and physical.py with the chunk prefix `compiled_typeinfo_library_elements_2/`, the pairing done by
[libpair.py](libpair.py) (new file), and version 2's pinned elements.py otherwise unchanged.

## Why

Variants `.20` (0x4204FC, `LVarTypes: array of TCustomVariantType` of the stock Variants unit) is read only by the
unit finalization 0x420A04, accepted in delphi-variants-runtime-lifecycle-20261122 from the layer
pascal-fast-script-98af, which is the stock Variants.pas with the unit renamed `VariantView98af`. The finalization's
link-proof patch names the layer's own copy of the record (unit name `VariantView98af`), so version 1's whole-record
rule refuses it. The same layer image links the stock lib/Variants.dcu and holds the native record exactly (`.20`,
unit `Variants`). DCC32 7.1 oracle (wave 14 THUNK14 lab): any program that links the stock Variants.dcu emits the
native record byte for byte; the ordinal 20 is the stock unit's own numbering.

## Rule (libpair.py)

A pinned patch (compiled C, native N) is read as (L, N) when C and N are anonymous tkDynArray/tkEnumeration records of
the same name, C's unit is a Pascal source of the layer, N's unit U is not but is a pinned library DCU of the layer,
and the compiled image holds exactly one record L of that kind and name with unit U. A type reference of L whose
target name the compiled image holds twice (stock and redeclared copy) is bound to the native reference of the same
role when kind, name and unit field agree and are unique in both images. Then version 2's derive (library=True), the
whole-record rule and the native comparison apply unchanged. Only records whose patch was rebound (and their element
witnesses) are selected.

## Selection (guarded inventory v7 of main 3e9ed7705, 5,617,099)

| Record | Layer | Bytes |
| --- | --- | ---: |
| Variants `.20` 0x4204FC..0x42051E (self cell, kind, name, element size/type, varType, element type 2 -> TCustomVariantType, unit) | pascal-fast-script-98af | 34 |

1 record, 8 fields, 34 B, 0 mismatches; tests 6/6 (rebinding, refusals: unit not a library DCU, unit compiled from
source, two library copies, whole record still compared, version 2 alone refuses); pins 804 (version 1's set plus
libpair.py). The code fill around the record (0x4204FA, 0x42051E) stays for the fill families, the self cell's
relocation for the relocation families.

## Commands

```
python decomp/experiments/compiled-typeinfo-library-elements-2-20261207/discover.py INVENTORY_DIR [--check] [--workers N]
python decomp/experiments/compiled-typeinfo-library-elements-2-20261207/tests.py
python decomp/experiments/compiled-typeinfo-library-elements-2-20261207/verify.py [--install]
```

Full EXE checkpoint, source-edit and runtime stages are pending.
