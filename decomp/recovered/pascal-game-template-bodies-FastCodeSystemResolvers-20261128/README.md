# Windows DEP Pointer Initialization

`FastCodeSystemResolvers.pas` reproduces the stock initialization of `_Unit30`. It stores the addresses of `GetProcessDEPPolicy`, `SetProcessDEPPolicy`, and `GetSystemDEPPolicy` from `kernel32.dll` into three native slots. The pointers belong to the process. API calls go through the existing import entries, while the name strings remain bound to native constants.

Entry point `0x00418340` is confirmed by IDR and the Delphi startup table. Fresh compilation, full CFG, relocations, and replay verify the contiguous range `[0x00418340, 0x00418398)`. The editing workflow is described in `decomp/README.md`. To change the set of resolved functions, preserve the signatures expected by slot consumers and re-run the proof, EXE build, and launch test. Source editing and launch testing are expected.
