# Classes.TThread.Create

Wired the full 208-byte Delphi 7 Pascal constructor body at `0x42de98` into the main build. Beyond the historical boundary sit the `finally` handler and constructor frame-teardown tail—38 bytes outside the old index.

Fresh compilation checks MAP, full-range ownership, constructor ABI, CFG, and byte-exact relocation/replay. The verifier resolves `BeginThread` and `ThreadProc` via named boundaries, `GetLastError` via PE IAT, and `SThreadCreateError` via resource lookup with confirmed `HInstance`. Exception class `EThread` is verified by VMT name and size.

Editing starts in `decomp/recovered/pascal-fast-rtl-123/Classes.pas`. Behavioral tests for thread creation and error paths after edits remain pending.
