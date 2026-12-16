# Toolbar Menu Window Message Hook

`ComCtrls.ToolMenuGetMsgHook` (724 unique bytes) is included in the local Pascal build. The hook binds Windows messages to the active item of an open toolbar menu and handles pointer and keyboard item navigation. State cleanup and hook removal remain with `ReleaseToolMenuHooks`. [Previous batch](../comctrls-toolbar-menu-20261119/README.md)

Replay on the saved DLL/MAP completed verification of all calls. For `Menus.TMenuItem.GetParentMenu`, the entire parent-chain traversal loop was checked; for `Menus.TMenu.FindItem`, the full CFG and nested callback relocation were checked; and `Windows.HiWord` was matched across four bytes. These dependencies are needed to bind the hook and add no credited bytes. [Proof and bindings](proof.json)

For edit testing, build a [full EXE](../../recovered/README.md) from a working copy. In an isolated launch, test menu opening, keyboard and pointer item navigation, closing with Escape, and hook removal. Edit and GUI testing remain open.
