# Archive Checks for Items 2, 19, 20, 21, 10, 24, and 16

Snapshot `6b275dea`, two saved VCL DLL/MAP pairs, and seven additional verified examples. Search inputs are read from the pinned Git tree. The tool verifies the image by SHA256, matches the currently deployed manifest against the snapshot hash, and verifies local DLL/MAP hashes before use. Changes cover search and evidence verification. Attributed source byte credit is zero.

| Items | Check and Result | Scope of Conclusion |
|---|---|---|
| 2 | For SetDown, HookHintHooks, InitScreenLogPixels, BeginDrag, MessageHook, and GetViewerName, the query links the original refusal to a specific instruction, compiled/native pair, declaration line, and archive evidence. Shifting SetDown's target by four bytes removes the match. Two separate existing tests were compiled with Delphi 7 with optimization disabled. Named and literal set constants go into CODE; typed ones go into DATA. Three membership-check variants yielded upper bounds of 79, 71, and 79. | Confirmed compiler codegen differences can be queried independently by symptom. Profile, source, and operands are visible in the output. A similar symptom alone does not establish the cause of a refusal. |
| 19 | Checked four "revision / Pascal file" pairs from GLScene 0.9.1 and 1.0.0.0714. For 37 and 3 implementations respectively, confirmed declaration, MAP from the accepted report, native hash, and presence in the ledger and install manifest. For two files from version 1.0.0.0714, source bytes were recovered and verified against SHA256 and the Git blob of pinned LEGIE after line-ending normalization. In VectorGeometry, the only documented edit adds an assertions directive. | VectorTypes provides types and library provenance. Function queries return verified implementations. The GLScene license source is recorded for the component. |
| 20 | Exact and partial searches trace from a UTF-16 resource entry through descriptor and slot to the instruction. For "Canvas does not allow drawing", two builds independently point to the same native reference. Includes Delphi AnsiString search with length and selected byte encoding. Found three distinct "Arial" literals, each with a decoded reference. For DownMessage, reproduced index, scale, width, both addresses, and values. | The index does not cover all bytes of the EXE. AnsiString encoding is specified at query time. Dynamic addresses remain unknown. |
| 21 | In HookHintHooks, the write to HintHook follows two conditional checks. The slot receives the result of SetWindowsHookEx. Found six static direct call sites for BeginDrag and four for SetDown. In MessageHook, several predicates precede an indirect write through an object. | Conditions describe the local fallthrough path. Register operands without independent confirmation keep their expression form. Runtime execution during gameplay was not observed. |
| 10 | For a selected body, the graph emits references from confirmed instruction fields, direct calls, target status in ledger/manifest, virtual slots, VMT/RTTI, resources, imports, and known initializers. For BeginDrag, the link to TCustomForm RTTI is visible. Returns a list of unknown targets for follow-up inspection. | Individual bodies, DLL, proof source line number, and address ownership are preserved. Code and data from other builds are matched by native VA. |
| 24 | Matched all 155 bodies of the base VCL121 proof and four bodies of the base VCL142 proof in DLL/MAP. The inventory contains 1,162 native addresses, of which 335 have multiple names or representations. Checked ten addresses with proven initializers. No storage address conflicts were found among the inspected categories. A second slot added in a control copy was detected. | 169 storage lines in VCL121 and 237 in VCL142 lack a MAP name at the exact address. Multiple inherited slots may legitimately point to the same implementation. |
| 16 | Three run orders, four identical tasks, three concurrency levels. Compares wall-clock time, working directory setup, CPU time, and peak working set of a single worker. Hashing and strict probes were measured in a separate pass. | The scenario uses a local archive with a warm manifest cache. Transferability to a full checkout, new batch compilation, or checkpoint was not measured. |

[Full results and negative controls](evidence.json) · [Delphi control programs and observed instructions](compiler.json) · [LEGIE source snapshot](https://github.com/lofcz/legie_decomp/tree/b6131fe678fac32a0f58210763eefe79282fde9f/glscene/Source) · [Component license](https://github.com/lofcz/legie_decomp/blob/b6131fe678fac32a0f58210763eefe79282fde9f/glscene/Source/readme.htm)

### Accounting Reconciliation

Batch lookup of the same six refusal causes took 1.989 s instead of 11.316 s for six separate CLI calls. All six results matched across three paired runs. This measures archive output only, excluding human reading time and the cost of finding new evidence. [Paired measurements](lookups.json)

For 80 ledger entries, at least one confirmed interval is not fully covered by the union of Pascal functions in this snapshot's manifest. In the reverse direction, 94 manifest start addresses were found without a ledger entry sharing the same start VA. The first check compares intervals; the second compares entry points. Both outputs aid provenance analysis and do not modify accounting. Examples include historical pilot recovery reports. The `audit` command prints addresses and intervals. The full plan of the standard queue matched the prior reference across 38 proof hashes, 49 decisions, and 132 bindings.

### Workers

Four tasks select #26, #39, the pair #26/#39, and the entire queue. One worker processes multiple tasks sequentially; each gets its own directory, Git forecast snapshot, and copy of a previously released carrier. The working path in the receipt copy is updated openly, while all other data come from the verified original. Each task checks its copy with the standard verifier. The reference normalizes only timings and the carrier location address by replacing its hash with the original. For #39, body hashes are checked against the archive and the full decision is compared across all repetitions. The other three scenarios also have a prior hash of the full plan.

| Workers | Median total, s | Directory prep, s | Child Python CPU sum, s | Max peak of one Python, MiB |
|---:|---:|---:|---:|---:|
| 1 | 6.670 | 0.103 | 5.97 | 276.8 |
| 2 | 4.357 | 0.104 | 5.98 | 276.9 |
| 4 | 3.137 | 0.157 | 6.33 | 276.9 |

The prep window includes extracting the selected file from Git and copying the carrier. Peak memory of a single process does not measure simultaneous total memory across all workers or child Git processes. On four logical CPUs, moving from one worker to four reduced the group median by 53.0%. In a separate series, an identical number of single-shot SHA256 calls totaling 1,012,048,500 bytes was intercepted. Total time for these calls across workers was 0.503 / 0.503 / 0.567 s, and time for 42 strict verification calls was 0.459 / 0.525 / 0.512 s. Sums may overlap in wall time. [36 runs](workers.json) · [Separate worker profile](worker-profile.json)

### Commands

```powershell
$py = '.local/recovery-venv/Scripts/python.exe'
& $py tools/recovery.py archive-evidence finding Forms.HookHintHooks Graphics.InitScreenLogPixels
& $py tools/recovery.py archive-evidence compiler-finding 'trimmed set'
& $py tools/recovery.py archive-evidence library VectorReflect
& $py tools/recovery.py archive-evidence text 'Canvas does not allow drawing'
& $py tools/recovery.py archive-evidence text Arial --encoding latin1
& $py tools/recovery.py archive-evidence state Dialogs.TFindDialog.MessageHook
& $py tools/recovery.py archive-evidence graph Controls.TControl.BeginDrag
& $py tools/recovery.py archive-evidence bindings 0x42FEE0
& $py tools/recovery.py archive-evidence audit
```

To reproduce the experiment, use `compiler_controls.py`, `verify.py`, `workers.py`, `workers.py --trace`, and `lookups.py` from this directory. Long-running measurements execute via guarded run with a resource claim. Local artifacts are required at the paths in `tools/recovery_archive_evidence.py` and the producer `.local/paired19/12`. A full checkpoint is not included in these commands.
