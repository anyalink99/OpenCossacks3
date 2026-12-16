# Re-verifying Controls Bindings on a Saved Carrier

From a 49-candidate queue, both versions confirmed the same 38 bodies totaling 3,793 bytes in 38 probes. Nine bodies awaited bindings and two were excluded pre-probe. Full-command median dropped from 4.072 s to 3.617 s (11.2%). In all seven pairs, the full queue finished faster.

## Two `witnesses.extra` Calls

For each of eight class references, the old check read and parsed 8,891,189 bytes of Delphi metadata. The second group repeated the same parse eight times. Now both groups in one plan share a single decoder that caches the last raw byte buffer and parsed result. Each check still re-reads the file, verifies the image hash, and checks VMT owner uniqueness. Modifying input bytes immediately triggers a fresh parse. Archive bodies of the verifying functions are preserved.

| Group | Bindings | Full call before -> after, s | JSON read before -> after, s | All JSON parse before -> after, s | Of which Delphi metadata parse, s |
|---|---:|---:|---:|---:|---:|
| #2, drag/drop | 78 | 0.941 -> 0.646 | 0.045 -> 0.044 | 0.638 -> 0.380 | 0.277 -> 0.031 |
| #18, window atoms & IMM32 | 81 | 0.917 -> 0.569 | 0.047 -> 0.045 | 0.614 -> 0.339 | 0.273 -> 0.000 |

Medians of five interleaved repetitions with file tracing. Delphi metadata reads stayed at 16; parses dropped from 16 to 1. The group sets partially overlap. For each group, compiled address, original address, and rationale text of every binding matched.

## Full Command

Comparison against local commit `a97a6e77`. Seven pairs of fresh processes per scenario with warm manifest cache. Variant order alternated, and time was measured from process launch. File tracing was disabled for this series.

| Families | Probes / archive bytes | Command before -> after, s | First / last acceptance before -> after, s | Archive bytes/h before -> after | Faster pairs |
|---|---:|---:|---|---:|---:|
| #26 | 1 / 53 | 1.027 -> 1.017 | 0.960 / 0.960 -> 0.945 / 0.945 | 185,711 -> 187,557 | 3/7 |
| #26 and #39 | 2 / 777 | 1.361 -> 1.382 | 1.187 / 1.295 -> 1.204 / 1.302 | 2,055,100 -> 2,023,930 | 2/7 |
| Full queue | 38 / 3,793 | 4.072 -> 3.617 | 3.257 / 4.002 -> 2.780 / 3.537 | 3,353,122 -> 3,775,184 | 7/7 |

Queue plan preparation took 1.670 s instead of 2.201 s. Small scenarios run on the prior shared check without groups #2 and #18; no speedup is confirmed for them. [results.json](results.json) stores per-run timings and the 38 reference SHA256 hashes.

## Refusals and Tamper Controls

For each scenario, full CLI outputs before and after were compared (excluding timers). In the queue, all 132 binding entries matched—including 77 with first-stage rationales—along with provider events, pending body membership, and decisions across all 49 candidates.

- Swapping the `DragObject` address in MAP, a write operand in a DLL copy, or a string in a `Controls.pas` copy rejected group #2 while group #18 returned all 81 original bindings. Removing the `InitIMM32` owner from the range table caused group #18 to fail while all 78 bindings of group #2 matched.
- Swapping a body hash in the archive proof triggered `No matching frozen body`. Swapping the image hash in Delphi metadata while keeping size and mtime triggered `Native metadata changed`. Duplicating the `TFont` VMT owner triggered `Class cell differs`. Both implementations returned identical refusals. After restoring inputs, both groups returned original addresses and rationales, including with an already-used decoder.
- In a standalone full-queue run with an invalid MAP address, only group #2 failed. Both versions reproduced 35 archive proofs, while 12 bodies awaited bindings and two were excluded. Summary, binding lists, and file traces are in [controls.json](controls.json).

## Next Chain

Across both calls combined, parsing `official-vcl-121/proof.json` took 0.219 s (8 times) and `official-vcl-107/proof.json` took 0.178 s (26 times). In the next archive run, separate parsing from target lookup, reuse parsed data on byte equality, verify matched symbols/VAs/body hashes, test entry and file swaps between calls, and then compare single rank, pair, and full queue against the same 38 proofs.

```powershell
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/controls-witness-replay-20261119/measure.py
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/controls-witness-replay-20261119/controls.py
```
