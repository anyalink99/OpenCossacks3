# Sol high repeat calibration — 2026-10-16

Frozen seed 20261017: 24 new functions, 2747 owned bytes, four per stratum. Excluded baseline 890 and prior-selection union 104. Native/index/manifest/checker/gate/ABI pins remained unchanged.

Preflight admitted 16 functions; 8 were diagnosed without Pascal generation or compilation. First pass accepted 9/16; the second and last source pass accepted 2/7 refinements. Final: 11/24 complete bodies accepted, 5 compiled rejections and 8 preflight blocks. Accepted byte count: 383. No compiler errors. All 11 accepted bodies were rechecked from archived DLL/MAP using their recorded compiled_unit and unchanged CFG/prove_body logic.

The Ghidra dossier request for the one-byte RET returned FunctionNotFound; native ASM and exact compiled empty body support only the empty-body diagnosis. The other 15 admitted dossiers decompiled. Reference ASM is retained for all 24 targets.

Root proof does not recover called functions or original prototypes. No target execution, inline ASM, absolute/external binding, body truncation or checker/toolchain changes. No more than two substantive source passes per target. No prior candidate source was read.

Protocol and selection changed, so comparison with the earlier run is descriptive and cannot identify a causal speedup. Model: GPT-6.1 Sol, high; speed and service tier unknown. Weekly snapshots are stored separately; integer zero delta is not free work and API prices do not imply weekly usage. Parent may obtain token counts from the isolated session log.

See report.json for all 24 diagnoses, sizes, statuses and attempts; selection.json for immutable pools/excluded tail and pins; pass1/pass2 for PAS/DPR/DLL/MAP/compiler logs; evidence for native ASM and supported RPC records. run.py/propose.py/refine.py/finish.py preserve the preparation and evaluation procedure. finish.py refuses to overwrite an existing archive, so use a fresh archive location for replay.
