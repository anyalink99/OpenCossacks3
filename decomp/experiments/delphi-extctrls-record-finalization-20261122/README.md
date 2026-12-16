# Finalization of Delphi ExtCtrls Color Table

Installed 69 unique bytes outside the historical index. The finalizer from [editable ExtCtrls](../../recovered/pascal-vcl-142/ExtCtrls.pas) checks the unit counter and frees the string fields of all 47 `ColorToPretyName` entries. The compiler stores record width 8 and managed `AnsiString` at offset 4 in RTTI. The source declares color names as resource strings; the table's string fields have null initial values in the native image.

[Proof](proof.json) reconciles all 47 numeric values and initial string slots, confirming RTTI and the paired startup slot of the already accepted initializer. Fresh Delphi MAP, full CFG, ABI, relocations, and exact replay are verified. The main build replaces only the finalizer bytes; the table, resources, and counter remain native dependencies.

To reproduce, run `verify.py` under an active guarded run with the [interval](cases.json). Edit verification requires a separate clone, updated proof, [building a mixed EXE](../../recovered/README.md), and running the color list in an owned process through shutdown. Table editing and in-game execution remain pending.
