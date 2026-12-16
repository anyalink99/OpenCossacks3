# Repeated Parsing of proof.json in official-vcl-121 and official-vcl-107

On the archive queue, full-command median dropped from 3.547 s to 3.204 s (9.7%). All seven pairs showed a speedup. First acceptance occurred 0.389 s earlier. Both versions reproduced the exact same 38 full proof SHA256 hashes (3,793 bytes) in 38 probes. Of 49 candidates, nine await bindings and two are excluded pre-probe.

## Where Time Went

Medians of five paired traces across both Controls calls combined. The lookup column includes the original symbol/VA predicate, reading body bytes from the native image, and SHA256 verification. Cache key verification cost is included in full command time.

| Archive | Reads / lookups | Read before -> after, ms | Parses before -> after | JSON parse before -> after, ms | Lookup & verify before -> after, ms |
|---|---:|---:|---:|---:|---:|
| official-vcl-121 | 8 / 8 | 18.2 -> 13.6 | 8 -> 1 | 237.1 -> 30.0 | 0.59 -> 0.56 |
| official-vcl-107 | 26 / 26 | 12.7 -> 7.9 | 26 -> 1 | 219.0 -> 6.6 | 1.34 -> 0.89 |

Each lookup reads the current file. For each of the two paths, the verifier retains the latest raw bytes and full parsed document for the duration of preparing one plan. On byte equality it reuses the parsed result. The original check scans entries in the same order and hashes the requested body. Linear scan previously took ~2 ms across both files, so no separate symbol/address index was introduced here.

After reading both files, the verifier held 26.2 MiB of allocated Python memory until plan completion. This is an isolated `tracemalloc` live-object measurement, not process peak RSS.

## Full Command

Comparison against local `09da7b08`. Seven pairs of fresh processes per scenario, alternating variants, warm manifest cache. Wall time was measured in a separate series without tracing or memory accounting. Data reflect archive re-verification.

| Scenario | Probes / bytes | Command before -> after, s | First / last acceptance before -> after, s | Archive bytes/h before -> after | Faster pairs |
|---|---:|---:|---|---:|---:|
| #26 | 1 / 53 | 1.063 -> 1.087 | 0.973 / 0.973 -> 1.018 / 1.018 | 179,433 -> 175,547 | 2/7 |
| #26 and #39 | 2 / 777 | 1.390 -> 1.385 | 1.211 / 1.311 -> 1.207 / 1.311 | 2,012,602 -> 2,019,460 | 5/7 |
| Full queue | 38 / 3,793 | 3.547 -> 3.204 | 2.725 / 3.476 -> 2.336 / 3.097 | 3,849,246 -> 4,261,942 | 7/7 |

Full-plan prep took 1.188 s instead of 1.622 s. Family #26 did not touch the target files; the pair had one lookup in 121 and two in 107. Measurements do not show a consistent whole-command gain on small scenarios. [Per-run timings and proof hashes](results.json)

## Records and Tamper Controls

- Across all 34 successful lookups, symbol, VA, size, native SHA256, and the digest of the entire selected record matched. For each group, the binding dictionary matched across all rationales (78 and 81). For all three scenarios, full CLI outputs (excluding timers) matched. In the full queue this covers 132 binding entries and decisions across 49 candidates.
- In both files, tested swapping symbol, VA, size, and SHA256, deleting an entry, swapping the document with the second archive, and truncating JSON. SHA256 swaps preserved file size and mtime. Warm and baseline verifiers produced identical refusal types and messages. Inserting a bad duplicate before a valid entry caused both to find the valid one, and restoring the original file restored original bindings.
- In a separate control, one byte was flipped in a copy of the native body for each archive while keeping the proof file unchanged. Both verifiers returned `No matching frozen body`. Restoring the original image restored the binding.
- Swapping each file between groups #2 and #18 inside CLI caused only #18 to refuse. The same 36 proofs passed, 11 bodies awaited bindings, and two were excluded. Full measurements, chosen addresses, and control decisions are saved in [controls.json](controls.json).

## Next Combined Run

After this change, parsing four other files (124, 109, 103, 110) accounted for 22 calls and ~0.21 s combined median. Separately, 476 address-pair lookups across `native_class_reference_cell` bounds took 0.189 s median. Both optimizations and their combined effect can be tested in a single archive run:

1. Measure frequency, time, and live-object size of the four files across the same three scenarios.
2. Compare full documents against storing only the fields used by body checks, accounting for build cost.
3. Verify ordering, duplicates, missing fields, and refusals on corrupted documents.
4. Test swapping each file between groups and after restoring original bytes.
5. Measure building the compiled/native pair set for `native_class_reference_cell` entries.
6. Reconcile lookup results against full scan for all requested pairs; re-check mismatched compiled/native addresses, entry types, and class ownership.
7. Retain independent VMT, class size, and native image byte checks for every matched pair.
8. Verify failure isolation of a single group inside the queue.
9. Compare baseline, each optimization alone, and both together in interleaved processes; measure first/last acceptance, total time, and memory.
10. Reconcile full plans, 38 proof hashes, 49 decisions, and archive bytes per hour; keep changes based on measured gains.

```powershell
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/controls-proof-files-20261119/measure.py
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/controls-proof-files-20261119/controls.py
```
