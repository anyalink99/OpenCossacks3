# Delphi image-list handles and ListView drag images

This layer installs seven Pascal methods from `ComCtrls.pas`, `Controls.pas`
and `ImgList.pas` using the existing `ListViewOriginAndImagesProbe.dpr` carrier.
It covers starting a drag, assigning the drag image, initializing the backing
bitmap, updating image-list dimensions and handles, releasing a handle, and
setting the background colour. The layer adds 435 indexed bytes and 244 bytes
outside the frozen index.

The proof checks the `DoStartDrag` DMT slot and the complete 196-byte
`InitBitmap` CFG. Its last 35 bytes are the finally handler, continuation and
bitmap cleanup. The verifier checks independently decoded callers, rejects
embedded byte patterns as incoming branches and verifies the relocations for
the two internal finally entries. All seven installed bodies replay exactly.

GDI and common-control operations are bound by their DLL imports. The native
`TBitmap.SetHandle` boundary has a verified `HBITMAP` signature, class width,
import identity and matching instruction shape. Its palette state and Delphi
except handling remain to be recovered. The accepted handle getter now reaches
the [Pascal image-list construction layer](../imagelist-construction-20261118/README.md).
The retained bitmap setter and previously counted methods receive zero
additional source credit here.

Run `python decomp/experiments/vcl-listview-drag-images-20261118/verify.py` to
recompile and verify the methods. The [editable build instructions](../../recovered/README.md)
describe the complete EXE path. Intentional edits and runtime tests for drag
images, replacement and shared image-list handles remain pending.
