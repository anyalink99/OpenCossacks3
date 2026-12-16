# Delphi Dialogs, Brush, and Cursors

This batch wires seven bodies totaling 3,166 bytes from Delphi 7. The
`VCLWindowGraphicsProbe` harness uses sources from prior `VCLProbe142` and adds
explicit references so the linker preserves methods and dialog functions in DLL and MAP.

- `Dialogs`: `CreateMessageDialog`, `InputQuery`, `TMessageForm.CustomKeyDown`, and
  `TMessageForm.HelpButtonClick`. Sources preserve `TMsgDlgType` and
  `TMsgDlgBtn`, managed string cleanup bounds, and existing ownership of
  child form components.
- `Graphics`: `TCanvas.BrushCopy` and `TCanvas.FloodFill`. Sources preserve
  mask lifetime, GDI object selection, and `TCanvas` lock ordering.
- `Forms`: `TScreen.SetCursors`. Source sets the cursor via existing
  `TScreen` storage and preserves entry-removal order.

Verification recovers bindings to `Application` and `Screen` slots via
`Controls.InitControls`. Dialog tables, strings, VMTs, resources, and RTL ABI
are checked separately. Initialization and storage for those data remain in the
native image; their bytes are not counted in this batch's gain.

Local exact run from the repository root:

```powershell
python decomp/experiments/delphi-dialog-and-canvas-20261121/verify.py
```

For editing, use `Dialogs.pas`, `Graphics.pas`, and `Forms.pas` in
`decomp/recovered/pascal-vcl-142`. After updating proofs, build and
window testing follow the [VCL guide](../../recovered/pascal-vcl-142/README.md)
and [CONTRIBUTING](../../../CONTRIBUTING.md). Editing and in-game execution
for these seven bodies have not yet been tested.
