# Delphi image-list D3 stream input

This layer installs `TCustomImageList.ReadD3Stream` from editable
`ImgList.pas`. It recovers the initial read, the retry with the old
Common Controls header corrected, and the resource-backed read error.
The complete body is 454 bytes, including 358 bytes outside the frozen index.

The native and compiled CFGs include one separate finally frame and two
nested frames. The proof verifies all three registrations, exact branch
and relocation bindings, and the end of the error path before `ReadData`.
It verifies the `TStreamAdapter` constructor at its borrowed-stream ABI,
the `ImageList_Read` IStream import, the three class self-cells and widths,
and every available language in the `SImageReadFail` resource descriptor.
These verified dependencies carry zero additional source credit.

Run `python decomp/experiments/imagelist-d3-stream-20261118/verify.py` to
recompile the carrier and verify the proof. The
[editable build instructions](../../recovered/README.md) cover the full EXE
path. Intentional edits and runtime tests for the retry and failure cases
remain pending.
