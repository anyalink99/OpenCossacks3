# Controls Cursor Names

22 Delphi AnsiStrings from the `Controls.Cursors` table (380 unique bytes total) are wired into the main build. For each entry, reference count, length, original name, and null terminator are generated. The already accounted value-and-pointer table serves as an independent address binding.

A fresh Delphi MAP and accepted `CursorToIdent` and `IdentToCursor` confirm both table references. Verification simultaneously inverts all 380 bytes in an isolated `opaque.bin`: the control build retains the inversion, while the build with typed fields restores the full expected image.

Source names live in `decomp/recovered/pascal-vcl-142/Controls.pas`. Changing a name's length requires a new placement proof. Post-edit behavioral verification remains pending.
