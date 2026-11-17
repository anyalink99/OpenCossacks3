# Inspect the fresh carrier before proof assertions

`observe.py` records Delphi 7 class sizes, published property types/direct field
offsets, dynamic dispatch entries and selected virtual slots from actual images.
It does not assume fixture padding, infer class identity from a name, infer
callback register behavior or grant source credit. Missing/ambiguous metadata is
refused. Native identity and ABI/ownership still require the strict body proof.

`run.py` is the initial bounded adapter for the existing action-dispatch batch.
It runs preparation, wraps the real compiler for one invocation, writes the
inspection immediately after compilation, then returns that same fresh PE object
to the unchanged acceptance wrapper. There is no second compilation, disk-carrier
cache, frozen-checker edit or assertion bypass. Compiler arguments, original pins,
compiler/library files, copied Pascal sources and carrier bytes are protected
across the handoff. The hook is restored even if inspection or proof fails.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/batch-carrier-20261118/run.py
```

Every invocation retains an exclusive `.local/carrier-inspection/<run>/` directory
with input hashes, inspection and final status. The ordinary producer separately
retains Pascal, MAP, DLL, logs and complete CFG evidence. An inspection says
`proof_passed: false` because it is written before proof; only the separate final
status may establish success. Failed subsequent proofs retain the inspection.

For another family, supply its class/property/slot selections and an explicit
producer adapter; do not guess native bindings from the observation. The generic
hook wraps only compilation, not body checking. Its own driver inputs are
protected separately from the frozen verifier inventory, following the existing
versioned instrumentation pattern. This route is a local observation/proof pilot,
not a replacement checkpoint or accepted-ledger verifier assignment.

The action pilot observes base sizes 84/84, a compiler fixture size of 88, method
pointer fields at 64/72 and actual dispatch targets before the original layout,
CFG, ABI, relocation/replay and ownership checks. Eight focused tests cover the
single-call/same-object handoff, input and source mutation, altered carrier bytes,
failure retention, ambiguous metadata and observation of different sizes.
The previous 52-byte batch receives no additional source credit. This is evidence
that the workflow works; it is not a recovery-throughput speedup measurement.
