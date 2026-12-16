# SysUtils Resource Tables

Two tables emitted by Delphi 7 for `SysUtils` initialization occupy 720 bytes. Address `00412CBC` holds 29 destinations for exception and I/O error strings; address `00412DA8` holds 40 destinations for fallback month/weekday names and two formatting messages.

Fresh compilation reproduces both loaders and the full initialization and finalization code. Destination addresses are confirmed by the finalizer and previously accepted `GetMonthDayNames` and `FormatError`. Resource descriptors are linked by localized texts and shared shift. Import-slot search excludes the destination arrays themselves. The mixed build restores all 720 tampered bytes and checks the entire affected build block.

[Verification](verify.py) uses original Delphi 7 `SysUtils` and archived address-binding proofs. Full build and game launch remain for integration.
