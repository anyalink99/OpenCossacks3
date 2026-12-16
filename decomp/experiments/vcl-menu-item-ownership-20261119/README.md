# VCL Menu Item Merging, Insertion, and Deletion

`TMenuItem.MergeWith`, `Insert`, and `Delete` totaling 351 unique bytes are installed. Fresh Delphi MAP, full CFG, relocations, and byte-for-byte replay are verified. [Bounds](forecast.json) · [Proof](proof.json)

Insertion links an item to its parent and assigns the change handler. Deletion removes these links and preserves object state for the owner. Merging synchronizes cross-references and uses Delphi's component free notification. The list type, both error texts, and call sites to the already recovered `RebuildHandle` are verified. The `SubItemChanged` handler is proven as a dependency; its 87 bytes remain in the base EXE.

After editing, build the [full EXE](../../recovered/README.md). Test re-insertion, group ordering, deleting an item from an open menu, and freeing a merged menu. These checks are pending.
