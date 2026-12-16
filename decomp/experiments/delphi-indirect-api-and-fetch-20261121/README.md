# Indirect Calls in VCL and Indy

Three bodies from editable Delphi 7 sources contribute 476 unique EXE bytes, of which 261 lie outside the prior pinned index.

For `ComboBoxEx`, verified the virtual `Items` setter slot, `CoInitializeEx` pointer type, `ole32.dll` load, and fallback call. For `FlatSB_SetScrollProp` and Indy `Fetch`, procedures are pinned through previously proven address owners and source declarations. All instructions, branches, calling conventions, relocations, and full replay are verified.

`verify.py` builds three probe DLLs. Source-edit and behavior checks remain open.
