# SynEdit mouse cursor event RTTI

This round installs seven shortstrings from the `TMouseCursorEvent` type used by `TSynEdit.OnMouseCursor`. The fields cover the type name and the names and types of its three parameters.

The verifier freshly compiles the unchanged SynEdit library. Its MAP-owned class accessor leads to the `TSynEdit` VMT, class type info, published property and event record. Native and compiler-produced relocation chains identify the same property. The proof checks the method kind, parameter flags, order and shortstring layout in both images.

In the scoped mixed build, all 75 selected bytes are recovered from their source-owned fields after inverting them in `opaque.bin`. Runtime and source-edit tests are pending.
