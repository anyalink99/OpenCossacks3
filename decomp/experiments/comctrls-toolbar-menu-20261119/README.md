# ComCtrls Toolbar Menu

`ToolMenuKeyMsgHook` and `TToolBar.InitMenu` (258 unique bytes total) are included in the local Pascal build. The carrier compiles from [ComCtrls.pas](../../recovered/pascal-vcl-142/ComCtrls.pas). The hook forwards keyboard messages to the toolbar. Initialization writes a borrowed toolbar reference and installs the hook whose state is managed by ComCtrls.

The `ToolMenuHook` address is confirmed by native and compiled `WH_MSGFILTER` registrations, passing the same value to `UnhookWindowsHookEx`, and zeroing it out. Bindings for the second hook and toolbar receiver are confirmed by a previously accepted verifier. Full proof of the separate `ToolMenuGetMsgHook` stopped on an unproven branch pair in `TMenuItem.GetParentMenu`. [Forecast](forecast.json) · [Proof of two functions](proof.json)

A fresh `verify.py` runs via guarded run and verifies full CFG, ABI, relocation, and replay of both bodies. Edit verification requires a working copy, a full image per the [guide](../../recovered/README.md), and testing menu open/close, keyboard input, and deactivation in an owned process. The edit and GUI scenario remains open.
