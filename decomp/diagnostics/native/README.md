# Hooking into the Real EXE: Diagnostic Candidate

November 17, 2026. This implements a separate diagnostic build path:
`cossacks-diagnostics.exe` + `c3diagnostics.dll`. Following user authorization, initial
launches were executed in a full test copy of the game. By default, the build starts
the engine directly without Steam startup; Steam DLLs are excluded from the testbed.
Results and reproduction — [RUNTIME.md](RUNTIME.md). The menu and a real exception line
have not yet been verified; this is a candidate, not a finished user release.

## What Is Hooked

- Loader: hooking `LStrCatN` at `00708AAB` records the seven actual parts of the
  concatenated text, including the logical name and bytes read from the file.
  Content is not re-read from disk during error analysis. An inline prefix without
  proved file provenance stays `synthetic`. Physical source from mod/archive is not
  yet resolved; logical name and actual bytes are preserved.
- Compiler: entry/exit at `00534F30`, actual `SetSource` at `00535221`, 24
  `EmitLocation` calls, `SetCommand`, command transfer during flatten, encoder
  start/end, relocation completion, and program buffer replacement. The map uses actual
  `Position`, not allocation capacity. Address reuse is separated by a new generation;
  the old buffer is retired before deallocation.
- Exceptions: a dedicated VEH saves the original x86 CONTEXT, exception parameters,
  and up to 16 KiB of accessible stack into a pre-created memory-mapped file.
  16 slots hold the latest hardware exceptions; overwrites/losses are counted.
  The handler always returns `EXCEPTION_CONTINUE_SEARCH`. AV suppression code from the
  existing `c3patch` is not used. Game exceptions are neither fixed nor hidden, and EIP
  is untouched. This is first-chance capture, not proof of a fatal crash.
- Offline: `decode.py` verifies record checksums, tokenizer input, encoder ordering,
  generations, and build hash; converts transport to G0 and invokes D. A partial/lost
  journal disables script bindings instead of guessing. JSON contains registers and raw
  CONTEXT/stack; text output shows file, line, source excerpt, and confidence level.
  The EBP stack remains heuristic.
- Pascal: `pascal_map.py` freshly compiles and verifies 26 already accepted bodies
  (1669 bytes) with the unchanged strict checker, then maps 122 D7 MAP line ranges onto
  native addresses. These are lines of the **recovered** `.pas` files, not the original
  developer source. Remaining native addresses currently get module/RVA.

Script locations store a **statement anchor (`anchor`)**, not a proved exact
sub-operation of a complex expression. D therefore emits `symbol-only` with `source`
and reason `Approximate source anchor`. Utility commands without origin stay `unknown`.
This result must not be renamed to `exact` after a single successful run. Real
statement boundaries must be verified and expression-to-command provenance separately
recovered for higher precision.

## Build and Non-Execution Checks

Requires x86 MSVC Build Tools with Windows SDK; `C3_DIAGNOSTICS_VCVARS32` may point to
its `vcvars32.bat`. Pinned D7 and recovery Python are also used. First obtain/check
claims via `tools/diagnostics_workflow.py status`.

```powershell
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py run E -- python decomp/diagnostics/native/pascal_map.py
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py run C -- python decomp/diagnostics/native/build.py
& .local/recovery-venv/Scripts/python.exe decomp/diagnostics/native/audit.py
& .local/recovery-venv/Scripts/python.exe decomp/diagnostics/native/verify.py
```

Current `build.py` outputs live in `.local/diagnostics-native/no-steam/`: EXE, DLL, MAP,
`static-build.json`, `callback-audit.json`. Historical outputs, including
`pascal-lines.json`, are in `.local/diagnostics-native/`. Git stores sources and
verifiable checkpoint reports; executable outputs are reproduced locally. The baseline
EXE, installed game, recovered manifest, and ledger are untouched.

A new EXE section adds the DLL import and entry stub. Original on-disk sections are
preserved byte-for-byte. Bootstrap invokes initialization outside `DllMain`, then the
Delphi entry (or the old entry point in the comparative Steam variant); on
initialization failure it exits with a non-zero code. Only preferred base `00400000` is
used: the diagnostic EXE is marked fixed-base. This is an intentional constraint of the
experimental build. All 41 hook sites are checked against the full baseline SHA at build
time and expected bytes before installation. CALL thunks preserve Delphi stack cleanup;
only two verified register-only calls (encoder/relocator) receive an after-probe. All
others use a tail jump. Registers, flags, x87/SSE, and `LastError` are preserved.
Runtime transparency is not yet proved.

`audit.py` inspects the compiled callback: allowed direct dependencies and
`CONTINUE_SEARCH` on every return path. This is a bounded audit, not a full formal
verification of C++/WinAPI and not a runtime check.

## Format and Compatibility

`journal.h` is version 1 of the internal binary transport. `journal.bin` stores
observation sequences with CRC32; `faults.bin` stores fixed snapshots. The exception
handler performs no heap/JSON/disk writes and waits on no locks. Normal compiler hooks
write to the journal, which can noticeably slow compilation. Journal limit is 1 GiB,
single string/code snapshot limit is 16 MiB. Overflow degrades precision without
altering original compiler behavior. Flushing runs on a separate thread; power-loss
durability is not promised.

The external export of this candidate is `_DiagnosticsInitialize@0`. It **is not** an
implementation of the four G0 `C3Diag*V1` exports: internal transport is converted to
G0 outside the game. The old `CaptureCore` remains an independent compile-only backend.
JSON compatibility is verified end-to-end; the public G0 DLL API remains a separate
unfinished part of C. The existing accepted G0 contract has not been rewritten.

After a future authorized run, parse a copy of the report directory after process exit
(do not read actively written files):

```powershell
& .local/recovery-venv/Scripts/python.exe decomp/diagnostics/native/decode.py PATH_TO_DIAGNOSTICS_FOLDER --output NEW_REPORT_FOLDER --encoding cp1251 --build-report .local/diagnostics-native/static-build.json --pascal-map .local/diagnostics-native/pascal-lines.json
```

Choose the encoding for the specific scripts. Default `latin-1` preserves every byte;
Windows ACP is recorded separately but is not treated as proof of mod encoding. The
report contains full saved script text; nothing is automatically transmitted externally.

## Next Verification Boundary

Below are the criteria of the initial static checkpoint; actual initial launches and
remaining checks are described in [RUNTIME.md](RUNTIME.md). Needed checks: compatibility
of entry/imports with `.bind`/Steam startup, hook installation before first compilation,
real loader/tokenizer/encoder calls, absence of control-flow changes, callback execution
on exception, and journal preservation on abnormal exit. Next: controlled script fault,
engine fault, recompilation, nested functions/branches/loops, native call from script,
and buffer reuse. This has not yet been completed.

Until these observations are completed, we cannot claim that end users already receive
the right source line. Full coverage of expression origins, include/mod paths, and stack
transitions is also not claimed. At this stage, tasks A/B/C/E and I are not declared
complete based solely on a successful build.

## Additional Recovery Attempt

`CommandCopies.pas` and `recover_copies.py` preserve an attempt at exact recovery of
two operations `00529208`/`00529268`. After initial compilation and one type correction,
both remained deferred: `body_size_differs` and `instruction_boundaries_differ`. Details
are in `copies-deferred.json`. These bodies are not installed, not used by the DLL, and
grant no source credit. Existing checkers, frozen proofs, accepted module sources, and
the source ledger were untouched.
