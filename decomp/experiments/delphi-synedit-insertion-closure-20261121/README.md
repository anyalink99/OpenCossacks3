# SynEdit Insertion Closure

Four bodies from [SynEdit.pas](../../recovered/pascal-synedit79/upstream/SynEdit.pas) recover insertion mode dispatch, plain-text and whole-line insertion, and mark updates. Ownership is confirmed by paired direct calls from installed `TCustomSynEdit.SetSelTextPrimitiveEx` via nested `InsertText`. The proof verifies declarations, MAP lines, two local `[scCaretX]` set constants, full CFG, and address fields.

`TSynEditStringList.InsertLines` remains an external typed dependency; its range is claimed per the local claims snapshot.

Run `python decomp/experiments/delphi-synedit-insertion-closure-20261121/verify.py` for a fresh harness build and replay check of 1,876 bytes. End-to-end edit testing with full EXE and in-game execution remain open stages.
