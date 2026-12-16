# FG Eleventh Publication — November 29, 2026

Template rounds 169–202 and 12 November 28 data batches on top of `95769859`. Established: **5,357,443 / 5,621,248 bytes
(95.306932853%)** of the primary DRM-free binary; of installed procedure code, BASM accounts for 4,124 bytes across 105
procedures (`tools/d7_lifter/basm_split.py`, BASM rule in [PROGRESS.md](../../../PROGRESS.md)).

The rounds carry builder-extension profiles from iteration 149
([recovery-iteration-149-20261127](../recovery-iteration-149-20261127/README.md)): two-level `case` tables (v1 and v2),
`case` tables inside a `finally` frame, and procedural-variable calls inside exception frames, alongside the prior
profiles (`case` with record copy, `case` with `cmc`, short `finally`, import thunk). Therefore the route builds the
full EXE through the head of that iteration, entry [checkpoint-speed-3](../checkpoint-speed-3-20261127/README.md).

Rounds 199–202 are the first Delphi 7 RTL procedures compiled verbatim from `decomp/reference/delphi7` sources
(Pascal and BASM). Round 202 uses them to replace 38 prebuilt DCU slots in layer `0003-pascal-stock-rtl`: those rows are
removed completely and verified by `tools/recovery_dcu_retirement_v2.py` on top of pinned v1 (same address, size, offset,
hash, and procedure; `System.@Name` maps to `_Name`), including in the manifest transition audit.

| Data description (in installation order) | Established bytes |
| --- | ---: |
| [installed-ansi-literals-10-20261128](../installed-ansi-literals-10-20261128/README.md) | 967 |
| [pascal-operand-relocations-12-20261128](../pascal-operand-relocations-12-20261128/README.md) | 1,302 |
| [vmt-method-slots-6-20261128](../vmt-method-slots-6-20261128/README.md) | 3,672 |
| [linker-alignment-fill-13-20261128](../linker-alignment-fill-13-20261128/README.md) | 628 |
| [installed-ansi-literals-11-20261128](../installed-ansi-literals-11-20261128/README.md) | 464 |
| [pascal-operand-relocations-13-20261128](../pascal-operand-relocations-13-20261128/README.md) | 760 |
| [vmt-method-slots-7-20261128](../vmt-method-slots-7-20261128/README.md) | 268 |
| [linker-alignment-fill-14-20261128](../linker-alignment-fill-14-20261128/README.md) | 298 |
| [installed-ansi-literals-12-20261128](../installed-ansi-literals-12-20261128/README.md) | 580 |
| [pascal-operand-relocations-14-20261128](../pascal-operand-relocations-14-20261128/README.md) | 26 |
| [vmt-method-slots-8-20261128](../vmt-method-slots-8-20261128/README.md) | 12 |
| [linker-alignment-fill-15-20261128](../linker-alignment-fill-15-20261128/README.md) | 54 |

```powershell
python decomp/experiments/run-20261129-publication-11/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```

The route verifies historical inputs and manifest transitions ([reviewed-inputs.json](reviewed-inputs.json) lists modified
and new tools), replays each new round's proof, checks every data layer on its own manifest view ([check_data.py](check_data.py)),
verifies the catalog, builds the full EXE via the canonical cache, compares it against the reference binary, and checks
the ledger. The coverage map is built only with `--with-map`. Source edits and in-game behavior remain pending.
