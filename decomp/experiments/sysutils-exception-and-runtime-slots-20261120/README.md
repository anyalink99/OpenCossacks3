# Delphi SysUtils Exception Handlers and RTL Pointers

Seven bodies from [SysUtils.pas](../../recovered/pascal-fast-rtl-123/SysUtils.pas) install and release exception handlers, look up exception classes by error code, format Variants through installed procedures, and select the GetDiskFreeSpaceExA handler.

Verification repeats the Delphi 7 build, confirms owners via MAP, verifies the full CFG, and replays machine bytes after relocations. The class table is verified across all 22 entries and RTTI. For each system handler, initialization instructions and slot are verified. Exception resources are checked by text and module. Both formatting functions preserve AnsiString and WideString types and invoke the assigned Variants procedures.

The manifest wires these bodies into the full build per [CONTRIBUTING.md](../../../CONTRIBUTING.md). The class table, pointer storage, and external procedures retain their native owners. Source-edit and modified-EXE behavior checks remain pending.
