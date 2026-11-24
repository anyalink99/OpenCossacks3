# Stock Delphi Menus.Error

The 28-byte Pascal body reproduces the native resource-string exception call.
The relocated class cell is checked against the EMenuError VMT and Delphi class
metadata in both images. The nested ReturnAddr assembly helper remains a
native dependency and earns zero source credit. The caller supplies the
resource-string pointer and exception address follows the stock RTL unwinding
contract.

Run `verify.py` from the repository root. For an edit, use the pinned Menus.pas
and follow the [editable build instructions](../../recovered/README.md).
Exercise a menu error through its owning application path. Source-edit and
runtime stages are pending.
