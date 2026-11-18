# Delphi image-list copying and D2 stream input

This layer installs `Add`, `CopyImages`, `AddImages`, and `ReadD2Stream`
from the editable `ImgList.pas` carrier. The four bodies add 1,115 indexed
bytes and 201 bytes beyond the historical index.

The proof follows all normal and exceptional cleanup paths for temporary
bitmaps and update scopes. It verifies Delphi's two or three finally frames,
resolves the trailing dynamic `Change` call in `Add`, and checks each omitted
tail against the adjacent entry, incoming branches, and relocation targets.
The Pascal carrier uses typed `TBitmap`, `TStream`, and `HImageList` APIs.
The verified native constructor slot and Windows imports remain typed
boundaries. Each installed body passes complete CFG verification and exact
replay.

Run `python decomp/experiments/imagelist-copy-and-stream-20261118/verify.py`
to recompile the carrier and verify the proof. The
[editable build instructions](../../recovered/README.md) cover the full EXE
path. Intentional edits and runtime tests for bitmap copying and legacy stream
input remain pending.
