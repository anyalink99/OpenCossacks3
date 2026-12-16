# Delphi 7 Calendar Conversions

Wired `SysUtils.TryEncodeDate` and `SysUtils.DecodeDateFully` (541 bytes) into
the local build. [Proof](proof.json) holds full MAP, CFG, and exact replay for
both functions.

[RTLDateTablesProbe.dpr](../../recovered/pascal-rtl-ansi-dates-20261121/RTLDateTablesProbe.dpr)
preserves `SysUtils` calendar algorithms, Delphi types, and the pointer to the
month-days table row. In the image, the functions access the existing `MonthDays`
table, verified as 24 `Word` values. `Math.DivMod` is confirmed by byte-exact
match with the identically named private `SysUtils` helper. Both the table and
helper body retain their existing native ownership.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/rtl-date-tables-20261121/verify.py
```

`--work NEW_DIRECTORY` saves DLL and MAP outputs. After editing, build the
[full EXE](../../recovered/README.md) and test invalid dates, leap and non-leap
February, zero dates, and year rollovers. Trial edits and in-game execution
remain pending.
