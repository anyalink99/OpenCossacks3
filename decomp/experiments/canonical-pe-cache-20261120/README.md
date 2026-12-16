# Last-Parsed PE Cache

The canonical builder creates a dedicated loader when preparing each build. The loader remembers one successfully parsed image. On the next lookup, it compares the full immutable `bytes` content and reuses the saved object on an exact match. A different image evicts the previous one. After a parse error, no image remains cached. The next build gets a fresh loader.

Compiled artifacts, compiler inputs, and MAP files undergo the same checks as before. The builder materializes MAP on every lookup, including when the same DLL pairs with a different MAP. This is verified by a test on the standard artifact-reading path. The new loader's hash is included in the builder context. The first run populates new disk cache keys.

## Local Verification

In three interleaved pairs, we ran the original loader and the standard cache across 492 authenticated lookups from `ranges-3`. Measured on Python 3.10 over the sequence of saved DLLs and MAPs. Peak is the single Windows process working set.

| Median | Original loader | Single-image cache |
| --- | ---: | ---: |
| PE parse and content lookup | 33.10 s | 16.16 s |
| Full archive replay with DLL/MAP read and binding check | 37.89 s | 21.00 s |
| Peak working set | 137.06 MiB | 138.83 MiB |

Parses dropped from 492 to 372. All 12,537 address and body-byte decisions matched, including 11,479 MAP decisions. For 11,902 bodies, the address and SHA-256 also matched the pinned proof. Another 11 layers follow the fresh compilation path outside the verified cache; their composition is recorded in the results.

The existing `ranges-3` EXE matched the reference byte-for-byte across all 5,768,048 bytes, and its size and SHA-256 matched the receipt. EXE verification covers the saved image. The effect of this change on a full fresh build has not yet been measured. [Data from all six runs](results.json)

## Reproduction

Run `test_pe_cache.py` on the recovery Python environment. For benchmarking, run `verify_archive.py ARCHIVE CACHE OUT`. `ARCHIVE` is a standalone snapshot of the `ranges-3` run with materialized manifest, build report, and saved EXE. `CACHE` is its local store of authenticated artifacts. `OUT` receives DLL/MAP copies and the report. Use an active claim for benchmarks.
