# PE Relocations in Standard VCL142 Replay

The carrier and forecast are the same as in the [carrier preparation breakdown](../carrier-preparation-20261119/README.md). For the EXE and DLL separately, we measured directory decoding, building the address table after load, and full PE load until the table is ready. Bytes are pre-read for these microbenchmarks. Full-command timing separately includes file reads, hash and context checks, Python startup, and strict probes.

In the previous mode, `pefile` allocated an object for every relocation entry, after which `address_link` built a dictionary and sorted its keys. The new loader collects the dictionary of absolute addresses and types in a single pass over ordered HIGHLOW pages. Monotonic address order is checked during the pass. Zero padding entries are excluded from the dictionary. One block of the original EXE ends with two zero words. When raw blocks need to be read, `RetryPE` exposes the same directory via standard `pefile`. Other entry types and unsupported layouts fall back to the previous loader. Imports, exports, the reference EXE SHA256, and the DLL receipt are verified through the previous path.

## Methodology

For microbenchmarks, each image is loaded five times per method in alternating order. For full CLI timing, seven pairs of separate processes are run on family #26 (`InitToolMenuHooks`, 53 bytes) and seven pairs on #26 plus #39 (`ToolMenuGetMsgHook`, 777 bytes total). Either the old `recovery_prebind.py` code from commit `75538d13` or the current code is loaded. Inputs, checks, launch mechanism, and measurements are identical. Each returned proof hash is compared against the archived value.

We compare the entire VA → type dictionary, the sorted VA list for range queries, page boundaries, and all raw entries exposed through the standard interface. For each of the two images in memory, three mutations are tested: invalid block length, altered address, and altered type. A format-valid address or type mutation must alter the result identically to the reference decoder. Substitution under the original checksum or receipt must be rejected. The DLL test uses a copy of the carrier, changing only the copy path in the test receipt. The original carrier remains available to other participants.

## Results

| Image | Decoding, ms before → after | PE load to ready table, ms | Pages | Verified significant addresses and types |
|---|---:|---:|---:|---:|
| cossacks.exe | 646.18 → 24.38 | 670.95 → 37.05 | 1,170 | 118,840 |
| VCLProbe142.dll | 92.30 → 5.68 | 102.06 → 10.36 | 197 | 28,849 |

These are medians of five runs. Previously, building the table after PE load took an additional 13.53 ms and 2.99 ms respectively. Now the table is ready on first access. The standard interface returned the original raw blocks including padding: 119,417 EXE entries and 28,948 DLL entries.

| Families | Command, s before → after | Preparation, s | First acceptance, s | Last acceptance, s | Archived replay bytes/h |
|---|---:|---:|---:|---:|---:|
| #26 | 2.610 → 1.899 | 2.049 → 1.458 | 2.394 → 1.819 | 2.394 → 1.819 | 73,114 → 100,484 |
| #26 and #39 | 2.883 → 2.143 | 2.023 → 1.437 | 2.627 → 2.018 | 2.681 → 2.062 | 970,159 → 1,305,359 |

The full command sped up in all seven paired comparisons of both scenarios. The median dropped by 27.2% with one family and by 25.7% with two. Strict probe counts remained one and two respectively. This result applies to replay on a saved carrier.

All 147,689 significant VA/type pairs and both sorted address lists matched. The invalid block size was rejected during parsing. Format-valid address and type mutations differed from the original dictionary and matched the reference decoder on the mutated data. When substituted under the original hashes, all six mutations were rejected: EXE with `Reference binary changed`, DLL with `Changed DLL/MAP/DCU`. In the 49-body queue, all 38 archived proof hashes (3,793 bytes) matched. Nine bodies await bindings and two are excluded by pre-check.

The next measured candidate is reading and parsing `project.json` (133,286,600 bytes). A single measurement of the new loader took 0.452 s; for `native_ranges.json` (12,440,426 bytes), 0.126 s. These are single observations including file read and text decoding. The next series should test whether fetching and checking the used Pascal parameters from a versioned manifest suffices, including the case of a modified local `project.json`.

## Reproduction

```powershell
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/pe-relocations-20261119/measure.py
& ./.local/recovery-venv/Scripts/python.exe tools/test_recovery_pe_index.py
& ./.local/recovery-venv/Scripts/python.exe tools/test_recovery_queue.py
```

All repeats, SHA256 hashes of VA/type serializations, negative control outcomes, and queue results are in [results.json](results.json).
