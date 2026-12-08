# Compiled TypeInfo, batch 83: the TXBrush*/TXEvent* record tails from the XManager source revision (coordinator decision 2026-12-08 (A))

Batch 83 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
82's ([compiled-typeinfo-tails-82-20261207](../compiled-typeinfo-tails-82-20261207/README.md)) with the chunk prefix
`compiled_typeinfo_tails_83_31/` and the module/scratch names changed; excluded-reservations.json adds batch 82's
claimed range (wave 14 ANON17). discover.py is version 3 unchanged.

## What it owns

The tails (size, managed-field count, field table) of six tkRecord TypeInfo records, taken over from META16 by
coordinator order:

| Record | Unit | Tail | Bytes |
| --- | --- | --- | ---: |
| TXBrushGameObject ($34, two Strings) | XBrush (IDR _Unit334) | 0x574283..0x57429A | 24 |
| TXBrushDecalPaint ($10, one String) | XBrush | 0x5742B3..0x5742C2 | 16 |
| TXBrushPatternPaint ($04, one String) | XBrush | 0x5742DD..0x5742EC | 16 |
| TXEventGameObject ($4C, TXBrushGameObject at +0) | XManager | 0x73BB3B..0x73BB4A | 16 |
| TXEventDecalPaint ($18, String at +8) | XManager | 0x73BB63..0x73BB72 | 16 |
| TXEventPatternPaint ($0C, String at +8) | XManager | 0x73BB8D..0x73BB9C | 16 |

The records are declared by the [XManager source revision](../game-template-bodies-XManager-20261208/README.md)
(TXEditManager with its full $2F0 layout and descriptive role names, linked by its destructor and class reference). Expected and discovered:
104 B; the alignment fill after each tail (10 B: 0x57429B, 0x5742C3, 0x5742ED..EF, 0x73BB4B, 0x73BB73, 0x73BB9D..9F)
stays for the fill families, the relocations of the field type cells for the relocation families.

Discovery (wave 14 ANON17, clone C:/Temp/w14-ANON17 with the amended XManager revision frozen): inventory
C:/Temp/integ15/inv-pack-3 (5,617,794): 17 targets, 2 witnesses, 15 layers compiled, 6 paired, 26 fields, 104 B,
no mismatch; discover --check 0 mismatches; tests 10/10.

Full EXE checkpoint, source-edit and runtime stages are pending.
