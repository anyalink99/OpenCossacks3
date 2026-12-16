# SysUtils Startup from RTLProbe123

The initializer from editable `SysUtils.pas` contributes 113 unique EXE bytes outside the prior pinned index. Ownership is established via paired lifecycle tables and the counter inside the `finally` prologue.

For the import tables, verified the ABI of both loaders, all 29 and 40 entries, destinations, and resource strings. `ModuleIsCpp` binding follows from the named `Boolean` field and the `HInstance` address used by both sets of resource descriptors. For `HexDisplayPrefix`, verified its initial value and conditional assignment in the initializer.

`verify.py` replays fresh `RTLProbe123` compilation, MAP, full CFG, relocations, and byte-exact replay. Source-edit and behavior tests remain open.
