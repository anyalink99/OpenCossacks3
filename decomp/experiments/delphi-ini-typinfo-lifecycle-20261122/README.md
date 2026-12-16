# Delphi IniFiles and TypInfo Managed Strings

Installed 164 unique bytes outside the historical index into the main build: two `IniFiles` slots (77 bytes) and two `TypInfo` slots (87 bytes). Delphi maintains a per-unit counter. On finalization, `IniFiles` frees the `Values` string array used by `TCustomIniFile.WriteBool` when writing booleans, while `TypInfo` frees `BooleanIdents` and `DotSep`.

[Proof](proof.json) links Pascal declarations with detailed MAP, two slot pairs, closed CFGs, and exact relocation replay. Native values, `AnsiString` slots, and counters are checked as dependencies. This batch installs code only.

To reproduce, run `verify.py` under an active guarded run with the [four intervals](cases.json). For edit verification, change a boolean representation in a separate copy, update the proof, [build a mixed EXE](../../recovered/README.md), and test writing to a throwaway INI file and clean process exit. Replacing/verifying the strings themselves in the full EXE and in-game execution remain pending.
