# Find Dialog Flags and Window Class Instance

`TFindDialog.MessageHook` and `TWinControl.CreateSubClass` are installed into the local build, totaling 329 unique bytes. The hook reads Windows response flags and dispatches find and replace events. The window method looks up the class descriptor under the appropriate application or library instance. [Inventory](forecast.json)

After the first pass, all 13 `FindOptions` DWORD entries, their indexing, and flag handling are verified. For `MainInstance`, writing from `TLibModule.Instance` at EXE startup, checking at DLL startup, and passing the value to `GetClassInfoA` are confirmed. Fresh MAP from the source batch and replay on the same DLL confirm full CFG, ABI, and replay. [Proofs](proof.json)

To test an edit, build the [full EXE](../../recovered/README.md) from a working copy. In an isolated run, test find, replace, and closing the dialog, or the targeted window-class resolution path. Source-edit and GUI scenarios remain pending.
