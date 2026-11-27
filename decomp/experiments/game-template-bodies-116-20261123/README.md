# Template round 116: library routines from the Delphi 7 sources

23 library routines (2,789 bytes) of SysUtils, Forms, ComCtrls and SynEdit, written on 2026-11-27 (agent wave 28) from
the read-only Delphi 7 reference sources (decomp/reference/delphi7) and, for SynEdit, from the native code. They are
compiled as template units with their callees declared as native-address dependencies; the reference sources give the
statement order, and a few code-free constructs reproduce the original allocation (address-taken pointer locals).

`build.py` is round 95's plus the TypeInfo-object rule of round 96. Every body is compiled fresh and proved by the
strict checkers and exact replay. Source edits and runtime behavior are pending.
