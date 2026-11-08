# Append-compatible validation flow63 v2

This version preserves every v1 source/checker/proof byte at immutable checkpoint
`ed76ef672659c43739d638967ce9bf43daf117ca`. The v1 maintenance verifier bound its
pilot to the entire current project manifest. That is correct at its original
scope but blocks future appended Pascal layers. It is therefore executed fresh
at that exact checkpoint by `archive_v1.py`, not rewritten or silently omitted.
The current v1 input/proof files are independently compared with the immutable
checkpoint before and after replay. Owned temporary copies and their archive
are removed; logs remain local. The unknown-resource scheduler runs the replay
exclusively, keeping the full snapshot bound at two even during nested replay.

The fresh v2 verifier separately protects the actual current source, project and
ledger prefixes. Pilot project identity is checked against immutable recovery62;
new layers may append, while every old layer/flag/binary/interval/assignment must
remain unchanged. Both zero-credit maintenance proofs have exact assignment
scopes so no new recovery proof can hide behind their verifier names.

The audited epoch62 execution function retains its exact v1 code object and
original globals. Its sole cloned-global replacement extends the original
context with all frozen v2 inputs and the archival checkpoint; it removes no v1
runtime, preservation, authentication or native check. Original functions are
not patched. `common.execute.__code__ is epoch62.execute.__code__` is tested.

Commands, through the unchanged local sealed launcher and shared claim:

    python decomp/experiments/validation-flow-63-v2/driver.py check --cache LOCAL_CACHE --storage OWNED_STORAGE
    python decomp/experiments/validation-flow-63-v2/driver.py validate --claim CLAIM --cache LOCAL_CACHE --storage OWNED_STORAGE --workers 2 --certify
    python decomp/experiments/validation-flow-63-v2/driver.py validate --claim CLAIM --cache LOCAL_CACHE --storage OWNED_STORAGE --workers 2

The explicit first certification runs the full current graph: authenticated
original53 history, all28 later obligations fresh, v1 replay and fresh v2 audit,
exact current full EXE and ledger check. No prior plaintext receipt or pilot is
promoted. Only a successful full producer with unchanged before/after source and
runtime can write the original authenticated store's epoch62 certificate.

Warm validation freshly checks the immutable37-verifier recovery62 closure and
executes every remaining current obligation, including both maintenance audits
and all newly added recovery verifiers. Fresh results are not cached. Native
source/MAP/complete CFG/SEH/HIGHLOW checks and negative tests are unchanged.
Unknown inputs, historical shadow files, removed/duplicated/failed obligations,
changed old prefixes or runtime, and corrupt certificates cannot produce success.

The v1 scheduling, disk preflight, cold53 refusal, short workspace isolation,
shared authenticated artifacts, one current-HEAD archive and immediate per-job
snapshot cleanup remain unchanged. The replay additionally materializes one
bounded historical checkpoint; it never shares mutable verifier outputs.

Use the [bounded workflow and phase journal](../../../RECOVERY_WORKFLOW.md).
Keep per-machine launchers, environment/locale profiles, compiler products,
runtime fingerprints, snapshots and detailed logs only in ignored local storage.
No installed game/profile/assets or PE entry is used. Both maintenance reports
earn zero recovered source bytes. Performance comparisons must disclose cache
warmness, different HEADs and the extra maintenance obligations.
