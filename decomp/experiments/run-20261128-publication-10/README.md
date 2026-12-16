# FG Tenth Publication — November 28, 2026

Template rounds 149–168 (1,206 game-code and library procedures, 154,038 Pascal bytes, including 763 import thunks)
and 19 data batches from November 27–28 (23,821 bytes) on top of `a59a304a`. Established: **5,237,289 / 5,621,248 bytes (93.169506131%)**
of the primary DRM-free binary; full Steam-file metric is 5,237,289 / 5,768,048 (90.798290860%).

Rounds 149, 150, 153, 157, 159, and 166 carry builder-extension profiles from iteration 149
([recovery-iteration-149-20261127](../recovery-iteration-149-20261127/README.md)): `case` with record copying,
`case` with `cmc`, short `finally`, and import thunk (`d7_import_thunk_link`). Therefore the route builds the full EXE
through the head of that iteration, entry [checkpoint-speed-3](../checkpoint-speed-3-20261127/README.md).

| Data description (in installation order) | Established bytes |
| --- | ---: |
| [installed-ansi-literals-6-20261127](../installed-ansi-literals-6-20261127/README.md) | 927 |
| [pascal-operand-relocations-8-20261127](../pascal-operand-relocations-8-20261127/README.md) | 1,230 |
| [vmt-method-slots-2-20261127](../vmt-method-slots-2-20261127/README.md) | 228 |
| [linker-alignment-fill-9-20261127](../linker-alignment-fill-9-20261127/README.md) | 462 |
| [data-alignment-zero-fill-20261127](../data-alignment-zero-fill-20261127/README.md) | 7,878 |
| [vmt-header-pointers-20261128](../vmt-header-pointers-20261128/README.md) | 3,660 |
| [owned-field-relocations-20261128](../owned-field-relocations-20261128/README.md) | 2,132 |
| [installed-ansi-literals-7-20261128](../installed-ansi-literals-7-20261128/README.md) | 1,410 |
| [pascal-operand-relocations-9-20261128](../pascal-operand-relocations-9-20261128/README.md) | 326 |
| [vmt-method-slots-3-20261128](../vmt-method-slots-3-20261128/README.md) | 48 |
| [linker-alignment-fill-10-20261128](../linker-alignment-fill-10-20261128/README.md) | 269 |
| [installed-ansi-literals-8-20261128](../installed-ansi-literals-8-20261128/README.md) | 763 |
| [pascal-operand-relocations-10-20261128](../pascal-operand-relocations-10-20261128/README.md) | 290 |
| [vmt-method-slots-4-20261128](../vmt-method-slots-4-20261128/README.md) | 232 |
| [linker-alignment-fill-11-20261128](../linker-alignment-fill-11-20261128/README.md) | 400 |
| [installed-ansi-literals-9-20261128](../installed-ansi-literals-9-20261128/README.md) | 224 |
| [pascal-operand-relocations-11-20261128](../pascal-operand-relocations-11-20261128/README.md) | 1,770 |
| [vmt-method-slots-5-20261128](../vmt-method-slots-5-20261128/README.md) | 16 |
| [linker-alignment-fill-12-20261128](../linker-alignment-fill-12-20261128/README.md) | 1,556 |

```powershell
python decomp/experiments/run-20261128-publication-10/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```

The route verifies historical inputs and manifest transitions ([reviewed-inputs.json](reviewed-inputs.json) lists changed
tools), replays each new round's proof, verifies each data layer on its own manifest view ([check_data.py](check_data.py)),
verifies the catalog, builds the full EXE via the canonical cache and compares it against the reference binary, and checks
the ledger. The coverage map is built only on demand: with `--with-map`, the route rebuilds it
([map-speed-2](../map-speed-2-20261128/README.md)) and compares against committed files; `check_data.py` checks the
established byte count via physical inventory even without the map. Source edits and in-game behavior remain pending.
