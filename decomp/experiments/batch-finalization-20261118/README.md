# Finalization preflight before the full checkpoint

[Executed results, failures and timing limits](RESULTS.md): successful complete
preflight 85.84s; eight focused tests passed. Use the full check selectively after
integration/policy changes. The ordinary checkpoint already audits inputs, so
running both automatically on every healthy batch adds redundant work.

`finalize.py check` combines the existing strict metadata and checkpoint-policy
checks before new proof workers, tooling suites or full-EXE construction. It does
not accept source, add coverage, refresh a publication receipt or publish anything.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/batch-finalization-20261118/finalize.py check
if ($LASTEXITCODE -ne 0) { throw 'Finalization refused; inspect the retained stage log' }
```

Commit the intended inputs first. The default route is iteration126, the same
runner used to publish the sharded project. Use `--route tooling124` or
`--route process123` for the corresponding historical policy. `--base` defaults to the
synced `origin/main`. Compact output is the default; `--format json` gives the
full preflight result. This command uses the configured core Python through
guarded `run`.

The checks run in order:

1. Capture committed HEAD/base and refuse a dirty tree or non-ancestor base.
2. Check manifest storage without silently overwriting generated project edits.
   Apply the existing append-only layer/ledger, interval ownership and binding
   contracts. Reconstruct the ledger from its proof sources and require equality.
3. Compute the expected discovery catalog with its unchanged generator and
   require exact equality. A stale catalog is refused with the regeneration
   command; the preflight never silently rewrites it.
4. Create an owned detached snapshot of that HEAD, materialize its existing inputs
   through setup, and run the selected checkpoint's actual `audit` entry point
   with short owned policy storage at `.local/f124`.
   It checks historical preservation, committed bytes, metadata, catalog and
   fresh-verifier pins using the same policy as the full checkpoint.
5. Require the initiating HEAD/base/tree to remain unchanged. Retain stage timings,
   logs, input identity and pending proof obligations. Remove only the matching
   successful owned snapshot; failed snapshots remain available for inspection.

Local metadata failures stop before snapshot setup. This is deliberately a
strict checkpoint audit in a clean snapshot: it avoids the working checkout's
line-ending differences without weakening historical byte checks. Snapshot setup
and full input hashing still cost time; "preflight" does not mean free.

For a quick read-only check while preparing metadata, `finalize.py metadata`
runs only stages 2–3 and does not claim checkpoint readiness. Review and commit
repairs before the complete `check` command. The original generator command is
`python decomp/experiments/native-index-integration-20261116/generate.py`.

Each complete invocation records an exclusive `.local/finalization/<run>/`
archive. The result explicitly says no new proofs, full EXE or publication receipt
were produced. READY is valid only for the captured revision and base; the full
checkpoint must still freshly validate new obligations and compare the complete
EXE. A later change requires the affected checks again. No cache of readiness is
introduced, and no historical checker or frozen proof is rewritten.

Eight focused tests cover overlapping installed/ledger intervals, missing ledger
coverage, dirty inputs, HEAD/base changes, early stop on metadata failure, audit
failure and refusal to remove a foreign snapshot. The existing strict catalog
and checkpoint-policy implementations are reused rather than reimplemented.
