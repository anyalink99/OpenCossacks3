# Script and Engine Error Diagnostics Roadmap

Date: 16 November 2026. Planning baseline: local `main`,
`892ef0d79b6e4aad2c7d9f282712d2004270ad67`.
Plan branch: `work/FG/script-error-diagnostics-roadmap`.

The goal is an end-user diagnostic build of *Cossacks 3* that, on failure,
records the exact execution location inside the source script: file, line,
column where possible, source text, and call chain. The secondary priority is
matching mapping back to recovered `.pas` units, including later offline
resolution of saved crash reports using newly proven mappings for the same
machine-code version.

Errors in `.local/error-samples.txt` serve as message-format examples. Debugging
specific crashes or fixing their root causes is not the goal of this phase. Real
user crash dumps are not required to begin development.

The implementation packages below originally started in **planned** status.
Under a follow-up directive,
[shared diagnostics coordination](DIAGNOSTICS_COORDINATION.md) was added: live
owners, claims, dependencies, and submissions are read via
`tools/diagnostics_workflow.py status` rather than from the static plan table.
This plan itself does not launch agents, the game, DLLs, or runtime fixtures and
does not authorize publishing a product. Under a later directive on 17 November,
the user authorized runtime testing in an owned snapshot of the vanilla game and
required excluding Steam.

Current continuation: [Steam-free runtime](../decomp/diagnostics/native/RUNTIME.md)
and [transfer to another PC](../decomp/diagnostics/CONTINUE.md). In a 300-second
run, the window appeared after 142 seconds and 42 compilations completed; zero
Steam DLLs were loaded. A real fault → file/line resolution is still pending.
Ghidra is not needed for the immediate runtime phase; reducing diagnostic
overhead is part of follow-up work.

Previous static checkpoint on 17 November:
[candidate EXE/DLL built](../decomp/diagnostics/native/README.md) with 41 native
hooks, VEH, a binary journal, and conversion into `G0`/`D`. On a synthetic
journal, script file/line/token resolved to anchor accuracy; for 26 accepted
Pascal bodies, 122 Delphi 7 MAP line ranges were added after a fresh exact
proof. Twelve new tests and 55 host compatibility checks passed. Neither the
game nor the DLL was executed; `G3` remains pending. Public `G0` DLL exports and
full expression-origin precision remain open; the candidate's internal transport
is not presented as a finished `G0` API.

## Starting Foundation

- [Diagnostics guide](../decomp/recovered/pascal-script-diagnostics/README.md):
  26 installed Pascal bodies, 1,581 indexed bytes and 88 bytes outside the old
  index. Restored portions of token coordinates, source storage, debugger
  interface registration, filename marker handling, and symbol-to-address
  binding. This preserves original behavior rather than providing complete
  diagnostics.
- [Proof and mechanism research](../decomp/experiments/script-diagnostics-20261116/README.md):
  no complete reverse `PC → file/line` map, stack walker, or verified end-user
  crash handler exists yet. Deferred emitters/bridges must not be declared
  accepted and their frozen proofs must not be rewritten.
- [Compiler research](../decomp/experiments/script-engine-20261025/README.md):
  the `ds`/`TDS` family generates x86 code. Full original source and exact
  provenance of this compiler are unestablished. Replacing it with modern
  DWScript is out of scope.
- `<reference-install>\cossacks.exe` matched baseline SHA-256
  `1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040` during
  static verification. The install directory is read-only input; future runs use
  a full owned snapshot per [CONTRIBUTING.md](../CONTRIBUTING.md).

The Act 1 baseline project is `decomp/recovered`; `archive/pre-decomp-research/decompiled/`
serves as reference pseudocode. Complete game recovery is not a prerequisite.
Project counters and module stages remain in
[PROGRESS.md](../archive/act1-history/PROGRESS.md).

## Target Architecture

The preferred approach for evaluation is a diagnostic DLL paired with explicit
hook points in a modified EXE/compiler. The DLL receives source, code, and
lifetime metadata, captures exceptions, and persists data for reporting. The
final integration mechanism is selected during `G0` based on ABI and build
constraints. A DLL-only option is permissible only if the required hooks in a
specific EXE are proven; a DLL without compiler visibility cannot invent a
missing line map.

```text
Script and mod files
  -> loader: original file <-> merged text span
  -> compiler: source position <-> final instruction range
  -> registry: address range + compilation generation ID
                                                   |
Exception -> original registers, PC, and stack -> persisted event
                                                   |
Pascal build archive -> final EXE map -> offline report resolver
                                                   |
File/line/text, fault site, script caller, stack, precision limits
```

Fault location and root cause are distinct. When an access violation occurs
inside a native API, the report shows the native PC and the known script caller
separately. A program's lexical parent is not a stack frame. The last debug hook
must not be presented as the exact faulting line; multiple expressions on one
line may require column or source-span precision. For runtime helpers,
prologues, and unmapped regions, an explicit "no exact source position" result
is permitted.

## Shared Contracts Before Independent Implementation

The integrator publishes a versioned `G0` contract and minimal synthetic
fixtures for all implementers. The record names below are planned schemas, not a
pre-existing ABI. Formats contain no live Delphi objects or pointers to managed
strings; across the DLL boundary, explicit sizes, encodings, calling
conventions, memory ownership, and lifetimes are required.

| Record | Required Contents |
| --- | --- |
| `BuildIdentity` | Final EXE SHA-256, architecture, schema version, symbol bundle ID, and diagnostic DLL version; hashes of loaded modules as needed |
| `SourceFile` | Unique ID, logical path, actual origin/mod, raw-byte hash, encoding, and access to exact text; absolute user path is optional |
| `SourceSpan` | Merged text range → original file/range; CRLF/LF rules, injected lines, and nested includes; explicit column units and numbering base |
| `CodeGeneration` | Session ID, generation ID, owning program, base address, allocated size and separately executable code length, create/replace/retire events |
| `CodeSpan` | Half-open range of final offsets `[start, end)`, function, `SourceSpan` or reason for missing position; cross-generation references are forbidden |
| `FaultEvent` | Event/thread ID, raw `EXCEPTION_RECORD` and `CONTEXT` in serializable form, fault PC, access type, fault address, stack, modules, and registry snapshot version |
| `ResolvedFrame` | Raw PC, unwind method, module/RVA or generation/offset, function, position, and accuracy tier: `exact` / `callsite` / `last-observed` / `symbol-only` / `unknown` |

Fault PC and return address have different semantics: converting a return
address to its calling instruction requires verification rather than blindly
subtracting one byte. Address arithmetic overflow, ambiguous intervals, and hash
mismatches must yield an explicit refusal to resolve accurately rather than
guessing the nearest convenient line.

Maps and source snapshots must survive process termination. Registering a
generation writes a consistent bundle or append-only journal sufficient to
reconstruct it. A truncated trailing record after a crash must be recognized as
incomplete. Address reuse never replaces `generation ID`. Concurrent execution
and unloading require immutable snapshots and deferred reclamation so the fault
handler never needs to acquire a normal blocking lock.

## Work Packages and Responsibilities

The `decomp/diagnostics/*` and `decomp/experiments/diagnostics-*` directories
below are proposed implementation and test locations. Before creating them, the
integrator confirms placement against the active build. Listed VAs are initial
research pointers, not allocated claims or proof of range availability.

| Package | Role Owner and Write Zone | Work and Deliverable | Dependency |
| --- | --- | --- | --- |
| I | Integrator: `decomp/diagnostics/contracts/`, build, and overall plan | `G0` contracts, attachment mode, merging results, unified final bundle | Starts first |
| A | Source agent: `decomp/diagnostics/source/`, `decomp/experiments/diagnostics-source/` | File/mod loading and merged-text map; exact source snapshot and coordinate conversion | Implementation after `G0` |
| B | Compiler agent: `decomp/diagnostics/code/`, `decomp/experiments/diagnostics-code/` | Instruction coordinates → final intervals; generation registration/retirement, debug hook integration | After `G0`; synthetic `SourceSpan` avoids waiting on A |
| C | Exception agent: `decomp/diagnostics/capture/`, `decomp/experiments/diagnostics-capture/` | Early capture, handled/fatal policy, event persistence, dump helper, and minimal user UI | After `G0`; works against mock registry from B |
| D | Resolver agent: `decomp/diagnostics/resolve/`, `decomp/experiments/diagnostics-resolve/` | Offline resolver and report, mixed stack, accuracy checks, and mismatched-version handling | After `G0` on synthetic inputs; then A/B/C |
| E | Pascal agent: `decomp/diagnostics/pascal/`, `decomp/experiments/diagnostics-pascal/` | Compiler line info → actually installed EXE addresses; symbol archive and retroactive resolution | After `G0`; can follow initial script results |

With four concurrent agents: integrator + A/B/C in wave one; freed agents take
D/E in wave two. With fewer slots, packages stay identical and only scheduling
changes. Neither D nor E needs to wait for all implementations before studying
formats and preparing synthetic fixtures.

### A — File and Source Text Map

Investigate loader `007089B8`, marker consumers `00709724`, `00709800`,
`007098A8`, attachment `0051F804`, and actual text normalization. Establish
mod file selection, include ordering, repeated includes, and returning to the
parent file after a nested include. The `//#include<...>` markers alone do not
prove all of this semantics.

Deliverable: exact provenance map, hashed source collection, and contract for
raw versus displayed coordinates. Test first/last line, empty file, CRLF/LF,
non-ASCII text, identical filenames across mods, and source text resembling a
service marker. A file-version mismatch must not display a bogus snippet.

### B — Machine-Code Intervals and Lifetime

Investigate `EmitLocation` (`00534988`), emitter `0052AD2C`, encoder
`0052DA48`, relocation `0052DE34`, `RecordSymbol` (`0052E3E4`), `Finish`
(`0052E2F0`), `Link` (`0052E7BC`), and installer `0051F8A8`. Also establish the
real free, replace, and failed-compilation paths without guessing addresses.

Coordinates must survive to final byte offsets after instruction resizing and
branch resolution. Recording a function symbol does not replace `CodeSpan`.
Distinguish buffer capacity from actual encoded length; never attribute trailing
slack memory to the last statement. Handle nested programs, generated helpers,
instruction merging, and regions without a source position.

Debug bridges `0051D010`, `0051D0C4`, `0051D174` and watcher `0051B6FC` belong
to B's research scope. C consumes agreed events without editing those bodies in
parallel. Do not overwrite an existing `IDSDebugger` consumer; investigate
compatibility and explicitly design fan-out delivery if needed. Enter/leave
tracking is per-thread; exceptions and re-entrancy must not leave stale frames.

Deliverable: final code map, generation registry, proven lifecycle, and
separately tagged `last-observed` context. Tests cover address reuse,
unload/recompile, failed compilation, interval overlap, interval start/end
boundaries, and map gaps without snapping to a neighboring line.

### C — Exception Capture and Report Delivery

Investigate early Windows VEH and subsequent Delphi/VCL exception handling.
Preserve the original context before unwinding, and distinguish
read/write/execute directly from `EXCEPTION_RECORD` rather than parsing legacy
AV text messages.

VEH also observes handled exceptions. Define correlation with subsequent
fatal/reported events, deduplication, and rate limiting; never alter game
exception handling without an explicit contract. A standalone unhandled
exception filter will miss errors the game catches for its own dialog. Never
blindly resume execution after an AV or skip a faulting instruction to keep the
game running.

The handler uses pre-allocated bounded memory, re-entrancy guards, and a minimal
emergency path. Move symbolization, UI, and heavy minidump writes off the
damaged thread — preferably into a helper process. Specify DLL load order,
readiness before the first compilation, bitness, version compatibility,
disablement, and shutdown.

Deliverable: event bundle paired with a consistent map, list of required dump
memory regions (including dynamic JIT code), behavior when the helper is missing
or the stack is corrupted. User report submission is manual; automatic upload is
not required. Because dumps can contain user data, keep dumps separate from
short text reports and controlled by clear product settings.

### D — Offline Resolver and Mixed Stack

Implement offline reading of events and maps; display the fault site, script
callsite, and `last-observed` context separately. Preserve raw event data so
re-symbolization never destroys the original report. Include the resolver
version in output.

For x86, analyze prologues/epilogues, optimized functions, script/native
boundaries, and initial `CONTEXT`. A plain `EBP` chain does not guarantee a full
stack trace. Heuristic addresses must be labeled as guesses, and stack
corruption or truncation must be shown explicitly. Local variables and arguments
are a later extension after proven layouts; arbitrary object dereferencing on
the crash path is forbidden.

Deliverable: machine-readable and human-readable reports with file, line, and
source text that run without an installed game. Unknown PCs, foreign builds,
missing source snapshots, and truncated bundles produce clear partial results.

### E — Recovered Pascal Line Numbers

Investigate extracting line info for the pinned Delphi build and projecting it
through the real linker into the final EXE. An intermediate carrier MAP is
insufficient. If debug switches alter generated code, the line map must apply to
that specific diagnostic build rather than the legacy baseline.

Deliverable: symbol bundle containing EXE SHA-256, source hashes, and proven
address ranges. Later-recovered Pascal can resolve older reports only after
verifying exact correspondence with the prior machine code. Original GSC line
numbers are never claimed as recovered from reconstructed source.

## Integration Gates and Exit Criteria

| Gate | Deliverable and Exit Condition | Status |
| --- | --- | --- |
| G0 | Versioned schemas, ABI/ownership, attachment mode, package boundaries, fixture samples, and change protocol approved by integrator | accepted: `28dff718`; see `decomp/diagnostics/contracts/` |
| G1 | A/B/C/D exchange synthetic data; native boundary map and targeted recovery proofs exist where code was recovered | Host chain A/B/C/D verified; A/B/C native adapters and I acceptance still pending. [Checkpoint](../decomp/diagnostics/README.md) |
| G2 | Separate diagnostic build produced; file and final-code maps persisted, capture wired; static checks and build pass | planned |
| G3 | In controlled owned runtime scenarios, real faults report verified file/line and distinguish script faults from native faults with script callsites | pending runtime scope |
| G4 | E integrates Pascal lines; older reports re-resolve only when required identities match | planned |
| G5 | Installable package, build/report docs, measured overhead, and agreed operational limits verified | planned |

`G1`/`G2` do not imply end-user readiness. A working minidump or last debug hook
without a proven code map does not close `G3`. Supported precision scope must be
listed explicitly: script types, compilation modes, and known gaps.

For `G3`, prepare expected results in advance and test at least:

- AV directly inside script code, nested calls, and native API calls from script;
- read, write, and execute faults, plus another supported exception type;
- multiple files/includes and mod overrides, exact text and line numbers;
- recompilation, unloading, and address reuse;
- an exception normally caught by the game, and a secondary fault during report
  generation;
- multithreading, corrupted stacks, and helper code with no source position;
- mismatched EXE/source/map, truncated journals, and offline resolution;
- disabled diagnostics, compilation time, memory overhead, and frame time with
  diagnostics enabled.

Runtime is not launched during static phases. Future runs use only owned PIDs
and a full owned asset snapshot with isolated mods/config/profile. Overhead
thresholds are pinned before closing `G5`; they are not yet measured.

## Parallel Git Workflow and Shared Claims

This workflow uses the `take`, `block`, `submit`, and `accept` commands from the
[shared board guide](DIAGNOSTICS_COORDINATION.md). The coordinator and second
agent exchange state through the service remote branch and exchange code via
local fetch/bundle. Separate native VA claims remain mandatory.

Operational rules are defined by [AGENTS.md](../AGENTS.md), the
[recovery skill](../.agents/skills/cossacks-recovery/SKILL.md), and
[CONTRIBUTING.md](../CONTRIBUTING.md). Each agent works in its own clone with
its own setup and local branch `work/FG/diagnostics-<package>`. Working branches
are not published to GitHub and do not open PRs.

1. The integrator transfers the plan and tooling commit via local fetch or
   bundle. The shared board pins the base; implementers reserve assigned tasks
   with `take`. After `G0`, implementers fetch the same contract commit and
   fixture schemas.
2. Before expensive work, each agent runs `sync` and `status`, checks `catalog`,
   and inspects the remote accepted ledger. Take real VA/range claims for new
   native bodies and an explicit coordinated resource claim for shared resources
   or changes to an accepted API. A resource claim never substitutes for
   ownership of new native intervals. Previously accepted bodies are reused,
   never claimed as new recovery.
3. Expensive analysis and compilation run under guarded `run`. Out-of-scope
   dependencies are handed off to their owner instead of editing their files in
   parallel. Any newly discovered conflict is reported to the integrator
   immediately.
4. Each agent delivers a local commit containing proofs/tests for its scope. The
   integrator fetches it from the clone or bundle, verifies contract, file, and
   native-interval compatibility before merging, and resolves normal conflicts
   explicitly without `reset`/`stash`/`force-push`.
5. The integrator maintains shared manifests, the ledger, build wiring,
   `PROGRESS`, and history. Experimental working manifests are allowed inside
   clones; the integrator installs the merged version. Fresh proofs apply to the
   actually installed sources rather than a discarded pre-conflict draft.
6. If a later directive includes publication, one integrator acquires
   `main-publication-window`, merges ready batches into local `main`, runs the
   required aggregate checkpoint, and executes guarded publish. Worker agents do
   not run a whole-EXE build on every commit. Accepted VA claims close via
   `finish`; incomplete or cancelled ones close via `release` with a reason.

Commands from your own clone after fetching the target local branch:

```powershell
python tools/recovery.py sync
python tools/recovery.py status
python tools/recovery.py catalog --va NATIVE_HEX_VA
# Choose a non-overlapping scope; replace placeholders with actual values.
python tools/diagnostics_workflow.py take A0 --actor ACTOR
# New native bodies separately require matching --va or --range claims.
python tools/diagnostics_workflow.py run A0 -- python PATH_TO_PACKAGE_VERIFIER
python tools/diagnostics_workflow.py renew A0 --note "Research continuing"
```

Example of fetching a local result into the integrator's clone without pushing a
branch:

```powershell
git fetch <path-to-agent-clone> work/FG/diagnostics-source
# Record the SHA from FETCH_HEAD; integrate only a verified, agreed commit.
```

Implementers do not share a writable Ghidra database, build output, or cache
without a supported lock mechanism. Shared immutable inputs may be read freely.
When changing a shared contract, the integrator bumps its version, lists
affected packages, and communicates the new commit; agents do not silently work
around incompatibilities.

## Two Distinct Change Types and Verification

**Exact recovery of native bodies** follows the existing baseline protocol:
fresh Pascal/MAP, full CFG, ABI/relocation/replay, ownership, and duplicate
credit prevention. Frozen inputs and checkers stay untouched. The aggregate
byte-exact EXE is verified per merged batch per `CONTRIBUTING.md`, not per
individual function.

**Adding diagnostics** intentionally alters behavior and sometimes machine code.
It uses a separate versioned project/build route with explicit dependencies, an
allowlist of permitted modifications, ABI/lifecycle checks, and source-edit or
runtime evidence. Never weaken an existing exact checker or represent a modified
EXE as byte-exact. During `G0`, the integrator defines the verification path and,
before any future publication, aligns it with the active guard — the fast exact
workflow alone does not certify a modified EXE. Changes to shared tooling
require validating all affected obligations.

Separate recovery commits from instrumentation commits. New diagnostic code does
not increase the baseline recovered-source byte counter. Unchanged legacy suites
are not re-run without concrete cause. Documentation-only edits to this plan
require verifying text and links rather than building an EXE or launching the
game.

## Agent Assignment and Handoff Template

```text
Package: A / B / C / D / E.
Shared base commit: <SHA>. Contract commit/version: <SHA/version>.
Own clone and local branch: <path>, work/FG/diagnostics-<package>.
Authorized stage: <static analysis / implementation / separately authorized runtime>.
Deliverable: <specific artifacts and acceptance criteria from the relevant section>.
Write zone: <assigned directories and agreed existing files>.
Native scope and claims: <VA/ranges/resources; check remote before starting>.
Hand off shared files and other packages to the integrator.
Do not push working branches or main; do not run an aggregate checkpoint on every commit.
Do not launch the game, DLLs, or runtime fixtures under a static assignment.
Deliver commit SHA, verification commands, proofs, remaining native boundaries,
untested scenarios, and exact dependencies on other packages.
```

The live assignment table lives only on the shared board. On the board, research
for A/B is split into `A0`/`B0`, the contract is `G0`, and overall static
integration is `I`. Integrator role `I` in the package table above is not
identical to task `I`: the integrator role spans the entire effort. Gate
readiness `G1`–`G5` is assessed separately from task statuses, and accepting task
`I` does not imply passing runtime gate `G3`.

## Technical References

- [VEH and ordering relative to unwinding](https://learn.microsoft.com/en-us/windows/win32/debug/vectored-exception-handling).
- [`EXCEPTION_RECORD` and access-violation types](https://learn.microsoft.com/en-us/windows/win32/api/winnt/ns-winnt-exception_record).
- [`MiniDumpWriteDump` and crash-path write limitations](https://learn.microsoft.com/en-us/windows/win32/api/minidumpapiset/nf-minidumpapiset-minidumpwritedump).
- [Delphi 7 reference sources](../decomp/reference/delphi7/README.md): inspect
  existing RTL/VCL units first; do not edit the reference snapshot.
