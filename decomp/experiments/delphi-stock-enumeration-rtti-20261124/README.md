# Stock Delphi enumeration RTTI names

This round installs 21 shortstrings in Delphi type information for `Classes.TAlignment`, `Classes.TBiDiMode`, `Classes.THelpType`, and `ListActns.TListItemsSortType`. The fields are type names, enumerator names and declaring unit names.

The verifier extracts each unchanged enumeration from the stock Pascal source and compiles the declarations in a separate Delphi 7 library. The exported `TypeInfo` probes have exact MAP ownership and two relocation links to their type records. Both the native and fresh records have matching ordinal layouts, self-reference cells and name positions.

The mixed builder produces 244 bytes from the names. The scoped comparison inverts all 244 template bytes and checks that only the installed fields restore the reference image. Runtime and source-edit checks are pending.
