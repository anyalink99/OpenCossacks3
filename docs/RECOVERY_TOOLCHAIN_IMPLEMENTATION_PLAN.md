# Recovery toolchain implementation plan

Planning revision: 17 November 2026, based on Cossacks `141c13cf` and the pinned
external snapshots in the [research reports](RECOVERY_TOOLCHAIN_RESEARCH.md).
The broader recovery deliverables below remain proposed. The preliminary measurement
review is complete: [baseline and reporting corrections](../decomp/experiments/recovery-measurement-20261117/BASELINE_REVIEW.md).
It adds no recovery credit or measured recovery speedup.
The bounded [candidate evidence packet](../decomp/experiments/candidate-evidence-20261117/README.md)
is implemented. The [saved-proof diagnostic consumer](../decomp/experiments/failure-diagnostics-20261117/README.md)
is also implemented; module inventory remains pending. Missing historical failure
artifacts remain explicit gaps, and no analyst-time improvement is established.

The [old/current comparison](../decomp/experiments/toolchain-comparison-20261117/README.md)
now records eight paired trials and 48 passing focused tests. Ordinary catalog
output is unchanged on six cases; measurement correctness defects are reproduced
against the old code and closed by the current version. Rich packets and diagnostic
reports cost more to generate and read. Keep them optional, prioritize compact
presentation and complete failed-attempt archives, and measure investigation and
batch throughput before claiming recovery acceleration.

Follow-up implementation: [attempt capture, compact summaries and measurement entry points](../decomp/experiments/attempt-workflow-20261117/README.md).
New producer commands can capture declared artifacts through guarded `run`;
new producers can preserve available failure bytes/graphs before re-raising.
Evidence queries default to a compact summary, with explicit full JSON and
optional saved snapshots. Investigation journals support reviewed paired cases;
the existing batch journal can measure and capture one invocation together.
The [six-case investigation pilot](../decomp/experiments/investigation-study-20261117/README.md)
is complete. Both workflows reached the same supported decisions under same-reviewer
review, but all six current summaries needed detail expansion. Familiarity, one
clock-inconsistent pair and two interrupted/overbroad passes limit interpretation;
the study does not establish acceleration. Excluding the accidental whole-unit
read, current output was 13,392 versus 10,970 bytes and required 14 versus 9 wrapped
commands. Next, expose existing boundary reasons, distinct owned/proposed extents,
source paths and accepted proof locators in the compact view, then measure fresh
cases. This presentation refinement is proposed, not implemented by the pilot.
Actual recovery-throughput measurement and module inventory remain pending.

The subsequent [compact-summary refinement and measured pilot](../decomp/experiments/compact-summary-20261117/README.md)
implements those presentation changes. It passes 21 focused tests and all six saved
cases. Four fresh-address navigation comparisons needed 4 commands versus 8, with
the same supported decisions in self-review; elapsed totals were 38.83 versus
49.46 seconds under a small, familiarity-confounded protocol. This is narrower than
source investigation and is not an end-to-end acceleration claim. A two-function
JPEG batch then produced zero accepted bytes: after one probe-setup correction,
strict proofs require independent ReadStream/CalcOutputDimensions callee bindings.
Both attempt archives retain all declared compiler outputs, and the corrected
attempt retains both sides' CFGs. Use this observed binding gap to guide the next
recovery increment; module inventory and comparative batch throughput remain open.

A subsequent [connected TBasicAction batch](../decomp/experiments/action-dispatch-20261117/README.md)
locally installs two methods /52 unique source bytes. Its observed setup failures
and helper-pin review select the next bounded implementation: reusable preparation
for official-library batches, with verified source resolution, dynamic helper pins
and an inspectable layout/ABI inventory from the same fresh carrier. This is a
more specific next step than a general dependency/type inventory. The new helper
is selected, not implemented; cross-batch acceleration remains unproved.

The [roadmap](RECOVERY_TOOLCHAIN_ROADMAP.md) owns the stable work-package IDs.
This plan defines implementation boundaries and decisions; the
[contributor workflow](../CONTRIBUTING.md) owns execution and acceptance rules.

## Priorities and dependencies

Priority expresses expected usefulness given present evidence, not a measured
return or an instruction to start every track. Prefer the smallest increment that
removes an observed obstacle. Inventory work can start before the associated
source changes or full dependency analysis are ready.

| Track | Roadmap IDs | First deliverable | Prerequisite for advancing |
| --- | --- | --- | --- |
| P0: evidence and diagnosis | 1, 2, 9, 19, 20 | One report joining an archived candidate's evidence, prior attempts and unresolved facts | Complete artifact identities; diagnostic comparisons preserve strict results |
| P0: integration inventory | 10, 23, 24 | One module's competing type views and resolved/unresolved code/data edges | Establish owners and affected consumers before modifying declarations or bindings |
| P1: orchestration cost | 11, 12, 17 | Measured duplicate operations and one bounded new-batch harness improvement | Equivalent strict outcomes and preserved input-mutation detection |
| P1: compiler context and proof reuse | 4, 13 | Explicit compiler/proof inputs and a conservative invalidation report | Demonstrate dependency completeness before permitting reuse across unrelated commits |
| Conditional: recovery yield | 3, 5, 6, 14, 15 | One evidence-backed declaration or workbench correction on a connected family | Concrete mismatch and relevant execution path; stop unchanged speculation |
| Conditional: subsystem development | 7, 8, 18, 21, 22 | One meaningful dependency removed with a documented edit path | Established storage/lifetime/initialization and the relevant behavior checks |
| Measurement-driven: concurrency | 16 | Comparable one/two/four-worker results | A representative job set and evidence that scheduling is a limiting cost |

P0 integration inventory is an early diagnostic task. The corresponding changes
to shared types and bindings still belong to roadmap package E. A dependency graph
for navigation is not automatically a complete dependency set for proof reuse.

## First increment: evidence packet

Implemented scope: `python tools/recovery.py catalog --evidence --va 0x54EFE4`.
The packet joins existing records and explicit attempts, with read-only name
preview and a bounded form-handler lookup. New IDR/IDP extraction, complete typed
properties, compiler-context resolution and string/global-xref queries remain
extensions. Its report-generation pilot does not establish analyst-time savings.

Extend the existing catalog and Process123 triage presentation. Keep consumers
read-only initially; do not regenerate native indexes or overwrite annotations
just to answer a query. A missing source is an explicit partial-result condition.

| Existing entry point | Proposed extension |
| --- | --- |
| [Native index tooling](../tools/native_index.py) and `decomp/reference/native_index_v2.json` | Join established/candidate ownership with installed and accepted status; preserve off-index evidence and ambiguities |
| [IDR reader](../decomp/toolchain/c3/idr.py) and [inventory](../decomp/toolchain/c3/inventory.py) | Expose additional KB records with origin and version, without rerunning unchanged whole-image fingerprint scans |
| [Metadata links](../decomp/toolchain/c3/metadata_links.py) | Reuse hash-checked observations; its historical-index join must not silently replace the working v2 catalog |
| [Deferred-work triage](../decomp/experiments/validation-process-123/triage.py) | Link the previous draft, full failure artifacts, missing evidence and reason for reconsideration |
| [Compiler map](../decomp/recovered/pascal-ds-class-program-construction/COMPILER_MAP.md) | Seed a bounded dependency view; distinguish manually documented edges from decoded and independently proved edges |

The proposed record contract includes:

| Record group | Required information |
| --- | --- |
| Identity | Schema version, native image/module hash, address kind and conversion basis, established entry and chunks or explicit unknown entry, ownership evidence and index revision |
| Evidence | Provider, provider revision, input hash, relative artifact path, record offset or instruction site, observation scope |
| Interpretation | Candidate/inferred/established status, conflicting alternatives, unresolved facts; no numeric confidence invented without calibration |
| Source context | Candidate unit/revision, adaptations, effective per-file/unit compiler settings with origin/inheritance, resolved dependency revisions and known declaration-order requirements |
| Previous attempt | Exact draft and output hashes, strict failure, first relevant divergence, attempted correction and missing fact |
| Live observations | Accepted/installed/claim state, observation time and available snapshot identity; unavailable is distinct from unclaimed |
| Next decision | Inspect a specific fact, use an already accepted dependency, perform a bounded probe, or defer with a reason |

These are proposed fields, not a schema already consumed by tools. Queries must
preserve multiple records for colliding names and partial type views. A changed
file hash may permit triage reconsideration, but the report must explain the new
relevant fact before suggesting another compiler attempt.

Start with one archived failed candidate and a connected accepted reference.
Expand the sample to include ambiguous names, an accepted-but-uninstalled body,
an off-index candidate and stale or unavailable evidence. If an archived case is
unavailable, mark that validation case pending rather than fabricate a historical
result. No claim observation in the report reserves work.

Include one existing Delphi form/class family in this packet. Reuse saved metadata,
join to the current native catalog and retain inherited/shared method aliases.
Show component/event-to-handler evidence and unresolved ownership. Preview proposed
Ghidra names separately from applying them, preserving independent annotations.
Record missing typed property values, record offsets or compiler/layout identity
as evidence gaps; a debug rendering is not a stable property schema.

Keep this increment if the report reduces repeated lookups and accurately exposes
unknowns. Defer IDP session import independently if the required session version
or its binary identity is unavailable; KB and existing metadata remain useful.

## Second increment: explain rejected proofs

Implemented scope: `python tools/recovery.py diagnose --report REPORT --va HEX`.
The JSON/text consumer preserves saved verdicts and raw differences, retains full
supplied chunks/graphs, and refuses contradictory artifact identities. Legacy
failure summaries without bytes/MAP/context remain partial. Objdiff is deferred
pending complete failure archives and a demonstrated benefit from an adapter.

The current strict [body proof](../decomp/toolchain/c3/address_link.py), existing
[Rust comparator](../decomp/toolchain/matching/compare.rs) and triage output provide
the baseline. Produce a neutral comparison record before choosing a frontend.
Compare the current report, an enriched text report and an objdiff adapter against
the same saved artifacts. Compilation is not part of rendering a report.

Show raw bytes and decoded instructions, original/compiled locations, complete
chunks, the first divergence and any established symbol-plus-offset identity.
Separate a diagnostic explanation from the original verifier verdict. If the
archive lacks enough evidence to classify a difference, say what is missing.

| Case | Required diagnostic behavior |
| --- | --- |
| Changed numeric constant | Display the operand change; do not normalize it as an address |
| Different global or alias target | Show distinct or unresolved identity even if opcodes match |
| Reachable code after an early return | Retain the branch target and tail |
| Noncontiguous body or exception handler | Retain all independently established chunks and exceptional flow |
| Ambiguous symbol or unresolved relocation | Retain alternatives; do not synthesize an accepted binding |
| Equal numeric RVA in different modules, or an inline helper without an established entry | Preserve module-qualified identity or unknown entry; do not merge implementations or invent native addresses |
| Missing/stale native, MAP or compiler output | Refuse a complete comparison and identify the missing/stale input |
| Conflicting `.cfg`/IDE settings or source/DCU candidates | Show each origin and the actual resolution if recorded; otherwise retain uncertainty instead of guessing effective compiler settings |

The [LEGIE report](LEGIE_TOOLCHAIN_RESEARCH.md) supplies concrete examples for
the first three cases. Additional cases are implementation validation work, not
tests already executed here. Do not add these to every routine's recovery cycle.

Retain objdiff only if a bounded adapter preserves the facts and improves
diagnosis enough to justify its maintenance. If conversion loses chunks or makes
identity assumptions, retain the text report and defer the viewer. Neither path
changes strict acceptance or computes a replacement progress metric.

## Third increment: type and binding inventory

Choose one module with existing accepted carriers and documented boundaries.
Build the report from saved source, MAP, contracts and installation manifests.
Do not compile all historical carriers merely to produce an initial inventory.

A type-view record should identify its consumers, native object hypothesis,
field offsets/widths, alignment, pointer/managed fields, allocation/copy/free
permissions and the supporting compiled-layout evidence. Different names may be
compatible views; equal sizes may conceal incompatible ownership or lifetime.
Use the existing [camera contract](../decomp/toolchain/c3/camera_contract.py) as
a design reference, without assuming every record follows its layout.

For the first selected shared type, include its actual consumer declarations and
independent expected native facts. Verify sizes, alignment and field offsets in
the fresh batch that changes the type. The SA-MP 0.3.DL-R1 source illustrates
consumer-side assertions for third-party structures; those assertions do not
replace native evidence or Pascal ownership/lifetime contracts.

A binding record should identify the source reference site, compiled binding,
native target plus interior offset, target owner, installed implementation or
original dependency, and evidence status. Include imports, VMT/RTTI, constants,
data and initialization. Report an unresolved indirect call explicitly; do not
count it as a closed edge. Keep per-body proof and cross-module inventory separate.

For a VCL family, include form-resource ownership, component classes, event-to-method
bindings and form creation/lifetime order. The SA-MP assessment supplies mixed text
and prefixed binary DFM examples. Decode through a format-aware resource reader;
a text search or a TPF0 signature alone does not establish the form graph. Keep
inherited or unresolved event targets distinct from independently proved methods.

Select one real conflict before changing code. For a type change, measure
declaration-only effects first, then replace one view. For a binding change,
establish the intended target independently before rerouting it. Read-only
inventory succeeds when it reveals actionable conflicts and unknowns; successful
source integration additionally needs affected proofs and the current checkpoint.

## Later increments and decision gates

### Shared declarations and proof reuse

Saved Ghidra reuse already exists. Before extending it, inventory database content
identity, selected program, Ghidra/analyzer/seed inputs and analysis-completion
unknowns. A quiescent owned snapshot can isolate observation from editing. Validate
wrong-target/program refusal, changed content, source preservation and unknown
completion on a bounded Windows pilot; include copy/hash cost in the measurement.
The implementation linked from REA issue 1048 is a reference for these contracts,
not a supported Windows replacement. Database reuse and proof reuse are distinct.

Inventory source/include/DCU resolution, compiler/profile, generated files, unit
and procedure order, verifier imports, native evidence and relevant environment.
Unresolved implicit inputs require conservative invalidation. Do not remove HEAD,
snapshot or environment protection just because a shorter key improves hit rates.

For a declaration edit, prepare an isolated candidate, record the complete input
generation and affected membership, validate all affected obligations, then check
that generation again before integration. If the accepted set, dependencies or
inputs changed, recompute the affected scope. A version check of only the edited
file is insufficient. Preserve frozen artifacts and record replacement evidence
separately. Current installation ownership and aggregate validation remain required.

Validate future reuse with relevant mutations: changed include/DCU search winner,
unit order, generated input, checker dependency, native/index evidence, artifact
corruption and concurrent accepted-member changes. Include a truly unrelated edit
as a reuse case only after the relevant-input closure is established.

### Source-owned data and original-image independence

Extend the existing [source-data path](../decomp/recovered/SOURCE_DATA.md) one
meaningful region at a time. Record file offset/VA, storage versus virtual-only
extent, owner, semantic generator, dependencies, original reads and proof identity.
Keep file-backed bytes separate from virtual zero-fill in whole-file accounting.

For a chosen table, establish bounds, entry identities, defaults, encoding,
relocations and initialization/finalization. Prove independence of the selected
region using the established poisoned-input pattern where applicable. This does
not establish independence of neighboring regions or the whole image. For an
intentional edit, exercise the relevant source-to-EXE and behavior path and state
the level actually tested. Opaque byte containers cannot satisfy this increment.

### Shared backend behavior fixtures

For a selected source-edit fixture under item 18, consider a headless entry point
that compiles the production parser/data backend, as the SA-MP DFF tools do.
Inventory conditional compilation differences between executable and DLL builds.
Where Delphi crosses a C ABI, verify widths, convention, strings, ownership and
error behavior separately. Shared source files do not prove equivalent variants;
this fixture remains conditional on a concrete module edit or unresolved doubt.

### Orchestration and scheduling

Use the [Process123 pipeline](../decomp/experiments/validation-process-123/pipeline.py)
and [measurement workflow](../decomp/experiments/recovery-measurement-20261117/README.md).
Identify repeated reads/parses/hashes over the same protected inputs before
sharing results. Preserve before/after input checks and one producer per fresh
proof. Introduce a new versioned route where necessary; do not rewrite frozen
verifiers for benchmark convenience.

Compare concurrency only with identical jobs, input identities and observation
settings. Separate fresh, pooled-cold and exact-input-resumed runs. Reduce workers
when contention or memory costs outweigh useful parallel work. No fixed worker
count or modeled speed multiplier is assumed optimal.

## Experiment report contract

Every future pilot should report the question, baseline/candidate revisions,
input and artifact identities, exact scope, executed versus reused work, failures,
unresolved cases and a keep/change/defer decision. Record the failed trials as
well as successful ones. Suggested measures are:

| Outcome | Measure | Misleading substitute to avoid |
| --- | --- | --- |
| Evidence discovery | Time/tool calls to an evidence-backed decision; incorrect and ambiguous suggestions | Number of search hits |
| Failure diagnosis | Correct classifications and time to identify the next missing fact on the same cases | Pretty output or similarity percentage |
| Integration | Confirmed conflicts resolved and dependencies closed; affected obligations retained | Number of declarations merged |
| Infrastructure | Comparable wall time, producer calls, audit/parsing work and reuse reason | Adding overlapping inclusive spans |
| Recovery | Installed unique source bytes and usable module stages over the full batch | Reused bodies or alias names counted again |

Pair old/new reports on the same cases and record reviewer familiarity or order
effects. Repeat representative timing trials before generalizing. Do not invent
an elapsed-time target, model-cost saving or throughput improvement without data.
Keep the initial diagnostic case set available for comparison when a later case
motivates changes; changing the workload can otherwise hide regressions.

The first implementation checkpoint should contain the bounded evidence packet,
failure explanation and integration inventory, their validation evidence, and a
decision on objdiff. It need not contain a new recovery batch, new linker, hosted
service, cross-commit cache or global type rewrite.
