# Niotid Sources from November 28, 2026

The November 28, 2026 Niotid batch added 7 Pascal functions (3,696 bytes) and 44,164 bytes of data. Established: 5,285,149 / 5,621,248 bytes (94.020918486%).

| Verified source | New functions | Established bytes |
| --- | ---: | ---: |
| [game-template-bodies-FastCodeDispatch-20261128](../game-template-bodies-FastCodeDispatch-20261128/README.md) | 1 | 2,113 |
| [game-template-bodies-FastCodeSystemResolvers-20261128](../game-template-bodies-FastCodeSystemResolvers-20261128/README.md) | 1 | 88 |
| [game-template-bodies-FreshDonorArithmetic-20261128](../game-template-bodies-FreshDonorArithmetic-20261128/README.md) | 2 | 60 |
| [game-template-bodies-FreshDonorNetSessions-20261128](../game-template-bodies-FreshDonorNetSessions-20261128/README.md) | 2 | 332 |
| [game-template-bodies-LwoSurface-20261128](../game-template-bodies-LwoSurface-20261128/README.md) | 1 | 1,103 |

| Data description | Established bytes |
| --- | ---: |
| [declared-import-names-20261128](../declared-import-names-20261128/README.md) | 1,634 |
| [property-accessor-relocations-20261128](../property-accessor-relocations-20261128/README.md) | 3,182 |
| [detached-class-type-headers-20261128](../detached-class-type-headers-20261128/README.md) | 5,398 |
| [editor-typed-ansistrings-20261128](../editor-typed-ansistrings-20261128/README.md) | 23,998 |
| [linked-resource-descriptors-20261128](../linked-resource-descriptors-20261128/README.md) | 8,358 |
| [editor-typeinfo-signatures-20261128](../editor-typeinfo-signatures-20261128/README.md) | 1,594 |

For full verification, run the following route from a configured recovery environment with a local authenticated cache and an active publication window:

```powershell
python decomp/experiments/niotid-coverage-20261128/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```

The route verifies historical inputs and interval ownership, reproduces the new sources and data, then builds the entire EXE and compares it against the reference binary. The primary metric is computed over all 5,621,248 bytes of the official DRM-free EXE. The map shows the same DRM-free EXE. The historical metric uses the full 5,768,048-byte Steam file. Editing and in-game verification workflows are documented in the individual module READMEs.
