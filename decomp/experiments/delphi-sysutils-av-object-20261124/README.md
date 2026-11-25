# SysUtils access-violation formatting helper

This round installs the complete `SysUtils.CreateAVObject` body. The archived Delphi routine supplies the formatting branches, exception class and managed cleanup. A typed pointer record puts the access address in the native stack slot.

The verifier freshly compiles the Pascal unit and checks the nested MAP declaration and the parent call from the accepted `GetExceptionObject`. It matches the static-link ABI, both named Win32 imports, the `EAccessViolation` VMT and four resource cells through their relocated descriptors and all resource languages. The full CFG includes the cleanup thunk and continuation past the historical boundary.

The mixed build installs 465 Pascal bytes, including 14 outside the old index. Runtime and source-edit validation are pending.
