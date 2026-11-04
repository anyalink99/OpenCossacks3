# Fresh validation DAG, version 1

This maintenance increment removes redundant standalone CLI invocations from
the immutable historical archive used by batch38. It grants no source coverage.
Original Pascal, checkers, compiler settings and frozen reports remain unchanged.

The historical commit is `c5fcac9e9527137a302dcfd1b2a224147b8c7e4c`.
Its ledger requires 48 verifier scripts. Verifiers21–36 each execute the full
previous `produce`, validate its inputs, check its installation and compare its
entire freshly computed result with the frozen proof. Their standalone CLI
defaults perform those same obligations. Verifier36 therefore freshly covers
20–35. The new runner executes36 unchanged and omits only the 16 redundant
standalone processes. All 48 verification obligations remain mandatory.

`dominance.py` checks exact script hashes against both the reviewed certificate
and the immutable Git blobs. It compares the default CLI verification AST with
the parent's prerequisite AST, checks the complete prerequisite call is
unconditional, resolves the common result encoder, and preserves the original
factory-context repair in verifier36. Unknown scripts, flags, changed checkers,
changed import edges or incomplete inventories fail closed. The optimized plan
has 32 standalone roots. The 20–36 chain executes17 fresh `produce` calls rather
than153; other compatibility checks remain independent.

There is no cross-run result cache, no patched function or `__file__`, and no
substitution of stored proofs for execution. Each run materializes its own
historical archive, invokes the unchanged preservation contract and setup, then
executes the original selected scripts in separate processes with assertions
enabled. A complete ordered zero-exit receipt and a post-run graph audit are
required. Runtime logs, temporary binaries, timing receipts and corrupted-input
archives remain in ignored local/owned TEMP storage.

`checks.py` rejects altered checkers/certificates, missing input/proof/install
obligations, incomplete/duplicate/failed execution receipts and disabled Python
assertions. `integration_checks.py` additionally runs the original verifier20
against deliberately changed Pascal, proof, manifest, metadata, index, checker,
input-hash inventory and reference binary in an owned archive. Positive controls
before and after the mutations must pass. No installed game or assets are used.

Development commands (under the shared claim):

```powershell
python tools/recovery.py run --claim <claim> -- python decomp/experiments/validation-dag-01/runner.py --audit-only
python tools/recovery.py run --claim <claim> -- python decomp/experiments/validation-dag-01/checks.py
python tools/recovery.py run --claim <claim> -- python decomp/experiments/validation-dag-01/integration_checks.py
python tools/recovery.py run --claim <claim> -- python decomp/experiments/validation-dag-01/runner.py
```

The unmodified old archive runner remains available for reference comparisons.
Its selected-script/input preservation fingerprint must agree with the new
run. Switching the ledger to the new path is allowed only after both reference
and optimized runs and all negative trials have passed. A new historical epoch
or a changed prerequisite requires a new audit; this is not a heuristic scheduler.
