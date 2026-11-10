# Historical execution dependencies (85)

The full `tools/recovery_validate.py` route still requires complete authenticated
historical execution, a fresh current whole EXE, ledger and every post-checkpoint
verifier. Maintenance retains its existing, narrower rules. No Pascal/checker,
frozen historical result or source accounting is changed by this increment.

The former history80 key inventoried **current** `c3/*.py`, although its producer
ran in the immutable source78 checkout. A later frontend such as `source_data.py`
therefore invalidated an unrelated historical execution. The new history85 key
obtains the runtime in a separate Python process in the audited historical
checkout. This prevents current-checkout module imports from contaminating it.

The key includes the entire immutable Git tree, checkpoint directory, exact
obligation list, actual historical implementation bytes, compiler/support files,
reference inputs, native EXE, Python/interpreter/packages/system libraries and
the original conservative environment inventory. No environment allowlist or
cross-machine/path reuse is introduced. Producer/helper bytes and the reachable
policy audit/result-validation functions are keyed too. Current execute/main
routing is outside that historical contract; changing historical proof rules
still invalidates it. All current inputs remain independently audited.

An existing complete history80 certificate can be promoted **only** through the
original authenticated Store, for the explicitly pinned legacy policy SHA.
Checkpoint, tree and obligations must match. All non-implementation runtime
fields must match exactly, and every historical implementation file must be
present byte-for-byte in the signed legacy inventory. Extra current files were
not run by that legacy producer's historical subprocess. Missing, incomplete,
failed, altered, wrong-policy or unauthenticated results are never imported.
Promotion is reported separately from a warm history85 hit and fresh execution.
Plain local logs/JSON are not accepted as execution evidence.

The already running legacy certification can finish without restarting. After
it succeeds, the next full route promotes its authenticated certificate rather
than repeating the historical commands. A true miss still refuses to run unless
the caller explicitly supplies `--certify`. Do not add it to routine commands.

Regression command (configured core Python):

```powershell
python decomp/experiments/validation-history-85/verify.py
```

Tests exercise the real authenticated Store with synthetic execution fixtures,
not claims of actual historical test execution. The integration check additionally
uses the actual checkpoint runtime and existing authenticated historical result.
Compiler/build caches and their independent dependency keys are unchanged.
This work earns zero recovered-source bytes.
