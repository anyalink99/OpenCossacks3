# Read-only literals of installed Pascal bodies (batch 2)

The first batch's rule over the link proofs of template rounds 113-148: 44 literals in 3 chunks, **164 bytes** (40 `Single`, 4 raw-byte). Chunks that already carry first-batch literals stay with that batch, so each chunk's `source_literal_constants` rows belong to one batch; [physical.py](physical.py) peels its own rows and leaves the first batch's rows to that batch's adapter.

Almost every other literal read by an installed body is already owned (by the ANSI literal batches or earlier producers); 842 bytes differ from the compiled literal and 301 bytes lie outside a chunk with the checked emission route.

`python generate.py INVENTORY_DIR [--dry]` selects and installs; [physical.py](physical.py) re-checks every binding (ledger body, patch, hash, address) and the native bytes. Not done: publication route, edited-image and runtime checks.
