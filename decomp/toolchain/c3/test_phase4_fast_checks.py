"""Benchmark & verification suite for Phase 4: sparse_validate.py + fast_ledger_check.py."""
import json
from pathlib import Path
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))

import fast_ledger_check as FLC  # noqa: E402
import git_merkle_anchor as GMA  # noqa: E402
import sparse_validate as SV  # noqa: E402


def main():
    phys_dir = ROOT / '.local/inv-v12-final'
    if not (phys_dir / 'summary.json').exists():
        phys_dir = ROOT / '.local/coverage30p20/physical'
    anchor = GMA.build_anchor(ROOT, '9851434895ee84aca1f327574bee00ffdc635e8a', phys_dir)

    # 1. Fast ledger + catalog check on 985143489 -> 0aa0ece8a
    res_led = FLC.fast_ledger_check(ROOT, anchor, head_rev='0aa0ece8a7037dd7cf51c8d28707924bb5013cc3')
    assert res_led['status'] == 'current'
    res_cat = FLC.fast_catalog_check(ROOT, anchor, head_rev='0aa0ece8a7037dd7cf51c8d28707924bb5013cc3')
    assert res_cat['status'] == 'current'

    # 2. Sparse worktree benchmark vs 150s full git worktree add!
    t0 = time.perf_counter()
    with SV.sparse_worktree(ROOT, head_rev='0aa0ece8a7037dd7cf51c8d28707924bb5013cc3',
                            base_rev='9851434895ee84aca1f327574bee00ffdc635e8a') as (work_dir, info):
        # Verify critical files exist while 54,000+ historical files were skipped!
        assert (work_dir / 'decomp/toolchain/c3/data_layers.py').is_file()
        assert (work_dir / 'decomp/game/cossacks.exe').is_file()
        assert (work_dir / 'recovery/accepted.json').is_file()
        n_checked_out = sum(1 for p in work_dir.rglob('*') if p.is_file() and '.git' not in p.parts)
        assert n_checked_out < 1000, f'Sparse worktree checked out too many files: {n_checked_out}'
    total_sparse_s = time.perf_counter() - t0

    print(json.dumps({
        'passed': True,
        'tests': 3,
        'fast_ledger_ms': res_led['elapsed_ms'],
        'ledger_speedup_vs_71_2s': round(71220.0 / max(res_led['elapsed_ms'], 0.1), 1),
        'fast_catalog_ms': res_cat['elapsed_ms'],
        'catalog_speedup_vs_6_84s': round(6840.0 / max(res_cat['elapsed_ms'], 0.1), 1),
        'sparse_checkout_ms': info['checkout_ms'],
        'sparse_files_checked_out': n_checked_out,
        'sparse_total_with_cleanup_s': round(total_sparse_s, 3),
        'worktree_speedup_vs_150s': round(150.0 / max(info['checkout_ms'] / 1000.0, 0.01), 1),
    }, indent=2))


if __name__ == '__main__':
    main()
