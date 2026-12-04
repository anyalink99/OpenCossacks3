# Delphi resource string descriptors with duplicate texts, bound by unit declaration order (version 2)

Version 2 of [linked-resource-descriptors-20261128](../linked-resource-descriptors-20261128/README.md) (wave 13 TINFO,
question Q-TINFO-3, COORDINATOR). Version 1 bound a TResStringRec (module cell, identifier) only when its string-table
text was unique in the game and the editor; descriptors of repeated texts (`OK` = Consts.SOKButton and
Consts.SMsgDlgOK, `May` = SysConst.SShortMonthNameMay and SLongMonthNameMay, `Space`, `Error`, ...) stayed unowned.
Version 2 needs no editor image.

## Binding ([witness.py](witness.py))

1. **Native blocks.** Maximal runs of descriptors at consecutive 8-byte CODE cells whose relocated module cell holds
   version 1's module binding (HInstance cell 0x8FD668) and whose identifier names a string of the installed resource
   tables (`decomp/recovered/source-editor-resources`, same text in the game's string table).
2. **Unit.** [units.json](units.json) pins (SHA-256) every `resourcestring` unit of the official Delphi 7 / 7.1 reference
   sources and of the accepted Pascal layers (166 files). A block belongs to a unit when its texts are a subsequence of
   that unit's resourcestring declarations in declaration order (DCC32 links the referenced resourcestrings of a unit
   in declaration order and drops the others). Exactly one unit name may align the block; identical copies must agree.
   Alignments are counted exactly; a descriptor is bound only when every complete alignment uses the same declaration.
3. **Compiled witness.** For every block holding a selected descriptor, the pinned DCC32 compiles a probe that
   references exactly the aligned names of the block (`Keep(@Unit.Name)`); the compiled descriptors must contain one
   run whose texts, in address order, equal the native block.
4. **Selection.** Only descriptors that version 1 did not bind and whose bytes are unowned; the module cell (4) and the
   identifier (4) of each. Their PE relocation words stay with their owners (.reloc families).

## Selection (inventory v6 of main 082211925): 24 descriptors, 192 B

| Unit | Names |
| --- | --- |
| SysConst | SShortMonthNameMay (0x40AD9C), SLongMonthNameMay (0x40ADFC) |
| RTLConsts | SInvalidProperty (0x420BB8), SInvalidPropertyValue (0x420BC8) |
| Consts | SOKButton, SCancelButton, SYesButton, SNoButton, SHelpButton, SIgnoreButton, SRetryButton, SAllButton (0x42F850..0x42F89F); SMsgDlgError, SMsgDlgYes, SMsgDlgNo, SMsgDlgOK, SMsgDlgCancel, SMsgDlgHelp, SMsgDlgRetry, SMsgDlgIgnore, SMsgDlgAll (0x42F8E0..0x42F93F); SmkcSpace (0x42F970) |
| ZLibConst | sError (0x497460) |
| SynEditStrConst | SYNS_AttrSpace (0x8A2D94) |

5 blocks compiled (SysConst, RTLConsts, Consts 104 descriptors, ZLibConst, SynEditStrConst 17), all in native order.
Tests ([tests.py](tests.py), 12/12): exact alignment counting (ambiguous duplicates refused, anchored duplicates bound,
out-of-order refused), Pascal literals, const sections ignored, the May/OK bindings, no version 1 descriptor reselected,
changed unit file refused, compiled order equals native and the reversed order is not a compiled run.

Full EXE checkpoint, source-edit and runtime stages are pending.
