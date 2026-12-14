# Publication route 20 (14 December 2026, Niotid)

Combined checkpoint of 4 data-overlay batches on the route 19 base `d69003f07`.
Numerator **5,619,589 / 5,621,248** (guarded inventory v10; +236 B since route 19, 1,659 B remaining).

```
python decomp/experiments/run-20261214-publication-20/prepare.py --source-bytes 5619589
python decomp/experiments/run-20261214-publication-20/prepare.py --check
python tools/recovery.py claim --actor Niotid --task "combined checkpoint (publication route 20)" --resource main-publication-window
python decomp/experiments/run-20261214-publication-20/runner.py validate --claim WINDOW --cache .local/cache310
```

Transition (`batch.json`): 0 new ledger experiments (code ledger unchanged: 27,784 bodies / 3,813,214 B),
no DCU retirement, no source absorption, **4 data overlays** with their declared layer checks:

- `vmt-header-pointers-4-20261214` (+8 B, `vmtIntfTable` 100% closed)
- `fastcode-uppercase-slot-20261214` (+8 B, `DATA` section 100% closed)
- `class-metadata-witness-201-20261214` (+112 B, 24 classes / 27 fields)
- `class-metadata-witness-202-20261214` (+108 B, 27 classes / 27 fields)

Pending (unchanged by this route): source edits and in-game behaviour checks.
