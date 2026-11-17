# Narrative documentation policy 124

The recovery-toolchain roadmap and four research/planning documents are narrative
Markdown, not build or proof inputs. The historical documentation allowlist did
not contain these filenames, so the ordinary checkpoint rejected their addition.

This versioned adapter extends Process123 with exactly the five paths declared in
`runner.py`. It does not permit arbitrary Markdown files or directory prefixes.
Frozen policies, checkers and reports are unchanged. Historical deletion, source
and proof immutability, committed-document checks, manifest/ledger checks, complete
new obligations and the authenticated whole-image checkpoint remain enforced.
The execution audit records policy version 124 and its exact paths.

Use the configured core Python interpreter and an active publication-window claim:

```powershell
python tools/recovery.py run --claim WINDOW_UUID -- python decomp/experiments/validation-docs-124/test_policy.py
python decomp/experiments/validation-docs-124/runner.py validate --claim WINDOW_UUID --cache SHORT_OWNED_CACHE --workers 2
python tools/recovery.py publish --claim WINDOW_UUID
```

The existing dispatcher remains unchanged; invoke this route explicitly for trees
containing these documents. The parent guard dispatches the detached child through
the same adapter. Its focused refusal tests also run inside the checkpoint, along
with the existing tooling tests. Whole-image results retain the underlying
Process123 route, with the additional narrative policy in the audit.

No new source credit or runtime/edit-readiness claim is made. Documentation-only
receipt rebinding is not extended by this adapter.
