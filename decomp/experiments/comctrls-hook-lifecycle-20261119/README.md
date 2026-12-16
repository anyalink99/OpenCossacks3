# ComCtrls Menu Hook Lifecycle and Button Lookup

`InitToolMenuHooks`, `ReleaseToolMenuHooks`, and the separate body of nested `FindButton` (283 unique bytes) are included in the local build. [Source](../../recovered/pascal-vcl-142/ComCtrls.pas) · [Proof](proof.json)

The accepted bodies use the original hook slots, menu item references, and index. Hook installation and removal are confirmed by matching Win32 targets and independent accesses to the slots. `FindButton` operates on the original toolbar and returns a borrowed reference. Native data owners, the external `ToolMenuGetMsgHook` callback, and its remaining dependencies are preserved.

A fresh `verify.py` via guarded run checks all three bodies against the Delphi DLL/MAP, including full CFGs, ABI, and replay. For edit testing, build a [full image](../../recovered/README.md) from a working copy and test hook install/uninstall and next/previous button selection in your own process. Those scenarios remain open.
