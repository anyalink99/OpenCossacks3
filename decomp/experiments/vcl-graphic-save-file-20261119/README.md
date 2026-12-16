# VCL Graphic File Saving

`TGraphic.SaveToFile` totaling 86 unique bytes is installed. Fresh Delphi MAP, full CFG, relocations, and byte-for-byte replay are verified. [Bounds](forecast.json) · [Proof](proof.json)

The method owns the created `TFileStream` and frees it via `finally`. The format is determined by virtual `SaveToStream`. The constructor boundary with the `Mode` parameter and passing zero Windows rights to the next overload is verified. The constructor code remains in the original EXE.

After editing, build the [full EXE](../../recovered/README.md). Test writing to a new test file, open errors, and stream release on an exception inside serialization. These checks are pending.
