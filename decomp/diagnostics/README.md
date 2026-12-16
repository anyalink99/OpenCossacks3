# Script and Native Error Diagnostics

Current checkpoint: November 17, 2026. All further tasks are led by coordinator
`FG-coordinator`; handoff to another PC is prepared via [CONTINUE.md](CONTINUE.md).
The user deactivated the second implementer and transferred their A -> C track to the
coordinator. Their A0 research has already been received via bundle, verified, and
accepted; no further manual file transfers are required.

**The EXE/DLL candidate was launched for the first time in a Steam-free test copy;
the menu and exact line of a real exception have not yet been verified.**
The [native integration](native/README.md) contains 41 loader/compiler hooks, VEH,
observation archiving, and offline report conversion. For scripts this is a statement
anchor, not a proved sub-expression operation. For 26 already accepted Pascal bodies,
122 D7 MAP line ranges were extracted. The user authorized runtime tests; the engine
starts and script loading and compilation are observed. Testbed status, checks, and
limitations — [native/RUNTIME.md](native/RUNTIME.md).
The user authorized publishing branch `work/FG/script-error-diagnostics-roadmap` to
continue on another computer. Transfer and role adoption are described in
[CONTINUE.md](CONTINUE.md). `main` is not published by this work.

| Package | Board Status | Actual Result |
| --- | --- | --- |
| G0 | accepted | [Formats, ABI, ownership](contracts/README.md), 10 host checks |
| A0 | accepted | [Loader research](../experiments/diagnostics-source/README.md), 30 native entries; [acceptance](reviews/A0.md) with proved LF/CRLF difference in reference files |
| B0 | accepted | [Final code and lifecycle research](../experiments/diagnostics-code/README.md), bounded native witnesses |
| A | runtime pending | [Insertion map](source/README.md) and native loader/token hooks; actual tokenizer input checked against archive |
| B | runtime pending | [Generation map](code/README.md) and native command/flatten/encoder/retirement hooks; script origins currently anchor |
| C | active | [First Steam-free launch](native/RUNTIME.md), callback audit; real fault and public four G0 exports still pending |
| D | accepted | [Offline resolver](resolve/README.md), 18 host checks, JSON/text, script fault/callsite/last-observed separated |
| I | planned | Not closed: dependencies A/B/C are not yet accepted as completed |
| E | runtime pending | 26 accepted Pascal bodies, 1669 bytes, 122 line ranges; other native addresses currently module/RVA |

The table reflects checkpoint artifacts; runtime pending does not mean package
acceptance. On `handoff`, incomplete A/B/C return to `planned` for the new owner;
this does not delete results. Current statuses and open handoff are on the board.

The end-to-end synthetic case in `capture/verify.py` traverses the full path: source
bytes and observed insertion A -> final map/generation B -> event capture C -> archive
read and exact file/line/text D. This verifies component compatibility, not capture of
a real game exception.

## Continuing the Native Stage

Current build path, results, and runtime boundary — [native/README.md](native/README.md).
13 host/static checks of the native adapter passed after disabling Steam startup.
In the previous static checkpoint: 55 A/B/C/D/G0 compatibility checks and a fresh
strict Pascal/MAP/CFG/replay for the 26 bodies passed. Source recovery credit was not
incremented. Two additional Pascal attempts remained deferred.

The subsystem completeness requirements are preserved below; having a candidate does
not close them automatically:

1. A: wire observations of the selected stream and `007089B8` insertions, verify match
   against actual compiler input bytes. Do not emulate unknown callback/mod precedence.
   Keep inline source without parser provenance as unknown.
2. B: preserve Token +04 at the established 24 parser callsites; propagate origin
   through command creation/copying/flattening. Capture `Position` around encoder,
   bytes after relocation, and registration/retirement before deallocation. Coordinate
   atomic snapshot and sequence with C. Copy debugger watcher only inside the callback,
   preserving the prior receiver; this is a separate last-observed channel.
3. C: implement the VEH adapter and specific Delphi/game report path with protection
   against nested faults and reading corrupted pointers. Internal CoreCapture requires
   already accessible memory and does not solve this. Finish G0 DLL API, loading before
   compilations, helper transport, and observable event loss.
4. After completing native parts A/B/C, accept the packages, take I, and build a
   separate diagnostic EXE/DLL with a verifiable build path. Do not weaken baseline
   checkers. Source-edit/runtime scenarios remain pending until those checks are run.

Unmodified recovered-project sources, the installed game, frozen proofs, and source
credit were not modified. During the work upstream advanced to `a4b1f2ae`; it was
integrated into the working branch without conflicts. The first run of A was stopped by
the `stale_base` guard; after integration checks passed. The historical failure was not
recorded as a passing test.

Overall plan: [roadmap](../../docs/SCRIPT_ERROR_DIAGNOSTICS_ROADMAP.md).
Board: `python tools/diagnostics_workflow.py status`.
