# Literal-pool pointer tables, batch 3: tables across a storage-chunk boundary (joined opaque reads)

Batch 3 is [compiled-pool-pointers-2-20261205](../compiled-pool-pointers-2-20261205/README.md)'s code (copied and
versioned: chunk prefix `compiled_pool_pointers_3_33/`, own adapter, pins and tests) with one addition (wave 14
POOL17; extension of batch 1's piece rule, logged in `.local/wave13/POOL17/status.md`; no check of batches 1/2 relaxed):

* **Joined reads.** The manifest stores the image in storage chunks of about 64 KiB, so one native object can be
  written as two opaque reads that touch (the first ends exactly where the second starts). Batches 1/2 formed a
  piece inside one opaque read, so a table crossing a storage-chunk boundary was cut there and its cell across the
  boundary was refused ("cell crosses the piece"). Batch 3 joins byte-contiguous opaque reads (end == start only;
  overlapping or separated reads stay apart) before forming runs. A batch-1 piece that ends at such a join point is
  re-formed across it: its unowned run continues into the next read while the bytes are unowned (batch 1's run rule
  on the joined read). The recorded piece is batch 1's piece so extended. Anchor read, distance, relocated-cell
  equality, every binding rule (P/N, B6, Q-MAP-2) and the compiled-equals-native comparison are batch 2's, unchanged.
  Helpers `discover.join_reads` / `discover.b1_runs`.
* **Storage.** The selected row crosses the manifest chunk row at 0x441002; physical.py stores it in per-chunk pieces
  with decomp/toolchain/c3/chunk_split_fields.py v1 (pinned; COORDINATOR 2026-12-05 chunk-split emission, bytes
  compared). The row stays whole in selection.json and in the fresh-compile witness.

[tests.py](tests.py): 18 cases (11 negative): join rule, run re-forming, recorded-piece check, storage pieces.

## Selection (inventory C:/Temp/integ15/inv-pack-3 of main 844eef574, 5,617,948): 1 row, 84 B
Dialogs `_InitResStrings` table 0x440F9C..0x441054 (count 15), triples 9..15 at 0x441000..0x441054: 7 `object` cells
(string variables inside Dialogs' initialized typed constants) and 7 `resstring_cell` cells (resourcestring import
cells owned by initialized-globals-16), compiled by layer `pascal-vcl-window-graphics` (anchor read 0x43707C ->
0x440F9C). The table was stored as `chunk_split_fields_01/chunk_00431002.asm` (ends 0x441002) and
`compiled_pool_pointers_2_32/chunk_00441002.asm`.
Refused (report): 0x445E78 (ExtCtrls pool: descriptor 0x445D58 is a repeated text owned by linked-resource-descriptors
as `Resource 65259 module`, not named by linked-resource-descriptors-2), 0x47DE14/18 and 0x8921F0 (targets not owned).

Pending: full EXE checkpoint (integrator), source-edit/runtime stages (a pointer table carries no behaviour of its own).
