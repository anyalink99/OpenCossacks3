# Recovery: x87, Indirect Calls, and Delphi finally

16 October 2026. Extended **only the recovery profile** for full-body verification. The `graph` relocation profile for edited code retains its prior restrictions. This allows proposing Pascal for more complex functions and proving native equivalence; automatic recovery of the full call graph is not claimed.

- x87: explicit allowlist of instructions including arithmetic, comparisons, conversions, rounding, and control-word operations. All opcode/operand bytes are compared; constant addresses resolve only via proven content identity. An algebraically similar formula does not substitute for exact operation order.
- Indirect near CALL: register or base/index memory, including VMT and callbacks. Register, slot offset, and all call bytes are preserved. ABI observations explicitly mark `target_set: unresolved`. Indirect JMP, jump tables, absolute/IAT CALL, and far calls remain rejected.
- SEH: one strict Delphi `try/finally` form with `FS:[0]` registration, unlink, cleanup, jump to `System.@HandleFinally`, and normal continuation. Requires HIGHLOW relocations, full body ownership, and an independent MAP upper bound. Runtime identity comes from the catalog for the pinned EXE and MAP symbol of the pinned compiler. This is runtime identification, not recovery of its source. Nested frames, `try/except`, constructor variants, and arbitrary FS accesses are not yet supported.

The refusal cache includes the new checker files, existing SEH recognizer, and runtime catalog so prior refusals do not mask candidates after expanding support. Rejected compilation diagnostics use the same runtime bindings.

## Confirmed by Compiler and Native Bytes

Each example is written in Pascal without inline ASM and compiled with pinned DCC32. The full body is bounded via MAP/CFG and then compared against the EXE.

| VA | Example | Bytes | Proof |
|---|---|---:|---|
| `00515720` | Single field getter via x87 | 12 | literal_exact |
| `004EC3E8` | Virtual slot +0x14 call | 6 | literal_exact |
| `004CC794` | Empty try/finally | 40 | address_resolved_exact |
| `004A2888` | Weighted sum of two 4-component vectors | 76 | literal_exact |
| `006AFABC` | try/finally with three external calls | 63 | address_resolved_exact |

Total **5 bodies / 197 bytes**. In the last example, three helper stubs provide address bindings; their implementations are not recovered. Field names, class names, and prototypes are working models to obtain a proven body, not recovered original identifiers.

**106 unit tests pass**, including negative controls for altered FPU opcode/width/rounding, constants, call register/VMT slot, SEH relocations, runtime identity, cleanup jump, and truncated boundaries. Independent re-reading of archive DLL/MAP confirmed all five new examples and **23 prior accepted bodies / 731 bytes**. Old frozen artifacts were not modified; the report tracks their original pins separately from the new ones.

Sources, DLL, MAP, and `compiler.log` are stored in five subfolders. `archive.json` holds their SHA-256 digests and initial proofs. `initial-probes.json` and `functional-probes.json` record scratch compilation provenance; those local scratch paths are not required for reproduction.

From the repository root:

```powershell
python decomp/experiments/complex-recovery-20261016/validate.py
# Optional: also run fresh compilations in a separate scratch directory:
python decomp/experiments/complex-recovery-20261016/validate.py --compile
```

By default, archive re-verification runs and writes results to a fresh `decomp/.local/complex-replay-*` directory. `validation.json` is the saved output of this milestone. Fresh compilation requires the local pinned toolchain/DCU; both modes require the original EXE. The game was not launched. Experimental bodies were not added to production `recovered`, so its coverage counter does not increase in this milestone.

`--compile` mode was also executed: **all 5 / 197 bytes passed fresh compilation and proof again** (`fresh-validation.json`).

## Check on Prior Samples

`measure_support.py` compares the previous bounds checker from commit `f9ba793` against the current one on two frozen samples totaling 48 functions / 5402 bytes. The shared address proof checker has the same SHA-256 in both; boundaries, EXE, and manifest are also unchanged. Samples were not regenerated, and difficult functions were not replaced.

| Native preflight | Before | After |
|---|---:|---:|
| Admitted functions | 32 / 48 | 44 / 48 |
| Their own bytes | 1073 / 5402 | 4816 / 5402 |
| Deferred functions | 16 | 4 |

The 12 newly admitted candidates are listed with prior refusal reasons, ABI observations, and address fields in `support-comparison.json`. They include `0051641C` (366 bytes), `0072959C` (401 bytes), and `007AD5D8` (518 bytes). This is a queue for Pascal generation and full proof; no sources were generated here for those 12. Global addresses, prototypes, and callee implementations may still block proof. These figures are not a percentage of recovered EXE, a speed benchmark, or a Weekly Usage estimate.

Four remaining blocks: `00403F98` (`rep stosb`), `00559B8C` (multiple ownership spans), `008B972C` (unsupported SEH/FS access), and `0040883C` (absolute indirect call). They must not be bypassed by weakening byte comparison.

```powershell
python decomp/experiments/complex-recovery-20261016/measure_support.py
```

Comparison requires Git history containing `f9ba793`; the script reads it without modifying the checkout. By default, output is saved separately under `.local`.
