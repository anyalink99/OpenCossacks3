# Delphi Priority, Palette, and Flag Tables

16 typed Delphi tables totaling 360 bytes have been integrated into the main mixed builder. The tables cover `Classes` thread priorities, the `Graphics` system palette, `ToolWin` edge drawing, file open/save options and system icons in `Dialogs`, and toolbar and `ComboBoxEx` styles in `ComCtrls`.

Verification extracts Pascal declarations from named regions, compiles a Delphi 7 library, and checks exported sizes against the detailed MAP. Each range has an independent consumer with a `HIGHLOW` relocation in the original image. `IconIDs` elements are numeric resource identifiers and carry no relocations. All 360 bytes are restored after XOR by the standard mixed builder; without the producers, the build retains the flipped bytes. [Proof](proof.json)

Reproduction runs via `verify.py` under an active guarded run with the [full set of ranges](cases.json). When modifying declarations, preserve array sizes and update the corresponding installed data in a separate clone, then [build the mixed EXE](../../recovered/README.md) and verify the expected change in an owned process. Source edits and in-game execution remain pending.
