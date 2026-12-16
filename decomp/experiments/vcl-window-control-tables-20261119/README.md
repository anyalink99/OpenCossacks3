# VCL Memo Tables, Visibility, and Monitor Selection

`TControl.Dragging`, `TCustomMemo.CreateParams`, nested `Forms.SetVisible`, and `TScreen.MonitorFromPoint` are included in the local Pascal build. The four functions occupy 248 unique bytes. [Proof](proof.json) · [Selection](forecast.json)

For Memo, full alignment, scrollbar, and word-wrap arrays are verified against original Win32 constants. Visibility uses its own boolean cell and two original flag words. Monitor lookup preserves the original MultiMon stub, left and right `TPoint` coordinates, and enum values. `Dragging` compares `Self` with a borrowed reference to original state. MultiMon initialization, other window calls, and storage remain native.

A fresh `verify.py` via guarded run checks Delphi DLL/MAP, full CFG, ABI, and replay. Verifying an edit requires a working copy of the [Pascal project](../../recovered/README.md), a full EXE, and Memo, window visibility, monitor selection, and dragging scenarios in your own process. These scenarios remain pending.
