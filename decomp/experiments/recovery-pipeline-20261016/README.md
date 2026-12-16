**Failure cache, preflight check, and Delphi recovery expansion — October 16, 2026.**

Implemented a negative-result cache for the template generator and `ghidra_rpc_pilot.evaluate_batch`. An identical candidate is not recompiled. The cache key covers VA and native ranges/bytes, proposed source, dependency bindings, pinned compiler/DCU/support files, relevant checker implementations, and Capstone version. Actual compiler files are still checked even on a full cache hit. Any input change produces a new key; `--retry-failures` explicitly retries old failures. A successful retry deletes the prior negative entry. Launch/compilation errors are not cached as proven body refusals.

Cache writes are atomic; the batch runner holds the project lock. The cache never accepts anything in place of a proof. Refusal reason, failure stage, and reuse marker are stored separately. When no fresh supported candidates remain, the pipeline creates no empty Pascal layer and skips invoking the compiler.

`recovery_gate.preflight` checks single-span native ownership, decoding, reachability, and recovery-backend capability. This pre-generation check requires neither an LLM nor compilation. CLI from repository root:

```powershell
python decomp/toolchain/c3/recovery_gate.py --selection decomp/experiments/workflow-audit-20261016/calibration/selection.json --output decomp/.local/preflight.json
```

The report records observed stack offsets, `RET` cleanup, and presence of signed division, without claiming the original prototype is proved. Unsupported functions remain available for semantic analysis rather than being repeatedly fed to the compiler.

A separate `profile='recovery'` was added to `bounded_body`, extending prior integer operations with `CDQ`/`CWD`/`CWDE`/`CBW`, `IDIV`/`DIV`/`MUL`, and `ADC`/`SBB`/`XCHG`. Full byte and operand comparison remains mandatory. The `graph` profile used when relocating modified code was not expanded. Indirect branches/calls, SEH, x87, image data, and incomplete boundaries are still rejected. Supporting division in proof does not authorize running arbitrary division in a CPU worker without exception handling.

The template generator now determines the full compiled body independently via MAP and CFG instead of slicing a prefix equal to the native function length. Six previous candidates now diagnose `body_size_differs` rather than a truncated-prefix decode error.

Added a narrow Delphi ABI template for reading a bit at a negative offset from a stack-passed frame pointer using standard Pascal `PChar` negative indexing; the entire prologue/argument/`test`/`setne`/epilogue sequence is verified. This is an explicit ABI wrapper, not a claim that the original function was declared `cdecl` or that the parent frame type is known.

**Completed stage verification.**

- `python -m unittest discover -p 'test_*.py'` in `decomp/toolchain/c3`: **99 tests, all passed**. New tests cover key invalidation, caching and compiler bypass, non-caching of compiler errors, negative CFG/SEH/FPU/indirect cases, unchanged strict `graph` profile, and the ABI template.
- Live isolated generator run: 7 candidates, 1 exact body / 15 bytes, 6 refusals. Rerun: **0 candidates to compile, 6 cache hits, no empty layer created**.
- `0x005E9480`: previous parent-frame reject now matches literally, 15 bytes.
- `0x007D95A0`: previous `CDQ`/`IDIV` blocker now matches literally from Pascal, 17 bytes. Source, DLL/MAP, and log are archived in `division-compiler/`.
- All **12 prior accepted** bodies re-passed the updated checks against archived DLL/MAP files; frozen evidence was untouched.
- Preflight on the previous 24 functions: 16 supported, 8 blocked. Supported means eligible for proof attempt, not automatically recovered.

Production `decomp/recovered`, the reference EXE, and the manifest were not modified. The new 15+17 bytes remain experimental. The game was not launched, and behavioral equivalence across all inputs is not claimed.

Reproducibility: `python decomp/experiments/recovery-pipeline-20261016/validate_pipeline.py` creates a fresh isolated scratch project and executes both cache checks. Outputs: `pipeline-validation.json`, `first-report.json`, `second-report.json`, `preflight-previous-sample.json`, `previous-positive-regression.json`, `division-regression.json`.

**Sol recalibration complete.**

Separate `gpt-6.1-sol` agent, `high` reasoning confirmed by telemetry; speed/service tier unknown. The main chat did no parallel development but sent brief status/wait turns whose spend appears in shared account snapshots, so this is not a perfectly isolated single-model meter.

New frozen sample (seed 20261017): 24 functions / 2,747 bytes, four from each of the same six groups, excluding the 890 baseline and all 104 VAs from earlier samples. Unsupported functions were not substituted. Preflight permitted 16 candidates and deferred 8 / 2,181 bytes before Pascal generation. Ghidra dossiers were requested for 16 and obtained for 15 (a bare `RET` is not declared as a function in Ghidra). Native ASM was saved for all 24.

| Metric | First Sol run | Repeat after changes |
|---|---:|---:|
| Sample | 24 / 2,655 bytes | 24 / 2,747 bytes |
| Accepted after at most two passes | 12 bodies / 348 bytes | 11 bodies / 383 bytes |
| Measurement duration | 623 s | 323 s |
| Total child-session uncached input tokens | 81,435 | 49,691 |
| Total child-session output tokens | 21,527 | 12,157 |
| Weekly Usage | 4% → 4% | 5% → 5% |

Repeat run: pass 1 got 9/16, pass 2 got 2/7; 23 candidate compilations total, 5 final refusals, 8 preflight blocks, 0 compile errors. Cache hits in the fresh LLM run: **0** (all VAs are new and revised proposals differed). Failure-cache savings are proven separately by the six-candidate template test and must not be credited with the entire speedup here. Newly accepted body `0x008A8BA8` contains `ADC` and uses the extended recovery profile.

All 11 results were independently re-verified by the parent process against saved DLL/MAP files, actual `compiled_unit`, sources, and native chunk hashes. `repeat-independent-validation.json` confirms 11 / 383. Fresh compilation was not repeated here and the game was not launched. Combined with the two targeted ABI/checker regressions, the stage yielded **13 newly proven bodies / 415 bytes**, still outside production `recovered`.

Measurement window: October 16, 2026, **02:39:36–02:44:59 MSK** (October 15, 23:39:36–23:44:59 UTC). Snapshot gaps: 12 s wait poll, actual end timestamps separated by 27 s. Weekly usage 5% → 5% → 5%, reset `1792649594`. Zero displayed delta does not imply zero actual spend and does not establish a reliable full-EXE cost. Speed/service sub-tier, rounding, and accounting lag are unknown.

Final token counter: 1,374,235 input (1,324,544 cached, 49,691 uncached); 12,157 output including 2,609 reasoning. Repeated context is counted per request rather than unique tokens read. The final reply is included in token totals after the final usage snapshot; the last preceding counter is archived separately. Subscription percentages were not derived from token counts.

Observed runtime roughly halved with fewer tokens, but **a causal 2x speedup is not proved**: samples differed, the preflight protocol changed, and each arm ran once. Solid confirmed benefits of this stage are skipping re-compilation of unchanged refusals, early separation of unsupported bodies, and exact new ABI/arithmetic bodies while keeping strict negative controls. The main FPU/SEH/indirect tail remains open.

Repeat archive: `sol-repeat/report.json`, `sol-repeat/report.md`, frozen selection, evidence, both source passes, and usage snapshots. `python decomp/experiments/recovery-pipeline-20261016/verify_repeat.py` repeats independent verification. `repeat-token-telemetry.json` contains only anonymized counters and model settings.
