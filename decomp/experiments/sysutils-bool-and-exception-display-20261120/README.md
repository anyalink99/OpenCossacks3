# Delphi SysUtils Boolean Conversion and Exception Display

This batch installs Boolean conversion, string-table checks, and exception display from [SysUtils.pas](../../recovered/pascal-fast-rtl-123/SysUtils.pas).

For all four bodies, a fresh Delphi 7 build produces the code and MAP. Verification covers the full CFG, interval ownership, and byte-exact replay after relocations. TrueBoolStrs and FalseBoolStrs metadata confirm four-byte AnsiString elements. The numeric path verifies the TryStrToFloat overload for Extended. The console path uses the same global fields as System.WriteErrorMessage. The dialog title is verified by resource and module.

Integration into the full EXE is described in [CONTRIBUTING.md](../../../CONTRIBUTING.md). Edit and runtime behavior tests of the modified image remain pending. String storage, console output, and the dialog resource retain their native owners.
