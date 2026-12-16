# VCL ListBox Text Retrieval

`TListBoxStrings.Get` totaling 210 unique bytes is installed. Fresh Delphi MAP, full CFG, relocations, and byte-for-byte replay are verified. [Bounds](forecast.json) · [Proof](proof.json)

For a virtual list, the method queries text from the existing callback. For a regular list, it manages the result string and calls Win32. Index errors use the specific string overload of `TStrings.Error`. The resource loader remains in the original EXE. Full verification of its boundary accounted for differing buffer sizes between the original and compiled variants.

After editing, build the [full EXE](../../recovered/README.md). Test empty and non-empty text, a virtual list, and an index error. These checks are pending.
