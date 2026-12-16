# TJPEGImage Methods

`Draw`, `GetWidth`, and `ReadData` are included in the local build, totaling 113 unique bytes of Delphi Pascal. The methods handle drawing, reading width, and loading from a stream. The existing `TJPEGImage` owns the instance and its image; lifetime of the passed stream stays with the caller. The IJG codec remains a native dependency. [Proof and slots](proof.json)

A fresh build bound each implementation to Pascal lines via MAP. Class name, instance size, the corresponding relocatable virtual slot, full CFG, ABI, and replay were verified in both images.

To verify an edit, build the [full EXE](../../recovered/README.md) from the working copy and use your own small JPEG file. Test loading from a stream, reported width, and drawing in an isolated scenario. Edit and GUI checks remain pending.
