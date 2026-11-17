# Completed connected recovery milestone

**15 new bodies /718 unique source bytes are installed in the main mixed build.**
One continuous milestone completed three connected groups: clients241 bytes,
routing205 bytes and lifetime272 bytes. Each producer invocation compiled one
shared carrier for all three groups. The preceding two dispatch methods are reused,
so this connected increment now covers17 installed methods /770 bytes including
the component-notification dependency. These are logical groups, not three
independent compilation batches.

The installed whole-file source total is **1,138,554 /5,768,048 =19.738982755%**.
The ledger contains11,078 bodies /1,143,376 proved bytes:1,123,074 indexed and
20,302 outside the historical index. The new contribution is433 indexed and285
outside-index bytes. Empty virtual hooks, layout probes, carrier scaffolding and
the existing FreeAndNil body receive no source credit.

## Completed correctness checks

The aggregate checkpoint passed at source commit
`fbff042130e9a76f735962842d7edacba2a2c7de`, against remote base
`0156ba19f8e55f2a05dbb1aed288a2df50e561fb`:

- **169 tests across19 tooling suites passed.**
- Both affected acceptance routes executed freshly: the prior dispatch pair and
  the new15-body family. The new acceptance preserved all90 pinned inputs and the
  original frozen proof, including complete CFG, source, ABI/layout, relocation,
  exact replay and independently established ownership evidence.
- Historical inputs for256 accepted verifiers were preserved; their old proof
  suites were not rerun. Ledger validation and final input audit passed.
- One complete **5,768,048-byte EXE** was built and compared byte-for-byte with
  the pinned baseline, SHA256
  `1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.

[Checkpoint evidence](checkpoint-summary.json) contains receipt hashes, exact
revision identities, suite results, proof-artifact hashes and timing spans.
Later result documentation does not change these validated executable inputs.
[API, ownership and editing path](../../recovered/pascal-action-family/README.md)
describe remaining original metadata, hooks, callbacks and runtime dependencies.
**Source-edit, CPU fixture and engine-runtime remain pending.** Exact bytes do not
establish an independently rebuilt or behavior-tested action subsystem.

## Actual time and failures

| Observation | Measured result |
| --- | ---: |
| Journal start through accepted checkpoint/review marker | 2,276.84s;37m57s |
| Initial exploratory probes | 4; two setup failures, one partial11-body result, then15 matches |
| Initial acceptance invocations | 2; one pre-compilation setup failure, then success |
| Compiler runs in those six invocations | 5; all five retain Pascal, DLL, MAP and compiler logs |
| Initial successful acceptance compiler / producer | 0.117s /1.205s |
| Final preparation check | 0.503s;90 pins,48 loaded helpers, zero compilations |
| Refused aggregate checkpoints | 137.70s and215.74s; neither built the full EXE |
| Additional isolated fresh acceptance | 117.29s including snapshot/preflight/guard overhead |
| Successful complete guarded checkpoint | 505.99s;8m26s |
| Canonical full-image build inside that checkpoint | 248.69s |
| Descriptive installed yield | 1,135.26 bytes per recorded session hour |

The [journal](journal.jsonl) and [measurement](measurement.json) retain every
measured failed invocation. Selection before journal start is excluded; the journal
ends before final report writing. Candidate match records were registered after
acceptance at their real registration time. They are not a record of first-attempt
success. Stage labels are coarse elapsed-time attribution, not continuous active
investigation or CPU measurements. Nested/parallel spans must not be added to wall
time. [Artifact inventory](artifact-inventory.json) records the five initial
compiler archives; fresh worker artifacts are authenticated separately in the
checkpoint evidence.

The source bodies required no edits to match. Setup work resolved omitted carrier
class references, unrelated overloaded/inherited binding aliases, and the missing
FreeNotification/FreeAndNil identities. A new wrapper dictionary-iteration error
was corrected before freezing acceptance. The aggregate runs then exposed two
integration defects:

1. A catalog test hardcoded4,933 unresolved candidates. Six accepted outside-index
   entries legitimately reduced that to4,927. The [bounded test migration](../validation-catalog-growth-125/README.md)
   now tests live query invariants and acceptance transitions with a fixture.
2. The original verifier compared interval tuples with frozen JSON arrays. The
   [acceptance wrapper](../action-family-acceptance-20261118/README.md) compares the
   exact canonical serialized proof, retaining every field and original input.
   Corruption tests reject changed bounds, body bytes, order and missing ABI data.
   Its fresh proof passed in an isolated worker before the successful checkpoint.

The final checkpoint reused zero proof certificates; both affected proofs were
fresh. The existing cache key includes worker path and the complete captured
revision/environment, so an isolated trial is not a promise of a later cache hit.
The full-image cache recorded280 compile misses,36 compile hits and83 assembly
misses. This was not a warm-cache speed benchmark. The cause of broad canonical
cache misses was not established in this milestone.

## What this changes about the next run

The practical result is a completed registration/routing/lifetime source chain,
three integrated groups, one full-image build and two repaired integration traps.
The earlier two-method milestone yielded52 bytes in1,891.01s; this one yielded718
in2,276.84s. Those workloads differ, so the difference **does not establish a causal
toolchain speedup**. It shows that a larger connected milestone can produce much
more verified output within a comparable session duration.

Keep the next run at roughly3–5 related groups, with a shared carrier where its
inputs permit it, and one aggregate checkpoint. Reuse this committed preparation
and serialized-acceptance recipe. Exercise the real default acceptance path before
the costly checkpoint when introducing a new verifier; a successful freeze alone
does not test its replay/comparison branch. Record partial matches and setup
failures, and keep rich proofs on disk with compact working summaries.

The next optimization investigation should explain the280 canonical compile
misses by comparing cache-key inputs for an unchanged module across these two
receipts. Establish whether the invalidation is required before proposing any
cache change. Compiler execution inside the selected batch is already tiny;
repeated integration failures and the aggregate build are larger observed costs.
Do not weaken ownership, proof, input-preservation or full-image checks to reduce
them. A matched fresh-workload comparison is still needed to claim acceleration.
