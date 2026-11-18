# VCL non-client border painting

This layer installs `TWinControl.WMNCPaint`, `TThemeServices.PaintBorder`,
and the `TThemedEdit` overload of `GetElementDetails` from the editable
Delphi Controls and Themes units. The three bodies contribute 1,084 indexed
bytes and 14 bytes beyond the frozen index.

The proof verifies `WM_NCPAINT` in the native and compiled DMTs. It checks
all four bevel and edge flag arrays, the separate Windows and MultiMon
system-metric calls, and both seven-byte finally thunks. The themed border
call uses the `teEditTextNormal` selector and the typed details result,
which identify the precise overloaded method in the MAP. All three complete
CFGs replay exactly. The tables and verified metric storage continue to use
their native bindings.

Run `python decomp/experiments/vcl-nonclient-border-20261118/verify.py` to
recompile the carrier and check the proof. The
[editable build instructions](../../recovered/README.md) cover the full EXE
path. Intentional edits and runtime tests for theme-enabled and classic
border painting remain pending.
