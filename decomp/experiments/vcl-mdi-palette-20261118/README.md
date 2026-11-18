# VCL MDI palette propagation

This layer installs the 158-byte `TCustomForm.PaletteChanged` override
from editable `Forms.pas`. All 158 bytes are outside the historical index.

The proof checks native and compiled DMT selector -47, the Boolean foreground
argument and result, and the relocation bindings to the accepted MDI child
accessors and the parent palette method. The complete Pascal body replays
exactly. The dynamic dispatcher remains a verified RTL boundary.

Run `python decomp/experiments/vcl-mdi-palette-20261118/verify.py` to recompile
the carrier and verify the proof. The
[editable build instructions](../../recovered/README.md) cover the full EXE
path. Intentional edits and runtime tests with multiple MDI children remain
pending.
