# FG Ninth Publication — November 27, 2026

Template rounds 113–148 (882 game-code and library procedures, 471,164 Pascal bytes) and eight November 27 data batches
(52,358 bytes) on top of `f2ca044c`. Established: **5,059,430 / 5,621,248 bytes (90.005457863%)** of the primary
DRM-free binary; full Steam-file metric is 5,059,430 / 5,768,048 (87.714769364%).

| Data description | Established bytes |
| --- | ---: |
| [linker-alignment-fill-7-20261127](../linker-alignment-fill-7-20261127/README.md) | 1,413 |
| [installed-ansi-literals-5-20261127](../installed-ansi-literals-5-20261127/README.md) | 23,959 |
| [pascal-operand-relocations-7-20261127](../pascal-operand-relocations-7-20261127/README.md) | 5,960 |
| [linker-alignment-fill-8-20261127](../linker-alignment-fill-8-20261127/README.md) | 1,734 |
| [inherited-method-pointers-2-20261127](../inherited-method-pointers-2-20261127/README.md) | 5,068 |
| [declared-method-pointers-20261127](../declared-method-pointers-20261127/README.md) | 8,744 |
| [pascal-literal-constants-2-20261127](../pascal-literal-constants-2-20261127/README.md) | 164 |
| [vmt-method-slots-20261127](../vmt-method-slots-20261127/README.md) | 5,316 |

```powershell
python decomp/experiments/run-20261127-publication-9/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```

The route verifies historical inputs and manifest transitions, replays each new round's proof, verifies every data
layer on its own manifest view ([check_data.py](check_data.py): inventory, then layer-by-layer from last to first—layer
checks and peeling off its rows), verifies the catalog, builds the full EXE via the canonical cache and compares it
against the reference binary, and checks the ledger and coverage map. Source edits and in-game behavior verification
remain pending.
