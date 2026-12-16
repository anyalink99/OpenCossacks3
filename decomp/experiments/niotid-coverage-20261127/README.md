# Niotid Sources from November 27, 2026

The November 27, 2026 Niotid batch added 16 Pascal functions (32,920 bytes) and 62,462 bytes of data. Established: 4,530,481 / 5,768,048 bytes (78.544439991%).

| Verified source | New functions | Established bytes |
| --- | ---: | ---: |
| [game-template-bodies-EngineFamilies-20261127](../game-template-bodies-EngineFamilies-20261127/README.md) | 11 | 2,919 |
| [game-template-bodies-MiniMapRender-20261127](../game-template-bodies-MiniMapRender-20261127/README.md) | 2 | 3,793 |
| [game-template-bodies-SceneProjection-20261127](../game-template-bodies-SceneProjection-20261127/README.md) | 1 | 1,066 |
| [game-template-bodies-TerrainBorders-20261127](../game-template-bodies-TerrainBorders-20261127/README.md) | 1 | 23,451 |
| [game-template-bodies-TerrainScatter-20261127](../game-template-bodies-TerrainScatter-20261127/README.md) | 1 | 1,691 |

| Data description | Established bytes |
| --- | ---: |
| [pascal-operand-relocations-6-20261127](../pascal-operand-relocations-6-20261127/README.md) | 6,284 |
| [installed-ansi-literals-4-20261127](../installed-ansi-literals-4-20261127/README.md) | 10,005 |
| [inherited-method-pointers-20261127](../inherited-method-pointers-20261127/README.md) | 4,520 |
| [linker-alignment-fill-6-20261127](../linker-alignment-fill-6-20261127/README.md) | 10,291 |
| [detached-class-property-schema-20261127](../detached-class-property-schema-20261127/README.md) | 31,362 |

For full verification, run the following route from a configured recovery environment with a local authenticated cache and an active publication window:

```powershell
python decomp/experiments/niotid-coverage-20261127/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```

The route verifies historical inputs and interval ownership, reproduces the new sources and data, then builds the entire EXE and compares it against the reference binary. The ledger and coverage map retain the shared denominator of 5,768,048 bytes. Editing and in-game verification workflows are documented in the individual module READMEs.
