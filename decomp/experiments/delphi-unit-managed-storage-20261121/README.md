# Initialization and Finalization with Delphi RTTI

Four bodies from `Graphics`, `Menus`, and `Themes` provide 638 unique EXE bytes outside the previous fixed index.

The `Graphics` initializer uses full ordinal RTTI for `TColor` and `TFontCharset`, verified against Pascal declarations and the `RegisterIntegerConsts` consumer. The `Graphics` finalizer uses the `TIdentMapEntry` record with one managed `String` field. For `Menus`, 18 caption slots, the resource import table, and the `String` type are matched. The remaining strings are verified against source declarations, full values, and release calls.

`verify.py` repeats fresh Pascal compilation, lifecycle table binding, full CFG verification, and exact replay. Source modification and behavioral checks remain open.
