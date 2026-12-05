# Compiled literal pools, batch 8: literal tails behind an owned width-sized literal

Method of [compiled-literal-pools-6-20261204](../compiled-literal-pools-6-20261204/README.md) (discover/physical/verify
copied, prefix `compiled_literal_pools_8_31/`; the base address-read rule and the Q-DATA9-3 header rule unchanged),
with one extension (COORDINATOR Q-LIT-1, wave 13, extension of Q-DATA9-3; `.local/wave13/LIT/QUESTIONS.md`):

Older template rounds own some read literals only at the access width of the reading instruction: a 16-byte set
constant read by `bt dword ptr [L], reg` is owned as a 4-byte "literal Single"/"literal Bytes" binding, the Extended
2^63 read by `fadd qword ptr [L]` (Int64 to unsigned float) as an 8-byte "literal Double". The rest of the literal
and the zero fill behind it stayed native.

* **Tail** (`tail_span`, `tail_reads`): a pinned, non-relative link-proof patch of an installed body (with or without
  an access width; same exclusions as the address reads) whose native target t is the start of ONE source-owned data
  item (contiguous `source_owned_data` rows of one owner id, at most 16 B; installed bodies never qualify) that ends
  at e, where the maximal unowned run inside one opaque read starts exactly at e and holds no read target (such runs
  belong to the base rule). Piece = that run.
* **Value**: the compiled bytes of a fresh compile of the reading layer at the same distance from the compiled
  target (ct + (e - t)). Selected only when they equal the native bytes AND the compiled bytes [ct, ct + (e - t))
  equal the native owned front item (the whole literal is reproduced; the front item is not credited again).
* **verify.py**: a row is anchored either as before (width-less patch, target in the piece or at its end) or by a
  patch of the same layer and function whose target lies at most 16 B in front of the piece at the same distance;
  for those, the fresh compile must reproduce the native bytes from the target to the piece end. No old check removed.
* tests.py: 11 tests (tail_span positive/negative cases, verify anchor text).

**7 pieces, 50 B, 7 layers** (proof base clone of main f0c22f980, guarded inventory inv-pack-C 5,611,364):

| VA | bytes | literal | reader |
| --- | ---: | --- | --- |
| 005372D2 | 6 | literal object read by `push` (2 B owned) + fill | sub_00536C4C (round 131) |
| 0053F384 | 12 | set constant `[#9, ' '..'/', ...]` bytes 4..15 | sub_0053F200 (round 78) |
| 006FB190 | 4 | Extended 2^63 bytes 8..9 + fill | sub_006FB138 (round 196) |
| 006FB1F0 | 4 | Extended 2^63 bytes 8..9 + fill | sub_006FB198 (round 231) |
| 00737420 | 4 | 8-byte set constant bytes 4..7 | TMapProfileCatalogView.NormalizeName (script-map-81) |
| 008C648C | 12 | 16-byte set constant bytes 4..15 | sub_008C6308 (round 72) |
| 008EDD34 | 8 | set constant bytes 4..11 | sub_008EDD0C (round 198) |

Discover: `{"layers_compiled": 17, "pieces": 7, "bytes": 50, "layers": 7, "mismatch_pieces": 13, "mismatch_bytes": 418}`
(mismatches: WideString literals/init tables of OSWSpaceText and _Unit354 that the reader layers do not declare,
anonymous TypeInfo records, pool-pointer tables, code fills behind try/finally labels).
excluded-reservations.json: none.

Pending: source-edit/runtime stages; full-EXE checkpoint (integrator).
