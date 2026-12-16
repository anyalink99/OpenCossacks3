# FastCode Implementation Dispatch Table

Initialization of `_Unit29` selects 14 RTL implementations based on CPU class. In `FastCodeDispatchInit.pas`, each branch assigns the same function pointers from `GCFastCodeDispatchInit.pas`, after which standard bound routines install the selected implementations at system entry points. Slots and values belong to the native process; no runtime objects are instantiated from them.

The initialization entry `0x00417930` is confirmed by the Delphi startup table and IDR map. The closed CFG owns the range `[0x00417930, 0x00418171)`, including all 14 relocated entries of the Pascal `case` jump table. Delphi 7 generates both the body and the unit counter on fresh compilation. `verify.py` verifies strict CFG, relocations, and the full range via replay.

To change an implementation choice, edit the `case` branch, verify ABI compatibility with the original slot, and update the proof. Build the full EXE per `decomp/README.md` and test launch in an isolated directory with controlled assets. Source edits and runtime launch remain pending. Native CPU-specific implementations and trampoline installers lie outside this module's boundary.
