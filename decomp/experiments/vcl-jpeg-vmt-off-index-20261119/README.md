# Off-Index Virtual Methods of TJPEGImage

Seven Delphi methods totaling 425 unique bytes outside the fixed index are included in the local build. They cover height, palette, stream reading and writing, and clipboard format export. [Inventory and bounds](forecast.json)

A fresh MAP binds addresses to Pascal lines. `TJPEGImage` class headers and slots, full CFG bounds, ABI, and replay were checked. Ownership of the image and palette is determined by the existing VCL instance. The stream belongs to the caller. The IJG codec keeps its native implementation. [Proof](proof.json)

To verify an edit, build the [full EXE](../../recovered/README.md) from the working copy. In an isolated test, verify the target operation on your own JPEG and reading back the written stream. Edit and GUI checks remain pending.
