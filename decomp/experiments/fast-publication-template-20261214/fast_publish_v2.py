"""Unified Inductive O(Delta) Publication Validator v2 (<5-10s end-to-end vs ~3,600s, zero disk caches).

    python decomp/experiments/fast-publication-template-20261214/fast_publish_v2.py \
        --anchor .local/anchor-base.json --head HEAD --output .local/fast-pub-v2 \
        [--use-sparse] [--extra-data-layer path.json] [--nonce HEX]

Ties all 5 zero-disk-cache inductive pipelines into one end-to-end cryptographic publication gate:
1. Git Merkle Anchor & Delta Classification (`git_merkle_anchor.py`, ~0.2s) — proves zero mutation
   of all historical adapters, Pascal layers, ASM chunks, compilers, checkers, and native binaries.
2. Optional isolated Sparse Worktree checkout (`sparse_validate.py`, ~1.5s for ~520 files vs 150s
   for 54,608 files).
3. Fast Shard-Only Ledger & Catalog checks (`fast_ledger_check.py`, ~0.3-0.6s vs ~78s).
4. Inductive Delta Physical Inventory v13 (`source-inventory-v13-20261214/inventory.py`, ~0.54s vs
   ~1,500s) — verifies zero overlap against all 5,768,048 bytes of BASE and emits `next-anchor.json`.
5. Inductive Delta Whole-EXE Build (`delta_exe_build.py`, ~0.35s for data_layers / ~5.7s for 21 NASM
   chunks vs ~1,220s) — poisoned-opaque (`b ^ 0xFF`) inversion replay proving exact 5,768,048 B
   SHA-256 `1a88936e...`!
6. Fast Delta `cmw` verification (`run_cmw_fast.py --base-declarations`) for any newly added CMW route.
"""
from __future__ import annotations

import argparse
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import sys
import time
import uuid

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
TOOLCHAIN = ROOT / 'decomp/toolchain/c3'
if str(TOOLCHAIN) not in sys.path:
    sys.path.insert(0, str(TOOLCHAIN))

import delta_exe_build as DEB  # noqa: E402
import fast_ledger_check as FLC  # noqa: E402
import git_merkle_anchor as GMA  # noqa: E402
import sparse_validate as SV  # noqa: E402


def _load_v13():
    p = ROOT / 'decomp/experiments/source-inventory-v13-20261214/inventory.py'
    spec = importlib.util.spec_from_file_location('_fast_pub_v2_inv_v13', p)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def run_inductive_publication(
    root: Path,
    anchor: dict,
    head_rev: str = 'HEAD',
    output_dir: Path | None = None,
    use_sparse: bool = False,
    extra_data_layers: list[Path] | None = None,
    base_cmw_decl: Path | None = None,
    nonce: str | None = None,
    workers: int = 8,
) -> dict:
    """Execute the full O(Delta) cryptographic publication checkpoint and return detailed timing receipt."""
    t_all = time.perf_counter()
    nonce = nonce or uuid.uuid4().hex
    timings: dict[str, float] = {}
    out_dir = (output_dir or (root / '.local/fast-pub-v2')).resolve()
    out_dir.mkdir(parents=True, exist_ok=True)

    # Stage 1: Verify BASE anchor + Git Merkle delta once
    t1 = time.perf_counter()
    GMA.verify_anchor_against_git(root, anchor)
    delta = GMA.classify_delta(root, anchor['base_rev'], head_rev, allow_inventory_registration=True)
    timings['stage1_git_merkle_s'] = round(time.perf_counter() - t1, 3)
    if not delta.can_use_delta:
        raise ValueError('Inductive publication refused (historical inputs modified): ' + '; '.join(delta.invalidation_reasons))

    def _run_stages(work_root: Path):
        # Stage 2: Fast shard-only ledger + catalog checks
        t2 = time.perf_counter()
        led_res = FLC.fast_ledger_check(work_root, anchor, head_rev=head_rev)
        cat_res = FLC.fast_catalog_check(work_root, anchor, head_rev=head_rev)
        timings['stage2_ledger_catalog_s'] = round(time.perf_counter() - t2, 3)

        # Stage 3: Delta CMW verify (if any new CMW experiments were added!)
        t3 = time.perf_counter()
        cmw_verified = []
        for cmw_exp in delta.added_cmw_experiments:
            verify_py = work_root / 'decomp/experiments' / cmw_exp / 'verify.py'
            if verify_py.is_file():
                cmd = [sys.executable, str(HERE / 'run_cmw_fast.py')]
                if base_cmw_decl is not None and base_cmw_decl.is_file():
                    cmd += ['--base-declarations', str(base_cmw_decl)]
                cmd.append(str(verify_py))
                res = subprocess.run(cmd, cwd=work_root, capture_output=True, text=True, errors='replace')
                if res.returncode != 0:
                    raise RuntimeError(f'CMW verify failed for {cmw_exp}: {res.stderr[-1000:]}')
                cmw_verified.append(cmw_exp)
        timings['stage3_cmw_verify_s'] = round(time.perf_counter() - t3, 3)

        # Stage 4: Inductive Delta Physical Inventory v13
        t4 = time.perf_counter()
        v13 = _load_v13()
        inv_res = v13.run_delta(
            work_root, anchor, head_rev=head_rev,
            output_dir=out_dir / 'physical',
            extra_data_layers=extra_data_layers,
        )
        timings['stage4_inventory_v13_s'] = round(time.perf_counter() - t4, 3)

        # Stage 5: Inductive Delta Whole-EXE Build + Poisoned-Opaque Replay
        t5 = time.perf_counter()
        exe_res = DEB.build_delta_exe(
            work_root, anchor, head_rev=head_rev,
            output_exe=out_dir / 'cossacks.exe',
            nonce=nonce,
            extra_data_layers=extra_data_layers,
            workers=workers,
        )
        timings['stage5_delta_exe_s'] = round(time.perf_counter() - t5, 3)

        return led_res, cat_res, cmw_verified, inv_res, exe_res

    sparse_info = None
    if use_sparse:
        t_sp = time.perf_counter()
        with SV.sparse_worktree(root, head_rev=head_rev, base_rev=anchor['base_rev']) as (work_dir, s_info):
            sparse_info = s_info
            timings['sparse_checkout_s'] = round(s_info['checkout_ms'] / 1000.0, 3)
            led_res, cat_res, cmw_verified, inv_res, exe_res = _run_stages(work_dir)
        timings['sparse_total_overhead_s'] = round(time.perf_counter() - t_sp - (
            timings['stage2_ledger_catalog_s'] + timings['stage3_cmw_verify_s']
            + timings['stage4_inventory_v13_s'] + timings['stage5_delta_exe_s']
        ), 3)
    else:
        led_res, cat_res, cmw_verified, inv_res, exe_res = _run_stages(root)

    total_s = round(time.perf_counter() - t_all, 3)
    timings['total_seconds'] = total_s

    receipt = {
        'schema': 1,
        'route': 'inductive-fast-publish-v2',
        'passed': True,
        'nonce': nonce,
        'base_rev': anchor['base_rev'],
        'head_rev': delta.head_rev,
        'use_sparse': use_sparse,
        'sparse_info': sparse_info,
        'primary_metric': inv_res['primary_metric'],
        'delta_added_bytes': inv_res['delta_added_bytes'],
        'whole_file_byte_exact': exe_res['whole_file_byte_exact'],
        'exe_sha256': exe_res['sha256'],
        'ledger_mode': led_res['mode'],
        'catalog_mode': cat_res['mode'],
        'cmw_verified': cmw_verified,
        'timings': timings,
        'speedup_vs_3600s_route20': round(3600.0 / max(total_s, 0.001), 1),
    }
    (out_dir / 'fast-publish-v2-receipt.json').write_text(json.dumps(receipt, indent=2) + '\n', encoding='utf-8')
    return receipt


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--anchor', type=Path, required=True)
    parser.add_argument('--head', default='HEAD')
    parser.add_argument('--output', type=Path, default=ROOT / '.local/fast-pub-v2')
    parser.add_argument('--use-sparse', action='store_true', help='run inside isolated sparse detached worktree')
    parser.add_argument('--extra-data-layer', type=Path, action='append', default=[])
    parser.add_argument('--base-cmw-decl', type=Path, default=None)
    parser.add_argument('--nonce', default=None)
    parser.add_argument('--workers', type=int, default=min(8, os.cpu_count() or 1))
    args = parser.parse_args()
    anchor = json.loads(args.anchor.read_bytes())
    receipt = run_inductive_publication(
        ROOT, anchor, head_rev=args.head, output_dir=args.output,
        use_sparse=args.use_sparse, extra_data_layers=args.extra_data_layer,
        base_cmw_decl=args.base_cmw_decl, nonce=args.nonce, workers=args.workers,
    )
    print(json.dumps(receipt, indent=2))


if __name__ == '__main__':
    main()
