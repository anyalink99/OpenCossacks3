# SysUtils Strings and Pointers

Wired `Trim(WideString)`, `StrBufSize`, `StrScan`, and `UpperCase`.
[Proof](proof.json) records 208 source bytes with exact replay, full CFGs,
and Delphi MAP lines.

`Trim` uses the original overload in [SysUtils.pas](../../recovered/pascal-fast-rtl-123/SysUtils.pas),
with two comparison operations reading 16-bit characters. The three functions in
[RTLAnsiBuffersProbe.dpr](../../recovered/pascal-rtl-ansi-buffers-20261121/RTLAnsiBuffersProbe.dpr)
use Delphi 7 algorithms with typed local records matching stack pointer layout.
`StrBufSize` reads the header of an existing Delphi buffer. `StrScan` returns a
borrowed pointer or `nil`. `UpperCase` operates on `AnsiString` and converts
ASCII in a Delphi-allocated result. Buffer ownership stays with the caller.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/rtl-string-buffers-20261121/verify.py
```

`--work NEW_DIRECTORY` saves DLL and MAP outputs. After a trial edit, build the
[full EXE](../../recovered/README.md) and test an empty `WideString`, leading/trailing
spaces, searching for null and absent bytes, and a buffer allocated via `StrAlloc`
in an isolated environment. Trial edit and in-game execution remain pending.
