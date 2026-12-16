# RTL and VCL Literals

15 Delphi 7 data declarations totaling 210 unique bytes are wired into the main build. They include an empty `set of Char` from `InitSysLocale`, the period string from `ExceptionErrorMessage`, two window class names, and 11 complete immutable AnsiStrings from `Dialogs.ButtonNames`. Sizes include AnsiString headers and null terminators; inter-string padding is excluded from credit.

Addresses are established from fresh Delphi MAPs, full replay of two Pascal bodies, and previously proven VCL initial-state pointers. The main mixed builder emits values from typed manifest fields. Verification inverts those 210 bytes in an isolated template and builds affected sections in control and working modes: the working mode restores the exact image while the control preserves the tamper.

`proof.json` links each field to its Pascal source and physical interval. Supported edits preserve field size. Post-edit behavioral verification remains pending.
