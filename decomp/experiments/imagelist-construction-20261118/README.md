# Delphi image-list construction and dimensions

The layer installs seven Pascal methods from `pascal-fast-vcl-117/ImgList.pas`
through `pascal-imagelist-construction/ImageListCreationProbe.dpr`. It includes
initialization, Win32 image-list creation, setting width and height, count,
deleting one image and clearing the list. The installation accounts for 524
indexed bytes and 132 bytes outside the frozen index. The latter are the two
relocated `Controls.TImageList` width and height setter entries.

The verifier checks the initialization VMT slot, both published setter
signatures, native ownership, complete CFGs and the imported common-control
entry points. It identifies the Boolean mask table and the resource descriptors
for invalid size, list and index. Both images resolve each descriptor to the
same strings in all available languages. The native module handle cell is
verified through the executable initialization path. The active resource
loader and its native 4 KiB buffer remain in place. The data spans and runtime
helpers receive zero additional source credit. All seven Pascal bodies replay
to their exact native bytes.

Run `python decomp/experiments/imagelist-construction-20261118/verify.py` to
regenerate the carrier, MAP and proof. The [editable build instructions](../../recovered/README.md)
cover the complete EXE path. Source-edit and runtime checks for image-list
creation, resize and error paths remain pending.
