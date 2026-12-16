# Recovery toolchain improvement roadmap

The original proposal was assessed on 17 November 2026 against Cossacks commit
`81f0c940e0f3c2cf1bda71e2ef50eb588a50dbfd`, incorporating the LEGIE and six-repository
assessments at the pinned revisions in the linked research reports. Implementation
planning was expanded against documentation checkpoint `141c13cf`.

## Implementation status

**20 November 2026 · local workflow.** Of the 24 numbered packages,
**23 are usable in a verified scope (95.8%)** and **1 is open (4.2%)**.
Each ID counts once. The percentages measure package counts. The work packages
vary in size, and the evidence does not support an estimate of remaining hours.
Item 6 requires a reproducible compiler discrepancy. For installed source coverage see
[recovery progress](../archive/act1-history/PROGRESS.md).

“Ready” means the named capability has a reproducible working example within
the scope shown. “Partial” means an implemented part can be used, with a
specific acceptance criterion still open. “Open” means the proposed increment
lacks a demonstrated implementation. Update the row and totals when new evidence
changes that verdict.

| ID | Status | What works today | Remaining criterion or verified limit |
| ---: | --- | --- | --- |
| 1 | Ready | Saved failures show the first visible divergence, decoded instructions, register/stack operands, calls and available CFG evidence. [Diagnostics](../decomp/experiments/failure-diagnostics-20261117/README.md) | Older archives can lack bytes or graph sides. The report identifies the missing evidence. |
| 2 | Ready | One query links a VCL refusal to Delphi findings, source and a suggested check. [Lookup and instruction trials](../decomp/experiments/precompile-ranking-20261118/README.md) | Six VCL142 refusals now resolve to verified operand sites, source lines and independently bound targets. Two isolated Delphi 7 fixtures verify pool placement and set membership bounds under the recorded directives. Other compiler profiles are unverified. [Combined archive checks](../decomp/experiments/archive-evidence-20261119/README.md) |
| 3 | Ready | Opt-in Pascal declaration emission preserved the TBasicAction member order, event properties, VMT, callback ABI and both complete dispatch proofs with implicit or explicit padding. Swapping the event fields failed the layout check. [Archive trial](../decomp/experiments/archived-declarations-20261119/README.md) | Demonstrated for the selected handwritten carrier and reviewed declaration spec. |
| 4 | Ready | Delphi's dependency output on the archived Forms/Graphics carrier identifies 18 freshly compiled PAS units, 47 library DCUs and two includes across two source and two include directories. [Compiler selection](../decomp/experiments/forms-graphics-receipt-20261119/selection.json) | The two include directives belong to the experimental DPR. Click/SetDown archives still lack a complete producer receipt. |
| 5 | Ready | The Rust workbench fingerprints wildcard resources under the declaring unit name and emits ordered O/R/Q/B/A switches. Native DCC32 resource contents and compiler-option probes verify the oracle. [Regression cases](../decomp/experiments/archived-declarations-20261119/README.md) | Ambiguous wildcard resource lookup from an include in another directory disables reuse. |
| 6 | Open | This investigation is conditional on an observed compiler instability. | Reproduce a concrete case while varying source order and fresh/cached compilation under a fixed profile. |
| 7 | Ready | On a copy of the saved native Ghidra database, the SetDown table name, signed array type and comment survived save/reopen. A repeat changed zero fields. Independent analyst edits to each field and to all three together survived conflict detection and reopening. [Decisions and persisted values](../decomp/experiments/setdown-annotations-20261120/ghidra-result.json) | Verified for the eight-byte data table with a reviewed initial state. Function signatures and uncertain ABI annotations are outside this trial. |
| 8 | Ready | The mixed EXE generates the four-byte initializer for `TransformMath.EPSILON2` from Pascal. A poisoned original and an edited value were tested. [Data proof](../decomp/experiments/source-data-79/README.md) | The demonstrated removal covers this initializer. Other globals and tables need their own ownership and initialization proofs. |
| 9 | Ready | One address query joins ownership, source, acceptance, claims and prior attempts. Four navigation comparisons needed four commands versus eight previously. [Paired cases](../decomp/experiments/compact-summary-20261117/README.md) | Claims describe the observed state. Unresolved identities remain visible in the packet. |
| 10 | Ready | Family previews on an authenticated carrier identify missing storage bindings, declarations, independent readers and writers. [Two-family trial](../decomp/experiments/batch-storage-selection-20261119/README.md) | The archive graph joins proved operand fields to call, VMT/RTTI, resource, import and initializer evidence, install status and unresolved indirect transfers. Scope is the selected two VCL carriers and seven saved examples. [Combined archive checks](../decomp/experiments/archive-evidence-20261119/README.md) |
| 11 | Ready | Two fresh VCL families exercised compilation, diagnostics, retry, installation and independent verification. The archive queue reproduced 38 proofs in 38 trials. Shared MAP bounds, carrier reuse and indexed PE relocations reduced preparation. Reusing an authenticated Pascal projection of the exact project.json reduced warm command time from 1.79 to 1.20 s for one rank and 2.04 to 1.47 s for two. First use cost 2.16 and 2.64 s respectively. Reusing resolved compiler paths then eliminated 1,607 resolver calls while hashing all 803 files and cut warm CLI time by 12.5% for one rank and 5.5% for two. [Two-family trial](../decomp/experiments/batch-storage-selection-20261119/README.md) · [Queue benchmark](../decomp/experiments/queued-prebind-20261119/README.md) · [Carrier reuse](../decomp/experiments/shared-carrier-sequence-20261119/README.md) · [Preparation profile](../decomp/experiments/carrier-preparation-20261119/README.md) · [PE comparison](../decomp/experiments/pe-relocations-20261119/README.md) · [Manifest benchmark and edit controls](../decomp/experiments/manifest-view-20261119/README.md) · [Compiler tree and mutation controls](../decomp/experiments/compiler-tree-20261119/README.md) · [Native interval lookup](../decomp/experiments/native-owner-search-20261119/README.md) | The indexed queue reproduced all 38 proof hashes and reduced median command time from 4.237 to 4.056 s. Reusing the decoded Delphi metadata across the two Controls witness groups then cut queue time from 4.072 to 3.617 s in a separate seven-pair comparison. [Binding and refusal checks](../decomp/experiments/controls-witness-replay-20261119/README.md) Reusing the two hottest decoded proof files reduced another seven-pair queue median from 3.547 to 3.204 s with the same 38 proofs. [Proof file timings and substitutions](../decomp/experiments/controls-proof-files-20261119/README.md) Four compact proof documents and plan-specific class boundaries together reduced queue time from 3.122 to 2.743 s, with peak process working set increasing from 283.6 to 292.2 MiB. [Four-way time, memory and refusal comparison](../decomp/experiments/controls-boundary-plan-20261119/README.md) Sharing authenticated supplemental IDR parsing and Delphi class metadata cut the full queue median from 2.906 to 2.664 s in eight rounds. Small selections were slower in that series. [IDR/lazy time, memory and substitution controls](../decomp/experiments/idr-lazy-plan-20261119/README.md) Verified for this VCL carrier and source profile. |
| 12 | Ready | Four-worker input audit on 11,407 archived files fell from 33.48 s to 22.81 s over ten scans. Indexing compiler pin locations reduced median warm whole-EXE time from 243.04 s to 208.23 s across three pairs with identical artifact keys and output. [Paired audit](../decomp/experiments/snapshot-audit-711/README.md) · [Whole-EXE results and substitution checks](../decomp/experiments/compiler-inventory-20261120/README.md) · [Forms/Graphics retries](../decomp/experiments/shared-batch-proof-20261118/README.md) | The 31.9% reduction applies to the four-worker audit. The separate 14.3% reduction applies to the whole-EXE stage. End-to-end checkpoint savings remain unmeasured. |
| 13 | Ready | Forms/Graphics reused six complete proofs after an unrelated commit. Against the existing fresh runner, median wall time fell from 5.63 to 4.93 s over five paired comparisons, including input verification. All 11 substitution controls refused. [VCL measurements](../decomp/experiments/forms-graphics-receipt-20261119/README.md) · [Earlier CoverageMath trial](../decomp/experiments/heldout-carriers-20261119/README.md) | Verified for a repeat of the same six bodies with a trusted producer digest on the same checkout, path and profile. Initial receipt creation costs extra. |
| 14 | Ready | Forms and Graphics share preparation and one Delphi compile for six bodies. An injected refusal preserves five valid siblings. [Shared carrier](../decomp/experiments/shared-batch-proof-20261118/README.md) | Demonstrated on these two connected families. Each new batch still requires fresh compilation and strict per-body proof. |
| 15 | Ready | Two prospective VCL families yielded 1,167 and 4,629 accepted bytes/hour. On 11 historical snapshots the top ten by size, readiness and predicted bytes/minute covered 181, 685 and 507 bytes from the next receipts. Four bindings in the new-fact report left other dependencies open and preserved the ranking. [Two-family trial](../decomp/experiments/batch-storage-selection-20261119/README.md) · [Last-dependency and ranking replay](../decomp/experiments/last-dependency-20261119/README.md) · [New-fact report](../decomp/experiments/archive-retry-pe-20261120/README.md) | A matched local comparison on four fresh VCL142 carriers proved 679 bytes across a newly proved constructor and an already accepted control. Dependency order and binding preparation reached the first pass in 2.748 s versus 3.077 s and reduced attempts from three to two. The measured proof rate rose by 3.8%. Order alone improved first-pass latency and slightly reduced the full-pair rate. [Matched local trial and limits](../decomp/experiments/ranking-local-20261120/README.md#matched-follow-up-on-tscreen) |
| 16 | Ready | The runner supports one to four isolated workers. The recorded benchmark used two. [Worker benchmark](../decomp/experiments/validation-process-123/README.md) | With the same four VCL replay jobs on one machine the median was 6.67, 4.36 and 3.14 s on one, two and four isolated workers. Input checkout/copy, hashing, proof wall time, process CPU and per-process memory have separate measurements. Full-checkpoint scheduling remains unmeasured. [Combined archive checks](../decomp/experiments/archive-evidence-20261119/README.md) |
| 17 | Ready | Reports derive stage times, attempts, refusals, cache outcomes and accepted-byte counts from recorded work. The review journal can link a later trial to its changed fact. [Batch reporting](../decomp/experiments/recovery-iteration-126/README.md) · [Trial journal](../decomp/experiments/shared-batch-proof-20261118/README.md) | Whole-EXE and batch timings have separate scopes. Missing observations remain explicit. |
| 18 | Ready | A repeatable Pascal edit changes the ray/plane threshold in a built EXE and exercises the mapped branch and helper. [Edit and behavior fixture](../decomp/experiments/source-data-79/README.md) | The fixture covers the selected API path. Natural GUI behavior for Forms and Graphics remains unverified. |
| 19 | Ready | Saved VCL142 MAP names resolve to implementation globals with source lines, SHA256, distribution and license. The Controls shortlist recovered all nine previously missing names. [Archive comparison](../decomp/experiments/storage-writers-20261119/README.md) | GLScene 0.9.1 and 1.0.0.0714 have verified declaration and native-body joins for 40 installed routines. Two LEGIE blobs are independently identified, including one documented assertion adaptation. This scope does not identify an entire game library revision. [Combined archive checks](../decomp/experiments/archive-evidence-20261119/README.md) |
| 20 | Ready | A storage query joins decoded native readers, writers, widths and unresolved relocation fields to the saved DLL/MAP. [Storage query](../decomp/experiments/storage-writers-20261119/README.md) | Exact and substring queries cover UTF-16 PE string resources through their descriptor/cell and code sites, and relocated Delphi AnsiStrings with explicit decoding. Indexed table operands retain their index, scale and width. Register-dependent targets can remain unresolved. [Combined archive checks](../decomp/experiments/archive-evidence-20261119/README.md) |
| 21 | Ready | Named readers establish CaptureControl and ScreenLogPixels. The archived Forms enumeration case now checks the callback passed to EnumThreadWindows, its writes and the caller's reads before the first trial. [Two-family trial](../decomp/experiments/batch-storage-selection-20261119/README.md) · [Callback and operand controls](../decomp/experiments/linked-family-replay-20261119/README.md) | Six archived VCL callers/bodies expose conditional writes, incoming decoded calls and indirect reads. Two fallthrough predicates and the SetWindowsHookEx result establish the HintHook store. Observed runtime transitions remain unmeasured. [Combined archive checks](../decomp/experiments/archive-evidence-20261119/README.md) |
| 22 | Ready | The mixed builder installs both `DownMessage` entries from the Delphi DLL used to prove the setter. Original, zeroed and poisoned table inputs produced identical images on the installed SetDown layer. Swapping the Pascal constants reversed the entries and preserved the 94-byte setter. The published checkpoint at `b6fd2b9d` included the emitted table and matched the reference EXE. [Build and substitutions](../decomp/experiments/setdown-mixed-data-20261120/README.md) | Verified for this eight-byte Boolean-indexed table. All installed layers were checked for overlap. Runtime behavior after editing the table remains pending. [Boolean selection and instruction proof](../decomp/experiments/setdown-annotations-20261120/README.md) |
| 23 | Ready | The two archived terrain units now have a reproducible substitution from one shared TCell include. Fresh Delphi layout probes and all 176 installed body replays pass across four manifest contexts. [Terrain comparison](../decomp/experiments/archived-declarations-20261119/README.md) | The include shares declaration text while retaining each unit's type identity. Moving the type into a new unit failed all four strict replays. The trial operates on archive copies. |
| 24 | Ready | Eighteen archived writer-based replays and two additional reader-based replays resolve the prior 20-case cohort. [Two-family trial](../decomp/experiments/batch-storage-selection-20261119/README.md) | Two authenticated DLL/MAP pairs feed the native binding inventory. The audit reports competing names, candidate storage collisions, initializer ownership and accepted intervals lacking full Pascal-manifest coverage. It grants no installation or source credit. [Combined archive checks](../decomp/experiments/archive-evidence-20261119/README.md) |

First-trial binding preparation for items 10, 11, 15 and 24 matched all 17
archived proofs in 17 body trials; the recorded stages needed 40. All 64
wrong-address trials refused. Across six families the paired replay took
14.60 s versus 44.70 s, or 15.05 s with only the repeated carrier preparation
removed. Prospective throughput on unfamiliar bindings remains open. Item 12
now records exact operations inside the whole-image phase. The published
`b6fd2b9d` checkpoint spent 82.64 s of 251.08 s in compiler inventory.
[Method, per-binding byte yield and limits](../decomp/experiments/first-trial-bindings-20261119/README.md) · [Compiler inventory comparison](../decomp/experiments/compiler-inventory-20261120/README.md)

On top of the compiler inventory change, sorting Pascal slot intervals, indexing
fallback starts and reusing MAP symbol indexes by content and PE layout reduced
median warm whole-EXE time from 207.61 s to 178.93 s. All 11,547 MAP decisions
and coverage counters matched the pinned installer. PE loading took 52.57 s in
the combined variant. The canonical loader now retains the last parsed PE during
each build. On 492 saved loads it reduced median parsing from 33.10 s to 16.16 s,
with peak working set rising from 137.06 to 138.83 MiB. All 12,537 archived binding
decisions and compiled bodies matched across both variants. Its effect on a
complete build and on checkpoint wall time remains unmeasured. [Installer comparisons and controls](../decomp/experiments/installer-indexes-20261120/README.md) · [Canonical PE cache](../decomp/experiments/canonical-pe-cache-20261120/README.md)

Two passes over 503 compiler configurations took 21.69 s with single-pass source
reads and manifest parse reuse, down from 37.05 s. Peak working set fell from
825.11 to 618.94 MiB. All inventories and refusal decisions matched. The same
archive run compared external references for 118 bodies and tested BSim on a
second DLL pair. The exact matches and refusals belong to the saved artifacts.
Full checkpoint time and throughput on new recovery remain unmeasured.
[Read profiles, DLL/MAP controls and BSim results](../decomp/experiments/canonical-input-audit-20261120/README.md)

For shared binding changes, the archived consumer report reruns the affected
carrier, compares proof hashes and names each newly passing, retained or lost
body. Eight single-binding substitutions rejected exactly their 23 expected
consumer checks and preserved eight other checks. The paired Delphi 7 control
found identical instructions when a call result was named before passing it to
another function under that fixture's profile. [Consumer report and compiler control](../decomp/experiments/archive-retry-pe-20261120/README.md)

The mixed carrier review had **20 strict passes across 26 archived bodies**.
Two bodies still needed callee bindings, one was outside its original claim and
three lacked a matching DCU receipt. The full review took 22.73 s and its resume
took 8.32 s. The Actions Dispatch command median fell from 4.67 s to 2.69 s.
These measurements cover archive replay. Item 15 above includes prospective throughput on new code. [Recorded outcomes and timings](../decomp/experiments/shared-batch-proof-20261118/mixed-review-results.json)

The [711-body publication replay](../decomp/experiments/publication-711-review/README.md)
tests early failure detection and cross-commit reuse against a second workflow.
A diagnostic flagged both affected carriers and two carriers that built successfully.
The overload warning identified the failed ListView verifier. All 62 paired
groups retained their assigned proof reports, but every DLL/MAP pair changed
hash and the archive could justify zero cross-commit proof skips.

The objective is to shorten the complete recovery cycle: candidate selection,
evidence gathering, source reconstruction, strict proof, installation and aggregate
validation. Improvements must also help produce usable modules and remove original
image dependencies. Compiler speed and accepted byte counts alone are insufficient.

[Research and evidence](RECOVERY_TOOLCHAIN_RESEARCH.md) explains the Space Rangers
findings, measured Cossacks bottlenecks and remaining uncertainties.
[LEGIE research](LEGIE_TOOLCHAIN_RESEARCH.md) adds reference-library comparisons,
state and string discovery, table recovery and verified matcher counterexamples.
[External tools research](EXTERNAL_RECOVERY_TOOLS_RESEARCH.md) assesses both IDR
implementations, objdiff, decompify, awesome-rea and Byte Tactics at pinned revisions.
The [local five-technique series](../decomp/experiments/recovery-techniques-20261120/README.md)
identifies accepted operand witnesses, measures an exact signature index,
adds stack diagnostics and portable type hints, and tests guided Delphi probes.
On six VCL142 families, indexed witness preparation removed one strict attempt
and reproduced all 16 proofs on four fresh carriers. The timing gain concerns
the archived proof route and depends on two compatible bindings. [Paired comparison](../decomp/experiments/recovery-techniques-20261120/README.md)
Batch Git reads and one donor replay lowered the corresponding cold witness
route from 12.641 to 3.942 s. The opted-in `prepare-bindings` path reproduced
the same proofs and rejected changed DLL, MAP and addresses.
[Cold and warm trial, saved refusals and archive VA lookup](../decomp/experiments/witness-preparation-20261120/README.md)
It also assesses SA-MP-dashr's conflicting Delphi settings, resource forms and
explicit native boundaries.
The separate SA-MP 0.3.DL-R1 assessment adds consumer layout contracts, explicit
unknown native entries, per-file compiler settings and shared tool backends.
The REA issue review distinguishes existing metadata extraction and saved Ghidra
reuse from remaining name-projection and database-provenance work.
[Contributor workflow](../CONTRIBUTING.md) remains the operational authority.

[Implementation plan](RECOVERY_TOOLCHAIN_IMPLEMENTATION_PLAN.md) maps all 24 IDs
to priorities, existing code entry points, bounded pilots and decision gates.
Its proposed record contracts and validation cases are not implemented features.

## Original implementation checkpoint

Begin with three outputs from saved evidence: one candidate packet, one detailed
failed-proof explanation and one module's type/binding inventory. Extend the
existing catalog, IDR reader and Process123 triage. The packet should identify the
missing fact that warrants the next probe; the inventory should identify a concrete
integration obstacle. Keep source reconstruction as a separately validated step.

Evaluate objdiff against an enriched text report on the same archived cases before
choosing a frontend. Require complete chunks and explicit unresolved identities.
Shared-type replacement, cross-commit proof reuse and a relocated editable build
depend on stronger evidence than these initial read-only reports.

Success means fewer repeated lookups, correct failure explanations and actionable
integration findings, measured against the existing workflow. It does not require
new source credit. Use the implementation plan's keep/change/defer criteria before
expanding a pilot into a general tool.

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

The tables below preserve the original acceptance criteria and stable IDs.
Current results are recorded in [Implementation status](#implementation-status).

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

## Extensions informed by LEGIE

These increments refine the existing packages rather than create a separate
recovery pipeline. Items 19 and 20 extend candidate discovery in 9; item 21 supplies
state evidence to graph 10; item 22 is a bounded application of source-data work 8.

| ID | Deliverable | Acceptance criteria and boundaries |
| --- | --- | --- |
| 19 | Versioned reference-library lookup | Index source units by project/revision, relative path, content hash, declarations and component license. Search existing archives before adding a source. Report exact equality, documented local adaptations and candidate revisions separately. Verify native linkage before choosing a recovery family. |
| 20 | String and global cross-reference queries | Query text to referring instructions/functions and storage to decoded readers, writers and read-modify-write sites. Record encoding, access width, owner, evidence and unresolved indirect effects. No automatic ownership or completeness claim. |
| 21 | Evidence for state changes | Starting from a selected state location, identify writes, assigned values, predicates and callers where established. Distinguish a possible writer, a statically established conditional change and an observed runtime transition. Unknown values and aliases remain visible. |
| 22 | Structured table recovery | Recover one relevant table with its extent, entry identities, handlers, string encoding and initialization/default semantics. Generate meaningful Pascal declarations only for resolved entries; unresolved entries block installation of the affected table. Verify complete contents and removal of the corresponding original dependency. |

### Reference-library discovery

The LEGIE snapshot includes GLScene 1.0.0.0714. Its `VectorGeometry.pas` differs
from our existing 2006 carrier only by the documented assertion directive, and
seven other files have newline-normalized equivalents in the recovered tree.
This is useful provenance for a candidate family, not evidence that all of
Cossacks uses that revision. The snapshot also includes optional and design-time
units; absent local filenames do not identify missing game code.

Start item 19 with sources already used by accepted GLScene families and their
known adaptations. Extend discovery to a requested related family only after
checking native names, layouts, constants and calls. Display component-specific
license information before any proposed copying; keep reference snapshots intact.

### Candidate query contract

Item 9 should expose the following operations through the existing catalog or a
compatible read-only frontend. These are proposed capabilities, not existing CLI
commands:

- By VA or unambiguous symbol: source candidates, native ownership, accepted and
  installed implementation, ABI/bindings and previous failure evidence.
- By text: exact or explicitly requested substring matches, encoding and length,
  referring instruction sites and functions, with unresolved ownership retained.
- By storage VA/range: access sites, widths, read/write/read-modify-write effects,
  overlapping views and unknown indirect accesses relevant to the analysis scope.
- By state location: writer candidates, established assigned values and conditions,
  with links to supporting disassembly or separately captured runtime evidence.
- By library declaration: matching reference revisions, local adaptations and
  already accepted implementations, without equating names to native identities.

Each result carries binary identity, evidence input hashes, instruction/storage
addresses, established owner or candidate status, and analysis scope. Dynamic
claim/acceptance observations retain their snapshot time. Indexes must reject stale
inputs and key functions by stable identities rather than colliding short names.
Qualify addresses by binary/module and kind (VA, RVA or file offset), retaining
the conversion basis. Source adapters and inline helpers may have no established
native entry; do not invent addresses or credit for them.
Search should reuse saved analysis; it must not silently reanalyze the whole image.

REA issue 2811 reinforces using our existing `delphi_metadata.json` and metadata
links first. Join them to the current catalog, retaining shared/inherited aliases,
and pilot one form-event-to-method query. Add typed property values, record offsets
and explicit layout/unknown-profile evidence where needed. Item 7 should preview
name seeds with provenance on an owned database copy; a label establishes neither
a complete native body nor source credit.

REA issue 1048's import-once behavior already exists in our saved-project route.
For items 7, 9, 12 and 13, assess database content identity, selected program,
analyzer/seed provenance and explicit unknown completion before extending reuse.
Use consistent owned snapshots where isolation is needed. Measure copy/hash/open
costs against existing reuse; external Linux timings do not predict Windows gains.

### Table semantics and diagnostic regression cases

Item 22 starts only when a selected module needs a concrete table. Establish the
table's full bounds and every relevant handler, including shared handlers and
out-of-range behavior. Distinguish assigning an empty string from leaving a result
unchanged. Preserve exact encoding, long strings, embedded quotes and managed
initialization/lifetime. Avoid source emitters that silently truncate strings,
replace unknown entries with empty values or split escaped quotes incorrectly.

The LEGIE probes supply focused regression cases for item 1 and any new table or
query adapter. Apply them when implementing those capabilities; they are not a
new mandatory suite for every recovered function.

| Case | Required result |
| --- | --- |
| Different numeric immediates such as `0x123456` and `0x654321` | Visible operand difference; no address normalization without established identity. |
| Different globals with otherwise identical instructions | Unresolved/different binding unless independent evidence establishes the identity. |
| A conditional branch targets code after an earlier return | Include the reachable target and tail in the complete-body analysis. |
| Duplicate short symbol names or an unresolved indirect access | Preserve ambiguity; do not silently select an owner or report complete effects. |
| Unknown table entry or unproved handler | Keep it unresolved and refuse acceptance of the affected table. |
| Empty assignment versus unchanged result, long text or escaped quotes | Preserve semantics and exact content through source generation and verification. |

## Extensions informed by IDR and integration tooling

The external review adds two packages and refines existing ones. All remain
proposed work; external completion claims and matching scores do not change our
acceptance rules or establish a measured speedup.

| ID | Deliverable | Acceptance criteria and boundaries |
| --- | --- | --- |
| 23 | Shared-type consistency and controlled consolidation | Inventory field offsets/widths, managed lifetime, ownership, names and competing views across carriers. Separately measure declaration-only compiler effects and replacement of one selected local view. Compile real Pascal types and rerun affected proofs; retain legitimate borrowed views. Majority agreement does not establish a type or allocation size. |
| 24 | Cross-module binding and storage audit | Join compiled MAP bindings, installed manifests and independently established native identities. Report unresolved/duplicate definitions, aliases, duplicate storage, accepted-but-uninstalled code and remaining original dependencies. Account for interior offsets, imports, constants, VMT/RTTI and initialization; unresolved indirect edges remain explicit. Per-body proofs and the exact aggregate EXE checkpoint remain required. |

### Extend existing evidence and diagnostics

SA-MP-dashr adds concrete cases to item 4: its Delphi `.cfg` and `.dof` disagree
on optimization and overflow checking, while Pascal and DCU copies coexist.
Report configuration origins, effective ordered options, unit-local directives
and actual source/DCU resolution. Do not infer the active settings from one file
or copy another project's profile.

The SA-MP 0.3.DL-R1 project further demonstrates per-file overrides and inheritance
resets. Items 4 and 19 must retain effective per-file/unit settings, resolved library
inputs, pinned dependency revisions and local adaptations. A revision pin establishes
an input identity, not its correspondence to the native executable.

For item 23, extend the existing camera contract to a selected shared type and
its actual library consumers. Compare compiled sizes, alignment and field offsets
against independent native evidence; retain ownership and managed-lifetime rules.
Run relevant contracts within the existing fresh batch. Assertion counts do not
measure recovery completeness or justify extra compilation for every routine.

For 9 and 19, extend `decomp/toolchain/c3/idr.py` rather than add another basic
signature matcher. Surface KB argument/type/field evidence and, after validating
one saved-session format, IDP cross-references and layout observations. Preserve
record locations, source hashes, native identity and disagreements. The Pascal
IDR port is not independent evidence for the original implementation's conclusions.
Its text exporter also has a statically identified field-xref kind discrepancy;
validate an adapter against raw records before consuming its output.

For 1, evaluate objdiff with archived outputs and automatic builds disabled.
Its x86 support does not make Delphi PE/MAP/DCU artifacts directly compatible
with its relocatable-object workflow. Compare a small diagnostic adapter against
our existing reports before investing in general conversion. Display synthesis
must not create proof identities or omit reachable/exception chunks. Retain the
changed-constant, wrong-global and post-return-tail regression cases above.

For 9 and 11, attach previous failed source/artifact hashes, a compact mismatch,
relevant callers/callees and the exact missing evidence to a resumable task packet.
Extend the existing deferred-work records; do not introduce a competing claim or
acceptance database. Keep the bounded probe policy.

### Validate shared changes as one transaction

The shared-context workflow in decompify suggests a refinement of 4 and 13:
prepare a candidate declaration change, discover its full affected dependency
set, validate the affected obligations, and commit only if the protected input
generation is unchanged. Include accepted-member and dependency changes in that
generation check. A passing test against an older header or membership snapshot
cannot authorize a newer installation.

Byte Tactics supplies the motivation for 23: matched local source views can fail
when merged into a common header. Its measured C++ fallout is not a Delphi rate.
Start with an inventory, then an isolated declaration-only probe, then one
intentional replacement with layout and compiled-output checks. Generalizing the
existing camera contract is preferable to assuming every partial record owns
its full native object.

### Track independence across module boundaries

Item 24 extends 10 from a dependency list into a report of where compiled
references actually resolve. Initially use existing saved artifacts for one
connected module; do not require a new whole-program linker. A later relocatable
build needs identity-based comparison of moved targets as well as behavior tests.
Do not inherit upstream exclusions for local constants, strings or imports.

For VCL modules, join existing form-property metadata to resource ownership,
component classes, event bindings and creation/lifetime order. Include text forms
and prefixed binary DFM streams; unresolved/inherited handlers remain explicit.
Use the existing PACKAGEINFO/startup diagnostics, preserving the distinction
between package unit order and independently identified startup entries. The
SA-MP assessment supplies examples, not a solved PACKAGEINFO reconstruction.

For 8 and 17, extend the existing whole-image audit with semantic generator,
storage owner and remaining original reads per region. Source-generated tables,
headers, imports, resources and initialization must be distinguishable from
opaque copied data, ASM and precompiled libraries. A build that stops opening
the original EXE is insufficient if its bytes merely moved into another container.

## Implementation sequence

### Package A Explain failures and assemble evidence

Implement 1, 2 and 9 first. Start with archived failures and existing successful
proofs. The output should link the exact artifacts and state the missing fact
needed for another attempt. It must not perform another compilation merely to
print a comparison or turn an unchanged rejection into a new recovery attempt.

Add the initial reference lookup from 19 and string/global views from 20 to the
same candidate report. Begin with a bounded family and saved evidence. Include
the diagnostic cases above before presenting normalized differences to users.
Full state-transition recovery and source-table generation are later increments.

Include the bounded IDR evidence extension and an objdiff feasibility comparison
here. Add previous failed artifacts to the same report so a resumed task starts
from inspected evidence rather than repeating an unchanged attempt.

Exit criteria: representative failures can be classified from one report;
existing acceptance results are unchanged; generated diagnostics contain enough
context to reproduce the classification. Measure inspection time and tool calls,
not just report-generation speed. Record unresolved references and source-search
hits separately from independently confirmed identities.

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

Feed item 20's decoded storage effects and item 21's established state facts into
graph 10. Do not treat an incomplete call/state graph as a complete proof dependency
set; unresolved effects must prevent unsupported narrowing of cache inputs.

Add transactional shared-declaration validation only once this affected-input
closure is reliable; otherwise validate conservatively instead of accepting a
partial dependency list.

Exit criteria: a genuinely unrelated change preserves reuse; each representative
relevant mutation causes a miss or rejection; corrupted artifacts cannot pass;
current installation checks and the exact aggregate EXE checkpoint still execute.

### Package D Improve recovery yield

Implement 3, 14 and 15 on connected families whose evidence supports the approach.
Use 6 only when observed output provides a specific reason to investigate compiler
state. Land the targeted fixes from 5 when their affected workbench paths are used.

Use 19's library candidates and 20's shared-data relationships to choose connected
families. Count native-confirmed source matches and prerequisites reused, rather
than reporting every text/name hit as a productive candidate.

Exit criteria: fewer failed attempts or less preparation time on comparable work,
with unchanged complete-body acceptance and no extra credit for aliases or reused
implementations. Record failures as well as successes.

### Package E Improve subsystem independence and developer use

Use 7, 8 and 18 to carry accepted knowledge into analysis and development. Start
with one bounded module or data family and its concrete edit scenario. Apply 16
after representative workloads expose the resource bottleneck.

Use 22 for the first table increment: retain complete ownership and relocation
evidence, show that the old table bytes are no longer required, and exercise its
meaningful edit through the existing source-data validation pattern. Record any
unclosed code, metadata, fixed-address or lifetime dependencies explicitly.

Begin 23 and 24 with read-only inventories for the selected module. Consolidate
only a proven shared type and close a concrete binding/storage dependency. Track
semantic generator provenance through the existing whole-image accounting.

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

For discovery work, also measure time to locate an evidence-backed family,
ambiguous/incorrect suggestions, confirmed library-source candidates and repeated
manual lookups avoided. A higher number of search hits is not a throughput gain.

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
