# GPT-6.1 Sol / high Calibration, October 16, 2026

Actual bounded first pass on **24 new functions / 2,655 owned bytes**. Accepted by strict checker: **12 / 24**, **348 bytes**: 2 literal exact, 10 address-resolved exact. Prepared 14 Pascal candidates; 10 functions diagnosed without compilation, 2 remained rejected. This is neither full EXE recovery nor a behavioral test. Dependencies are bound to direct calls; their bodies and prototypes are not claimed recovered.

Model: GPT-6.1 Sol, reasoning high. Speed/service tier: unknown. Start UTC: 2026-10-15T23:09:37+00:00. Intermediate artifact completion timestamp: 2026-10-15T23:17:33.721495+00:00; elapsed 476.7 s. Final usage snapshots and final duration are appended separately after packaging. Integer usage percentages do not permit interpreting an unchanged reading as zero cost.

Selection was frozen before reading target source/decompile: seed 20261016, random.Random, four VAs from each VA-sorted stratum. Precedence: boundary/nonclosed CFG/size>500; hard data/indirect/FPU/SEH; direct calls; loops; branches; simple. Excluded baseline 890 (796 Pascal + 94 stock DCU), union prior selections 80. All six discovered selection files (experiments + .local) pinned. Under cap <=1200, 21,120 functions remained; tail >1200 excluded: 278 / 735,814 bytes. No candidate replacements after failures. Pool counts/bytes and full tail in selection.json.

Native chunks hashed separately; sub_00559B8C is not represented as contiguous. Harness compilation-subset.json contains only the 14 actually proposed contiguous functions, while the full frozen selection remains 24. Disassembly and byte matches exist for all 24, decompile for 23; empty RET is absent from the Ghidra function catalog. CFG requested only for loops/boundaries. Checker and reference pins matched after the run. Production/source/recovered/reference were untouched, target was not launched, no commits/pushes.

Evidence RPC transport: 13.767 s, connection RPC: 19.911 s. Successful batch compile + verify: 0.677 s. Model time was not measured separately; remaining wall-clock cannot be presented as pure model compute.

| VA | Group | Bytes | Source passes | Proof |
|---|---|---:|---:|---|
| 0x0046B978 | simple | 1 | 1 | literal_exact |
| 0x007D95A0 | simple | 17 | 0 | blocked |
| 0x0078E450 | simple | 7 | 1 | literal_exact |
| 0x005E9480 | simple | 15 | 2 | rejected_after_two_source_passes |
| 0x00704738 | branches | 31 | 1 | address_resolved_exact |
| 0x0053C32C | branches | 20 | 1 | address_resolved_exact |
| 0x005EE31C | branches | 30 | 2 | address_resolved_exact |
| 0x004CC3C0 | branches | 9 | 1 | address_resolved_exact |
| 0x0040EA3A | loops | 47 | 0 | blocked |
| 0x00768BD4 | loops | 51 | 1 | address_resolved_exact |
| 0x00546B54 | loops | 46 | 1 | address_resolved_exact |
| 0x008BB030 | loops | 80 | 2 | rejected_after_two_source_passes |
| 0x006844BC | directcalls | 26 | 1 | address_resolved_exact |
| 0x005655A0 | directcalls | 71 | 1 | address_resolved_exact |
| 0x0068526C | directcalls | 43 | 1 | address_resolved_exact |
| 0x005B4170 | directcalls | 13 | 1 | address_resolved_exact |
| 0x0045A8A4 | hard | 38 | 0 | blocked |
| 0x0051641C | hard | 366 | 0 | blocked |
| 0x0046DD54 | hard | 37 | 0 | blocked |
| 0x00403F98 | hard | 31 | 0 | blocked |
| 0x007AD5D8 | boundary_or_large | 518 | 0 | blocked |
| 0x00615FB0 | boundary_or_large | 255 | 0 | blocked |
| 0x00559B8C | boundary_or_large | 164 | 0 | blocked |
| 0x00739D3C | boundary_or_large | 739 | 0 | blocked |

In report.json for each function: semantic reading, blocker/mismatch reasons, both source passes, exact accepted proof and bindings, evidence, timings. Static semantic understanding does not equal behavior verification. Hard cases include CDQ/IDIV, x87, indirect events/VMT, REP, and FS SEH; checker was not extended.

Reproducibility: run.py runs select/collect/prepare/evaluate; candidates.py generates handwritten Pascal proposals, pass2.py runs the bounded second pass. Do not overwrite the existing frozen selection; reruns require new output/scratch directories. compile/ holds actual PAS/DPR/MAP/DLL/log/report and failed compile logs. Scratch: decomp/.local/sol-calibration-20261016. Usage-before/after/settled sanitized: accountId is not stored.

Final measurement: weekly 4% → 4% → 4%, UTC 2026-10-15T23:09:37Z → 2026-10-15 23:20:00 UTC. Total interval 623.0 s, settling 11.0 s. Displayed integer delta = 0 pp; this is NOT proof of zero real spend and gives no exact cost of full recovery. A preliminary 47 s pair is saved separately and replaced by the final bounded-delay pair. Final audit: all 24 decisions, bytes match, and immutable pins confirmed. A short note on Ghidra function coverage differences is also saved in TEMP (ghidra-rpc-issues-sol-calibration-20261016.md).
