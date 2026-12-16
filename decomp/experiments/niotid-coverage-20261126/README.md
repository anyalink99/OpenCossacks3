# Niotid Sources from November 26, 2026

The November 26, 2026 Niotid batch added 26 Pascal functions (10,493 bytes) and 228,777 bytes of data. Established: 3,964,815 / 5,768,048 bytes (68.737552115%).

| Verified source | New functions | Established bytes |
| --- | ---: | ---: |
| [game-template-bodies-ClassicFormations-20261126](../game-template-bodies-ClassicFormations-20261126/README.md) | 2 | 1,425 |
| [game-template-bodies-DebugSphere-20261125](../game-template-bodies-DebugSphere-20261125/README.md) | 1 | 769 |
| [game-template-bodies-DsExpressions-20261126](../game-template-bodies-DsExpressions-20261126/README.md) | 6 | 2,358 |
| [game-template-bodies-FormationFlanks-20261126](../game-template-bodies-FormationFlanks-20261126/README.md) | 3 | 1,743 |
| [game-template-bodies-HdrTone-20261126](../game-template-bodies-HdrTone-20261126/README.md) | 1 | 1,371 |
| [game-template-bodies-RelatedGame-20261126](../game-template-bodies-RelatedGame-20261126/README.md) | 13 | 2,827 |

| Data description | Established bytes |
| --- | ---: |
| [asset-property-keys-20261125](../asset-property-keys-20261125/README.md) | 12,783 |
| [pascal-operand-relocations-5-20261126](../pascal-operand-relocations-5-20261126/README.md) | 3,058 |
| [linker-alignment-fill-5-20261126](../linker-alignment-fill-5-20261126/README.md) | 1,701 |
| [compiled-pascal-string-storage-20261126](../compiled-pascal-string-storage-20261126/README.md) | 49,289 |
| [installed-inherited-slots-20261126](../installed-inherited-slots-20261126/README.md) | 15,084 |
| [reachable-operand-relocations-20261126](../reachable-operand-relocations-20261126/README.md) | 5,980 |
| [editor-operand-relocations-20261126](../editor-operand-relocations-20261126/README.md) | 10,704 |
| [editor-published-schema-20261126](../editor-published-schema-20261126/README.md) | 72,142 |
| [declared-linker-page-headers-20261126](../declared-linker-page-headers-20261126/README.md) | 6,620 |
| [editor-type-declarations-20261126](../editor-type-declarations-20261126/README.md) | 23,894 |
| [delphi-unit-startup-table-20261126](../delphi-unit-startup-table-20261126/README.md) | 5,660 |
| [audio-export-pchars-20261126](../audio-export-pchars-20261126/README.md) | 8,777 |
| [ds-diagnostic-storage-20261126](../ds-diagnostic-storage-20261126/README.md) | 5,374 |
| [winsock-export-pchars-20261126](../winsock-export-pchars-20261126/README.md) | 1,537 |
| [typed-static-string-layout-20261126](../typed-static-string-layout-20261126/README.md) | 6,174 |

For full verification, run the following route from a configured recovery environment with a local authenticated cache and an active publication window:

```powershell
python decomp/experiments/niotid-coverage-20261126/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```

The route verifies historical inputs and interval ownership, reproduces the new sources and data, then builds the entire EXE and compares it against the reference binary. The ledger and coverage map retain the shared denominator of 5,768,048 bytes. Editing and in-game verification workflows are documented in the individual module READMEs.
