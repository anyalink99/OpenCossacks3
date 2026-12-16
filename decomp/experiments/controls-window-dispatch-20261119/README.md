# Controls Window Identification and Dispatch

`ObjectFromHWnd`, `TWinControl.DefaultHandler`, and `TWinControl.CMShowingChanged` (351 unique bytes total) are included in the main Pascal build. [Source unit](../../recovered/pascal-vcl-142/Controls.pas) · [Proof](proof.json)

Message registration in `InitControls`, passing its ID to `SendMessageA`, and comparison in `DefaultHandler` confirm the shared `RM_GetObjectInstance` slot. `ObjectFromHWnd` checks the window's owning process and returns a borrowed `TWinControl` reference. For `CMShowingChanged`, the boolean index `FShowing`, two words from Win32 constants, and passing the selected value to `SetWindowPos` are verified. The table, registration, and other original storage remain dependencies.

A fresh `verify.py` via guarded run rebuilds DLL/MAP and reconciles the three bodies against frozen CFG, ABI, relocation, and replay proofs. To test an intentional edit, modify Controls in a working copy, build a full image per the [guide](../../recovered/README.md), and verify handle-to-object lookup, default message handling, and hiding/showing a child window in an owned process. Those behavioral tests remain open.
