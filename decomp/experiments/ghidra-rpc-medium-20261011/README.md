# Ghidra RPC → Pascal: 40 Functions of 100–500 Bytes

On October 11, 2026, a second experiment was run: **13 of 40 functions (32.5%) passed strict full-body comparison after Pascal compilation**. Combined rebuilding repeated 13/13; three intentionally broken candidates were rejected. Pass 1 produced 6 matches, pass 2 added 5, and pass 3 added 2 more.

| Group | Selected | Accepted |
|---|---:|---:|
| No branches or calls | 4 | 2 |
| Branches | 11 | 4 |
| Loops without calls | 10 | 0 |
| Direct calls, including inside loops | 15 | 7 |
| Total | 40 | 13 |

**9,220 bytes** were selected and **2,714 bytes (29.4%)** accepted. Actual sample sizes ranged from 102 to 484 bytes; accepted bodies ranged from 103 to 432 bytes.

| Size | Selected | Accepted |
|---|---:|---:|
| 100–199 bytes | 20 | 8 |
| 200–349 bytes | 12 | 2 |
| 350–500 bytes | 8 | 3 |

Compared to the earlier pilot, the pass rate dropped from 36/40 to 13/40. Those functions were 8–22 bytes, whereas these feature long operation sequences, multiple dependencies, and nested loops. These are different samples; the difference does not measure tool quality drift or speedup.

## Selection and Acceptance Criteria

`selection.json` was frozen **before seeing any results**. Failed selections were never replaced. Fixed quotas were applied by size and control-flow shape; within each quota, candidates were ordered by SHA-256 of a fixed seed and address, taking one per normalized instruction shape. Bodies already recovered in the baseline were excluded.

The sample is restricted to closed static CFGs without x87, SEH, indirect jumps/calls, multi-chunk bodies, or references to image data. This is a feasibility check on a constrained subset and does not represent the whole game. While taken from a Delphi EXE, the language and compiler of each individual function are not guaranteed: native libraries of other origins may exist in the image.

Ghidra RPC retrieved bytes, decompilation, CFG, and outgoing references for all 40 functions. **All 160 requests succeeded, and all 40 fetched bodies matched the independent reference.** Work ran against an experimental copy of the project at `C:\re\experiments\ghidra-rpc-pilot-20261011\cossacks.gpr`.

The agent authored and refined Pascal hypotheses from decompilation and disassembly. This is a tool-assisted workflow, not an autonomous neural decompiler. Sources contain no inline ASM, raw machine bytes, or absolute code addresses. `TData` is a temporary variant-record memory view, not recovered game classes.

Compilation used the project's pinned `DCC32` in `tools/Delphi7/bin` with existing libraries, optimizations, and flags; hashes are verified by the standard builder. Ghidra metadata `compiler=borlanddelphi` indicates the family; matches with this `DCC32` **do not prove the exact original Delphi version**.

Unmodified `graph_link.py` and `address_link.py` determined compiled body boundaries from the MAP and reachable CFG independently of reference length, checking the full body, instructions, boundaries, branches, and bytes. Only proven correspondences for internal branch targets and explicitly declared `CALL` targets were allowed. Hashes of the reference EXE, manifest, index, and both verifiers were re-checked on export.

**6 bodies matched literally byte-for-byte; 7 require binding relative `CALL` targets to source callees.** Dependency stubs exist only for compilation; callee implementations are not recovered by this experiment. The verification DLL calls stubs and is not meant to be installed into the game. A body match does not prove original names, classes, API declarations, or uniqueness of the Pascal source.

## Accepted Functions

| Address | Bytes | First accepted | Observed operation |
|---|---:|---|---|
| `0079211C` | 103 | Pass 1 | Copy fields into a linked object |
| `0056A0B0` | 181 | Pass 1 | Copy a set of fields |
| `00551BD8` | 127 | Pass 3 | Mode-switched value update with range clamping |
| `005AD678` | 124 | Pass 1 | Write a pair of fields selected by mode number |
| `008A3388` | 109 | Pass 2 | Classify `Word` flags |
| `007080FC` | 110 | Pass 2 | Collection lookup with two checks; loop and calls |
| `00870734` | 188 | Pass 1 | Update object links on state change; loops and calls |
| `006B7F88` | 133 | Pass 3 | Prepare two vectors, call, restore temporarily modified field |
| `007D806C` | 254 | Pass 1 | Eight-neighbor check with counters |
| `0081BF4C` | 200 | Pass 1 | Initialize fields with three calls |
| `008B4B60` | 355 | Pass 2 | Reset and transfer fields while preserving state |
| `0055CBD0` | 398 | Pass 2 | Sequence of calls with vertex coordinates |
| `00732BDC` | 432 | Pass 2 | Sequence of object-to-stream write operations |

The last column describes observed behavior; original function names are not established.

## What Blocked the Remaining 27

**9 original functions** contain instructions outside the current verifier allowlist: `adc`, `cdq`, `idiv`, `xchg`. Eight final rejections stem directly from an unsupported instruction; the ninth currently fails earlier on body size. Neither the allowlist nor acceptance rules were relaxed. This is a verifier infrastructure limitation, not proof that these functions cannot be recovered.

| Final formal rejection | Functions |
|---|---:|
| Unsupported instruction | 8 |
| Different full-body size | 17 |
| Different bytes outside address fields | 1 |
| Different instruction boundaries | 1 |

Five candidates have to express parent-frame access as an ordinary parameter; such source cannot yet reproduce the nested Delphi function ABI (with some overlap with the `adc` limitation). Elsewhere, register allocation, local variable layout, loop structure, pointer arithmetic, or chosen types diverge. **Unaccepted sources remain unproven hypotheses**; semantic equivalence is not established.

Initial hypotheses contained bugs: for example, `Inc(PData)` advanced the pointer by the size of a large record instead of four bytes. Strict verification rejected those bodies. During a bulk pass-2 edit, integer `Row` in `004DAB28` was accidentally touched, stopping the build. The error, sources, and `compiler.log` are preserved as `round2`, and the corrected run as `round2-fixed` (only that counter changed). A failed build is not counted as a negative verification result for the 34 functions.

Negative controls tested three distinct errors: wrong source field, wrong conditional branch result, and binding a `CALL` to an address absent from the original direct calls. All three were rejected by the unmodified verifier.

## Timing and Speedup Conclusion

| Measurement | Result |
|---|---:|
| 160 RPC requests, including CLI startup | 32.47 s |
| Pass 1 compile and verify, 40 candidates | 1.51 s |
| Fixed pass 2, 34 candidates | 1.02 s |
| Pass 3, 9 candidates | 0.52 s |
| Combined re-verification of 13 accepted bodies | 0.47 s |
| Verification of three negative controls | 0.28 s |
| From freezing selection to pass 3 (by file timestamps) | ~14 min 27 s |

The final figure includes candidate preparation, reading context, edits, and the failed build, while excluding tool installation, the earlier pilot, final re-verification, and report writing. Failed-build time was not instrumented separately, nor was token usage. Fast compilation does not imply equally fast source recovery.

The legacy primitive recognizer scored 0/40 in 0.03 s—expected on larger functions given its limits. This is **not a "same model without RPC" control**, so no speedup factor is claimed. Measuring speedup requires independent comparable tasks, one model, and equal budgets with and without RPC.

Fetching context via Ghidra is fast and reliable. For functions of this size, the main work remains recovering types, ABI, and the Pascal structure that reproduces machine code. Priority technical follow-ups are audited support for the missing integer instructions and independent boundaries/signatures for nested functions, followed by re-evaluating the same frozen sample.

## Artifacts and Reproduction

- `summary.json`: all 40 outcomes, attempts, verifier constraints, hashes, and timings.
- `selection.json`, `evidence/`, `ghidra-metadata.json`: frozen sample and raw RPC responses.
- `round1-submissions.json`, `round2-submissions.json`, `round2-fixed-submissions.json`, `round3-submissions.json`: sources for all attempts, with matching reports and logs alongside.
- `round2-failed-build.json`, `round2-failed-compiler.log`: separate record of the compilation error.
- `accepted-submissions.json`, `pascal/`: 13 accepted units and the verification DPR.
- `accepted-validation-report.json`, `negative-validation-report.json`, `negative-submissions.json`: combined re-verification and negative controls.
- `propose.py`, `refine.py`, `repair_round2.py`, `refine_round3.py`, `prepare_validation.py`, `summarize.py`: recorded experiment solutions and export scripts; not a general decompiler.
- `decomp/toolchain/c3/ghidra_rpc_medium.py`: sampling and wrapper around the unmodified pilot verifier.

From the repository root on a prepared machine:

```powershell
python decomp/toolchain/c3/ghidra_rpc_medium.py connect
python decomp/toolchain/c3/ghidra_rpc_medium.py evaluate-batch --submissions decomp/experiments/ghidra-rpc-medium-20261011/accepted-submissions.json --round replay-accepted-01
python decomp/toolchain/c3/ghidra_rpc_medium.py evaluate-batch --submissions decomp/experiments/ghidra-rpc-medium-20261011/negative-submissions.json --round replay-negative-01
```

Each run requires a fresh round name. In a clean working copy, first create `decomp/.local/ghidra-rpc-medium-20261011` and copy `selection.json` from this folder into it. The same reference EXE, manifest, index, and pinned toolchain are required; a running Ghidra instance is not needed for compilation and comparison alone.

The base manifest and verifiers were untouched. Experimental sources were not integrated into the game build, and the game was not launched. Neither the original EXE nor the original Ghidra project was modified.
