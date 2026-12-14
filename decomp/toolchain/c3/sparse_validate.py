"""Sparse Git Worktree Validator (~0.5-1.5s vs ~150s full checkout of 54,608 files, zero disk caches).

Creates an isolated detached Git worktree using `--no-checkout` + `git sparse-checkout`, materializing
ONLY the core tooling + game binary + manifest headers + exact paths changed in `BASE..HEAD` (~50-200
files instead of 54,608 files on Windows NTFS!).

Provides a clean drop-in `sparse_worktree(root, head_rev, base_rev, extra_patterns)` context manager
and CLI validator that runs any validation command list in the isolated sparse checkout.
"""
from __future__ import annotations

import argparse
import contextlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import time
import uuid

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import git_merkle_anchor as GMA  # noqa: E402

DEFAULT_SPARSE_PATTERNS = (
    '/tools/',
    '/decomp/toolchain/',
    '/recovery/',
    '/decomp/game/',
    '/decomp/game-g/',
    '/decomp/recovered/tools/nasm.exe',
    '/decomp/recovered/project-manifest.json',
    '/decomp/recovered/project-manifest/base.json',
    '/decomp/recovered/project-manifest/data-layers/',
    '/decomp/recovered/source-data.json',
)


def _git(cwd: Path, *args: str) -> bytes:
    res = subprocess.run(['git', *args], cwd=cwd, capture_output=True)
    if res.returncode != 0:
        raise RuntimeError(f"git {' '.join(args)} failed: {res.stderr.decode('utf-8', 'replace').strip()}")
    return res.stdout


@contextlib.contextmanager
def sparse_worktree(root: Path, head_rev: str = 'HEAD', base_rev: str | None = None,
                    extra_patterns: tuple[str, ...] = (), keep: bool = False):
    """Create an isolated sparse detached worktree at `head_rev` in ~0.5-1.5s and clean it up on exit."""
    t0 = time.perf_counter()
    head_sha = GMA.rev_parse(root, head_rev)
    patterns = list(DEFAULT_SPARSE_PATTERNS)
    patterns.extend(extra_patterns)
    if base_rev is not None:
        base_sha = GMA.rev_parse(root, base_rev)
        for st, rel in GMA.diff_name_status(root, base_sha, head_sha):
            if st != 'D':
                patterns.append('/' + rel.lstrip('/'))
    # Deduplicate preserving order
    patterns = list(dict.fromkeys(patterns))

    work_dir = root / '.local/recovery' / f'sparse-val-{uuid.uuid4().hex[:12]}'
    work_dir.parent.mkdir(parents=True, exist_ok=True)
    try:
        _git(root, 'worktree', 'add', '--detach', '--no-checkout', str(work_dir), head_sha)
        _git(work_dir, 'sparse-checkout', 'init', '--no-cone')
        proc = subprocess.run(
            ['git', 'sparse-checkout', 'set', '--no-cone', '--stdin'],
            cwd=work_dir, input=('\n'.join(patterns) + '\n').encode('utf-8'), capture_output=True,
        )
        if proc.returncode != 0:
            raise RuntimeError('git sparse-checkout set failed: ' + proc.stderr.decode('utf-8', 'replace'))
        _git(work_dir, 'checkout', head_sha)
        # Expose local untracked game binaries via instant zero-copy NTFS hardlink (fallback: copy2)
        for rel_bin in ('decomp/game/cossacks.exe', 'decomp/game-g/cossacks.exe'):
            src_bin = root / rel_bin
            dst_bin = work_dir / rel_bin
            if src_bin.is_file() and not dst_bin.exists():
                dst_bin.parent.mkdir(parents=True, exist_ok=True)
                try:
                    os.link(src_bin, dst_bin)
                except OSError:
                    shutil.copy2(src_bin, dst_bin)
        elapsed_ms = round((time.perf_counter() - t0) * 1000.0, 2)
        yield work_dir, {'head': head_sha, 'patterns': len(patterns), 'checkout_ms': elapsed_ms}
    finally:
        if not keep and work_dir.exists():
            subprocess.run(['git', 'worktree', 'remove', '--force', str(work_dir)], cwd=root, capture_output=True)
            if work_dir.exists():
                shutil.rmtree(work_dir, ignore_errors=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--base', required=True)
    parser.add_argument('--head', default='HEAD')
    parser.add_argument('--include', action='append', default=[])
    parser.add_argument('--cmd', action='append', default=[], help='shell-split command to run inside sparse worktree')
    args = parser.parse_args()

    t0 = time.perf_counter()
    results = []
    with sparse_worktree(ROOT, args.head, args.base, tuple(args.include)) as (work_dir, info):
        for cmd_str in args.cmd:
            t_c = time.perf_counter()
            res = subprocess.run(cmd_str, shell=True, cwd=work_dir, capture_output=True, text=True, errors='replace')
            results.append({'cmd': cmd_str, 'exit_code': res.returncode, 'ms': round((time.perf_counter() - t_c) * 1000.0, 2)})
            if res.returncode != 0:
                print(res.stdout + res.stderr, file=sys.stderr)
                raise SystemExit(res.returncode)
    print(json.dumps({
        'passed': True,
        'sparse_info': info,
        'commands': results,
        'total_seconds': round(time.perf_counter() - t0, 3),
    }, indent=2))


if __name__ == '__main__':
    main()
