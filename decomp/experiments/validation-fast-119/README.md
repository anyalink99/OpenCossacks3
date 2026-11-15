# Fast exact checkpoint 119

This explicitly authorized route preserves the inputs and assignments of proofs
already accepted in **the current remote main**, executes every newly assigned
verifier once, then runs one existing baseline95 full-image build and ledger check.
It does not execute historical test suites or claim runtime behavior was tested.
No checker, proof, compiler or publication guard is weakened or edited.

From a committed proposal and active shared claim:

```powershell
python decomp/experiments/validation-fast-119/runner.py validate --claim CLAIM --cache C:/short-cache --workers 4
python tools/recovery.py publish --claim CLAIM
```

`--storage C:/short-validation` optionally selects an owned short worktree root.
The default is a deterministic short root on this checkout's drive. The worker
limit is 1–4. Every new verifier has an independent detached checkout, setup,
compiler outputs and `.local` directory. Successful worker checkouts are removed;
failed checkouts and all execution logs remain for diagnosis. These are validator
snapshots, not shared working branches. No task branch is pushed.

`audit` inspects a committed checkout against local `origin/main` without fetching
or executing proofs. Only `validate` captures the canonical remote through the
existing claim guard. `execute` is its internal snapshot command and does not
create a publishable validation receipt by itself.

The historical Git tree cannot lose or change code, checkers, proofs or pinned
inputs. The explicit policy80 narrative list plus FAST_RECOVERY_20261115.md and
VCL110/114/116.md may evolve. Module source/proof READMEs remain protected.
The unchanged epoch62 metadata contract enforces appended project layers, exact
old ledger entries, fixed native hashes/denominator and fixed old verifier
assignments. New proofs cannot be assigned to old verifier scripts. Accepted
intervals must be disjoint. New inputs may occupy entirely new module directories,
not inject files into historical modules. Every new verifier requires a committed
adjacent inputs-sha256.json including itself, with all hashes freshly checked.

Invalidation is deliberately simple: changes to HEAD or remote main require a new
guarded execution; historical changes fail closed and require an explicitly
reviewed different validation route. New proof/input changes require new genuine
verifier execution. All new obligations run again on a later failed/retried
aggregate; v1 does not authenticate or reuse standalone prior verifier logs.
Baseline95 retains its existing authenticated input/runtime/artifact cache and
checks the actual full output bytes. The runner checks its fresh request nonce,
hash, size and output again. It does not promise zero duplicate compilation
between isolated proof carriers and the full image.

The nonce-specific `.local/fast119/execution-<nonce>.json` is written only after all
new executions, full-image equality, ledger and post-execution input audit pass.
It records actual commands/output hashes, preserved historical obligations,
baseline evidence and `runtime_tested: false`. It is a scope report, not a portable
execution-cache certificate. The unchanged Repository.validate receipt must match
the captured HEAD/base before it is copied to the publishing checkout; unchanged
Repository.publish checks the current remote again.

Focused tests (no native compiler or historical suites):

```powershell
python decomp/experiments/validation-fast-119/test_runner.py
```

Source credit and new behavioral claims are outside this runner's scope. Strict
MAP/CFG/Pascal/replay obligations stay in the assigned immutable verifier scripts.
