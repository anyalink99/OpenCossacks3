# Guarded Physical Inventory v12 (Zero-Disk-Cache Parallel Fast Inventory)

`decomp/experiments/source-inventory-v12-20261214/inventory.py` is a drop-in, zero-disk-cache accelerated
wrapper around SHA-256-pinned `source-inventory-v10-20261208/inventory.py` (`9a55deb7ad1c51a673e6c3e1952e019ad081cfbb84ed24be8b59e1aefd324dab`).

## Usage

```bash
python decomp/experiments/source-inventory-v12-20261214/inventory.py \
    --output .local/inv-v12/physical --workers 8 --profile
```

## Optimizations (Zero New Disk Caches, Zero Weakened Checks)

1. **Flat O(N) prefix-indexed `storage_adapters()`:** Replaces the 409-deep nested `composed()` closure
   recursion in `native-index-audit-20261116/physical/inventory.py` while preserving exact `historic_reader()`
   and `retain()` semantics (`peel_seconds` reduced from ~59s to **27.8s**).
2. **Streaming per-layer manifest encoder (`StreamingManifestEncoder`):** Serializes each of the ~1,616
   `pascal_layers` at most once per process run, streams canonical SHA-256 without allocating 437 MB buffers,
   and keeps at most one materialized `project.json` in an LRU-1 `_AnnotatedBytes` slot (cutting peak RAM
   from ~8–11 GB to ~3–5 GB and eliminating ~11 minutes of redundant `json.dumps`).
3. **In-process sharing with post-run integrity verification (`InProcessSharing`):**
   - Shares immutable repository `Path.read_bytes()` reads and `hashlib.sha256` digests by immutable `bytes`
     identity (206,199 SHA hits per run), then re-reads and re-hashes every shared file on disk at the end of
     the run (18,664 files verified).
   - Shares read-only `project.json` and `project-manifest/layers/*.json` parses (57,308 JSON hits across
     1,514 shards) and verifies every cached shard against its `marshal` fingerprint at the end of the run.
     Mutable reference files (`recovery/accepted.json`, `native_ranges.json`, `delphi_metadata.json`) are
     never zero-copy shared.
4. **Multi-process adapter execution (`ProcessPoolExecutor`):** Offloads current-view and all 59
   `class-metadata-witness-*` DCC32 adapters across independent OS worker processes (independent Python GILs),
   overlapped with sequential execution of pre-revision manifest adapters in the main process. Every offloaded
   adapter is guarded by `_WorkerNeedsMainView` fallback if it requests any view-overridden manifest file, and
   all adapter results are applied in exact original sequential order `0..N-1`.
5. **Boundary-event CSV writer:** Emits `physical-ranges.csv` in **1.82s** (vs ~30s byte-by-byte loop).

## Verified Parity (HEAD `9851434895ee84aca1f327574bee00ffdc635e8a`)

| Artifact | Size (bytes) | SHA-256 vs `source-inventory-v10` |
| --- | ---: | --- |
| `physical-ranges.csv` | `33,248,207` | **EXACT MATCH** (`2490a223c9917327...`) |
| `owners.json` | `109,300,227` | **EXACT MATCH** (`9be89519253e7edb...`) |
| Primary metric | `5,619,589 / 5,768,048` (`310,082` ranges) | **EXACT MATCH** |
