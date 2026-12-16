# Internal Data of DragDone and ImageList.WriteData

Two bodies from editable `Controls.pas` and `ImgList.pas` provide 991 unique EXE bytes, of which 384 lie outside the previous fixed index.

`DragDone` reuses the slots of two `TDragObject` methods that write `DragSave`. The probe preserves the compiler-eliminated unused class reference and proves the exact `PtrToNil` slot. For `WriteData`, the types and operations of two cache slots, Win32 API names, strings, and the typed pointer call are verified.

`verify.py` repeats Delphi 7 compilation, MAP binding, full CFG verification, and byte-for-byte replay. Source modification and behavioral verification remain open for both bodies.
