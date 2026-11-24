# Stock Delphi 7 Classes.WriteObjectProp

The stock Classes unit provides the 511-byte nested body, including 111 bytes
outside the historical chunks. Paired call sites in `TWriter.WriteProperty`
establish the 20-byte parent frame, the parameter spills, the hidden EBP link
and caller cleanup. The detailed MAP identifies the exact Pascal declaration.
The complete finally CFG and all address fields reproduce the native bytes.

The parent writer and its dispatch table remain native dependencies. For a
source edit, change the unit identified in `proof.json`, follow the
[editable build instructions](../../recovered/README.md), and exercise saving
an object property through the writer. Run `verify.py` from the repository
root to compile and replay the baseline body. Source-edit and runtime stages
are pending.
