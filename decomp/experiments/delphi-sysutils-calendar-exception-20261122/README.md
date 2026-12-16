# Delphi SysUtils `IsLeapYear` and `MapException`

Two bodies from official Delphi 7 `SysUtils.pas` contribute 184 unique bytes of source coverage. `IsLeapYear` takes a `Word` year and returns `Boolean`. `MapException` reads the exception code from a borrowed `PExceptionRecord` and returns `System.TRuntimeError`; the caller owns and frees the record. Both bodies use the Delphi `register` ABI, reference no external symbols, and mutate no caller state.

The build uses the [existing Pascal source](../../recovered/pascal-fast-sysutils-106/SysUtils.pas) and `RTLProbe106.dpr`. A fresh verifier reconciles both implementations against detailed MAP, checking full CFGs, source-index bounds, and exact replay. Migration verification preserves all other entries of the old DCU layer and checks bounds, file offsets, and reference hashes of the two replaced entries.

`recovery.py catalog` reads a supplement with the two accepted ranges layered over the pinned catalog. Checkpoint expands the supplement and compares the full output against the standard generator. Historical checks continue receiving the pinned bytes of the original file.

To re-verify, run `python decomp/experiments/delphi-sysutils-calendar-exception-20261122/verify.py` in a configured environment. To test behavioral edits, modify the body in Pascal, rebuild the carrier, update proof and manifest per repository rules, and build a full EXE per [CONTRIBUTING.md](../../../CONTRIBUTING.md). Test cases include leap, century, and 400-year boundaries, plus known and unknown Windows exception codes. Intentional edit and in-game execution tests remain pending.
