# VCL Common Dialogs and Window Handle Lookup

`Dialogs.DialogHook`, `ExplorerHook`, `CallDefWndProc`, `TCommonDialog.MessageHook`, `Controls.FindControl`, and `IsDelphiHandle` are installed into the local Pascal project. The six functions occupy 519 unique bytes. [Proof](proof.json) · [Selection](forecast.json)

Dialog handlers borrow the current `TCommonDialog`, forward control to the previous window procedure, and service registered messages. The proof verifies storing `Self` in `TaskModalDialog`, reading the same cell in both callbacks, and initializing `HelpMsg`, `FindMsg`, and `WndProcPtrAtom` via Win32 in both images. Controls validates handles and returns a borrowed reference. Native state addresses and initialization remain dependencies. `TFindDialog.MessageHook` and `TWinControl.CreateSubClass` remained outside the proven layer due to extra operands.

A fresh `verify.py` via guarded run verifies CFG, ABI, relocation, and byte-exact replay on one DLL/MAP pair. Testing edits requires a working copy of the [Pascal project](../../recovered/README.md), a full image, and launching an owned process invoking standard, file, and help dialogs. Source-edit and GUI checks remain separate stages.
