# Current baseline cache route95

The current whole EXE is built through the existing authenticated cache54
backend, in its marked canonical workspace. Absolute compile paths remain
stable across disposable validation worktrees. Current input inventories are
hashed before/after and compared to the canonical copy. The complete output is
materialized into the current validation snapshot and verified by length and
SHA256 against the pinned original. Source edits are never allowed on this path.

`runner.py` delegates execution to unchanged checkpoint87. Only its one exact
current-baseline command is routed to `baseline.py`; every historical, ledger
and fresh-verifier command is forwarded unchanged. Missing/duplicate baseline,
unexpected arguments/root/log, stale nonce evidence and changed outputs fail
closed. The standard claim/isolated-validation/receipt adapter remains unchanged.
The original tools/recovery_validate.py and every frozen checker remain intact.

Preferred entry point from the repository root:

```
python decomp/experiments/validation-baseline-95/runner.py validate --claim CLAIM --storage OWNED_STORAGE --cache OWNED_CACHE
```

Use --maintenance only for the same unchanged installed source/accounting scope
accepted by policy80. Otherwise the full source86 checkpoint and every later
obligation remain mandatory. Missing certificates still require explicit
certification; no automatic cold --certify or plaintext receipt import is added.

`checks.py` freshly tests routing, restoration, real authenticated Store poison
and failure cases. `verify.py` repeats those fast checks and preserves source94.
It does not call previous verifiers or repeat the build benchmark on every task.
`benchmark.py --cache CACHE` is the separate real experiment: build the unchanged
current image twice, require no cacheable compiler/assembler miss on the repeat,
then make a unique temporary source edit and verify exactly one carrier is
recompiled and exactly one full-image byte changes. Unsupported inputs retain
the old fresh fallback. Live timings and artifacts stay outside Git.

This increment grants0 recovered functions/bytes. It does not refresh the
historical checkpoint or remove any verifier from the current obligation set.
