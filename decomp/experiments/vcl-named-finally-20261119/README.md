# VCL Cleanup Branches for Palettes, Patterns, and Docking

`UpdateDIBColorTable`, `TPatternManager.FreePatterns`, and `TDockZone.SetControlName` totaling 436 unique bytes are installed, including 44 bytes between indexed regions. A fresh MAP confirms the bodies in `Graphics.pas` and `Controls.pas`. The verifier checks named native bounds, full CFG, ABI, relocations, and byte-for-byte replay. [Bounds](forecast.json) · [Proof](proof.json)

Palettes, patterns, and strings retain their prior owners. After editing, build the [full EXE](../../recovered/README.md) and test DIB colors, deleting multiple patterns, and name handling during dock loading. These checks are pending.
