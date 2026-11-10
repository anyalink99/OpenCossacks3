# Validation policy 80: documentation and proof inputs

The historical preservation check treated contributor instructions as immutable
compiler inputs. README extraction and later AGENTS/skill changes therefore
blocked validation before any new proof could run.

This version keeps every old checker and frozen result intact. It verifies all
historical executable/proof inputs against the immutable source78 checkpoint
`d70085e2cd47c67087fcd80d546ccca5fcffc459` in full mode, or against the current
accepted origin/main SHA in maintenance mode. Only the explicit narrative-document
allowlist in `policy.py` may change. Project/ledger metadata retain the unchanged
append-only layer, interval, binary/index and verifier-assignment checks.
New files in old source/checker directories are refused unless explicitly reviewed;
new subsystem directories may be appended. Documentation inside old experiment
directories is still protected because it may be part of frozen evidence.

Two explicit validation scopes are supported. Both require current preservation,
a fresh full baseline EXE, ledger, every new verifier and the unchanged exact-HEAD
guarded publication protocol.

For maintenance, use **--maintenance**. It requires the entire installed project
and all accepted-code accounting to equal the accepted origin/main snapshot, in addition
to the source/checker/proof preservation rules above. Its exact SHA is fixed for
the run and must be an ancestor of HEAD; the guarded publish rejects remote races.
Only new experiment/verifier registrations may be
appended to the ledger, never assigned to an old verifier. This mode cannot accept
new installed code or source credit. It preserves accepted historical evidence;
it does NOT execute old behavior tests or create an authenticated execution
certificate. Reports state this explicitly. New source-data behavior remains a
fresh mandatory verifier. This avoids replaying the nested historical tests
for unchanged code when changing documentation or adding a separately tested frontend.

In full mode (without --maintenance), the complete old obligation set executes in its real, unmodified historical
checkout through the original flow63 scheduler. It is not executed against a
current checkout with substituted documents. A history80 certificate is created
only after successful complete execution, the historical ledger check and stable
before/after inputs/runtime. The existing authenticated cache store protects it;
plain JSON reports are not imported as certificates. Current source preservation,
current full baseline EXE, ledger and **every new verifier** remain mandatory.
Certificates explicitly distinguish historical reuse from fresh execution.

From a configured core Python environment, use a short local path (D7 limit):

```powershell
python tools/recovery_validate.py validate --claim CLAIM --storage SHORT_OWNED_STORAGE --cache SHORT_OWNED_CACHE --maintenance
```

For installed-source/coverage work, omit --maintenance. Use `--certify` explicitly
for the first full historical run; do not automatically start this expensive audit
for maintenance. Later full runs omit --certify
and refuse missing/invalid historical certificates. `audit`, `history` and
`execute` are diagnostic actions; only `validate` creates the unchanged guarded
exact-HEAD receipt accepted by `tools/recovery.py publish`. No remote task branch
is created. Paths and cache authentication keys stay local. Core Python, original
runtime/environment inventories and the immutable historical inputs are part of
the certificate key. Git subprocesses use raw blob line endings, avoiding host
`core.autocrlf` corruption of historical archives.

The six regression groups cover documentation updates; source/checker/proof/index
mutations; deletion/shadow files; layer/ledger/assignment mutations; and incomplete,
duplicate, failed or wrong-checkpoint execution results; and maintenance refusal
of changed installed layers, source growth, accounting or old verifier assignments. This maintenance change
earns **zero source credit**. It does not run installed game assets or game entry.
