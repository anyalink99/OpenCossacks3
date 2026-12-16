# VCL Clipboard Graphics Operations

Six TClipboard methods totaling 631 unique bytes are installed, all 631 outside the historical index. [Bounds](forecast.json) · [Proofs](proof.json)

The batch covers image and palette assignment, retrieving graphics, dispatching by graphic class, and releasing the clipboard object. The proof binds the VMTs of TPicture, TBitmap, TMetafile, and TGraphic, the SInvalidClipFmt resource, and the shared FClipboard global via the destructor and Delphi unit finalization.

Win32 formats, system clipboard ownership, and format-specific load/save implementations retain their existing bindings. After editing, build the [full EXE](../../recovered/README.md) and test transferring an image and palette in an isolated session. Source-edit and runtime verification remain pending.
