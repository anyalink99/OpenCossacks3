# VCL control alignment

This layer installs `TControl.SetAlign`, `TWinControl.AlignControls`,
`AlignControl`, and `Realign` from editable `Controls.pas`.
The four methods add 568 indexed bytes and 14 bytes outside the frozen index.

The proof checks the published `TPanel.Align` setter, the virtual
`AlignControls` slot, and the seven one-byte sets in the relocated
`AnchorAlign` table. It tracks both seven-byte finally thunks through native
registrations and closed CFGs. The layout loop binds to the accepted Pascal
`AlignWork` and `DoAlign` bodies. The table and the checked native constructor
remain typed boundaries with zero new source credit. Each installed method
passes exact replay.

Run `python decomp/experiments/vcl-control-alignment-20261118/verify.py` to
recompile the carrier and check the proof. The
[editable build instructions](../../recovered/README.md) cover the full EXE
path. Intentional edits and runtime tests for anchors and realignment remain
pending.
