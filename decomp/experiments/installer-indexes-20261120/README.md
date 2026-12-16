# Pascal Installer Indexes and Layer Preparation Profile

Baseline is `594177d5`, including the faster compiler inventory from #12. The installer processes 12,605 bodies including stock DCUs. Under the legacy algorithm on the accepted manifest, placement checks execute 79,436,710 interval comparisons and binary-remainder accounting runs 94,978,675 address checks. The accepted-source registry is accounted separately.

The installer pre-sorts half-open file ranges across all layers and checks neighbors; VA-to-file-offset agreement is still verified for every installed body. For remainder accounting, the installer sorts the 7,535 entries once by starting VA and builds prefix sums of sizes; two binary searches return exactly the entries whose start lies inside a body, counting each entry's full size. An independent scan of all functions confirmed 2,069 counted entries and 3,860 bytes.

MAP files are read on every request. The cache key combines the SHA-256 of all read bytes, the PE image base, and the ordered section names, characteristics, and RVAs—covering all image data read by `library_batch.map_entries`. The cache lives for a single installer invocation and holds up to eight recently used indexes. Body code, boundaries, binding kind, and proofs are still checked against each layer's actual DLL.

## Medians Across Three Warm Series

| Variant | Full EXE stage | Overlap check | Remainder accounting + index build | MAP index building |
| --- | ---: | ---: | ---: | ---: |
| Original | 207.61 s | 7.485 s | 6.925 s | 21.55 s |
| Two range indexes | 195.35 s | 0.008 s | 0.047 s | 21.14 s |
| Ranges + MAP | **178.93 s** | 0.008 s | 0.047 s | 5.02 s |

Range indexes cut full-stage median time by 12.26 s, and MAP reuse saved another 16.42 s—total savings of **28.68 s (13.8%)** over the local baseline. Across all nine runs, 575 cache keys and hit counts, the sequence of 11,547 MAP bindings, all coverage-report fields, and all 5,768,048 EXE bytes matched identically. Warmup with the new installer took 316.65 s with 197 hits out of 575 and is reported separately. [Measurements and fingerprints](results.json)

## Layer Preparation

In the standard path, 503 layers triggered 492 PE loader calls, with median image parsing of **52.57 s**. Direct file writes took 0.66 s, reads 0.40 s, and waiting on Delphi processes 1.04 s, leaving 3.52 s of self-time in layer preparation. These figures apply to warm builds; nested artifact and inventory work appear in separate profile phases.

Across 472 MAP requests there were 280 distinct content-plus-layout keys. The 8-entry bounded cache served 167 repeats, requiring 305 total builds including 25 rebuilds after eviction.

Post-benchmark analysis inspected authenticated compilation records from the final run: 492 PE loads covered 295 compilation keys and 294 distinct image SHA-256 hashes (198 repeats). On that sequence, a 1-entry last-image cache would hit 120 times and an 8-entry LRU would hit 171 times. Before reusing parsed PE objects, callers must be audited for mutations and time/memory impact measured.

## Benchmark Variants

- `original` runs the install function from Git revision `594177d5` with two timer pairs immediately around the old loops.
- `ranges` enables both range indexes while rebuilding the MAP index on every request.
- `combined` runs the standard installer with all three changes enabled.

All variants run in separate processes inside one throwaway materialized snapshot under an active claim, sharing identical producer code, compiler version, cache path, and inputs. After warmup, order rotates cyclically across three series. Each stage includes building and byte-checking the full EXE; publishing checkpoints include additional stages.

```powershell
$bench = 'decomp/experiments/installer-indexes-20261120/benchmark.py'
python $bench combined --cache $cache --nonce warm --result .local/warm.json
python $bench original --cache $cache --nonce A1 --result .local/A1.json
python $bench ranges   --cache $cache --nonce B1 --result .local/B1.json
python $bench combined --cache $cache --nonce C1 --result .local/C1.json
python decomp/experiments/installer-indexes-20261120/compare_ranges.py
python decomp/experiments/fixed-map-bindings-127/test_map_binding.py
```
