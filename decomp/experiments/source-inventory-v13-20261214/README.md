# Inductive Delta Physical Inventory v13 (O(Delta), ~0.54s vs ~1,500s v10, Zero Disk Caches)

`decomp/experiments/source-inventory-v13-20261214/inventory.py` proves whole-image physical byte
ownership in **~0.54 seconds** (**~2,783x faster** than `source-inventory-v10`) using cryptographic
induction over Git's Merkle DAG (`decomp/toolchain/c3/git_merkle_anchor.py`) with **zero new disk
caches** and **zero weakened proofs**.

## How It Works

1. **BASE Anchor (`~48.6 KB`):** Encodes the verified per-byte `(origin, availability)` state of all
   `5,768,048` bytes of `cossacks.exe` via `zlib` (`49,734 B`), pinned by Git tree/blob OIDs of every
   critical file, compiler, checker, layer directory, and frozen inventory at `BASE`.
2. **Git Merkle Verification (~320 ms):**
   - `verify_anchor_against_git()` verifies every pinned Git OID at `BASE` (~108 ms).
   - `classify_delta(BASE, HEAD)` proves ZERO historical adapters, historical Pascal layers,
     historical ASM chunks, native binaries, compilers, or core checkers were modified (~211 ms).
     Any historical mutation immediately refuses delta mode (or delegates to full `v12` with `--fallback-v12`).
3. **O(Delta) Execution (~50 ms + new routes):**
   - Unpacks the 5.76 MB byte-state vector in **~30 ms** via C `bytes.translate`.
   - Executes ONLY newly added declarative `data_layers` (`data_layers.py`, with poisoned-opaque
     `b ^ 0xFF` replay), newly registered additive overlays, and newly added Pascal layer shards.
   - Enforces strict non-overlap against ALL `5,768,048` bytes of `BASE`, computes exact updated
     `primary_metric`, and writes `summary-v13.json`, `delta-owners.json`, and `next-anchor.json`.

## Measured Benchmark (`tests.py`, 5/5 PASS)

| Metric | `source-inventory-v10` | `source-inventory-v12` (full) | `source-inventory-v13` (delta) | Speedup vs `v10` |
| --- | ---: | ---: | ---: | ---: |
| Wall time | ~1,500 s | 564 s (~350 s 0-fallback) | **0.539 s** | **2,782.9x** |
| Peak RAM | ~8–11 GB | ~3–5 GB | **< 50 MB** | **~160x** |
| New disk caches | None | None | **None** | — |
