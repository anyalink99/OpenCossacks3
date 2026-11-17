# Connected batch result and next implementation

The non-JPEG batch is complete locally: `Classes.TBasicAction.Execute` and
`Update` add **2 installed bodies /52 unique source bytes**. The main mixed
project now contains **1,137,836 /5,768,048 source bytes (19.726534869%)**.
The [source guide](../../recovered/pascal-action-dispatch/README.md) records the
borrowed callback API, layout, original dependencies and supported editing path.

## Correctness and integration

The guarded checkpoint passed at source commit
`923d0d5c49445a19bc55adec3270576d7637bc3f` against remote base
`0156ba19f8e55f2a05dbb1aed288a2df50e561fb`:

- One fresh execution of the batch's acceptance wrapper compiled the real shared
  Pascal source and verified the frozen full CFG, ABI/layout, relocation/replay,
  source provenance and interval ownership. All 57 input pins passed.
- **164 tests across 17 tooling suites passed**, including the affected reporting
  tools and the bounded checkpoint-migration refusal tests.
- The full **5,768,048-byte EXE is byte-exact**, SHA256
  `1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
- Ledger validation passed. Historical inputs for 256 accepted verifiers were
  preserved; those historical proof suites were not rerun.

The [checkpoint summary](checkpoint-summary.json) records hashes of the original
local receipts, artifact inventories, tests and timings. Later result documents
do not modify this tested installed source tree. Source-edit, CPU fixture and
engine runtime remain **pending**. Exact bytes do not establish an editable,
behavior-tested action subsystem.

## Actual costs and failures

| Observation | Result |
| --- | ---: |
| Journal start through finish | 1,891.01 s (31m 31s) |
| Initial producer invocations | 3: 2 failed, 1 passed |
| First successful carrier compilation | 0.111 s |
| Its body/layout/proof work after compilation | 0.260 s |
| Guarded checkpoint attempts | 3 refused, then 1 passed |
| Refused checkpoints | 57.23 s, 57.24 s, 65.18 s |
| Successful complete checkpoint | 471.05 s (7m 51s) |
| Canonical full-image build within that checkpoint | 238.66 s |

The source failures were path resolution and an incorrect fixture-padding
assumption. Saved compiler artifacts allowed inspection before correction; source
bodies and historical checkers were not changed to obtain a match. The separate
acceptance wrapper repaired incomplete dynamic-helper pin discovery while keeping
the original frozen proof and its pins intact.

The checkpoint refusals identified stale generated catalog acceptance, an older
preservation policy incompatible with the prior reporting-tool edits, and the new
pin adapter's incorrect assumption that the materialized reference EXE was a
tracked file. The catalog was regenerated. A [bounded versioned route](../validation-tooling-124/README.md)
now checks exact reviewed tool revisions, historical proof-pin independence and
the generated reference's committed provenance. It preserves the existing source,
metadata and whole-image checks. The final fresh proof passed without changing
the frozen batch proof or its acceptance wrapper.

The full-image cache recorded 279 compile misses, 34 compile hits and 83 assembly
misses. This checkpoint includes substantial cold work; it is not a warm-cache
benchmark. Cache spans overlap and must not be added to wall time.

[Measurement](measurement.json) and [journal](journal.jsonl) retain the failures
and frozen ledger identities. Six candidate-attempt records describe the same
three two-body invocations, not six compilations. The journal uses one producer;
the aggregate checkpoint allows two workers. Selection before journal start is
excluded. Of the session wall time, 1,544.89 seconds lack fine phase attribution
under the journal's long-gap rule; separate checkpoint receipts cover part of
that interval. Do not relabel it as measured active investigation or CPU time.

The descriptive yield is 98.99 installed bytes per session hour, including setup
and compatibility repairs. There is **no comparable old-toolchain recovery batch**,
so this result establishes useful output and a baseline, not acceleration.

## Decision: small-batch preparation and finalization helper

The next implementation should reduce the avoidable setup/integration failures
observed here. Build it as one bounded workflow for official Delphi library
batches, reusing the current strict producer and checkpoint. Start with one
implementation increment at a time:

1. **Preparation preflight:** use a tested carrier recipe; resolve the declared
   source paths and complete helper pins; check compatibility with the checkpoint
   input contract, including generated reference provenance.
2. **Evidence before assertions:** expose native/compiler class and property
   layout from the actual fresh carrier. Reuse that same carrier for strict proof
   only while all inputs remain unchanged. Never infer an ABI from a class name.
3. **Finalization preflight:** verify installed layer and ledger, regenerate/check
   the derived catalog after acceptance, then audit the committed clean snapshot
   before the aggregate checkpoint. Preserve refusals and complete artifacts.

The first increment is preparation preflight; the other two extend that helper
after its measured pilot. This report selects the implementation. The helper
itself is not implemented by the checkpoint compatibility repair.

For subsequent comparable batches, record preparation time, avoidable refusals,
actual compiler invocations, investigation-through-integration wall time, full
checkpoint time/cache state and unique installed bytes. Keep unchanged proof
requirements and failed trials. Use repeated comparable workloads and record
operator familiarity before claiming a speedup. Keep the helper only if it reduces
setup effort or failures without increasing correctness escapes or total work.
One batch cannot establish the project's dominant bottleneck; scheduler, global
type graph and new cross-commit cache work remain deferred.
