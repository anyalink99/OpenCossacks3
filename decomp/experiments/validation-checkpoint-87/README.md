# Source86 execution checkpoint (87)

The source78 cutoff made all thirteen later verifiers execute on every batch.
They were pending historical obligations, not dependencies of a new texture
method. This checkpoint keeps the same full proof rules and moves successful
execution through source86 into the authenticated historical partition.

The immutable commit is `7d43778cbbf3def56514a30958116304a12c65db`.
One explicit `--certify` executes the original unmodified official CLI there:
the authenticated source78 parent, all thirteen isolated-snapshot verifiers,
whole EXE and ledger. Plaintext receipts, logs, failed and partial executions
cannot populate the certificate. The existing authenticated Store signs only
successful production. A missing/corrupt certificate fails closed without
silently launching another expensive certification.

The key includes the full immutable tree, exact scripts, snapshot directory,
actual immutable Python/toolchain/reference/environment runtime and all new
runner/frontend implementation inputs. Before and after each use, the original
policy80 input audit runs. Every source86 source/checker/proof is preserved;
project layers, accepted bodies and verifier assignments remain append-only.
No new proof may be assigned to an old verifier. New shadow files inside old
module directories are rejected. The sole routing change is the inventoried
`tools/recovery_validate.py`; historical analyzers and frozen evidence are intact.

Every current whole EXE and ledger still runs fresh. The new checkpoint verifier
and all later verifiers run in separate current-HEAD snapshots. Reused historical
behavior evidence is reported as reuse, never a new behavior test on new code.
If an old implementation or layer must change, this route refuses; that requires
an explicit new validation design rather than an unchecked cache exception.
Maintenance retains its previous narrower behavior. Source credit is zero.

Use the existing guarded workflow and sealed local launcher. The default
`tools/recovery_validate.py validate` now uses this route. Certify once explicitly;
do not add `--certify` to routine batches. Cache, secrets, compiled files, logs
and receipts stay outside Git. Regression command:

```powershell
python decomp/experiments/validation-checkpoint-87/verify.py
```
