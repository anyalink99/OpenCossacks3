# Delphi image-list lifecycle and drag completion

This layer installs seven complete Pascal methods (516 indexed bytes) from
`ImgList.pas` and `Controls.pas`. It includes the image-list destructor, update
counter, background colour query, bitmap validation and bitmap-handle getter,
plus the drag-image lock and completion methods. The source carrier is
`pascal-imagelist-construction/ImageListCreationProbe.dpr`.

The verifier pairs the destructor with the relocated VMT slot and the Delphi
destruction ABI. Each complete CFG replays to the native bytes with verified
dependency targets. `CheckImage` uses the existing `SInvalidImageSize`
descriptor and the native resource loader. `DragLock` and `EndDrag` use the
validated common-control and cursor imports. The separate `CombineDragCursor`
body still requires a typed proof for the `Forms.Screen` global and the
complete finally interval. Its native boundary remains in use.

Run `python decomp/experiments/imagelist-lifecycle-20261118/verify.py` to
rebuild the carrier and check the proof. The [editable build instructions](../../recovered/README.md)
describe the full EXE path. Intentional edits and runtime tests of resource
release, drag completion and bitmap input validation remain pending.
