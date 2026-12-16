# Delphi 7 ANSI Buffer Formatting

Installed the `StrFmt(Buffer, Format; Args)` overload (73 bytes).
[Proof](proof.json) matches full CFGs, MAP, and bindings for
`SysUtils.FormatBuf`, C-string length, and the returned pointer.

[RTLFormatProbe.dpr](../../recovered/pascal-rtl-ansi-format-20261121/RTLFormatProbe.dpr)
preserves the original `SysUtils` algorithm with a typed local pointer.
The function writes a null terminator after the formatted output and returns
the passed buffer. Buffer ownership and capacity remain the caller's
responsibility. Passing `nil` for either pointer returns `nil`.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/rtl-strfmt-20261121/verify.py
```

After a trial edit, build the [full EXE](../../recovered/README.md)
and test formatting, null-terminator placement, and both `nil` branches in an
isolated environment. Trial edit and in-game execution remain pending.
