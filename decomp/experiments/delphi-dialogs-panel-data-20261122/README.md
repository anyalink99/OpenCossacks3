# Delphi Dialog Results and Panel Styles

Three tables totaling 64 bytes are wired into the main mixed builder: `Dialogs.ModalResults` (44 bytes), `TCustomPanel.CreateParams.BorderStyles` (8 bytes), and `TCustomPanel.Paint.Alignments` (12 bytes).

Verification extracts typed declarations from Pascal and compiles a Delphi 7 library exporting object addresses and sizes. MAP and PE relocations bind pointers to names. In the original image, consumers confirm four bytes per element and exact table addresses. The standard mixed builder restores all 64 bytes after XOR tampering in a private `opaque.bin`, while a control build without the three producers preserves the tamper. [Proof](proof.json)

To reproduce, run `verify.py` under an active guarded run with the [three intervals](cases.json). For edits, modify Pascal declarations keeping the array size unchanged and update installed data, then [build a mixed EXE](../../recovered/README.md) and test dialog button results and panel rendering in an owned process. Source editing and in-game execution are pending.
