# Script and Engine Error Diagnostics Roadmap

Date: November 16, 2026. Planning baseline: local `main`,
`892ef0d79b6e4aad2c7d9f282712d2004270ad67`.
Plan branch: `work/FG/script-error-diagnostics-roadmap`.

Goal: an end-user diagnostic build of Cossacks 3 that preserves the source
script execution site on error—file, line, column where possible, text, and
call stack. Secondary priority: analogous mapping to recovered `.pas` sources,
including later re-symbolization of saved reports as new proven mappings land
for the same machine-code build.

Errors in `.local/error-samples.txt` serve as message-format examples.
Debugging specific crashes or fixing their root causes is out of scope for this
stage, and real user dumps are not required to begin implementation.

Work packages below initially carry status **planned**. Under a subsequent
directive, [shared diagnostics coordination](../../../docs/DIAGNOSTICS_COORDINATION.md)
was added: active owners, claims, dependencies, and handoffs are read via
`tools/diagnostics_workflow.py status`, not from the static plan table.
The plan itself launches no agents, game, DLLs, or runtime fixtures and does not
authorize product release. Under a follow-up directive on November 17, the user
authorized runtime execution in an owned vanilla snapshot and required excluding Steam.

Current continuation: [runtime without Steam](../../diagnostics/native/RUNTIME.md)
and [handoff to another PC](../../diagnostics/CONTINUE.md). In a 300-second test,
the window appeared after 142 seconds and 42 compilations completed; no Steam
DLLs loaded. Live fault → file/line remains pending. Ghidra is not needed for
the immediate runtime stage; reducing diagnostic overhead belongs to follow-up work.

Prior static checkpoint on November 17: [built EXE/DLL candidate](../../diagnostics/native/README.md)
with 41 native hooks, VEH, binary journal, and conversion into G0/D. Synthetic
journals yielded script file/line/token at anchor precision; for 26 accepted
Pascal bodies, 122 D7 MAP line ranges were added after fresh exact proof.
12 new tests and 55 host compatibility checks passed. Neither game nor DLL ran;
G3 remains pending. Public G0 DLL exports and full expression-origin precision
remain open; internal candidate transport is not represented as a finished G0 API.

## Baseline

- [Diagnostics guide](../../recovered/pascal-script-diagnostics/README.md):
  26 installed Pascal bodies, 1,581 indexed bytes and 88 bytes outside the old
  index. Recovered portions of token coordinates, source storage, debugger
  interface registration, filename-marker handling, and symbol-to-address linking.
  This preserves original behavior rather than delivering finished diagnostics.
- [Proof and mechanism study](../script-diagnostics-20261116/README.md):
  no complete reverse PC → file/line map, stack walker, or verified end-user
  crash handler exists yet. Deferred emitters/bridges must not be declared
  accepted or have their frozen proofs rewritten.
- [Compiler investigation](../script-engine-20261025/README.md):
  the `ds`/`TDS` family generates x86 code. Full sources and provenance of this
  exact compiler are not established; swapping in modern DWScript is out of scope.
- Static check of `C:\cos-united\rengame\cossacks.exe` matched baseline SHA-256
  `1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
  The install directory is read-only source; future runs use a full owned
  snapshot per [CONTRIBUTING.md](../../../CONTRIBUTING.md).

The main project is `decomp/recovered`; `decompiled` is reference pseudocode.
Full game recovery is not a prerequisite. Project counters and module stages
remain in [PROGRESS.md](../../../PROGRESS.md).

## Target Architecture

The preferred design to validate is a diagnostic DLL plus explicit hook points
in a modified EXE/compiler. The DLL receives source, code, and lifetime data,
captures exceptions, and emits report payloads. The final attachment strategy is
chosen at G0 based on ABI and build constraints. A DLL-only design is permissible
only if required hooks for the specific EXE are proven; a library lacking
compiler access cannot conjure a missing line map.

```text
Script and mod files
  → loader: source file ↔ merged-text slice
  → compiler: source position ↔ final instruction range
  → registry: address range + compilation generation ID
                                                   ↓
Exception → original registers, PC, and stack → persisted event
                                                   ↓
Pascal build archive → final EXE map → offline report resolver
                                                   ↓
File/line/text, fault site, calling script, stack, precision limits
```

Fault location and root cause are distinct. When an AV occurs inside native API,
the report displays native PC and known calling script separately. A program's
lexical parent is not a stack frame. The last debug hook must not be presented
as the exact faulting line; multiple expressions on one line may require column
or source-span data. For glue code, prologues, and unmapped regions, an explicit
"no exact source position" result is permitted.

## Shared Contracts Before Independent Implementation

The integrator publishes a versioned G0 contract and minimal synthetic fixtures
for all contributors. Record names below are planned designs, not an existing
ABI. Formats contain no live Delphi objects or managed-string pointers; crossing
the DLL boundary requires explicit sizes, encodings, calling convention, memory
ownership, and lifetime rules.

| Record | Required fields |
| --- | --- |
| `BuildIdentity` | Final EXE SHA-256, architecture, schema version, symbol-bundle ID, diagnostic DLL version; loaded-module hashes as needed |
| `SourceFile` | Unique ID, logical path, actual origin/mod, raw-byte hash, encoding, and access to exact text; absolute user path optional |
| `SourceSpan` | Merged-text span → source file/span; rules for CRLF/LF, injected lines, and nested includes; explicit column units and index base |
| `CodeGeneration` | Session ID, generation ID, owning program, base, allocated size and separately executable code length, create/replace/retire events |
| `CodeSpan` | Half-open final offset range `[start,end)`, function, `SourceSpan` or explicit absence reason; cross-generation links prohibited |
| `FaultEvent` | Event/thread ID, raw `EXCEPTION_RECORD` and `CONTEXT` in serializable form, fault PC, access kind, fault address, stack, modules, and registry snapshot version |
| `ResolvedFrame` | Raw PC, unwind method, module/RVA or generation/offset, function, position, and precision grade: `exact` / `callsite` / `last-observed` / `symbol-only` / `unknown` |

Fault PC and return address have different semantics: converting a return
address to the calling instruction requires verification rather than blindly
subtracting one byte. Address arithmetic overflow, ambiguous spans, and hash
mismatches must explicitly refuse exact resolution instead of picking a nearby line.

Maps and sources must survive process termination. Registering a generation
persists a consistent bundle or recoverable journal; a truncated tail record
after a crash must be recognized as incomplete. Address reuse never replaces
`generation ID`. Concurrent execution and retirement require immutable snapshots
and deferred reclamation so the fault handler never acquires an ordinary blocking lock.

## Work Packages and Ownership

`decomp/diagnostics/*` and `decomp/experiments/diagnostics-*` below are proposed
new implementation and verification locations; the integrator confirms placement
relative to the active build before creation. Listed VAs are initial research
pointers, not granted claims or proof of range availability.

| Package | Role owner and write zone | Work and deliverable | Dependency |
| --- | --- | --- | --- |
| I | Integrator: `decomp/diagnostics/contracts/`, build, overall plan | G0 contracts, attachment mode, merging outputs, unified final bundle | Starts first |
| A | Source agent: `decomp/diagnostics/source/`, `decomp/experiments/diagnostics-source/` | File/mod loader and merged-text map; exact source snapshot and coordinate translation | Implementation after G0 |
| B | Compiler agent: `decomp/diagnostics/code/`, `decomp/experiments/diagnostics-code/` | Instruction coordinates → final ranges; generation lifecycle, debug hook integration | After G0; synthetic `SourceSpan` avoids blocking on A |
| C | Capture agent: `decomp/diagnostics/capture/`, `decomp/experiments/diagnostics-capture/` | Early capture, handled/fatal policy, event persistence, out-of-process dump helper, minimal UI | After G0; works against test B registry |
| D | Resolver agent: `decomp/diagnostics/resolve/`, `decomp/experiments/diagnostics-resolve/` | Offline resolver and report, mixed stack, precision and incompatible-version checks | After G0 on synthetic inputs; then A/B/C |
| E | Pascal agent: `decomp/diagnostics/pascal/`, `decomp/experiments/diagnostics-pascal/` | Compile-time lines → actually installed EXE addresses; symbol archive and late re-symbolization | After G0; may follow initial script result |

With four concurrent agents: integrator + A/B/C in wave 1; freed workers take
D/E in wave 2. Fewer slots preserve package boundaries and only change schedule.
Neither D nor E needs to wait for all implementations to design formats and
prepare synthetic fixtures.

### A — File and Source Text Map

Investigate loader `007089B8`, marker consumers `00709724`, `00709800`,
`007098A8`, attachment `0051F804`, and actual text normalization. Establish mod
file resolution, include order, repeated includes, and returning to the outer
file after nested includes; `//#include<...>` markers alone do not prove full semantics.

Deliverable: exact provenance map, hashed source set, and raw vs. display
coordinate convention. Test first/last line, empty file, CRLF/LF, non-ASCII,
duplicate filenames across mods, and text resembling marker syntax. Version
mismatch must never yield a bogus snippet.

### B — Machine Ranges and Lifetimes

Investigate `EmitLocation` (`00534988`), emitter `0052AD2C`, encoder `0052DA48`,
relocation `0052DE34`, `RecordSymbol` (`0052E3E4`), `Finish` (`0052E2F0`),
`Link` (`0052E7BC`), and installer `0051F8A8`. Establish actual free, replace,
and failed-compilation paths without guessing addresses in advance.

Coordinates must survive instruction resizing and branch resolution to reach
final offsets. Recording function symbols does not replace `CodeSpan`. Distinguish
buffer capacity from encoded length; do not attribute spare padding to the last
statement. Handle nested programs, generated helpers, merged instructions, and
sourceless regions.

Debug bridges `0051D010`, `0051D0C4`, `0051D174` and watcher `0051B6FC` belong
to B. C consumes agreed events rather than editing these bodies in parallel. Do
not clobber an existing `IDSDebugger` receiver: inspect compatibility and design
fan-out explicitly if needed. Enter/leave journals are per-thread; exceptions and
re-entrancy must not leave stale frames.

Deliverable: final code map, generation registry, proven lifecycle, and
separately labeled last-observed context. Tests cover address reuse,
unload/recompile, failed compile, overlaps, interval endpoints, and map gaps
without snapping to neighboring lines.

### C — Exception Capture and Report Delivery

Investigate early Windows VEH and downstream Delphi/VCL handling. Preserve the
original context prior to unwinding, distinguishing read/write/execute via
`EXCEPTION_RECORD` rather than parsing legacy AV message text.

VEH observes handled exceptions as well. Define correlation with subsequent
fatal/report events, deduplication, and rate limiting without altering exception
handling absent an explicit contract. An unhandled-exception filter alone misses
faults caught by the game's window loop. Never arbitrarily resume after AV or
skip the faulting instruction to keep the game running.

The handler uses preallocated bounded memory, re-entrancy guards, and a minimal
crash path. Move symbolization, UI, and heavy dump writing out of the damaged
thread—preferably to an out-of-process helper. Pin DLL load order, readiness
before first compilation, bitness, version compatibility, disable switch, and
shutdown.

Deliverable: event bundle with consistent map, required dump memory list
(including dynamic code), behavior when helper is absent or stack is corrupted.
Report submission is user-initiated; no auto-upload. Because dumps may contain
user data, separate them from the compact report behind clear product settings.

### D — Resolver and Stack Unwinding

Implement offline reading of events and maps, reporting fault site, script
callsite, and last-observed context separately. Preserve raw inputs so
re-symbolization never destroys the original report, and emit resolver version.

For x86, study prologues/epilogues, optimized functions, script/native
boundaries, and initial `CONTEXT`. Simple EBP chains do not guarantee complete
stacks. Mark heuristic frames as guesses and surface stack corruption or
truncation explicitly. Locals and arguments are follow-up work after layout
proofs; arbitrary object dereferencing on the crash path is forbidden.

Deliverable: machine-readable report and human-readable view with file, line,
and text, operating without an installed game. Unknown PC, mismatched build,
missing source snapshot, and corrupted bundles must produce clear partial results.

### E — Recovered Pascal Line Info

Investigate extracting line info from pinned Delphi compilation and carrying it
through the actual linker into the final EXE. Intermediate carrier MAPs are
insufficient. If debug options alter machine code, the map must match that
specific diagnostic build rather than an older baseline.

Deliverable: symbol bundle with EXE hash, source hashes, and proven ranges.
Later-recovered Pascal may re-symbolize an older report only after verifying
machine-code identity against the older build. Original GSC line numbers are
never claimed from reconstructed text.

## Integration Gates and Exit Criteria

| Gate | Deliverable and completion criterion | Status |
| --- | --- | --- |
| G0 | Versioned schemas, ABI/ownership, attachment mode, package boundaries, sample payloads, and change protocol approved by integrator | accepted: `28dff718`; see `decomp/diagnostics/contracts/` |
| G1 | A/B/C/D exchange synthetic payloads; native boundary schema and targeted recovery proofs where code is recovered | Host A/B/C/D chain verified; A/B/C native adapters and I acceptance pending. [Checkpoint](../../diagnostics/README.md) |
| G2 | Separate diagnostic build produced; file and final-code maps saved, capture wired; static checks and build pass | planned |
| G3 | Controlled owned runtime scenarios produce verified file/line for live faults and distinguish script fault from native fault with script callsite | pending runtime scope |
| G4 | E wires Pascal lines; old reports re-symbolize only when required identities match | planned |
| G5 | Installable bundle, build/report docs, measured overhead, and agreed operational limits verified | planned |

G1/G2 do not imply end-user readiness. A working dump or last-hook trace without
a proven map does not close G3. Supported precision scope is enumerated
explicitly: script types, compilation modes, and known gaps.

For G3, define expected outputs upfront and verify at minimum:

- AV directly in script code, nested calls, and native API called from script;
- read, write, and execute faults plus another supported exception type;
- multiple files/includes and mod override, exact text and line numbers;
- recompilation, unloading, and address reuse;
- exceptions caught normally by the game, and secondary faults during reporting;
- multithreading, corrupted stack, and sourceless glue code;
- EXE/source/map mismatch, truncated journal, and offline resolution;
- disabled diagnostics, plus compile time, memory, and frame time when enabled.

No runtime executes at this planning stage. Future tests use only owned PIDs and
full owned asset snapshots with isolated mods/config/profile. Overhead thresholds
are pinned before declaring G5 done and are not yet measured.

## Parallel Git Workflow and Shared Claims

This workflow uses `take`, `block`, `submit`, and `accept` from the
[shared board guide](../../../docs/DIAGNOSTICS_COORDINATION.md). Coordinator and
agents share state via the coordination remote branch and exchange code via
local fetch/bundle. Separate native claims remain mandatory.

Operating rules are set by [AGENTS.md](../../../AGENTS.md),
[recovery skill](../../../.agents/skills/cossacks-recovery/SKILL.md), and
[CONTRIBUTING.md](../../../CONTRIBUTING.md). Each agent works in its own clone
with its own setup and local branch `work/FG/diagnostics-<package>`.
Working branches are never pushed to GitHub and no PRs are opened for them.

1. Integrator distributes the plan and tool commit via local fetch or bundle.
   The shared board pins the base; workers claim assigned tasks via `take`.
   After G0, workers pull the same contract commit and sample schemas.
2. Before expensive work, everyone runs `sync` and `status`, checking the
   catalog and remote accepted ledger. Acquire real VA/range claims for new
   bodies and separate agreed resource claims for shared resources or accepted
   API changes. A resource claim never substitutes for ownership of new native
   intervals. Already-accepted bodies are reused, not re-claimed as new recovery.
3. Run expensive analysis/compilation via guarded `run`. Hand off dependencies
   outside your package to their owner without editing their files in parallel;
   escalate conflicts immediately to the integrator.
4. Submit a local commit with proofs/checks for your scope. The integrator pulls
   it via local fetch or bundle, verifies contract/file/interval compatibility,
   and resolves merge conflicts explicitly without reset/stash/force-push.
5. Integrator owns shared manifest, ledger, build wiring, PROGRESS, and history.
   Experimental manifests are fine in worker clones; the integrator installs the
   final merged version. Fresh proofs must cover the actually installed sources,
   not a discarded pre-conflict draft.
6. When a later directive authorizes publication: one integrator acquires
   `main-publication-window`, merges ready batches into local `main`, runs the
   required combined checkpoint, and performs guarded publish. Worker agents do
   not build the full EXE on every commit. Finish accepted VA claims via
   `finish`; release unfinished/cancelled ones via `release` with a reason.

Commands from your clone after fetching the local branch:

```powershell
python tools/recovery.py sync
python tools/recovery.py status
python tools/recovery.py catalog --va NATIVE_HEX_VA
# Choose disjoint scope; replace placeholders with real values.
python tools/diagnostics_workflow.py take A0 --actor ACTOR
# New native bodies separately require corresponding --va or --range claims.
python tools/diagnostics_workflow.py run A0 -- python PATH_TO_PACKAGE_VERIFIER
python tools/diagnostics_workflow.py renew A0 --note "Investigation ongoing"
```

Example local handoff to integrator without pushing a branch:

```powershell
git fetch C:/path/to/agent-clone work/FG/diagnostics-source
# Record SHA from FETCH_HEAD; integrate only a verified, agreed commit.
```

Workers never share writable Ghidra databases, build outputs, or caches without
a supported locking mechanism; immutable shared inputs may be read. When a
shared contract changes, the integrator bumps its version, lists affected
packages, and announces the new commit; agents never silently patch around
incompatibilities.

## Two Distinct Change Classes and Verification

**Exact recovery of native bodies** follows the existing baseline protocol:
fresh Pascal/MAP, full CFG, ABI/relocation/replay, ownership, and zero
double-counting. Frozen inputs and checkers stay intact. Full byte-exact EXE
verification runs per combined batch per current `CONTRIBUTING`, not per function.

**Adding diagnostics** intentionally changes behavior and sometimes machine
code. It gets a separate versioned project/build route, dependencies, explicit
allowlist of changes, ABI/lifecycle checks, and source-edit/runtime evidence.
Never weaken the exact checker or represent a modified EXE as byte-exact. At G0,
the integrator defines the validation path and aligns it with the guard prior to
any future publication: the fast exact workflow alone does not certify a
modified EXE. Modifying shared tools requires checking all impacted obligations.

Separate recovery commits from instrumentation commits. New diagnostic code does
not increment the baseline recovered-source byte counter. Unchanged legacy suites
are not rerun without reason. Pure edits to this plan require checking text and
links, not building the EXE or launching the game.

## Agent Tasking and Handoff Template

```text
Package: A / B / C / D / E.
Shared base commit: <SHA>. Contract commit/version: <SHA/version>.
Own clone and local branch: <path>, work/FG/diagnostics-<package>.
Authorized stage: <static analysis / implementation / separately authorized runtime>.
Deliverable: <specific artifacts and exit criteria from the matching section>.
Write zone: <assigned directories and agreed existing files>.
Native scope and claims: <VA/ranges/resources; check remote before working>.
Hand off shared files and foreign packages to integrator.
Do not push working branch or main; do not run full checkpoint per commit.
Do not launch game, DLLs, or runtime fixtures during a static assignment.
Deliver commit SHA, verification commands, proofs, remaining native boundaries,
untested scenarios, and exact dependencies on other packages.
```

The live assignment table exists only on the shared board, where A/B research is
tracked as `A0`/`B0`, the contract as `G0`, and static integration as `I`. The
integrator role `I` in the table above is ongoing rather than identical to task
`I`. Gate readiness G1–G5 is tracked separately from task statuses, and accepting
task `I` does not mean runtime gate G3 has passed.

## Technical References

- [VEH and ordering relative to unwinding](https://learn.microsoft.com/en-us/windows/win32/debug/vectored-exception-handling).
- [EXCEPTION_RECORD and access violation kinds](https://learn.microsoft.com/en-us/windows/win32/api/winnt/ns-winnt-exception_record).
- [MiniDumpWriteDump and crash-time limitations](https://learn.microsoft.com/en-us/windows/win32/api/minidumpapiset/nf-minidumpapiset-minidumpwritedump).
- [Delphi 7 reference sources](../../reference/delphi7/README.md): inspect
  available RTL/VCL units first; do not edit the reference snapshot.
