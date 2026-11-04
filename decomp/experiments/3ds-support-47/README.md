# 3DS support, batch 47

Production source: [pascal-3ds-support](../../recovered/pascal-3ds-support/README.md).
All 45 planned support bodies are compiled from Pascal and installed in the
recovered project. Full byte/CFG/constructor/case/SEH/address evidence proves
8,853 native bytes: 8,451 indexed plus 402 separately owned bytes. The fixed
denominator remains 2,997,258. No existing checker or frozen proof is changed.

`build.py` uses the pinned D7 carrier, independent MAP bounds, native index and
existing strict `d7_case_link`, constructor and scalar-finally analyzers.
`contracts.py` checks five class extents/parents, five installed virtual slots,
three recursive managed-record layouts, four imported defaults and retained
native services/destructors. Native VMTs/RTTI/data remain installed.

`verify.py` freshly compiles the current source, compares all complete bodies,
replays their proofs, executes 67,294 owned CPU assertions, rejects 220 corrupted
evidence trials and rejects three Python optimized invocations. Case corruption
trials have positive controls with the actual finally handler enabled.

`edit_demo.py` changes one actual material-dirty initializer in Pascal, builds
the full baseline and edited EXEs and checks the revised fixture behavior.
Only one byte at 0054B716 changes. The demonstration does not execute the game.

Runtime payload decoding, original utility implementations, factory lifetime,
OSW mesh/material conversion, malformed files and rendered/natural assets are
outside this increment. Uninstalled fixture models and four native destructors
earn no source credit. Historical GLScene source provenance is pinned separately.

Commands from the task checkout, after setup/sync/claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/3ds-support-47/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/3ds-support-47/edit_demo.py
```

Compilation products, MAP files, detailed logs, trial outputs and validation
receipts are regenerated locally and remain outside Git.
