# VCL Docking, Mouse Capture, and Window Messages

Six Controls bodies totaling 1,022 unique bytes are included in the local build. `TWinControl.WndProc` handles window messages, while `GetCaptureControl` identifies the control holding mouse capture. The docking family checks target validity, selects a matching target, and computes zone bounds. [Inventory](forecast.json)

A fresh MAP points to the original Pascal implementations. Linked read or write sites are confirmed for `CaptureControl`, `DragObject`, and table data. Existing VCL objects and Windows retain ownership of window handles and capture state. Full CFG and replay verified all six bodies. [Proof](proof.json)

To verify an edit, build the [full EXE](../../recovered/README.md) from the working copy. In an isolated launch, test valid and occluded dock targets, mouse capture and release, and handling of the corresponding window messages. Edit and GUI checks remain pending.
