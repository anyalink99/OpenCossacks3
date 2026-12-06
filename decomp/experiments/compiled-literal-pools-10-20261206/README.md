# Literal pools from a fresh compile of the installed reader layers, batch 10: literals across a chunk row

Versioned copy of [compiled-literal-pools-3-20261202](../compiled-literal-pools-3-20261202/README.md) (wave 14
DATA14W; producer, adapter and accepted replay unchanged except for the chunk prefix `compiled_literal_pools_10_31/`).
The mixed build assembles CODE in fixed-address NASM chunk rows. The literal-pool families cut their pieces inside one
`opaque` read of one row, so an AnsiString literal whose object straddles two rows kept the part in the other row
native. As the chunk-split decision Q-DATA14-1 allows for source-generated fields, this batch owns those parts
(COORDINATOR extension of Q-DATA14-1 to the literal-pool family; the byte rule is batch 3's, unchanged):

* **Read**: a width-less absolute link-proof read of an installed body (batch 3's `address_reads`), whose target t
  opens a native AnsiString object (refcount -1, length L, L non-zero text bytes, NUL). Extent: [t - 8, t + L + 1)
  plus the dword fill behind it. Only extents that do not lie inside one opaque read are considered.
* **Piece**: a maximal unowned run inside one opaque read, wholly inside the extent, not holding t, touching the row
  boundary the extent crosses.
* **Value**: the bytes of a fresh compile of the reading layer at the same distance from the compiled target ct;
  ct must open the same AnsiString object (refcount -1, length L, NUL). Selected only when equal to the native bytes.
* [verify.py](verify.py): batch 3's pins and fresh compiles; the anchor check is the rule above (the native target is
  outside the piece, the extent holds the piece and crosses the row boundary it touches, same distance in both
  images), ct's compiled AnsiString object is checked, then the accepted editor-type-declarations replay (poisoned
  opaque bytes, NASM reassembly of every affected chunk).

Base: main 2ff67dc33 (guarded inventory v7 5,615,687). `discover.py INV`: `{"layers_compiled": 3, "pieces": 3,
"bytes": 15, "mismatch_pieces": 0}`:

| Piece (VA, end-exclusive) | B | Literal | Reader | Other part owned by |
|---|---:|---|---|---|
| 0x571010-0x571018 | 8 | 'Read from Media.' tail `dia.` + NUL + fill | sub_00570F50 | literal@00570ffa (compiled-literal-pools-20261201), row end 0x571010 |
| 0x80102C-0x80102D | 1 | 'AtmosphereRadius' refcount head byte | sub_00800B94 | literal@0080102d (compiled-literal-pools-20261201), row start 0x80102D |
| 0x871032-0x871038 | 6 | 'Texture2Name' tail `me` + NUL + fill | sub_00870BDC | literal@0087101e (compiled-literal-pools-20261201), row end 0x871032 |

Full-EXE checkpoint, source-edit and runtime stages are pending (literal data, no behaviour change).
