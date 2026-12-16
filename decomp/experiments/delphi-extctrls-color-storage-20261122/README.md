# Initial Data of Delphi ExtCtrls Color Table

The standard mixed builder now reproduces 376 unique bytes of `ExtCtrls.ColorToPretyName` from [editable Pascal](../../recovered/pascal-vcl-142/ExtCtrls.pas). Each of the 47 entries stores a color code and a null initial pointer to a managed string. `ExtCtrls` owns table initialization and string cleanup; names are loaded from Delphi resources at runtime.

[Proof](proof.json) links the array to its MAP symbol, record RTTI, and the [accepted finalizer](../delphi-extctrls-record-finalization-20261122/README.md). The generated NASM input holds typed values from a fresh Delphi DLL. Strict verification inverted all 376 bytes in a separate copy of `opaque.bin`: building without the producer kept the inversion, while building with the installed producer restored the original template byte-for-byte.

To reproduce, run `verify.py` under guarded run with the [exact interval](cases.json). To edit the fixed entry count, use a separate copy, edit the Pascal initializer, update the source hash, and regenerate the table input; then [build a mixed EXE](../../recovered/README.md) and test the color list in an owned process. Editing and in-game execution remain pending.
