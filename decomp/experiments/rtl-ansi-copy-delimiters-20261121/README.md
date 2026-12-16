# Delphi 7 String Boundary Lookup and Buffer Copying

Installed `AnsiLastChar`, `LastDelimiter`, and `StrNew`, totaling 186 bytes.
[Proof](proof.json) binds the `SysUtils` names to source declarations
in [RTLAnsiCopiesProbe.dpr](../../recovered/pascal-rtl-ansi-copies-20261121/RTLAnsiCopiesProbe.dpr).
Algorithms come from `SysUtils`, with typed local records keeping pointers in
the same stack slots.

`AnsiLastChar` returns a borrowed pointer into an existing `AnsiString` or `nil`.
`LastDelimiter` returns the character index accounting for multibyte sequences.
`StrNew` returns a separate null-terminated Delphi buffer that the caller frees
with `StrDispose`. Allocation, copying, and deallocation use previously
established names and native boundaries.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/rtl-ansi-copy-delimiters-20261121/verify.py
```

`--work NEW_DIRECTORY` saves DLL and MAP outputs. After editing, build the
[full EXE](../../recovered/README.md) and test empty strings, delimiters inside
multibyte sequences, and buffer allocation/deallocation cycles in an isolated
environment. Edit and behavior checks remain pending.
