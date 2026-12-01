# Literal pools from a fresh compile of the installed reader layers, batch 2

Method, discover.py, physical.py and verify.py of [compiled-literal-pools-20261201](../compiled-literal-pools-20261201/README.md),
unchanged except for the chunk prefix `compiled_literal_pools_2_31/` and the module name, applied to the pools whose
reading bodies were installed after batch 1 ran (rounds 330-338).

**8 pieces, 132 B, read by 2 layers** (base 60005bf87, inventory `.local/coverage30p15/physical`):

| VA | bytes | reader | layer |
| --- | ---: | --- | --- |
| 0053C539 | 31 | TextWidth | pascal-game-template-bodies-330 |
| 0055A087..0055A0EC (7 pieces) | 101 | GetOrAllocateMaterial (00559D20, NEST) | pascal-game-template-bodies-331 |

The 0055A087 pool: AnsiString objects 'Ka', 'Kd', 'Ks', 'Ns', 'map_Kd', 'illum' and the Single 1.0 constant read
by address. Every value is the reader layer's fresh DCC32 compile at the link-proof distance; native bytes only
compared. Not selected: 16 pieces / 2,192 B whose compiled bytes differ (mostly pointer tables), as in batch 1.
excluded-reservations.json holds the VA spans of linker-alignment-fill-22-20261201 (no overlap with its rows).
