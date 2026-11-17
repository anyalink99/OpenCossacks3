# Recovery toolchain research and evidence

Assessment date: 17 November 2026.

Space Rangers 1 (SR1) and Space Rangers HD provide useful Delphi reconstruction
techniques. Cossacks already contains much of the HD workbench; the strongest
near-term opportunities are better use of its diagnostics and compiler knowledge,
plus reduced production-workflow overhead. The
[implementation roadmap](RECOVERY_TOOLCHAIN_ROADMAP.md) assigns deliverables and
acceptance criteria.

[The LEGIE assessment](LEGIE_TOOLCHAIN_RESEARCH.md) adds GLScene reference checks,
state-centric discovery queries and synthetic examples of matcher limitations.
[The external-tools assessment](EXTERNAL_RECOVERY_TOOLS_RESEARCH.md) adds IDR,
objdiff, decompify, awesome-rea and Byte Tactics. The
[implementation plan](RECOVERY_TOOLCHAIN_IMPLEMENTATION_PLAN.md) consolidates
these findings into priorities, report contracts and bounded experiments.

## Examined revisions and evidence scope

| Project | Revision | Context |
| --- | --- | --- |
| SpaceRangersHD_decomp | `e5317d0c569df57d519e8eb2ef1d8f95b67c12db` | Reviewed snapshot; documented target uses Delphi 2007 11.0.2963.11001. |
| SpaceRangers1_decomp | `28dfefdab7f03d63386d0af2e7f92df01df3ea1c` | Reviewed snapshot; documented target uses Delphi 7 7.0.4.453. |
| Cossacks comparison | `6ab2d40acd1c33170a111c98ebbcc00eb28a3535` | Initial file comparison and recovery-route inspection. |
| Cossacks follow-up | `81f0c940e0f3c2cf1bda71e2ef50eb588a50dbfd` | Added Process123 workflow and frozen measurements considered below. |

Repository origin and existing attribution are recorded in
[toolchain provenance](../decomp/UPSTREAM.md). Upstream paths below are relative
to the named repository at the stated revision. Cossacks links are relative to
this repository.

The earlier comparison recorded 36 of 66 HD toolchain files equal after newline
normalization; all 41 HD Delphi control files were already present and equal.
SR1 used the same 41 control paths, with 40 equal and one comment-only difference.
These are file-comparison observations at the comparison revision, not a measure
of semantic equivalence or recovery speed.

Both Rangers projects document a compiler/linker-produced executable matching
their target without using the original game EXE as a build input. They retain
external Delphi libraries and an application resource file. Their full builds and
runtime behavior were not independently reproduced in this assessment. Their
routine-entry coverage denominator is not comparable to Cossacks whole-file
source accounting.

## Findings from the matching and compiler tools

### Rich diagnostics exist outside the active production path

HD `toolchain/matching/compare.rs` corresponds to the existing Cossacks
[comparator](../decomp/toolchain/matching/compare.rs). It reports instruction
differences, unresolved identities and signals involving calls, branches, memory
access and constants. Python [prove_body](../decomp/toolchain/c3/address_link.py)
can reject with categorical reasons such as `body_size_differs` and
`non_address_bytes_differ` before providing comparable explanation.

An additive diagnostic adapter can reuse the rejected compilation. It must not
use native size to invent compiled ownership, normalize unexplained differences
into acceptance or replace complete CFG/replay proofs with a similarity score.
Process123 [triage](../decomp/experiments/validation-process-123/triage.py) supplies
compact failure fields and deferred notes, not this instruction-level analysis.

### Declaration shape can matter beyond field offsets

SR1 `toolchain/compiler/emit/mod.rs` implements `source_member_order`,
`SourceMember`, `order_source_members`, `@methodorder` and `@fieldpadding`.
Its `tests/toolchain.rs` includes
`class_declaration_shape_preserves_required_gaps_and_virtual_slots` and
`source_class_order_retains_properties_and_preserves_layout_and_slots`.

The design retains properties and declaration positions that can influence D7
member ordinals and generated code. A matching memory layout alone is therefore
insufficient to establish matching declaration context. This is a hypothesis to
investigate for particular Cossacks failures, not an established explanation for
all register-allocation mismatches.

For example, the deferred
[program initializer](../decomp/experiments/ds-program-default-init-20261117/README.md)
has a 268-byte draft against a 272-byte native body, a missing EDI temporary and
different argument-loading order. Its recorded next step is independent evidence
for the temporary and virtual-variable declaration. SR1's finding does not
authorize arbitrary source permutations or establish this failure's cause.

### Source and DCU loading are part of the compiler context

The upstream development notes distinguish rebuilding declarations from source
and precompiling a declaration unit to reproduce DCU alignment. Relevant controls
already exist under `decomp/tests/delphi`, including `dcu_sets`, `empty_set_dcu`,
`class_storage`, `RecordAddressTemporaries.dpr` and `SetMembershipPools.dpr`.

Record the actual resolved inputs and switches. A control compiled with
optimization disabled does not establish optimized output behavior. Switching
accepted dependencies between source and DCUs changes relevant proof inputs;
matching a DCU identity does not recover its source.

### A specific Delphi 7 compiler-state defect merits recognition

SR1 `docs/music-hook.md` traces an uninitialized call-node result-location byte
used in register liveness. In `GR_Music.GetMusicFile`, a managed result followed
by exception-frame removal can emit a 398-byte body instead of the native
400-byte body. Earlier compiler allocations affect the choice of teardown.

SR1's `toolchain/delphi/music_ir.s` and `prepare.py` implement a narrowly scoped
compatibility hook. The same compiler version string in Cossacks does not prove
identical bytes, state or a matching defect. A full rebuild alone is not proof
that allocation-history effects are absent. Investigate only a relevant observed
signature, with bounded controlled builds; any adaptation requires its own pinned
profile and affected-proof review.

This concerns the Delphi compiler used to build the game. It is distinct from
the ds/TDS and TX64 in-game compiler being recovered in Cossacks.

### Two small workbench differences are actionable

SR1 `toolchain/compiler/state.rs` expands wildcard resources such as `{$R *.dfm}`
using the declaring unit's basename and includes the regression test
`wildcard_resources_belong_to_their_declaring_unit`. The examined Cossacks and HD
versions use the root source basename. An incorrectly resolved missing resource
can disable reuse; this does not establish that existing production proofs failed.

HD `toolchain/compiler/emit/units.rs` handles compiler switches in order, including
alignment. The examined Cossacks emitter checks for an optimization-enabling flag
and hardcodes other directives. Evaluate the narrow fix with mixed-switch cases;
the usual single optimization setting is not itself evidence of a current failure.

SR1's older cache implementation should not replace Cossacks' incremental cache
wholesale. Backport the relevant behavior and its focused tests separately.

## Knowledge integration and original-image independence

Rangers `docs/declarations.md` describes annotated layouts, globals, constants,
unit initialization/finalization and explicit library identities. Its database
sync records last-applied annotations and reports conflicts with independent edits.
That conflict model is useful for a Ghidra adapter without changing analysis tools.

Cossacks already has [metadata extraction](../decomp/toolchain/c3metadata.rs),
[metadata links](../decomp/toolchain/c3/metadata_links.py),
[library identities](../decomp/toolchain/project/library.rs) and a
[native catalog](../tools/native_index.py). A unified query should join these
with current acceptance, installation and deferred-work evidence. Inferred unit
brackets, metadata names and candidate ranges do not establish complete ownership.

The [maintained compiler map](../decomp/recovered/pascal-ds-class-program-construction/COMPILER_MAP.md)
illustrates the useful dependency information currently expressed manually.
A graph could expose already accepted callees, remaining metadata/data and unknown
indirect edges, while retaining explicit uncertainty and lifetime restrictions.

HD `docs/development.md` distinguishes an exported inspection build from the
normal-root final executable. Its compiler hooks control unit contributions,
reference-cell order, startup/PACKAGEINFO order and build metadata. Cross-unit
reference-cell placement depends on identifier buckets and creation order; exact
function bodies alone do not recreate a complete executable.

These are design references for Cossacks source-owned metadata and initialization.
Do not transfer target-specific address/order tables. The existing
[source-data path](../decomp/recovered/SOURCE_DATA.md) demonstrates a bounded
source-owned scalar with poisoned-input and edit checks. Extending that method to
a small meaningful data family can remove dependencies before a full linker
reconstruction. Opaque byte arrays are not a substitute for source descriptions.

## Current performance evidence

[Process123 measurements](../decomp/experiments/validation-process-123/benchmark.json)
use commit `eda304eafb8c281c43a974854dc5649c404858fc`, two workers, detailed
observation and four unchanged accepted verifiers: widths, class/program
construction, array construction and prepared-state encoding.

| Mode | Session wall time | Bootstrap plus session | Fresh / reused proofs |
| --- | ---: | ---: | ---: |
| Four fresh checkouts | 425.3 s | 450.7 s | 4 / 0 |
| Two pooled checkouts, cold certificates | 381.1 s | 416.7 s | 4 / 0 |
| Same pool, exact-input certificates | 107.8 s | 134.0 s | 0 / 4 |

There is one controlled trial per mode. The cold pool reduced session wall time
by 10.4% in that sample. The fresh run recorded 1.35 aggregate seconds of compiler
transport/process spans, 14.40 seconds of JSON parsing and 28.43 seconds of
one-shot SHA construction. These observations and worker phases overlap and
cannot be added as session time. The benchmark does not measure new-source
recovery, CPU/RAM/API cost or a universal speedup.

The initial pool experiment showed no benefit until a duplicate same-HEAD scan
was removed. Warm resumption still performs preflight and input audits. This
supports investigating scanning, setup and parsing before replacing the compiler.

Current [worker certificate keys](../decomp/experiments/validation-process-123/workers.py)
include HEAD, remote base, whole snapshot, pins, environment, driver, worker path
and pipeline/profile settings. Unrelated commits intentionally invalidate reuse.
Future dependency-based reuse needs complete relevant inputs and separate current
installation checks; deleting conservative key fields is not a justified shortcut.

## Bounded investigations

| Investigation | Evidence to collect | Decision enabled |
| --- | --- | --- |
| Explain archived failures | Existing native/compiled bodies, MAP, profile, bindings and strict failure; compare manual and generated classification. | Whether diagnostics reduce investigation effort without extra producer calls. |
| Map duplicate auditing | Trace actual scan/read/hash/parse boundaries on comparable jobs, including mutation checks. | Which operations can share an inventory without losing protection. |
| Establish proof dependency completeness | Enumerate declared and implicit inputs; introduce representative source, type, order, tool and environment changes in owned fixtures. | Whether cross-commit reuse can be admitted. |
| Evaluate declaration shape | Inspect original declaration/ABI evidence, then run one bounded correction on a suitable deferred candidate. | Whether source-shape support resolves a concrete mismatch. |
| Tune concurrency | Compare identical jobs at one, two and four workers; observe storage, CPU and memory where possible. | Which worker count and phase scheduling improve throughput. |
| Close one module dependency | Identify accepted callees and one fully owned data/metadata family; prove generation and a relevant edit path. | Whether the module becomes more independently usable. |

Reuse valid historical evidence. Additional tests should answer the stated
uncertainty; broad compiler/checker changes require broader affected-obligation
validation. No investigation outcome is assumed in the roadmap.

## Synthesis across the reviewed projects

The combined evidence supports extending the existing workflow in three places:
assemble facts before another source probe, explain the exact failed proof, and
detect integration problems before combining independently recovered carriers.
These address different costs from compiler execution or proof orchestration.

| Evidence | Consequence for Cossacks | What remains unestablished |
| --- | --- | --- |
| Rangers diagnostics and declaration-shape controls | Reuse existing compiler knowledge and explain failed production proofs | Which specific deferred Cossacks bodies benefit from new controls |
| LEGIE reference overlap and matcher counterexamples | Improve versioned source discovery while retaining strict operand/CFG checks | Recovery yield of additional library families |
| Existing Cossacks IDR reader plus richer upstream records | Extend evidence extraction instead of adding a duplicate scanner | Compatibility and usefulness of additional KB/session fields on a chosen family |
| objdiff x86 diagnostics | Evaluate a frontend on saved failed artifacts | Delphi adapter cost and measured diagnosis improvement |
| decompify shared-context validation | Validate shared changes against affected obligations and an unchanged input generation | Complete Cossacks dependency closure and concurrency handling |
| Byte Tactics type/link audits | Track inconsistent views, actual binding targets and original dependencies across modules | Delphi consolidation fallout and newly detected integration defects |
| Process123 controlled timings | Preserve exact-input reuse and investigate measured orchestration overhead | General end-to-end recovery speedup across new work |

Do not combine the cold-pool timing result, possible diagnosis savings and an
upstream completion claim into a single speed multiplier. The first implementation
checkpoint should collect paired evidence on saved cases before expanding into
compiler changes, cross-commit reuse or a whole-program linker.

## Approaches without a demonstrated benefit

- Copying the already-vendored compiler controls again.
- Adding a warm Wine service to native Windows compilation; the upstream host
  starts DCC32 for each request rather than retaining compiler IR between jobs.
- Replacing the complete workbench or switching to IDA solely for upstream tooling.
- Treating fuzzy matching, declarations, library identities or inferred brackets
  as accepted source or established ownership.
- Comparing Rangers routine-entry percentages with whole-file Cossacks coverage.
- Inferring model, token-cost or recovery-throughput advantages from project size
  or AI-use disclosures.

Any copied implementation requires review of the upstream license and path-specific
notices. Tooling provenance does not grant rights to recovered game source,
reference data or proprietary compiler inputs.
