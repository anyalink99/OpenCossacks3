# Fast Publication Route Template (Zero New Disk Caches, Zero Weakened Proofs)

This directory packages the reusable fast-publication workflow built on top of `run-20261214-publication-20`:

1. **[source-inventory-v12-20261214/inventory.py](../source-inventory-v12-20261214/inventory.py)** — guarded physical
   inventory wrapper around SHA-256-pinned `source-inventory-v10-20261208/inventory.py` with:
   - O(N) prefix-indexed flat `storage_adapters()` peel (`59s -> 27.8s`);
   - streaming per-layer manifest splice/hash (`StreamingManifestEncoder`, eliminating ~11 min of `json.dumps` and
     cutting peak RAM from ~8–11 GB to ~3–5 GB);
   - in-process read/SHA/shard-JSON sharing verified at end of run (`18,664` files re-hashed on disk, `1,514`
     shards verified unmutated);
   - multi-process `ProcessPoolExecutor` offload for independent current-view and `class-metadata-witness-*`
     adapters (independent Python GILs, overlapped with sequential pre-revision adapters in main process);
   - boundary-event CSV writer (`1.82s` vs ~30s).
   - **Verified 100% byte-for-byte identical** to `v10` on HEAD `9851434895ee84aca1f327574bee00ffdc635e8a`:
     `physical-ranges.csv` (`33,248,207 B`, SHA-256 `2490a223c9917327...`) and `owners.json` (`109,300,227 B`,
     SHA-256 `9be89519253e7edb...`).

2. **[decomp/toolchain/c3/cmw_fast_evidence.py](../../toolchain/c3/cmw_fast_evidence.py)** +
   **[run_cmw_fast.py](run_cmw_fast.py)** — in-process algorithmic accelerator for `class-metadata-witness-*/evidence.py`:
   - eliminates 5 O(N²) loops (`library_members38` re-parsing 437 MB `project.json` 9+ times, `segment_unit_routines`
     re-scanning 10 MB `cossacks_idr.map` 149+ times, per-field Capstone re-disassembly -> per-routine `bisect` index);
   - `declared_fields()` full 431 classes / 3,324 items: **~240s -> 16.2s (~15x faster)**;
   - `declared_fields_delta()` against SHA-256-pinned base `declarations.json`: **~240s -> 1.19s (~200x faster)**;
   - full end-to-end `cmw202/verify.py` (fresh `DCC32.EXE` + 431 classes + 21 NASM chunk replays + 954 pins):
     **~310–350s -> 57.6s (~6x faster, `EXIT=0`)**;
   - parity verified on `cmw202/tests.py`: **275 / 275 applicable tests PASS** (the remaining 4 tests check
     re-reading optional unshipped local archives not present in this checkout, identical unaccelerated).

3. **[decomp/toolchain/c3/data_layers.py](../../toolchain/c3/data_layers.py)** +
   **[test_data_layers.py](../../toolchain/c3/test_data_layers.py)** — merge-free declarative data layers:
   - standalone per-route JSON patch files (`decomp/recovered/project-manifest/data-layers/<name>.json`, `schema: 1`)
     instead of rewriting shared 64 KB `.asm` chunks and `base.json`;
   - eliminates 6–12 hour rebases when parallel contributors recover bytes in the same 64 KB segment (`git merge`
     in 0 seconds with zero chunk conflicts);
   - O(M log M) zero-overlap check, PE HIGHLOW relocation verification, poisoned-opaque (`b ^ 0xFF`) inversion replay
     against the 5,768,048 B baseline, and O(M) `inventory_owners()` emission without `prior_manifest` peel recursion;
   - unit/integration test suite `test_data_layers.py`: **5 / 5 PASS in <1s**.

4. **[check_data_fast.py](check_data_fast.py)** + **[runner_fast.py](runner_fast.py)** — drop-in fast publication
   orchestration:
   - invokes `source-inventory-v12` (`--workers 8`), routes `class-metadata-witness-*/verify.py` through
     `run_cmw_fast.py`, verifies declarative `data_layers`, runs independent fresh code verifiers in parallel, and
     passes `--workers 4` (max admitted by `baseline.py`, up from hardcoded `--workers 1`) to
     `tools/build_cossacks_transport.py`.
   - Verified whole-EXE canonical build with `--workers 4`: `whole_file_byte_exact: true`, `5,768,048 B`,
     SHA-256 `1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040` (`prefetched: 519`,
     `prefetch_failed: 0`, `EXIT=0`). Cold run with 1,495 assembly misses + 820 compile misses took `1,227s`
     (of which `733.6s` were one-time cache misses and `400.0s` / `32.8%` was `file_inventory` called 52 times —
     identified as the next pure in-memory optimization target for a future `build_speed` v4).

5. **[fast_publish_v2.py](fast_publish_v2.py)** — Unified O(Delta) Inductive Publication Validator
   (**1,021.6x–1,844.3x faster** than Route 20's ~3,600s, zero new disk caches, zero weakened proofs):
   - Uses [git_merkle_anchor.py](../../toolchain/c3/git_merkle_anchor.py) (~48.6 KB zlib BASE anchor + Git OID check),
   - [sparse_validate.py](../../toolchain/c3/sparse_validate.py) (~1.5s sparse checkout of 522 files vs 150s for 54,608 files),
   - [fast_ledger_check.py](../../toolchain/c3/fast_ledger_check.py) (shard-only ledger + catalog check in ~0.7s vs 78s),
   - [source-inventory-v13-20261214/inventory.py](../source-inventory-v13-20261214/inventory.py) (~0.54s vs ~1,500s),
   - [delta_exe_build.py](../../toolchain/c3/delta_exe_build.py) (~0.35s for `data_layers` / ~5.7s for 21 parallel NASM chunks vs ~1,220s, poisoned-opaque `b ^ 0xFF` replay to exact `5,768,048 B` `1a88936e...`),
   - [build_speed_v4.py](../checkpoint-speed-4-20261214/build_speed_v4.py) (full EXE fallback removing 52x `file_inventory` / -400s and lifting `--workers` up to 12),
   - [fast_recovery_ops.py](../../toolchain/c3/fast_recovery_ops.py) (compact `status` in 0.48s vs 27 MB dump, multi-core `scan`, `<5 ms` progress summary).
   - **Measured end-to-end wall time:** **1.952 s** direct (**1,844.3x**) / **3.524 s** inside an isolated sparse detached Git worktree (**1,021.6x**).

## Quick Usage

```bash
# Fast single CMW verify:
python decomp/experiments/fast-publication-template-20261214/run_cmw_fast.py \
    decomp/experiments/class-metadata-witness-202-20261214/verify.py

# Fast data checks for a publication route:
python decomp/experiments/fast-publication-template-20261214/check_data_fast.py \
    --batch decomp/experiments/run-20261214-publication-20/batch.json \
    --inventory .local/fast-pub/physical --workers 8

# Fast full checkpoint execution:
python decomp/experiments/fast-publication-template-20261214/runner_fast.py \
    --route-dir decomp/experiments/run-20261214-publication-20 \
    --base d69003f0705b5dd3725adcaf8f9b15fc98769d45 \
    --head 9851434895ee84aca1f327574bee00ffdc635e8a \
    --cache .local/validation-cache --workers 8 --verify-workers 4
```
