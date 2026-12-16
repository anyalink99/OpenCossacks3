# Delphi System Startup and Shutdown

Installed 294 unique bytes outside the historical index from [System sources](../../recovered/pascal-system-file-allocator/System.pas). Startup code configures RTL handlers, FPU state, standard streams, command-line string, code page, and main thread ID. Shutdown code closes the three standard streams and tears down the Delphi allocator.

[Proof](proof.json) confirms both startup-table entries, detailed MAP for `System` and `SysInit` sources, Win32 ABI, offsets inside three `TTextRec` records, and initial variable values. Full CFG and exact relocation replay are verified on a fresh DLL. Bytes of variables and called routines remain with their prior owners.

To reproduce, run `verify.py` under an active guarded run with the [two intervals](cases.json). For edit testing, use a separate clone and [build a mixed EXE](../../recovered/README.md), then verify startup with redirected streams, command-line parsing, and clean exit in an owned process. Source editing and in-game execution remain pending.
