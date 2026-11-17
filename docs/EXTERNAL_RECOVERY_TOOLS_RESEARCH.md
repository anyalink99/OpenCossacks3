# External recovery tools assessment

Assessment date: 17 November 2026. Cossacks reference: `ed887f1f`, with production
tooling from `81f0c940`. The subsequent SA-MP assessment compares with Cossacks
`2b6e839d`; the additional SA-MP 0.3.DL-R1 review compares with `aa942fec`.
This is source inspection of eight repository snapshots,
not a reproduction of their builds or a measured Cossacks speedup. No external
tool was installed or executed for this assessment.

See the [roadmap](RECOVERY_TOOLCHAIN_ROADMAP.md),
[Space Rangers research](RECOVERY_TOOLCHAIN_RESEARCH.md) and
[LEGIE research](LEGIE_TOOLCHAIN_RESEARCH.md).
The [implementation plan](RECOVERY_TOOLCHAIN_IMPLEMENTATION_PLAN.md) translates
these findings into bounded deliverables and validation cases.

## Examined snapshots

Paths in the findings refer to the corresponding snapshot in this table.

| Project | Revision | Most useful material |
| --- | --- | --- |
| IDR, original C++ implementation | `03f38fc0b2e5b972c644e0c80a24872c447aa5b7` | `KnowledgeBase.h`, `KnowledgeBase.cpp`, `AnalyzeArguments.cpp` |
| IDR, Pascal translation | `805f6011d44d1b4ab404768dea9b69c5b6b2b94b` | `README.md`, `idp2txt/Main.pas` |
| objdiff | `9aeec9cbab1a056ade7dc1f1625aacc41b0f8511` | `README.md`, `objdiff-core/Cargo.toml`, `objdiff-core/src/arch/x86.rs`, `objdiff-core/src/obj/read.rs` |
| decompify, described as decomp.wtf in its README | `575b4a30ed481ff5497dfb9ce4f599368a95a04a` | `src/decompnet/network.py`, `server.py`, `scoring.py`, `compiler.py` in that directory |
| awesome-rea | `1712648131aa0744f528365b99c1453e7ca56d8a` | `README.md`, `categories/` |
| Byte Tactics | `7538b9bbea2ebc581ab41e8a1c3c9e5991604c38` | `tools/linkcheck.py`, `globals.py`, `linkcmp.py`, `place.py`, `ctx.py`; `docs/unit-header-measurement.md` |
| SA-MP-dashr | `e627e41ac2acd739e72e6bbea6cebb0b7e236f44` | `exgui/samp.cfg`, `samp.dof`, `samp.dpr`, Pascal/DFM files; `saco/game/address.h`, `camera.cpp`, `scripting.h` |
| SA-MP 0.3.DL-R1 reconstruction | `a9551b1f1ff2585001f4d5c834b5410589a12e16` | `source/static_assert.h`, `menu.h`, `netstats.cpp`, `httpclient.h`, `saco.vcproj`; `.gitmodules`; `tools/dff/` |

## IDR: extend the evidence already available

Cossacks already has a read-only knowledge-base reader in
[`idr.py`](../decomp/toolchain/c3/idr.py), consumed by
[`inventory.py`](../decomp/toolchain/c3/inventory.py). It extracts procedure
names, unit, result, convention, bytes, masks and named fixups. Another basic
signature scanner would duplicate this facility.

The upstream knowledge-base format has additional useful structure: argument
passing/location/size, method information, fields with offsets and types,
properties, type declarations, variables and resource strings. The immediate
opportunity is to expose these as versioned candidate evidence through roadmap
items 9 and 19, alongside native observations and existing Delphi reference source.
Keep KB identity, record offset, binary hash and evidence origin in every result.
Unknown conventions and conflicting argument interpretations must stay explicit.

`AnalyzeArguments.cpp` also contains Delphi-specific argument and exception
analysis worth consulting when a concrete ABI ambiguity blocks recovery. Its
inferences are hypotheses; the accepted ABI still needs independent native and
compiled evidence. `KnowledgeBase.cpp::ScanCode` ignores bytes marked `0xFF` in
the relocation mask. A signature hit does not establish the identities of those
operands, complete function ownership or an accepted source implementation.

The Pascal repository describes itself as a translation of the C++ implementation,
built with Delphi 7. Agreement between the two is not independent corroboration.
Its `idp2txt` tool demonstrates extraction of saved IDR session information:
names/types, cross-references, VMT fields/methods, procedure stack facts,
arguments and locals. This could eliminate manual copying from IDR sessions.
It is a GUI utility and a format reference, not an already integrated headless
export service for Cossacks.

A concrete static defect reinforces the need to validate an adapter:
`idp2txt/Main.pas`, lines 293-294, reads a field cross-reference kind into `_type`
but prints `b`. That field in the text export can therefore describe a stale
value. No execution was needed to identify this source-level discrepancy; its
effect on an actual Cossacks session was not tested.

Start with a read-only, bounded parser for one known session version. Check
lengths/counts, version and native identity; preserve raw record locations and
cross-reference kinds. Compare a small representative export with the source
records and independent native evidence before using it in candidate selection.
Do not automatically replace established names, layouts or bindings.

## objdiff: a diagnostic frontend requiring an adapter

The tool supports x86/x86-64, function and data comparisons, highlighting of
registers/values, and automatic rebuild workflows. Its documented input is two
relocatable object files. The examined core enables the `object` crate's ELF and
COFF readers; its x86 backend handles relevant COFF/ELF relocations. This does not
demonstrate direct support for our Delphi DCUs or PE/MAP proof artifacts.

For roadmap item 1, compare two small integration options: an export of existing
proof artifacts into diagnostic objects, or reuse of the core presentation logic.
Start with archived outputs and both build toggles disabled. A viewer must not
launch compilation outside the existing guarded workflow.

The adapter must retain original VAs, independently established symbol identities,
complete reachable chunks, exception paths and unresolved bindings. Any synthetic
relocation created for display remains an annotation, not evidence. Include the
LEGIE changed-immediate, wrong-global and post-return reachable-tail cases, plus
noncontiguous bodies and unresolved relocation targets. Strict acceptance must
be identical before and after adding the viewer. Similarity scores do not replace
the whole-file denominator or subsystem readiness stages.

Adopt only if representative failed proofs become faster to understand than with
our existing reports. A large object-format conversion project is not justified
solely by an attractive diff UI.

## decompify: reuse workflow ideas, not another coordinator

The examined README explicitly discontinues the project and identifies 0.10.6 as
the last version. The inspected workflow is C/compiler/object oriented; it does
not establish a native Delphi recovery backend. Cossacks already has claims,
guarded execution, deferred-work records and proof resumption.

Two mechanisms are useful refinements:

- A task context combines target assembly, the best previous attempt and notes.
  Extend item 9 with the exact failed source and artifact hashes, the first
  unresolved mismatch, relevant neighbors and the missing evidence needed to
  reopen work. Keep accepted source, unsuccessful drafts and hypotheses distinct.
- `network.py::edit_context` tests an edited shared header against the already
  matched functions using it, then checks the header version before committing.
  Apply the pattern to shared Pascal declaration changes: prepare a candidate,
  determine affected obligations, validate them, and commit only against the
  same input generation. Concurrent changes to accepted members and dependency
  resolution also need detection, not only changes to the declaration file.

This refines items 4, 9, 11 and 13. It does not justify adding a second database
of acceptance, a hosted service or an MCP layer before the CLI workflow is sound.
Do not inherit long compile-retry loops; retain the repository's bounded probing
and evidence-based deferral. Regex bans on assembly-like source are not a
substitute for our source provenance and complete compiled proof requirements.

## Byte Tactics: integration quality beyond matching bodies

This project targets a different compiler, VC++ 5, but several tools address
problems relevant to making recovered source usable across modules.

### Shared declarations and linkability

`tools/linkcheck.py` inventories undefined symbols, duplicate definitions and
inconsistent declarations of globals. `tools/globals.py` records types, extents,
size provenance, users, interior offsets and conflicts. Cossacks can build an
equivalent report from Pascal declarations, compiled layout probes, MAP bindings
and installation manifests rather than C++ mangled names and COFF symbols.

Do not infer a type by majority vote or prove ownership from the next known
address. The upstream global generator uses such heuristics and can emit byte
arrays; these are useful discovery signals, not our source-data acceptance rule.
Preserve the distinction between owning records and partial borrowed views,
including the camera's different 117-byte and 120-byte preset views.

`docs/unit-header-measurement.md` records a particularly useful caution. At its
explicit historical revision `cbc464a70`, adding declarations produced about
5.1% symbol fallout; replacing the local `Unit` views let only 3 of 83 files use
the shared header unchanged. Two retained their views because matching regressed,
and 78 failed compilation, mostly due to member names. These are upstream results,
not reproduced Delphi measurements or the present status of that project.

Adopt the experimental separation: first add declarations without replacing local
views to measure compiler-context effects; then replace one selected view and
measure layout, naming and output effects. Preserve legitimate distinct views.
This motivates roadmap item 23 rather than a wholesale type consolidation.

### Check what every reference actually reaches

`tools/linkcmp.py` maps targets in an ordinarily linked image back through MAP
symbols to original identities. It can expose a wrong alias, stub or duplicate
global even when individual function comparisons look promising.

Cossacks already proves named bindings per body. The extension is a cross-carrier
audit, and eventually a corresponding audit for a relocated editable build:
resolve each edge to an implementation/storage owner, identify duplicate storage,
distinguish accepted-but-uninstalled bodies, and expose remaining original-image
dependencies. This is roadmap item 24, extending the graph in item 10.

The upstream checker explicitly skips function-local constants/string literals
and import slots, with an additional library alias exception. Do not transfer
those exclusions into our acceptance rules. Data, imports, indirect calls and
initialization must remain proved or visibly unresolved. Byte equality still
does not demonstrate editability or behavior after relocation.

### Explain the provenance of the whole executable

`tools/place.py` describes source/object placement, relocation resolution, a
per-byte origin report and a `--no-orig` build driven by a recorded layout.
It covers more than function bodies: data, imports, TLS, resources and PE headers.
The original-free route still requires art separately. Comments describing older
ordinary-link limitations coexist with newer completion claims; neither was
validated by a build here.

Use this as a refinement of items 8, 10 and 17: record which semantic generator
owns each remaining region and what original reads it still needs. Distinguish
meaningful source-generated data from copied bytes, opaque arrays, ASM and
precompiled library members. A layout manifest or missing read of the original
EXE alone does not prove that all code/data came from maintainable source.
The Cossacks whole-image audit and existing ledger remain authoritative.

`tools/ctx.py` also illustrates a useful compact report of callees, globals,
strings and conflicting types. Fold that presentation into item 9 instead of
adding another independent analysis database. Its FPO-based facts are specific
to its input; their availability is not established for our Delphi executable.

## awesome-rea: a research index

The repository separates projects with stated acceptance tests from discussions
and practice reports. Its own inclusion rules explicitly do not endorse listed
tools. Use it to locate primary implementations and failure postmortems, not as
evidence of measured performance or correctness.

For future comparisons record target/compiler compatibility, exact acceptance
boundary, original-image dependence, source provenance, reproducible artifacts,
maintenance status and measured end-to-end cost. Reports about AI throughput on
other targets require inspection of their original evidence before extrapolation.
There is no direct Cossacks tool to install from this directory.

## SA-MP-dashr: useful Delphi integration cases

This assessment used a sparse source checkout and the complete tracked-path
inventory. Game assets, executable inputs and IDA databases were not inspected;
no build, game execution or native comparison was performed. The README describes
an ongoing matching decompilation of SA-MP 0.3.7, with several components marked
complete and others incomplete. Build instructions remain TODO. Those statuses
are upstream claims, not reproduced evidence.

### Conflicting project settings and source/DCU pairs

A static comparison found two conflicting Boolean compiler settings:

| Setting | `exgui/samp.cfg` | `exgui/samp.dof`, Compiler section |
| --- | --- | --- |
| Optimization | `-$O-` | `O=1` |
| Overflow checking | `-$Q+` | `Q=0` |

This establishes configuration disagreement, not which settings produced any
historical executable. Effective behavior depends on the invoked build route,
ordered arguments/configuration and source directives. For example,
`exgui/FindSort.pas` also contains its own `{$R+}` directive. The source tree has
four Pascal/DCU pairs: `FindSort`, `GIFImage`, `hh` and `unit_webrunform`.
The assessment did not establish which copies an actual build resolves.

Refine roadmap item 4 with an effective-settings report: distinguish IDE metadata,
compiler configuration, ordered command-line options and unit-local directives;
record the resolved source/DCU and compiler identity. Use the contradictory O/Q
settings as a regression case for reporting uncertainty, not as a Cossacks profile
to copy. Item 5's ordered-switch work remains separate from establishing all
configuration-source precedence.

### PACKAGEINFO and form resources are separate obligations

The README specifically reports that the mostly decompiled Delphi launcher does
not match because of PACKAGEINFO. No repair or verified matching pipeline was
found. This supports the existing distinction between recovered function bodies
and reconstructed whole-image metadata; it does not provide a new linker solution.

Cossacks already has PACKAGEINFO parsing in
[`native/resources.rs`](../decomp/toolchain/native/resources.rs), and section,
resource and startup diagnostics in
[`inspect/layout.rs`](../decomp/toolchain/inspect/layout.rs). The latter explicitly
keeps anonymous zero startup rows unresolved rather than deriving their identities
from PACKAGEINFO order. Reuse these facilities for items 8 and 10 before building
another metadata analyzer.

The launcher has ten DFM files: four begin as text forms and six contain binary
TPF0 streams after an initial prefix, at observed offsets 17-29. A leading-magic
check or text-only event scan would miss these binary forms. These observations
come from inspecting headers, not from a complete DFM parse. The Pascal units
reference form resources with `{$R *.dfm}`, and the project declares an explicit
form creation sequence.

For a selected VCL module, extend the dependency view through form resource,
component class, event name, independently resolved method and creation/lifetime
order. Cossacks already exposes form properties through
[`c3metadata.rs`](../decomp/toolchain/c3metadata.rs); the useful increment is joining
those observations to source and native bindings. Preserve resource envelopes,
encodings and unresolved/inherited handlers. A matching event name alone does not
establish a method VA, and resource bytes alone are not an editable source form.

### Native boundaries and declarative command tables

`saco/game/address.h` names engine addresses, including version-specific variants;
`camera.cpp` combines named script commands with direct inline-assembly calls into
the original game. This illustrates a useful boundary inventory, but wrapping a
native operation does not remove its original-image dependency or earn recovered
source credit. Cossacks items 10 and 24 already require this distinction.

`saco/game/scripting.h` describes commands by opcode and parameter-kind sequence;
`raknet/SAMPRPC.h` names known RPC identifiers while retaining unknown ones.
These are examples for items 9 and 22: retain numeric identity, signature, handler,
caller and unresolved entries together. They are not Cossacks protocol definitions,
and no shared engine/network-library identity was established in this review.
Do not substitute a generated signature or varargs wrapper for ABI/handler proof.

### Priority and limits

The full 510-path inventory contained no identified matching scripts, test suite,
CI configuration or top-level license file. Selected C++ source also contains
explicit unfinished bodies, such as `CChatWindow::CreateFonts`. The Delphi launcher
links `EliRT.obj`, with corresponding external declarations in `Main.pas`; that
object's implementation was not inspected. Several source units have their own
notices. Source presence, borrowed libraries and prebuilt objects must therefore
remain separate provenance categories before any proposed copying.

The useful additions are concrete configuration and resource-boundary cases for
existing roadmap items. They do not justify installing a Windows XP environment,
adopting the mixed C++/Delphi build, changing Cossacks' pinned compiler, or importing
SA-MP game code. Prioritize IDR evidence and the Byte Tactics integration audits
ahead of further SA-MP-specific investigation unless a matching Delphi/VCL problem
appears in an active Cossacks module. No speedup was measured.

## SA-MP 0.3.DL-R1: integration contracts and explicit uncertainty

This is a different target from the earlier SA-MP-dashr 0.3.7 snapshot. The
[pinned README](https://github.com/1therealcloud/samp/blob/a9551b1f1ff2585001f4d5c834b5410589a12e16/README.md)
claims functional/playable reconstruction while explicitly leaving substantial
binary matching work. Neither claim was reproduced here. Its main client is C++;
Delphi 7 is used for auxiliary GUI tooling. Legacy 0.2x source informs naming,
organization and some reused code, so the tree is not independent recovery of
every implementation.

The tracked tree has 301 entries, including five dependency gitlinks. Inspection
covered all 178 client `.h`/`.cpp` files and selected project/tool sources. No
automated matching/proof harness, machine-readable native inventory generator or
CI configuration was found among the tracked paths. The README inventory is a
useful description, not an independently checked acceptance ledger. No dedicated
repository license file was found; component terms require separate review before
any proposed source copying.

### Compile actual layouts at their consumers

The source scan found **467 layout-assertion invocation sites across 66 files**,
including **323 direct `offsetof` assertions**. These are lexical source counts,
excluding the assertion macro definition, not executed tests or unique native
facts. The typedef-based macro in `source/static_assert.h` supports an old compiler.

[`source/menu.h`](https://github.com/1therealcloud/samp/blob/a9551b1f1ff2585001f4d5c834b5410589a12e16/source/menu.h)
checks packed record sizes and individual fields while retaining unknown storage.
[`source/netstats.cpp`](https://github.com/1therealcloud/samp/blob/a9551b1f1ff2585001f4d5c834b5410589a12e16/source/netstats.cpp)
checks offsets in the actual consumed `RakNetStatisticsStruct`, plus the size of
`PROCESS_MEMORY_COUNTERS`. This makes dependency layout drift visible at a use site.
Assertions alone do not establish where their expected native values came from.

For item 23, extend the existing Cossacks
[camera contract](../decomp/toolchain/c3/camera_contract.py) to the next selected
shared type or library boundary. Compile the real Pascal declaration and compare
sizes, alignment and field offsets/widths with independently established native
facts. Preserve allocation, copy/free and managed-lifetime distinctions between
borrowed views. Attach relevant contracts to an existing fresh batch instead of
adding another compiler cycle for every routine. This is an extension of a working
local practice, not a reason to introduce a separate assertion framework.

### Keep unknown native entries and address namespaces explicit

[`source/httpclient.h`](https://github.com/1therealcloud/samp/blob/a9551b1f1ff2585001f4d5c834b5410589a12e16/source/httpclient.h)
labels inline reference accessors as having no established standalone native
entry. `source/dllmain.cpp` distinguishes its CRT adapter from an identified
client entry. Archive headers similarly distinguish tool-only and legacy helpers;
`source/textdrawselection.cpp` identifies a GTA address outside the client DLL.

For items 9, 10 and 24, retain binary/module identity and address kind (VA, RVA or
file offset), including the conversion basis. Allow source adapters and inline
helpers without invented native entries. A callable wrapper, thunk or additional
source name does not establish another recovered implementation or source credit.
The pinned README also separates import thunks and uncertain shared ownership in
its inventory; use that distinction without importing its counts into our ledger.

### Resolve dependency revisions and per-file compiler settings

Five gitlinks pin RakNet, curl, LZMA, ttmath and zlib. Vendored libraries, SDK inputs
and compiler runtime remain separate provenance categories. A pinned dependency
helps reproduce an input but does not prove it matches the original executable.

[`source/saco.vcproj`](https://github.com/1therealcloud/samp/blob/a9551b1f1ff2585001f4d5c834b5410589a12e16/source/saco.vcproj)
contains file-level inlining overrides, forced includes, security-check settings
and inheritance resets. Therefore a project-wide compiler profile cannot describe
every translation unit. For items 4 and 19, capture effective per-file/unit
settings, origin and inheritance, actual resolved libraries, dependency revisions
and local adaptations. Apply this lesson to Delphi configuration and unit-local
directives; do not transplant the C++ flags or assume documented tool versions
provide exact compiler identity.

### Share a tested backend across command-line and GUI entry points

[`tools/dff/dfftool/dfftool.vcproj`](https://github.com/1therealcloud/samp/blob/a9551b1f1ff2585001f4d5c834b5410589a12e16/tools/dff/dfftool/dfftool.vcproj)
compiles source from the DFF DLL backend directly. The Delphi GUI declares four
external `cdecl` functions from that DLL. The DLL build defines `KDFF_DLL`, and
the shared sources contain conditional branches: shared files alone do not prove
equivalent behavior between the executable and DLL variants.

For items 18 and 24, a selected parser or data module could expose an owned
headless fixture through its production backend. Verify relevant conditional
variants and the cross-language ABI separately: widths, calling convention,
strings, buffer ownership and errors. Use these fixtures for a concrete edit or
boundary doubt, not as a mandatory runtime test for every byte-identical body.

### Reference overlap does not supply independent corroboration

Of eleven same-named Pascal GUI files shared with the earlier SA-MP snapshot,
four are equal after CRLF-to-LF normalization and seven differ. Equality confirms
shared content, not independent evidence or behavioral equivalence across targets.

The DFF GUI also bundles `GLScene.inc`, `OpenGL12.pas`, `VectorGeometry.pas` and
`VectorTypes.pas`. None equals a same-named candidate under Cossacks
`decomp/recovered` or `decomp/reference/delphi7` after the same newline normalization.
Keep these as possible version references for item 19; the scan establishes neither
native linkage nor useful missing Cossacks source. Existing accepted GLScene
provenance remains the stronger starting point.

**Decision:** adopt the integration practices through existing packages 4, 9, 10,
18, 19, 23 and 24. Prioritize consumer layout contracts and explicit unresolved
bindings. Do not replace the recovery pipeline or infer a measured throughput
gain from source completeness, assertion counts or upstream playability claims.

## REA issues: metadata use and saved analysis

Assessed on 17 November 2026 against Cossacks `de7e251e`. Issue status was checked
through the GitHub API; selected implementation source was inspected. No REA or
Ghidra execution was performed for this review.

### Issue 2811: exploit metadata we already extract

[Issue 2811](https://github.com/morluto/rea/issues/2811) remains open. It proposes
static Delphi class inheritance, published methods/fields and Ghidra name seeds
with layout/address provenance. A contributor reports external-parser seed import;
that is not a delivered REA parser or a result reproduced on Cossacks. The related
[form-decoding proposal](https://github.com/morluto/rea/issues/2810) supplies the
other half of event-to-handler navigation.

Cossacks already implements much of this extraction in
[`c3metadata.rs`](../decomp/toolchain/c3metadata.rs), backed by pinned `undelphi`.
It exports parents, published methods/fields, virtual/dynamic methods, properties,
managed fields and form trees. Saved `delphi_metadata.json` contains 1,308 classes,
14 forms, 202 published-method records and 319 field records. Its 28,205 entrypoint
facts collapse to 7,008 unique addresses in `metadata_links.json`; 798 addresses
retain ambiguous candidate units. These are saved observations, not fresh
extraction, completeness claims or recovered source. Both artifacts' input
identities agree with the project target pin.

[`metadata_links.py`](../decomp/toolchain/c3/metadata_links.py) already preserves
shared/inherited ambiguity but joins against the historical native index.
[`inspect/vmt.rs`](../decomp/toolchain/inspect/vmt.rs) exposes ancestry and bounded
virtual-slot inspection. Another basic VMT scanner would duplicate existing work.
The useful increments for items 7, 9, 10, 20 and 23 are:

- Join saved metadata to the current v2 catalog, retaining off-index addresses,
  unresolved ownership and aliases.
- Preview name projection into an owned Ghidra copy; preserve manual annotations
  and all names for shared addresses. A seed establishes neither body extent nor
  ownership.
- Link one form component/event through its declaring or inherited method to a
  candidate code address. Static wiring does not prove runtime control flow or
  exclude dynamic reassignment.
- Expose record locations, explicit layout profiles, typed property values and
  decode limitations. Current form properties use `value_debug`; the saved
  compiler field is null. Do not infer a compiler profile from familiar VMT
  offsets or silently treat Delphi versions alike.

Start with one saved form/class family and a read-only evidence packet. Validate
shared targets, inherited handlers, name conflicts and missing ownership. When
extending parsing, add bounded malformed-record and unsupported-layout cases.
No whole-image reanalysis is needed merely to measure better navigation.

### Issue 1048: reuse exists; verified provenance is the useful increment

[Issue 1048](https://github.com/morluto/rea/issues/1048) is closed through
[PR 7236](https://github.com/morluto/rea/pull/7236), merged on 26 October 2026.
Selected source was inspected at feature head
`bfd33f571e64438e399b159c675808d78d765208`; merge identity is
`19447516a4bdbc9437d112ebd3f12a5fd062db83`.

The implementation fingerprints/copies the selected project into owned storage,
checks copied identity and the recorded imported binary hash, and opens it with
`-process -noanalysis -readOnly`. It distinguishes database readiness from unknown
original analysis completeness/settings. Reported Linux timings are not Cossacks
benchmarks. Windows existing-project mode is unsupported in the reviewed
implementation, so this is an architectural reference for our Windows workflow.
Relevant source:
[`GhidraProjectSnapshot.ts`](https://github.com/morluto/rea/blob/bfd33f571e64438e399b159c675808d78d765208/src/ghidra/GhidraProjectSnapshot.ts),
[`GhidraLauncher.ts`](https://github.com/morluto/rea/blob/bfd33f571e64438e399b159c675808d78d765208/src/ghidra/GhidraLauncher.ts),
[`ReaGhidraBridge.java`](https://github.com/morluto/rea/blob/bfd33f571e64438e399b159c675808d78d765208/bridge/ghidra/ReaGhidraBridge.java).

Our [setup](../tools/recovery_setup.py) already preserves existing projects without
reimport/reanalysis. [`inventory.py`](../decomp/toolchain/c3/inventory.py) already
uses read-only, no-analysis processing, and
[`ExportNativeSnapshot.py`](../decomp/toolchain/adapters/ghidra/ExportNativeSnapshot.py)
checks the recorded executable hash against the requested pin. Import-once is
therefore existing functionality, not a new optimization to claim.

For items 7, 9, 12 and 13, first assess remaining provenance gaps: database content
identity, selected program, Ghidra version, analyzer/seed inputs, observed analysis
stage and unknowns. Use a quiescent owned copy where isolation is needed; copying
an actively changing database is not a consistent snapshot. Separate editable
annotation sessions from immutable evidence. A recorded import hash alone does
not establish unchanged program bytes or analysis state after database edits.

A bounded pilot should reject wrong binary/program selection, detect changed
database content, preserve the source project and retain unknown completion.
Measure preparation, copy/hash, open and query costs separately on the same saved
Cossacks task. An analysis database or result cache does not replace fresh
Pascal/MAP/CFG proof or justify proof reuse without complete dependencies.

**Decision:** prioritize existing metadata in the evidence packet and name preview;
refine database provenance when a concrete gap is established. Neither issue
warrants a new tool installation, full analysis or recovery credit by itself.

## Adoption order and validation

1. Extend the existing IDR evidence reader and candidate packet on one bounded
   family. Measure manual lookups and time to an evidence-backed decision.
2. Inventory shared-type conflicts and cross-module bindings from saved artifacts
   before changing declarations. Select one concrete integration blocker.
3. Pilot objdiff on archived failures; retain it only if it reduces diagnosis
   effort without hiding operands, chunks or unresolved identities.
4. Add transactional shared-declaration validation when the dependency and
   compiler-context records can identify the affected obligations reliably.
5. Extend semantic byte provenance and original-free generation as selected
   module dependencies are removed, with the existing full-image checkpoints.

No overall speedup factor follows from this review. Expected gains are fewer
manual evidence lookups, fewer repeated failed probes and earlier integration
failure detection. Measure them separately from build/proof execution time.

## Open investigations and decision evidence

These are pending questions, not additional findings or completed experiments.
Resolve them only when the corresponding implementation increment is selected.

| Question | Smallest useful investigation | Decision or stopping condition |
| --- | --- | --- |
| Which additional IDR records reduce manual ABI work? | Compare existing reader output with argument/type/field records for one known family, retaining raw record locations | Extend only fields whose meaning and origin are established; leave conflicting interpretation visible |
| Can a saved IDP be imported reliably? | Identify its exact format/native identity and compare representative argument, VMT and xref records, including the exporter discrepancy | No compatible identified session: defer IDP import while retaining KB work |
| Is objdiff cheaper to adopt than enriching the current reports? | Use the same archived cases for text and diagnostic-object paths; check chunks, symbols and unresolved relocations | Keep the simpler route if the adapter loses facts or does not improve diagnosis |
| Which declarations can actually be shared? | Inventory views and consumers, then isolate declaration-only effects from one replacement | Preserve distinct views when ownership/lifetime differs; do not merge solely on equal size |
| Does a cross-module audit find anything beyond current body proofs? | Trace installed references for one connected module, including accepted-but-uninstalled targets and shared storage | Retain actionable new information; fold duplicate reporting into the existing dependency view |
| What makes shared-context validation atomic? | Enumerate header, compiler inputs, dependency resolution and accepted-member changes during validation | Refuse stale integration; uncertain affected scope requires conservative validation |
| Which byte-origin reports demonstrate useful independence? | Reconcile one semantic generator's region with installed source-data evidence and remaining original reads | Distinguish closed regions from copied/opaque storage; preserve the current whole-file ledger |

The IDR exporter discrepancy is a static code finding. Byte Tactics' header
fallout numbers are an upstream historical report. Our proposed Delphi probes,
objdiff adapter, binding audit and transaction checks remain unexecuted. The
adoption ranking is an engineering judgment about fit, not measured throughput.

## Reuse boundaries

The original IDR has an MIT license; knowledge-base files and other dependencies
need their own provenance review. No top-level license file was found in the
Pascal translation snapshot. Objdiff declares MIT OR Apache-2.0; decompify declares
MIT. Byte Tactics explicitly limits its MIT grant to `tools/` and does not offer
its reconstructed `src/` under that license. Inspect component terms before
copying implementation or reference material; adapting the workflow does not
require importing another game's source.
