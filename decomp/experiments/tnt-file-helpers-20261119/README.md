# TNT Unicode Paths and File Errors

Eight bodies totaling 1,216 unique bytes are installed from Pascal. 51 bytes inside Delphi handlers lie outside the historical index. Fresh MAP binds the bodies to `TntWindows.pas` and `TntSysUtils.pas`. The full CFG includes cleanup branches registered in `FS`. Relocation replay reproduces all installed bytes. [Bounds](forecast.json) · [Proofs](proof.json)

Recovered UNC subpath and buffer-length handling, ANSI and Unicode branches for full paths, Win32 error code formatting, file opening, and exception construction. `Tnt_GetFullPathNameW` is bound to `GetFullPathNameW` and `GetFullPathNameA`. `WideLibraryErrorMessage` is bound to `FormatMessageW` and `FormatMessageA`. The recovered file-stream constructor invokes the installed procedures at the same native addresses.

After editing, build the [full EXE](../../recovered/README.md). Test Unicode and UNC names, exact and undersized buffers, open-mode variants, and unknown error codes. Source-edit and execution verification remain pending.
