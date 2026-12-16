# FG Twelfth Publication — November 29, 2026

Template rounds 203–246 and 12 November 29 data batches on top of `41f53920`. Established: **5,446,285 / 5,621,248 bytes
(96.887470540%)** of the primary DRM-free binary; of installed procedure code, BASM accounts for 32,097 bytes across 312
procedures (`tools/d7_lifter/basm_split.py`, BASM rule in [PROGRESS.md](../../../PROGRESS.md)).

The rounds carry builder-extension profiles from iteration 149 plus the new `d7-except-dead-tail-v1` profile
([d7_except_dead_tail_link](../../toolchain/c3/d7_except_dead_tail_link.py)): unreachable `@DoneExcept` teardown after
`Exit` and a dead `jmp` after a jump table inside exception frames. Therefore the route builds the full EXE through the
head of that iteration, entry [checkpoint-speed-3](../checkpoint-speed-3-20261127/README.md).

Starting November 29, new sources are natural Pascal only (no constructs steering the register allocator); BASM is
allowed where the original routine was written in assembly. Round 244 replaces 24 prebuilt DCU slots in layer
`0003-pascal-stock-rtl` with Delphi 7 RTL sources (verified by `tools/recovery_dcu_retirement_v2.py`, as in round 202).

| Data description (in installation order) | Established bytes |
| --- | ---: |
| [pascal-literal-constants-3-20261129](../pascal-literal-constants-3-20261129/README.md) | 6,625 |
| [linker-alignment-fill-16-20261129](../linker-alignment-fill-16-20261129/README.md) | 280 |
| [pascal-operand-relocations-15-20261129](../pascal-operand-relocations-15-20261129/README.md) | 282 |
| [installed-ansi-literals-13-20261129](../installed-ansi-literals-13-20261129/README.md) | 216 |
| [pascal-literal-constants-4-20261129](../pascal-literal-constants-4-20261129/README.md) | 3,112 |
| [pascal-literal-constants-5-20261129](../pascal-literal-constants-5-20261129/README.md) | 582 |
| [linker-alignment-fill-17-20261129](../linker-alignment-fill-17-20261129/README.md) | 497 |
| [pascal-operand-relocations-16-20261129](../pascal-operand-relocations-16-20261129/README.md) | 1,002 |
| [vmt-method-slots-9-20261129](../vmt-method-slots-9-20261129/README.md) | 176 |
| [linker-alignment-fill-18-20261129](../linker-alignment-fill-18-20261129/README.md) | 148 |
| [pascal-operand-relocations-17-20261129](../pascal-operand-relocations-17-20261129/README.md) | 54 |
| [vmt-method-slots-10-20261129](../vmt-method-slots-10-20261129/README.md) | 1,092 |

```powershell
python decomp/experiments/run-20261129-publication-12/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```

The route verifies historical inputs and manifest transitions ([reviewed-inputs.json](reviewed-inputs.json) lists modified
and new tools), replays each new round's proof, checks every data layer on its own manifest view ([check_data.py](check_data.py)),
verifies the catalog, builds the full EXE via the canonical cache, compares it against the reference binary, and checks
the ledger. The coverage map is built only with `--with-map`. Source edits and in-game behavior remain pending.
