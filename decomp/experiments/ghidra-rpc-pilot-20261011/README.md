# Ghidra RPC → Delphi: 40-Function Pilot

Run on October 11, 2026 (Moscow). **36 of 40 function bodies passed strict comparison after Pascal compilation.** Pass 1 yielded 20 matches; two additional passes with compiler feedback reached 36. Combined rebuilding of all 36 reproduced the result. Three intentionally broken candidates were rejected.

| Group | Selected | Accepted |
|---|---:|---:|
| No branches or calls | 10 | 9 |
| Branches | 20 | 20 |
| Loops | 5 | 3 |
| Call wrappers | 5 | 4 |
| Total | 40 | 36 |

This represents **425 bytes of selected code and 367 bytes of accepted bodies**, not 90% game recovery. Actual function sizes are **8–22 bytes**. The sample intentionally targets small functions absent from current project Pascal sets: one per normalized instruction shape, shortest first, excluding FPU, SEH, indirect control flow, and image-data addresses. It was frozen in `selection.json` before seeing results and never substituted after failures.

## What Was Verified

1. Ghidra RPC fetched bytes, decompilation, CFG blocks, and outgoing references for each function. All 40 fetched bodies matched the reference EXE.
2. The agent authored Pascal hypotheses from that context and disassembly. This is tool-assisted agent work, not an autonomous neural decompiler. Sources contain no inline ASM, raw byte injection, or absolute code addresses.
3. The project's already pinned `tools/Delphi7/bin/DCC32.EXE` compiler was used with optimization and existing libraries; its hashes are verified by the standard builder.
4. Compiled body boundaries were derived independently of reference length using MAP symbol ownership and reachable CFG to all exits. The full body was compared, not a fixed-length prefix.
5. Unmodified `address_link.py` and `graph_link.py` verified instructions, boundaries, CFG, and every byte. Only proven correspondences for internal branch targets and explicitly declared `CALL` targets were permitted.

**32 bodies matched literally byte-for-byte.** For four wrappers, matching used relative `CALL` binding to the source target. Dependency stubs exist solely for compilation and **are not recovered implementations**. Calls in the output DLL jump into stubs; it is a verification artifact, not a playable game module.

Original names, object types, and Delphi declarations are not reliably recovered. Presented signatures are hypotheses that emit the required code; in particular, a match does not prove a function was a method or took those exact parameters. The decompiler occasionally infers wrong return types: for `0055602C` it shows register-part concatenation instead of a `Word` read; elsewhere it reports `void` despite a meaningful `EAX`.

## Timing and Speedup Limits

| Measurement | Result |
|---|---:|
| Initial 160 RPC requests, including CLI startup | 41.27 s |
| Compile and compare, pass 1 / 40 candidates | 1.06 s |
| Pass 2 / 20 candidates | 0.51 s |
| Pass 3 / 8 candidates, including refining one accepted ABI hypothesis | 0.33 s |
| Combined re-verification of 36 accepted candidates | 0.77 s |
| Verification of three negative examples | 0.26 s |
| From freezing selection to pass 3 (approx. by file timestamps) | 6 min 41 s |

The final figure covers preparing verification code, reading context, writing, and editing sources. It excludes initial tool setup, subsequent re-verification, and report writing; it is a single-session observation, not a reproducible model benchmark. Compiler runtime does not equal recovery time, and token spend was not instrumented.

The legacy `primitive_recovery.recognize` scored **0/40 accepted** on the same frozen sample, recognizing one candidate that failed post-compile matching; its full run took 10.14 s. That compares **coverage against a simple recognizer**, not a "same model without Ghidra RPC" control group. Therefore speedup is **not measured**, and dividing those times would be invalid.

Practical takeaway: pulling context via RPC and iterating through "Pascal → compiler → exact compare → edit" works and expands coverage. Measuring speedup requires independent comparable samples, equal time/token budgets, one model, and both RPC and non-RPC arms. Assessing full-game coverage requires larger functions, strings, methods/VMTs, FPU, SEH, and calls with complex dependencies.

## Four Unaccepted Functions

| Address | Final rejection reason |
|---|---|
| `005F9B88` | `Boolean`/`ByteBool`/`Integer` normalization emits different code; original uses `sbb`, which is also unsupported by the current boundary checker |
| `0054B434` | Linked-list search: extra register move in the Pascal candidate |
| `008D3948` | Word copy: extra `test`/different loop counter check |
| `004D5524` | Original `push edx` / `pop ecx` stack slot around the call not reproduced |

These candidates are retained with diagnostics but excluded from the accepted set; acceptance criteria were not loosened for them.

## Connection and Database Notes

Used [cellebrite-labs/ghidra-rpc](https://github.com/cellebrite-labs/ghidra-rpc/tree/5b5cb7ba4666215122718ce1ac5a1299ea3db722), revision `5b5cb7ba4666215122718ce1ac5a1299ea3db722`. The skill is installed at `C:\Users\stasi\.codex\skills\ghidra-rpc`; commands run there via `uv run ghidra-rpc`. Local headless project: `C:\re\experiments\ghidra-rpc-pilot-20261011\cossacks.gpr`, copied from the original `C:\re\projects_ro\cossacks.gpr`.

Ghidra refused to open a project whose path contained `.local`, so the database was placed outside such paths. After a daemon restart, the open-programs list was empty: `connect` explicitly opens saved `/cossacks.exe` via `load --no-analyze` and checks metadata. Re-import and full re-analysis are unnecessary.

An unused copy from the first run at `decomp/.local/ghidra-rpc-pilot-20261011/ghidra` remained on disk because an automated check blocked recursive deletion without detail. The active database lives in `C:\re\experiments`; that copy is not needed for reproduction.

Ghidra initially lacked function definitions at three addresses; `create-function` added them **only in the research copy**. At `007175B8`, the tool reported a 1-byte body although the independent index and EXE have 8 bytes; decompilation still looked plausible while the listing started at the next address with a warning. Consequently, neither Ghidra pseudocode nor Ghidra boundaries were trusted as match evidence. Initial errors and retry results are saved separately. A local issue log was written to `%TEMP%\ghidra-rpc-issues-20261011-cossacks.md`.

Metadata `compiler=borlanddelphi` identifies the family, **not the exact Delphi version**. Matches with pinned Delphi 7 demonstrate codegen compatibility for these bodies, not proof of the exact original compiler version.

## Artifacts and Reproduction

- `summary.json`: per-function outcomes, hashes of inputs, manifest-pinned compiler, verifiers, and sources, plus timings and limits.
- `evidence/`: raw Ghidra JSON responses for all 40 functions; `missing-function-repair*.json` and `supplemental-disassembly.json` capture follow-up actions and diagnostics.
- `round*-submissions.json`, `round*-report.json`: all three passes with sources and failures.
- `pascal/`: 36 accepted units and `Pilot.dpr`; dependency declarations use verification stubs.
- `accepted-validation-report.json`, `negative-validation-report.json`: combined re-verification of accepted items and negative controls.
- `propose.py`, `refine.py`, `refine_last.py`: recorded agent solutions, not a general decompiler.
- `decomp/toolchain/c3/ghidra_rpc_pilot.py`: connection, sample freezing, context collection, baseline, and independent candidate verification.

From the repository root in a prepared environment on this machine:

```powershell
python decomp/toolchain/c3/ghidra_rpc_pilot.py connect
python decomp/toolchain/c3/ghidra_rpc_pilot.py evaluate-batch --submissions decomp/experiments/ghidra-rpc-pilot-20261011/accepted-submissions.json --round replay-accepted-01
python decomp/toolchain/c3/ghidra_rpc_pilot.py evaluate-batch --submissions decomp/experiments/ghidra-rpc-pilot-20261011/negative-submissions.json --round replay-negative-01
```

Each check requires a new round name and never overwrites previous attempts. In a clean working copy, first create `decomp/.local/ghidra-rpc-pilot-20261011` and copy the frozen `selection.json` from this folder into it; the same reference EXE and manifest-pinned toolchain are required. Re-running compilation does not require a live Ghidra instance.

The base `decomp/recovered/project.json` and independent verifier files were untouched. Accepted bodies remain in the experimental set; full game builds and game launches were not performed in this pilot.
