# VCL Initial State

146 bytes generated from nine Delphi 7 declarations have been integrated into the main build. Two complete `TWndClass` records anchor standard message handling and the names `TPUtilWindow` and `TApplication`. The `Dialogs.ButtonNames` table preserves the order of 11 immutable `AnsiString` values. Six additional zero-initialized slots from `Graphics`, `Dialogs`, and `Forms` declarations are recovered with width verification.

`verify.py` compiles three Pascal DLLs fresh. The MAP and operands of accepted procedures establish the address of each field. PE relocations are verified for pointers. The `DefWindowProcA` binding is checked against `USER32` imports, and strings are matched by full representations across both images. All 146 bytes are simultaneously inverted in `opaque.bin`. Building with the nine newly generated fragments restores exactly those bytes while preserving all others.

Names and initial values can be edited in the Pascal declarations listed in `proof.json`. Post-edit behavioral verification and full EXE testing remain pending.
