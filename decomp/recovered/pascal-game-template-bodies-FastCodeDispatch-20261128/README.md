# FastCode Implementation Dispatch Table

The `_Unit29` initialization selects 14 RTL implementations according to CPU class. In `FastCodeDispatchInit.pas`, each branch assigns the same pointers from `GCFastCodeDispatchInit.pas`, after which the stock bound procedures install the chosen implementations at the system entry points. The slots and values belong to the native process; no live objects are instantiated from them.

The initialization entry point `0x00417930` is confirmed by the Delphi startup table and the IDR map. The closed CFG owns the range `[0x00417930, 0x00418171)`, including all 14 relocated entries of the Pascal `case` table. Delphi 7 generates the body and counter on a fresh compilation. `verify.py` verifies the strict CFG, relocations, and the entire range during replay.

To modify implementation selection, edit the `case` branch, verify an ABI compatible with the original slot, and update the proof. Build the full EXE following `decomp/README.md` and test launching in a separate directory with controlled assets. Source editing and launch testing are expected. The native CPU-specific function implementations and jump installers remain outside the boundary of this module.
