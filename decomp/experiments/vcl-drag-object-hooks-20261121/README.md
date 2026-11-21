# VCL drag-object lifetime hooks

The pinned Delphi 7 `Controls.pas` supplies the editable implementations of
`TDragObject.BeforeDestruction` and `TDragObject.AfterConstruction`.
The original class VMT defines their identity through the matching Delphi
lifecycle slots. Each body invokes the matching `TObject` hook and clears
`Controls.DragSave`, a four-byte class reference initially set to nil. The
next method boundary matches the accepted `TBaseDragControlObject.Create`.

The proof installs 26 bytes, including 26 outside the frozen
index. It records fresh source MAP lines, both complete CFGs, and exact
relocation replay. Run `verify.py` with the recovery interpreter. For future
behavioral changes, edit `decomp/recovered/pascal-vcl-142/Controls.pas`, compile
and validate the recovered executable, then exercise the normal drag loop.
Source-edit and runtime checks are pending.
