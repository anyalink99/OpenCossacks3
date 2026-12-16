# #12. Repeated Delphi Input Inventory in Full EXE Build

In checkpoint `b6fd2b9d`, compiler inventory took 82.64 s out of 251.08 s for the full EXE stage. On a sample of 24 layers, 18,492 `tool_digest` calls were recorded, stemming from repeated lookups of the same file first in the compiler directory and then in the library directory. The project has 776 library references and 27 helper references for a typical profile.

The canonical builder now records each file's canonical name and relative path in both inventories. On every reference it still reads the digest from the current inventory and checks it against the declared SHA-256. If a file lies outside the inventories, the builder reads it fresh. Table lifetime is scoped to the existing `tool_scan`. Project pre-inventory, compilation execution, and final inventory each get separate tables. The new lookup code is part of the artifact key.

Checks for sources, includes, Delphi configs, and collisions with generated files run on every probe. On the current project, 498 full inventories and the reasons for five refusals matched. Tests reproduce content replacement with preserved length and mtime, changing the reference SHA-256, adding and removing a library, switching root, nested directories, duplicate name via `..`, external file, and collision with a generated DRC.

## Three Pairs of Warm Builds

| Median | Original lookup | Path index | Savings |
| --- | ---: | ---: | ---: |
| Compiler inventory | 84.05 s | 50.48 s | 33.57 s (39.9%) |
| Full EXE stage | 243.04 s | 208.23 s | 34.80 s (14.3%) |

Across all six runs, project input SHA-256 hashes, the set of 575 artifact keys, and all 5,768,048 bytes of the EXE matched. In every run the cache served all 575 lookups. Recorded 1,995 inventory calls across 297 "directory + entry point" pairs and 1,601,985 declared references, including configurations that later refused. The new lookup built 2,409 file-location records across three scans. Warmup after the version change separately took 348.63 s with 197 hits. [Per-run measurements and tamper control](results.json)

In a separate run of the standard build stage, one byte of `ACCCTRL.DCU` was modified in a disposable snapshot while keeping file size and timestamp unchanged. The build failed after 9.67 s with exit code 1 and reason `Pinned compiler input changed`. No new success report was emitted. Afterwards the file was restored and verified against its original SHA-256.

## How to Reproduce

From the root of a separate prepared snapshot, run `test_inventory.py` and `compare_project.py` from this directory. The comparison reads the materialized `decomp/recovered/project.json`. For benchmarking, use one Python environment, one local canonical cache, and one snapshot path. Run build commands under an active claim. The builder writes the full EXE and report into `decomp/recovered/build` of that snapshot.

```powershell
$bench = 'decomp/experiments/compiler-inventory-20261120/benchmark.py'
python $bench indexed --cache $cache --nonce warmup --result .local/warmup.json
python $bench legacy  --cache $cache --nonce A1 --result .local/A1.json
python $bench indexed --cache $cache --nonce B1 --result .local/B1.json
```

`legacy` substitutes the original cache54 function only inside the benchmark process. Both sides share the same builder code, key policy, compiler, project files, and timers. Comparison requires matching keys and hit counts. `wall_seconds` covers the canonical full-EXE stage. `compiler_seconds` reports time spent inside compiler inventory after separating nested operations into their own categories.
