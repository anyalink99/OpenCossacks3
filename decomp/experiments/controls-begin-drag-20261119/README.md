# Controls BeginDrag

The body of `TControl.BeginDrag` (194 unique bytes) is included in the local Pascal project. New evidence links `TMouse` creation and storing its result in `InitControls` with reading `Mouse.DragThreshold` in both images. It complements verification of the exception string and the full body of `PointToSmallPoint`. [Source](../../recovered/pascal-vcl-142/Controls.pas) · [Proof](proof.json)

`Self` and the `Mouse` object reference are borrowed. The source preserves object lifetime, state registration, and original window callback invocations. Pinned `verify.py` via guarded run rebuilds DLL/MAP, verifies full CFG and ABI, and reproduces the original bytes.

For a future edit test, use a working copy, a [full build](../../recovered/README.md), and an owned process covering default and zero thresholds, form dragging, and terminating an active drag. Edit and behavior checks remain open.
