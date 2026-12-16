# PE Index and MAP Symbol Owner Lookup in the Standard Builder

Comparison base: `36df07bf`. The canonical builder uses a verified `HIGHLOW` index on a single-PE cache miss. A general loader is used for other layouts. Direct access to the raw relocation table remains available on demand. Both implementation files are included in the disk cache context.

MAP sorts module contribution boundaries and sweeps them together with symbols by address. Active contributions of the same owner are counted with multiplicity. With multiple distinct owners, the symbol remains ambiguous. Right bounds are half-open, and code and data are handled separately. Name formatting, qualification, proven-address selection, and overload checking keep their prior rules.

## Contribution of Changes

Three runs per mode in interleaved order. All modes enable the single-PE cache, achieving 120 hits out of 492. Medians:

| Variant | Full archive run | PE load | MAP index | Peak working set |
| --- | ---: | ---: | ---: | ---: |
| Base | 22.46 s | 17.33 s | 4.48 s | 139.06 MiB |
| Fast PE only | 6.68 s | 1.91 s | 4.15 s | 102.72 MiB |
| MAP owners only | 21.23 s | 17.36 s | 3.11 s | 142.28 MiB |
| Both changes | **4.96 s** | 1.91 s | 2.37 s | **107.25 MiB** |

The full run dropped by 17.50 s (77.9%). With the old MAP, fast PE saved 15.78 s. With fast PE already enabled, the MAP index saved another 1.72 s. Replacing MAP alone reduced the full-run median by 1.23 s. The measurement covers reading saved DLL/MAP files and bindings; full canonical build wall time was not measured here. [All 12 runs](results.json)

## Verification

- All 12,537 decisions matched on address and bytes, including 11,479 MAP bindings. For 11,902 bodies, the pinned compiled-body fingerprint was also checked.
- Across 294 unique PEs, sections, imports, exports, relocation addresses, and relocation types all matched. On eight images, the lazily queried raw relocation table was separately checked. Controls test an invalid block size, shifted address, and fallback path for another relocation type.
- Across 269 unique DLL/MAP pairs, both implementations emitted **331,371 identical records** in the same order. Separate tests verify repeated contributions from one owner, overlapping distinct owners, owner transitions at boundaries, empty contributions, corrupted sizes, and independent segments.
- On the legacy archive path, full results matched across 17 bodies and eight shared-binding swap controls.

To reproduce, run `benchmark.py ARTIFACTS OUT` under an active claim. `ARTIFACTS` is the directory of a saved `canonical-pe-cache-20261120/verify_archive.py` run. The builder uses both indexes by default.
