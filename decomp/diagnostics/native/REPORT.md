# Static Checkpoint — November 17, 2026

Result: a standalone buildable EXE/DLL candidate with real native hooks and offline
decoding of its transport. The installed game, baseline, recovered manifest, accepted
ledger, and `main` were untouched. Neither the EXE nor the DLL was executed.

| Check | Result |
| --- | --- |
| x86 MSVC /W4 /WX, DLL exports, PE sections/import/bootstrap | PASS |
| 41 hook sites: baseline SHA, instructions, boundaries, no stolen-relative/relocation operands | PASS |
| Original on-disk EXE sections preserved byte-for-byte | PASS |
| x86 CONTEXT/fault transport layout, compile-time assertions | PASS |
| Compiled VEH: direct-call allowlist, all 3 exits CONTINUE_SEARCH | PASS |
| Native transport → G0 → script filename/line/token, synthetic input | PASS |
| Host/static suite of the new adapter | 12 PASS |
| Existing G0/A/B/C/D host suites | 10 + 10 + 7 + 10 + 18 PASS |
| Fresh Pascal/MAP/CFG/relocation/replay of previously accepted bodies | 26 MATCH / 1669 bytes |
| Transfer of D7 line assignments into native map | 122 spans / 26 functions |
| Additional SetCommand/AppendCommand recovery drafts | 2 DEFERRED; 0 installed |
| Loading diagnostic EXE/DLL, game behavior, real script/engine fault | **NOT RUN** |
| Performance, concurrent compilations, stack-exhaustion exceptions, crash persistence | **NOT RUN** |
| Full G0 DLL API / exact expression provenance / all recovered Pascal modules | **NOT COMPLETE** |

Hashes of the specific EXE/DLL, compiler, and build sources — [static-build.json](static-build.json).
Audit bound to the SHA of the same DLL: [callback-audit.json](callback-audit.json).
Source archive and Pascal map: [pascal-lines.json](pascal-lines.json).
Unsuccessful recovery attempts are saved in [copies-deferred.json](copies-deferred.json).

The script line is currently a statement anchor, not a proved exact instruction of a
complex expression. The native `.pas` map contains lines of the current recovered source
and excludes runtime-overwritten hook intervals. Behavior of the `.bind`/Steam entry
with modified imports remains the first runtime question.

The next required step is an authorized launch of this pair in an owned asset snapshot
verifying loader/compiler observations and a controlled fault. The user instructed
working up to this boundary; it has been reached and no launch was executed. Acceptance
of A/B/C/E/I and end-user readiness are not claimed.
