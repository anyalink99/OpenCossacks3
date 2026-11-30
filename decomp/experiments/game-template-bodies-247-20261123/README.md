# Template round 247: Delphi 7.1 RTL routines

Stock System and SysUtils routines that were not yet installed, written on 2026-11-30 by copying the Delphi 7.1
Update sources ([decomp/reference/delphi7-update1](../../reference/delphi7-update1/README.md); `getmem.inc` is
unchanged by the update) verbatim. Callees and globals are `dep_<VA>` declarations; asm bodies stay asm.
The round is compiled with the Delphi 7.1 Update compiler set
([tools/Delphi71](../../recovered/tools/Delphi71/README.md), `TOOLCHAIN=delphi71` of `tools/d7_lifter/pack.py`), which
its installed layer records. Several of these routines are reproduced only by the 7.1 compiler (FreeSpace,
GetParamStr, @ValInt64 and others); the 7.0 compiler emits different code for the same source.

`build.py` is round 246's with the compiler set of `tools/d7_lifter/toolchain71.py`. Every body is compiled fresh
and proved by the strict checkers and exact replay.
Source edits and runtime behavior are pending.
