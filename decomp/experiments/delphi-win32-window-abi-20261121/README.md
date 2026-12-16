# Win32 Window Wrappers from Windows.pas

Two functions provide 172 unique bytes of the original EXE. The probe compiles editable `Windows.pas` with full declarations of `CreateWindowExW` and `CreateWindow`. Verification distinguishes the Delphi register ABI from the `stdcall` imports they invoke, the number of stack bytes popped, and x87 control-word restoration.

Ownership of the wide variant is confirmed by a previously proven call from TNT. The narrow variant is anchored to a fixed range and the `TApplication` class-registration context; the caller body is used only as evidence. Full CFGs, relocations, and replay are recorded in `proof.json`.
