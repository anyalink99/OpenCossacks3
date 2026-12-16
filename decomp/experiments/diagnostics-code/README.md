# B0 Generated Code Addresses and Buffer Lifetimes

Static study of the pinned EXE. Task B0, claim
`a7068ff2-c1a4-4360-97b6-2a90f537d54f`. No new source-backed native bodies or source credit are added.
Neither the game, DLLs, nor native runtime probes were executed. Observations are separated from hypotheses
and future instrumentation requirements.

## Verified Results

[evidence.json](evidence.json) contains 19 bounded windows, 17 verifiable
machine witnesses, and 24 direct calls to source dispatch across two parser functions.
Windows are not declared as new ownership boundaries. For example, the stream destructor window
also spans a neighboring helper: the conclusion about the destructor is limited to the return at `0052D9FA`.
For the parser, separate frozen-index chunks excluding jump tables are used;
linear decoding across jump tables was rejected on the first pass.
Previous `mechanism.json` evidence was re-verified byte-for-byte and reused.

| Observation | Native witness | Implication for B |
| --- | --- | --- |
| Parser passes token coordinates | `00535774` and `00535B90`: 24 calls to `00534988`; e.g., `005357DF` reads `token +15`, `005357E3` reads `token +19` | Line/column are known at compile time, but the byte-offset convention still needs to be aligned with A |
| Debug emission depends on mode and `Skip` | Accepted `EmitLocation`, VA `00534988`, verified link to `0052AD2C` | Absence of runtime debug hooks does not mean source coordinates are absent at the compiler boundary |
| Command is copied as 57 bytes | `00529268`: 14 DWORDs and 1 byte, index `*39h` | The address of a temporary record cannot be treated as a persistent command ID |
| Flatten inserts a prologue and replaces kind-1 | `0052EA54`: append calls before the loop; `0052EBDB` checks `command +38 == 1`, branch creates new commands; normal path `0052ECF2` copies the command | Explicit origin-sidecar propagation across flatten is required, including synthetic/unknown helpers |
| Resolve mutates arguments before encoding | `0052E454`, called by `Finish` before the `EncodeNative` loop | Sizes/offsets prior to this stage must not be treated as final |
| Finish encodes the entire stream and then relocates | `0052E322` → `0052DA48`, then `0052E331` → `0052DE34` | Collect ranges on the actual final-pass `Position`; freeze bytes only after relocation |
| Capacity is returned while `Position` is reset | `0052E34E` reads `+14`; `0052E369` clears `+18` | `code_size` must be captured separately before reset; do not take output `Size` as the exact length |
| Relocation does not shrink the buffer to `Position` | Prior witness `0052DE41–46`; `Grow` `0052DFEE` compares requested size to `Position` and exits when `<=` | Do not attribute the unused allocation tail to the last source line |
| Installer frees the previous buffer first | `0051F8B3–BD` reads old `+4C`/`+5C` and calls `0051F1A0` | Retire the previous generation before freeing memory; assign a new ID on address reuse |
| Freeing includes cache flush and `FreeMem` boundary | `0051F1A0`: `GetCurrentProcess`, `FlushInstructionCache`, then `00402EAC` | Do not hold a borrowed pointer as a long-lived snapshot |
| Reset and destructor enter the installer with `nil`/`0` | `0051F904` and `0051F7C8` call virtual `+54`; `TDSProgram` destructor from VMT goes through `0051F7C8` | Registry must observe unload/reset, not only successful compilation |
| Unfinished stream retains buffer ownership | Stream destructor `0052D9B4` frees `+10` through the realloc boundary; successful `Finish` zeros `+10` | A resolve/encode/relocate failure does not publish a live generation; provisional state is discarded |

The semantic name `FreeMem` for `00402EAC` is reused from existing
RTL identifications. No new ownership/ABI proofs for these bodies are claimed here.

## Adapter Contract for B

1. At the compiler source-location boundary, capture program/stream identity and raw
   line/column. Converting to a merged byte span requires confirmation from A and the
   tokenizer; an unknown column must not be interpreted as a byte offset.
2. Assign each logical command a stable ID outside the 57-byte native record.
   Propagate provenance across copies and flatten; generated prologue,
   epilogue, and helpers receive an explicit reason or proven origin.
3. After `Resolve`, before each final `Encode`, record the current `Position`.
   After `Encode`, record the end; zero-length spans do not create machine ranges.
   Failure at any stage cancels the draft. Pre-relocation data is never published as final bytes.
4. Capture `code_size` before `Position` is zeroed in `Finish`; after relocation,
   copy exactly `code_size` bytes and save the map. Before the installer runs, record
   `allocation_size` separately and bind the new pointer to a generation ID.
5. Before the installer frees the previous pointer, retire its generation in the same
   event order. Null installation and destructor calls also retire the generation.
   Execution of freed code on another thread and race-free snapshots require an
   independent contract; single-thread lifetime is not proven by this analysis.

An explicit source adapter in the diagnostic build is preferred. Until a producer
is wired in, the host builder/registry can only be tested on synthetic traces;
that is not a ready map of the live game. Replacing a live body via an address detour without
proven ABI, full stolen-instruction relocation, and ownership is not permitted.

## What Remains Unknown

- Completeness of `EmitLocation` calls across all syntactic constructs and intra-line
  expression precision. The 24 calls found do not prove full coverage.
- Exact mapping between raw tokenizer coordinates and source byte spans, including
  nested includes and loader transformations — interface with A0/A.
- Sidecar propagation across all created/copied commands, auxiliary buffers,
  concurrency, and exceptions during program creation/replacement.
- Full source-edit build route including producer, registry, and DLL boundary.
  Neither capturing a trace from the game nor running a modified EXE has been verified yet.

These items are concrete obligations for B and subsequent integration, not a reason to
present the nearest debug point as exact. B0 concludes the survey of current hook points
and risks; it does not complete diagnostics itself.

## Reproduction

```powershell
python tools/diagnostics_workflow.py run B0 -- python decomp/experiments/diagnostics-code/research.py
python tools/diagnostics_workflow.py run B0 -- python decomp/experiments/diagnostics-code/verify_flatten.py
```

The initial proof-producing pass ran with `--freeze`: it verified the native SHA,
17 instruction witnesses, 24 callsites, VMT destructor pointers, and prior
evidence, then wrote the immutable evidence file. Normal mode re-reads the
bytes and compares against it. `verify_flatten.py` checks 12 additional exact
instructions along the command-copy path. All checks are static.
