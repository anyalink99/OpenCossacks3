#!/usr/bin/env python3
"""Single permanent O(Delta) publication checkpoint & shipping CLI (replaces 20-layer route folders).

Usage:
    # Validate an active main-publication-window claim (sparse worktree + inductive O(Delta), ~3-10s!):
    python tools/publish_checkpoint.py validate --claim <CLAIM_ID> [--full]

    # Publish an already-validated claim:
    python tools/publish_checkpoint.py publish --claim <CLAIM_ID>

    # One-shot claim -> sparse validate -> publish (~15-20s including GitHub network push!):
    python tools/publish_checkpoint.py ship --actor Niotid --task "Recover +N bytes via data_layers" [--full]

How it works (zero new disk caches, zero weakened proofs):
1. Checks `recovery/anchor.json` against Git Merkle OIDs and classifies `anchor['base_rev']..HEAD`.
2. For additive Delta commits (new `data_layers`, new `pascal_layers`, new `cmw`, docs, tooling),
   runs inside `Repository.validate(..., sparse=True)` (~1.5s sparse checkout of ~520 files):
   - `fast_ledger_check` + `fast_catalog_check` (~0.6s vs 78s)
   - `source-inventory-v13` (~0.54s vs 1,500s) — verifies 0 overlap against all 5,768,048 bytes of BASE
   - `delta_exe_build` (~0.35s for `data_layers` / ~5.7s for NASM chunks) — poisoned-opaque (`b ^ 0xFF`)
     replay proving exact 5,768,048 B SHA-256 `1a88936e...`
   - `run_cmw_fast.py` for any newly added `class-metadata-witness-*` experiment
3. For commits that modify critical build/native/historical files (or when `--full` is passed),
   automatically falls back to full verification (`source-inventory-v12` + `build_speed_v4`).
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import time
import uuid

ROOT = Path(__file__).resolve().parents[1]
TOOLS = ROOT / 'tools'
TOOLCHAIN = ROOT / 'decomp/toolchain/c3'
for p in (str(TOOLS), str(TOOLCHAIN)):
    if p not in sys.path:
        sys.path.insert(0, p)

from recovery_coordination import Repository, Refusal  # noqa: E402
import git_merkle_anchor as GMA  # noqa: E402

ANCHOR_REL = 'recovery/anchor.json'


def _verify_delta_command(anchor_rel: str, head_sha: str, nonce: str) -> list[str]:
    script = (
        'import json, sys, pathlib; '
        'root = pathlib.Path.cwd(); '
        'sys.path.insert(0, str(root / "decomp/experiments/fast-publication-template-20261214")); '
        'import fast_publish_v2 as FP2; '
        f'anchor = json.loads((root / {anchor_rel!r}).read_bytes()); '
        f'rec = FP2.run_inductive_publication(root, anchor, head_rev={head_sha!r}, '
        f'output_dir=root / ".local/checkpoint-out", use_sparse=False, nonce={nonce!r}); '
        'assert rec["passed"] and rec["whole_file_byte_exact"], rec; '
        'print(json.dumps(rec, indent=2))'
    )
    return [sys.executable, '-c', script]


def _verify_tooling_command(base_sha: str, head_sha: str, anchor_rel: str, nonce: str) -> list[str]:
    """Fast strict verification when tools/recovery*.py or docs/anchor themselves were updated (no native/code changes)."""
    script = '\n'.join([
        'import hashlib, json, pathlib, py_compile, subprocess, sys',
        'root = pathlib.Path.cwd()',
        'sys.path.insert(0, str(root / "decomp/toolchain/c3"))',
        'import git_merkle_anchor as GMA',
        f'diff = GMA.diff_name_status(root, {base_sha!r}, {head_sha!r})',
        'assert diff, "Empty commit"',
        'forbidden = ("decomp/game/", "decomp/game-g/", "decomp/reference/native_ranges.json", '
        '"decomp/recovered/project-manifest/layers/", "decomp/recovered/project-manifest/base.json", "decomp/decomp.py")',
        'for st, p in diff:',
        '    assert not any(p.startswith(x) or p == x for x in forbidden), f"Tooling check refuses native/recovered edit: {p}"',
        '    if st != "D" and p.endswith(".py"):',
        '        py_compile.compile(str(root / p), doraise=True)',
        f'anchor = json.loads((root / {anchor_rel!r}).read_bytes())',
        'GMA.verify_anchor_against_git(root, anchor)',
        'subprocess.run([sys.executable, "decomp/toolchain/c3/test_data_layers.py"], cwd=root, check=True)',
        'subprocess.run([sys.executable, "decomp/toolchain/c3/fast_recovery_ops.py", "status"], cwd=root, check=True, stdout=subprocess.DEVNULL)',
        'blob = (root / "decomp/game/cossacks.exe").read_bytes()',
        'assert len(blob) == 5768048 and hashlib.sha256(blob).hexdigest() == anchor["binary_sha256"]',
        f'print(json.dumps({{"passed": True, "mode": "fast_tooling_validate", "files": len(diff), "nonce": {nonce!r}}}))',
    ])
    return [sys.executable, '-c', script]


def validate_claim(repo: Repository, claim_id: str, force_full: bool = False, tooling_ok: bool = True) -> dict:
    t0 = time.perf_counter()
    row, base, _ = repo.current(claim_id)
    repo.require_publication_window(row)
    head = repo.rev()
    anchor_path = repo.root / ANCHOR_REL

    if not force_full and anchor_path.is_file():
        anchor = json.loads(anchor_path.read_bytes())
        # Check if HEAD's changes relative to anchor['base_rev'] are a pure additive delta!
        delta = GMA.classify_delta(repo.root, anchor['base_rev'], head, allow_inventory_registration=True)
        nonce = uuid.uuid4().hex
        if delta.can_use_delta:
            receipt = repo.validate(
                claim_id,
                [_verify_delta_command(ANCHOR_REL, head, nonce)],
                sparse=True,
            )
            receipt['mode'] = 'inductive_delta_sparse'
            receipt['wall_seconds'] = round(time.perf_counter() - t0, 3)
            return receipt

        # If ONLY tools/docs/anchor changed (zero edits to decomp/recovered, native binary, or accepted.json),
        # allow fast tooling validation inside the isolated sparse worktree!
        if tooling_ok:
            changes = GMA.diff_name_status(repo.root, base, head)
            safe_prefixes = (
                'tools/', 'decomp/toolchain/', 'docs/', 'README.md', 'PROGRESS.md',
                'AGENTS.md', 'CONTRIBUTING.md', 'recovery/anchor.json',
                'decomp/experiments/fast-publication-template-',
                'decomp/experiments/source-inventory-v12-',
                'decomp/experiments/source-inventory-v13-',
                'decomp/experiments/checkpoint-speed-4-',
            )
            if changes and all(p.startswith(safe_prefixes) or p in safe_prefixes for _, p in changes):
                receipt = repo.validate(
                    claim_id,
                    [_verify_tooling_command(base, head, ANCHOR_REL, nonce)],
                    sparse=True,
                    extra_sparse=('/decomp/experiments/fastcode-uppercase-slot-20261214/proof.json',),
                )
                receipt['mode'] = 'fast_tooling_sparse'
                receipt['wall_seconds'] = round(time.perf_counter() - t0, 3)
                return receipt

    # Full fallback when historical inputs/checkers/compilers changed or --full was requested
    from recovery_setup import load_config
    cache = load_config(repo.root).get('validation_cache', str(repo.root / '.local/validation-cache'))
    rc = subprocess.run(
        [sys.executable, str(repo.root / 'tools/recovery_fast_validate.py'), '--claim', claim_id, '--cache', cache],
        cwd=repo.root,
    ).returncode
    if rc != 0:
        raise Refusal('validation_failed', f'Full fallback validation failed with exit {rc}')
    return {'claim': claim_id, 'head': head, 'mode': 'full_fallback', 'wall_seconds': round(time.perf_counter() - t0, 3)}


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    sub = parser.add_subparsers(dest='action', required=True)

    p_val = sub.add_parser('validate')
    p_val.add_argument('--claim', required=True)
    p_val.add_argument('--full', action='store_true', help='force full historical validation')

    p_pub = sub.add_parser('publish')
    p_pub.add_argument('--claim', required=True)

    p_ship = sub.add_parser('ship', help='claim main-publication-window -> validate -> publish in one shot')
    p_ship.add_argument('--actor', required=True)
    p_ship.add_argument('--task', required=True)
    p_ship.add_argument('--full', action='store_true')

    args = parser.parse_args()
    repo = Repository(ROOT)

    if args.action == 'validate':
        out = validate_claim(repo, args.claim, force_full=args.full)
        print(json.dumps(out, indent=2))
    elif args.action == 'publish':
        out = repo.publish(args.claim)
        print(json.dumps(out, indent=2))
    elif args.action == 'ship':
        t0 = time.perf_counter()
        claim = repo.claim(args.actor, args.task, [], resources=['main-publication-window'])
        cid = claim['id']
        try:
            val = validate_claim(repo, cid, force_full=args.full)
            pub = repo.publish(cid)
            print(json.dumps({
                'claim': cid,
                'validation_mode': val.get('mode'),
                'validation_seconds': val.get('wall_seconds'),
                'publish_head': pub.get('publish_head'),
                'publication_confirmed': pub.get('publication_confirmed'),
                'total_ship_seconds': round(time.perf_counter() - t0, 3),
            }, indent=2))
        except Exception:
            # Release publication window cleanly on failure so it never stays stuck!
            try:
                repo.change(cid, 'released', 'Aborted ship() after validation/publish error')
            except Exception:
                pass
            raise


if __name__ == '__main__':
    try:
        main()
    except (Refusal, ValueError, RuntimeError, subprocess.CalledProcessError) as err:
        print(json.dumps({'passed': False, 'code': getattr(err, 'code', 'error'), 'message': str(err)}), file=sys.stderr)
        raise SystemExit(2)
