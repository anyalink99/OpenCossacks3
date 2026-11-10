# Validation policy 80: documentation and proof inputs

The historical preservation check treated contributor instructions as immutable
compiler inputs. README extraction and later AGENTS/skill changes therefore
blocked validation before any new proof could run.

This version keeps every old checker and frozen result intact. It verifies all
historical executable/proof inputs against the immutable source78 checkpoint
`d70085e2cd47c67087fcd80d546ccca5fcffc459`. Only the explicit narrative-document
allowlist in `policy.py` may change. Project/ledger metadata retain the unchanged
append-only layer, interval, binary/index and verifier-assignment checks.
New files in old source/checker directories are refused unless explicitly reviewed;
new subsystem directories may be appended. Documentation inside old experiment
directories is still protected because it may be part of frozen evidence.

The complete old obligation set executes in its real, unmodified historical
checkout through the original flow63 scheduler. It is not executed against a
current checkout with substituted documents. A history80 certificate is created
only after successful complete execution, the historical ledger check and stable
before/after inputs/runtime. The existing authenticated cache store protects it;
plain JSON reports are not imported as certificates. Current source preservation,
current full baseline EXE, ledger and **every new verifier** remain mandatory.
Certificates explicitly distinguish historical reuse from fresh execution.

From a configured core Python environment, use a short local path (D7 limit):

```powershell
python tools/recovery_validate.py validate --claim CLAIM --storage SHORT_OWNED_STORAGE --cache SHORT_OWNED_CACHE --certify
```

Use `--certify` explicitly for the first full historical run. Later runs omit it
and refuse missing/invalid historical certificates. `audit`, `history` and
`execute` are diagnostic actions; only `validate` creates the unchanged guarded
exact-HEAD receipt accepted by `tools/recovery.py publish`. No remote task branch
is created. Paths and cache authentication keys stay local. Core Python, original
runtime/environment inventories and the immutable historical inputs are part of
the certificate key. Git subprocesses use raw blob line endings, avoiding host
`core.autocrlf` corruption of historical archives.

The five regression groups cover documentation updates; source/checker/proof/index
mutations; deletion/shadow files; layer/ledger/assignment mutations; and incomplete,
duplicate, failed or wrong-checkpoint execution results. This maintenance change
earns **zero source credit**. It does not run installed game assets or game entry.
