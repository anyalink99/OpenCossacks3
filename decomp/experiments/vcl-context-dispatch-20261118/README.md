# Delphi context-menu, docking and ListView hint handlers

The layer installs four Pascal methods from `pascal-vcl-142/Controls.pas` and
`pascal-vcl-142/ComCtrls.pas`. It includes both levels of `WMContextMenu`, the
`TWinControl.DockDrop` method, and the ListView-specific `CMHintShow` handler.
All 777 bytes are in independently established ranges outside the frozen index.

The native and compiled dispatch tables confirm selector `123` on both
control classes, `-73` for docking, and `-20432` for hint dispatch. The proof
checks class widths, full CFGs, inherited calls, the `TPoint` overload of
`Classes.InvalidPoint`, the `SmallPoint` helper, Win32 imports, and the string
cleanup and exception frame in `CMHintShow`. The compiled bodies replay to the
exact native intervals. The imported and previously admitted dependencies
receive zero new source credit.

Run `python decomp/experiments/vcl-context-dispatch-20261118/verify.py` to
recompile the carrier and verify the proof. The [editable build instructions](../../recovered/README.md)
cover the complete EXE path. Source-edit demonstrations and runtime tests for
keyboard context-menu placement, docking and ListView hints remain pending.
