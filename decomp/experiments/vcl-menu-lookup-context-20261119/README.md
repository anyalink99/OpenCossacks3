# VCL Menu Item Lookup and Help Context

`TMenu.FindItem` and `GetHelpContext` totaling 156 unique bytes are installed. Fresh Delphi MAP, full CFG, relocations, and byte-for-byte replay are verified for both methods. [Bounds](forecast.json) · [Proof](proof.json)

Lookup uses the existing `IterateMenus` and nested callback `Find`, which accesses the parent function frame. MAP and full CFG confirm the callback identity; its 150 bytes remain in the base EXE. Help context resolution uses type `TPopupMenu`, a registered handle, and the parent item chain. Item ownership stays with the menu.

After editing, build the [full EXE](../../recovered/README.md) and test lookup by command, handle, and shortcut, including nested and merged menus. For help context, test a popup menu's own value and inheritance from an ancestor. These checks are pending.
