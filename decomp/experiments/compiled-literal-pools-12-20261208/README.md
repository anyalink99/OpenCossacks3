# Compiled literal pools, batch 12: '' of LoadResourceModule and 'Count' of XCliff 0x8509EC (after their source revision)

Versioned copy of [compiled-literal-pools-3-20261202](../compiled-literal-pools-3-20261202/README.md) (wave 14 POOL17,
COORDINATOR 2026-12-08): discover, physical and verify unchanged except for the chunk prefix
`compiled_literal_pools_12_31/` and module names. The base address-read rule is batch 1's: a width-less pinned
link-proof read of an installed body, the piece's value from a fresh compile of the reading layer at the same
distance, equal to the native bytes (only compared).

The reader layer is the source revision
[game-template-bodies-LiteralRevisions-20261208](../game-template-bodies-LiteralRevisions-20261208/README.md), which
must be installed first: its sources write `''` and `'Count'` as literals (the accepted rounds 83/115 used a `Char`
variable and a typed constant, so batch 3 could not reproduce these pieces).

| Piece | Bytes | Value | Read |
| --- | ---: | --- | --- |
| 0x407430..0x407434 | 4 | '' (#0) and the 3 zero bytes up to 0x407434 | 0x4071B0+212 (`push offset ''`) |
| 0x85106C..0x851074 | 8 | shortstring 05 'Count' and the 2 zero bytes before the next AnsiString literal | 0x8509EC+249 (`mov edx, offset 'Count'`) |

Discover (clone, inv-pack-3 with the revision frozen in the clone): `{"layers_compiled": 1, "pieces": 2, "bytes": 12,
"layers": 1, "mismatch_pieces": 0, "mismatch_bytes": 0, "code_piece_bytes": 0}`. Pending: full EXE checkpoint
(integrator); source-edit/runtime stages.
