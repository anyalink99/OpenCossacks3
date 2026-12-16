# SynEdit DragDrop and Undo-Block Exit

Recovered `TCustomSynEdit.DragDrop` and `UnlockUndo` (called from the cleanup branch) from [SynEdit.pas](../../recovered/pascal-synedit79/upstream/SynEdit.pas). The paired Delphi DMT selector confirms drag-drop ownership. Proofs check full CFG, `finally` blocks, exact drag-source type, and both unlock calls. The already accounted lock counter remains a dependency.

`python decomp/experiments/delphi-synedit-drag-and-undo-20261121/verify.py` recompiles the harness and reproduces 954 bytes. Edit testing via full EXE and in-game execution remain open stages.
