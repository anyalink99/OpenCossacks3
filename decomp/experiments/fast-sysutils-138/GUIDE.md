# Original SysUtils time and version methods

This layer installs InitPlatformId, CheckWin32Version, ScanTime, and
TryStrToTime from the existing official SysUtils.pas source. These functions
use the native Delphi string ABI and typed original Win32 and locale globals.
The native image owns managed string lifetimes, other global storage and the
remaining initialization and conversion code.

```powershell
python decomp/experiments/fast-sysutils-138/verify.py
python decomp/decomp.py mixed build --project recovered
```

An intentional edit needs fresh proof of the affected ABI, state ownership and
output layout. After building the edited mixed image, compare the affected
version check or locale parse in an owned test environment. Source-edit and
runtime demonstrations are pending for this layer.
