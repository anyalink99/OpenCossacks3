# Recovery toolchain improvement roadmap

Status: proposed work, assessed on 17 November 2026 against Cossacks commit
`81f0c940e0f3c2cf1bda71e2ef50eb588a50dbfd`.

The objective is to shorten the complete recovery cycle: candidate selection,
evidence gathering, source reconstruction, strict proof, installation and aggregate
validation. Improvements must also help produce usable modules and remove original
image dependencies. Compiler speed and accepted byte counts alone are insufficient.

[Research and evidence](RECOVERY_TOOLCHAIN_RESEARCH.md) explains the Space Rangers
findings, measured Cossacks bottlenecks and remaining uncertainties.
[Contributor workflow](../CONTRIBUTING.md) remains the operational authority.

## Existing capabilities

The production project is `decomp/recovered`; the inherited Rust matching workbench
and the Python `decomp/toolchain/c3` recovery route have different responsibilities.
Adding a Rust emitter feature does not automatically improve handwritten Python
recovery carriers.

[Process123](../decomp/experiments/validation-process-123/README.md) already provides:

- Early historical-input, manifest, ownership and ledger preflight.
- Authenticated resumption of strict proofs for exact inputs, with full artifacts.
- One producer invocation handed to the complete verifier in the same process.
- Compact failure summaries and evidence-keyed deferred-work records.
- One to four isolated worker checkouts, with fresh and pooled modes and timings.

The native catalog, metadata extraction, library identities, strict body checkers,
canonical EXE cache and batch measurement tools also exist. Extend these facilities
instead of introducing competing ledgers, caches or definitions of acceptance.

## Work packages informed by Space Rangers

All entries below are proposed increments. Numbers are stable references, not an
instruction to execute every item serially.

| ID | Deliverable | Acceptance criteria and boundaries |
| --- | --- | --- |
| 1 | Detailed failed-body diagnostics | Reuse the existing compilation and show instruction alignment, first divergence, stack/register differences, calls, unresolved bindings and SEH structure. Preserve strict pass/fail decisions; diagnostic similarity never grants acceptance. |
| 2 | Searchable Delphi findings index | Map mismatch symptoms to existing compiler controls, profiles, findings and limitations. Distinguish observed behavior from untested explanations; do not duplicate already vendored controls. |
| 3 | Opt-in declaration-shape preservation | Preserve member order, properties and implicit/explicit padding where evidence requires them. Verify layout, VMT slots, ABI and full body output. Handwritten carriers need equivalent declaration evidence. No arbitrary permutation search. |
| 4 | Explicit compilation-context record | Capture resolved source/DCU dependencies, compiler and library identities, flags, search paths and relevant unit/procedure order. Include generated inputs and dependencies that affect compiler allocation history. |
| 5 | Narrow workbench correctness fixes | Evaluate declaring-unit wildcard resource resolution and ordered compiler-switch handling with focused regression cases. Preserve current incremental-cache features. |
| 6 | Bounded compiler-instability investigation | For an observed instability, compare controlled source order and fresh/cached compilation contexts. Reproduce the cause locally before considering a new pinned compiler profile. SR1's music hook is not a general repair. |
| 7 | Conflict-aware source-to-Ghidra synchronization | Preview name/type/comment changes; record the last applied value and retain independent edits as conflicts. Keep uncertain ABI annotations unresolved. Test on an owned database copy before applying to a maintained project. |
| 8 | Source-owned data and initialization increments | Generate a small related set of globals, constants, tables or initialization from meaningful declarations. Prove complete storage, symbol identity, relocations, ownership and independence from the corresponding original bytes. |

## Additional Cossacks work packages

| ID | Deliverable | Acceptance criteria and boundaries |
| --- | --- | --- |
| 9 | One candidate-evidence query | Join native ownership/candidate ranges, ABI evidence, reference source, library identities, accepted/installed status, current claims and prior failures. Identify stale evidence and preserve conflicting interpretations. Remote state is a timestamped observation, not a lasting reservation. |
| 10 | Machine-readable module dependency graph | Describe code, data, VMT/RTTI, initialization and runtime boundaries. Show already accepted source targets and unresolved indirect edges. Export a useful next-work list without claiming graph completeness. |
| 11 | Common harness for new batches | Use a manifest to drive compilation, MAP extraction, complete proof, diagnostic/archive output and installation proposals. Demonstrate agreement with representative existing strict results. Keep frozen verifiers and reports intact. |
| 12 | Consolidated input auditing | Measure duplicate reads, hashes and parsing. Reuse authenticated inventories only within established validity boundaries. Reject changed inputs; clean Git status, size and mtime alone are insufficient evidence. |
| 13 | Dependency-aware proof reuse | Permit reuse across unrelated commits only after establishing complete proof inputs. Changes to transitive source, compiler context, verifier, native evidence or relevant environment invalidate affected results. Current ownership, ledger and aggregate EXE checks remain independent. |
| 14 | Shared preparation for connected routines | Reuse established layouts, bindings, native analysis and library source across a family. Keep compilation context stable and produce a fresh strict proof for each new batch. |
| 15 | Evidence-based candidate selection | Rank connected families by prerequisite readiness, observed failures, likely effort and useful dependencies closed. Compare outcomes by family; avoid optimizing only for easy byte growth. |
| 16 | Measured worker scheduling | Compare one, two and four workers on the same jobs and machine. Observe checkout/hash/proof contention, CPU and memory where available. Retain separate owned workers and aggregate publication. |
| 17 | Artifact-derived batch summaries | Report installed unique bytes, attempts, failures, cache outcomes, stage times and remaining dependencies from recorded evidence. Separate unobserved intervals, reused proofs and fresh execution. |
| 18 | Reusable source-edit and behavior fixtures | Provide owned fixtures and reproducible edit commands for selected APIs. Separate modeled callbacks, compiled source execution, mapped native code and natural engine behavior. Run relevant tests for behavior/ownership changes or concrete doubts. |

## Implementation sequence

### Package A Explain failures and assemble evidence

Implement 1, 2 and 9 first. Start with archived failures and existing successful
proofs. The output should link the exact artifacts and state the missing fact
needed for another attempt. It must not perform another compilation merely to
print a comparison or turn an unchanged rejection into a new recovery attempt.

Exit criteria: representative failures can be classified from one report;
existing acceptance results are unchanged; generated diagnostics contain enough
context to reproduce the classification. Measure inspection time and tool calls,
not just report-generation speed.

### Package B Reduce orchestration overhead

Implement 11 and 12, with 17 supplying measurements. Begin with duplicate parsing
and scans that inspect the same established input boundary. Separate producer
outputs from protected inputs. Enforced read-only input snapshots could support
broader reuse, but must be implemented and tested before removing mutation checks.

Exit criteria: equivalent proof outcomes and retained artifacts, rejection of
modified inputs, less measured overhead on comparable fresh runs. Use a new
versioned route where shared orchestration changes require it.

### Package C Make reuse survive unrelated changes

Implement 4 and 10 before 13. A dependency set must include compiler-relevant
declarations and ordering, generated sources, dynamic verifier imports, library
search resolution and any relevant implicit inputs. Declaring a short list is
not proof that the list is complete.

Keep proof validity separate from installation admissibility: an unchanged body
certificate can remain valid while a changed manifest or ownership ledger prevents
installation. Verify both when consuming a certificate.

Exit criteria: a genuinely unrelated change preserves reuse; each representative
relevant mutation causes a miss or rejection; corrupted artifacts cannot pass;
current installation checks and the exact aggregate EXE checkpoint still execute.

### Package D Improve recovery yield

Implement 3, 14 and 15 on connected families whose evidence supports the approach.
Use 6 only when observed output provides a specific reason to investigate compiler
state. Land the targeted fixes from 5 when their affected workbench paths are used.

Exit criteria: fewer failed attempts or less preparation time on comparable work,
with unchanged complete-body acceptance and no extra credit for aliases or reused
implementations. Record failures as well as successes.

### Package E Improve subsystem independence and developer use

Use 7, 8 and 18 to carry accepted knowledge into analysis and development. Start
with one bounded module or data family and its concrete edit scenario. Apply 16
after representative workloads expose the resource bottleneck.

Exit criteria: named dependencies actually removed, supported edits documented,
and behavior claims limited to the level exercised. Whole-program linker
reconstruction is a later increment, not a prerequisite for useful small closures.

## Validation and measurement

Use the existing [measurement workflow](../decomp/experiments/recovery-measurement-20261117/README.md).
Measure a connected batch from initial selection through the aggregate checkpoint,
including failed probes, integration and waiting. Keep these views separate:

- End-to-end recovery: installed unique source bytes, bodies, attempts and elapsed time.
- Infrastructure: checkout/setup, input audits, proof execution and artifact handling.
- Independence: code/data/metadata boundaries closed and still unresolved.
- Developer readiness: supported edits and the precise behavior stage demonstrated.

Use comparable inputs, machine, worker count, environment and observation settings.
Separate cold execution, exact-input resumption and future cross-commit reuse.
Repeat representative trials before generalizing; inclusive worker spans overlap
and must not be summed as elapsed session time. Token/cost or resource measurements
require actual observations.

Diagnostics and orchestration must preserve complete Pascal/MAP/CFG, ABI,
relocation/replay and ownership evidence. Compiler or shared-checker changes require
review and validation of all affected obligations. Documentation-only changes do
not require historical executable suites. New source remains subject to a fresh
batch proof and one current aggregate full-EXE checkpoint under the contributor
workflow.

## Deferred choices

No evidence currently supports replacing the entire toolchain, moving from Ghidra
to IDA, adding a Wine worker on native Windows, or promising an overall speedup
factor. SR1-specific compiler hooks and Rangers address/order manifests cannot
be treated as Cossacks configuration. Source generation, identities and inferred
ownership are useful inputs, but only accepted installed source changes coverage.
