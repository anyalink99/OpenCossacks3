# Managed Data of Grids and WinHelpViewer

`Grids.NewStrItem`, `Grids.DisposeStrItem`, and `TWinHelpViewer.GetViewerName` are included in the build, three bodies totaling 73 unique bytes. [Bounds](forecast.json)

Full RTTI of the 8-byte `TStrItem` with a string at offset 4 is verified. In both builds, allocating and freeing the record use the same own descriptor. The `ViewerName` string is bound via its sole cleanup in the finalizer. Fresh MAP of the original probe, full CFG, ABI, and repeated byte-for-byte replay are confirmed. The descriptor, existing global field, and RTL calls retain native owners. [Proof](proof.json)

After editing, build the [full EXE](../../recovered/README.md). For the grid, test inserting and freeing an entry with a non-empty string. For WinHelp, test reading the name before closing the viewer and its proper finalization. These edit checks remain pending.
