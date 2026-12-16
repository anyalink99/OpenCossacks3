# Niotid Sources from November 25, 2026

The November 25, 2026 Niotid batch added 222 Pascal functions (47,854 bytes) and 32,247 bytes of data. Established: 3,397,625 / 5,768,048 bytes (58.904242822%).

| Verified source | New functions | Established bytes |
| --- | ---: | ---: |
| [game-template-bodies-DebugGeometry-20261125](../game-template-bodies-DebugGeometry-20261125/README.md) | 3 | 1,453 |
| [game-template-bodies-Digests-20261125](../game-template-bodies-Digests-20261125/README.md) | 8 | 5,165 |
| [game-template-bodies-FlagLookup-20261125](../game-template-bodies-FlagLookup-20261125/README.md) | 9 | 3,068 |
| [game-template-bodies-MnemonicRegistry-20261125](../game-template-bodies-MnemonicRegistry-20261125/README.md) | 1 | 4,553 |
| [game-template-bodies-OSWEffects-20261125](../game-template-bodies-OSWEffects-20261125/README.md) | 12 | 1,500 |
| [game-template-bodies-OpenALDispatch-20261125](../game-template-bodies-OpenALDispatch-20261125/README.md) | 2 | 1,563 |
| [game-template-bodies-PropertyStreams-20261125](../game-template-bodies-PropertyStreams-20261125/README.md) | 12 | 3,182 |
| [game-template-bodies-ScalarProperties-20261125](../game-template-bodies-ScalarProperties-20261125/README.md) | 20 | 3,721 |
| [game-template-bodies-SkyBand-20261125](../game-template-bodies-SkyBand-20261125/README.md) | 4 | 1,626 |
| [game-template-bodies-SkyColor-20261125](../game-template-bodies-SkyColor-20261125/README.md) | 8 | 3,309 |
| [game-template-bodies-SteamEventRecords-20261124](../game-template-bodies-SteamEventRecords-20261124/README.md) | 18 | 4,267 |
| [game-template-bodies-SteamScript-20261125](../game-template-bodies-SteamScript-20261125/README.md) | 101 | 6,235 |
| [game-template-bodies-TerrainBorders-20261125](../game-template-bodies-TerrainBorders-20261125/README.md) | 19 | 5,837 |
| [game-template-bodies-VorbisDispatch-20261124](../game-template-bodies-VorbisDispatch-20261124/README.md) | 5 | 2,375 |

| Data description | Established bytes |
| --- | ---: |
| [compiler-layout-residual-20261125](../compiler-layout-residual-20261125/README.md) | 8,615 |
| [published-property-bindings-20261125](../published-property-bindings-20261125/README.md) | 648 |
| [tx64-registry-storage-20261125](../tx64-registry-storage-20261125/README.md) | 22,984 |

For full verification, run the following route from a configured recovery environment with a local authenticated cache and an active publication window:

```powershell
python decomp/experiments/niotid-coverage-20261125/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```

The route verifies historical inputs and interval ownership, reproduces the new sources and data, then builds the entire EXE and compares it against the reference binary. The ledger and coverage map retain the shared denominator of 5,768,048 bytes. Editing and in-game verification workflows are documented in the individual module READMEs.
