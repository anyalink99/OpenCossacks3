# Carrier inspection and finalization results

Both requested workflow increments are implemented and exercised against the
completed action-dispatch batch. Installed source coverage is unchanged.

## Fresh carrier handoff

The [carrier observer](../batch-carrier-20261118/README.md) performed exactly one
fresh compilation, wrote inspection evidence before the original assertions and
returned the same carrier object to the unchanged acceptance wrapper. Full frozen
CFG, ABI/layout, relocation/replay and ownership checks passed for both bodies.

Observed facts were base instance sizes 84/84, fixture size 88, event offsets
64/72 with eight-byte method pointers, dynamic index -17 and virtual slot offset
68. Observation does not establish native identity by class name; the original
strict proof still checks identity and callback register behavior.

The final run took 3.967 seconds inside the compile/inspect/proof wrapper, including
0.097 seconds in compilation and 0.099 seconds in observation. Preparation and
shared coordination are outside that timer. Eight focused observer tests passed.
See the [saved pilot](../batch-carrier-20261118/pilot.json) and local archive hashes.
Earlier successful development runs remain local; none add source credit.

## Finalization preflight

The complete read-only preflight passed at
`9887e3928e9665d77a5b75aacb5e1df6bd418f72`, relative to
`0156ba19f8e55f2a05dbb1aed288a2df50e561fb`.

| Stage | Seconds |
| --- | ---: |
| Manifest/layer/ownership, reconstructed ledger and catalog | 25.66 |
| Clean detached snapshot creation | 17.19 |
| Snapshot setup | 5.20 |
| Actual checkpoint-policy audit | 35.86 |
| Entire finalization invocation, including capture/cleanup | **85.84** |

Eight focused finalization tests passed. The first integration trial refused at
the audit's storage-path guard after 46.43 seconds. The corrected route supplies
short owned storage instead of inheriting a path inside the nested snapshot.
Both trials are retained in [pilot-results.json](pilot-results.json); the failed
snapshot/logs remain local. The successful owned snapshot was removed after audit.

The preflight confirmed current ledger/catalog and preserved historical input
policy, and identified one new verifier obligation relative to remote main.
It executed **zero proof producers and zero compiler invocations**, built no full
EXE and issued no publication receipt. The previous full-EXE source checkpoint is
not presented as a checkpoint for this new tool revision.

## How to use the result

Run the carrier observer when introducing layout assertions for a supported
family or diagnosing such a failure. Its same-carrier handoff avoids introducing
a second compilation solely for inspection; it does not remove proof checks.

Use the complete finalization preflight selectively after integration or
checkpoint-policy changes, or to investigate a refusal before a full checkpoint.
The ordinary checkpoint already audits inputs: automatically running both for
every unchanged batch adds work. The `metadata` action provides the narrower
layer/ledger/catalog check. No readiness cache or skipped checkpoint audit is
introduced by this implementation.

A fresh recovery batch was not needed to validate these two additions: the real
fresh carrier passed its original proof, and the actual committed installed tree
passed the checkpoint's audit. Therefore the conditional new-batch recovery and
throughput comparison were not performed. These are workflow-validation timings,
not evidence of accelerated recovery. Before claiming acceleration, measure
comparable fresh batches, retain failures and separate setup/proof/integration
from finalization/checkpoint costs and cache state.
