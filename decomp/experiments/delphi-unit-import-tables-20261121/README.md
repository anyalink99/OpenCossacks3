# Delphi 7 Initializers with Import Tables

Six bodies from `Buttons`, `Dialogs`, `ExtCtrls`, `Forms`, `IdComponent`, and `Menus` have been recovered. The Pascal sources provide 364 new EXE bytes, all outside the previous fixed index.

Ownership is confirmed by positions in the paired initialization and finalization tables. Each body is verified for full CFG and relocation fields, the ABI of the corresponding Delphi loader, entry count, and import order. Resource string references are checked against PE data, and the `HintWindowClass` binding against class `THintWindow`. No credit is claimed for the tables themselves or the system loaders.

`verify.py` reproduces fresh compilation and byte-for-byte replay across separate probe DLLs. Source edit and behavioral checks remain open.
