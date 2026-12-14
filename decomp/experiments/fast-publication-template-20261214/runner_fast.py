"""Fast publication route runner template (zero new disk caches, zero weakened proofs).

Template derived from run-20261214-publication-20/runner.py with four pure algorithmic/parallel speedups:
1. Data checks run via fast-publication-template-20261214/check_data_fast.py:
   - source-inventory-v12-20261214/inventory.py (parallel adapters, O(N) peel, streaming splice/hash, verified sharing)
   - class-metadata-witness-*/verify.py via cmw_fast_evidence (~15x full / ~200x delta, exact parity)
   - declarative merge-free data_layers.py (0-second git merge across parallel contributors)
2. Whole-EXE canonical build uses --workers <N> (default min(8, os.cpu_count())) instead of hardcoded --workers 1,
   activating checkpoint-speed-3-20261127/build_speed.py's existing thread-safe parallel layer prefetch.
3. Independent fresh code verifiers (those not requiring revision_view mutation of project.json) run in parallel
   across --verify-workers threads with deterministic exit checking.
4. Supports dry-run timing diagnostics via --workers / --verify-workers without changing any proof gate.

To instantiate for publication route N: copy this folder (or import runner_fast), set BASE, OUTPUT, and batch.json.
"""
import argparse
from concurrent.futures import ThreadPoolExecutor, as_completed
import contextlib
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import sys
import tempfile
import time
import uuid

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
SCRIPT = Path(__file__).resolve().relative_to(ROOT).as_posix()
TRANSPORT = "decomp/experiments/run-20261205-publication-17/compiler_paths_v3.py"
BUILD = "tools/build_cossacks_transport.py"
CATALOG = "decomp/experiments/native-index-integration-20261203/generate.py"
CHECK_DATA_FAST = (HERE / "check_data_fast.py").relative_to(ROOT).as_posix()


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def run_fast_checkpoint(route_dir: Path, base_rev: str, output_dir: Path, head: str, cache: Path,
                        nonce: str, with_map: bool = False, workers: int = None, verify_workers: int = None):
    """Execute a full publication checkpoint for `route_dir` using parallel inventory v12, build_speed, and verifiers."""
    if workers is None:
        workers = min(8, os.cpu_count() or 1)
    if verify_workers is None:
        verify_workers = min(4, os.cpu_count() or 1)

    t0 = time.perf_counter()
    common = load("combined_checkpoint", ROOT / "decomp/experiments/combined-53-20261124/checkpoint.py")
    if str(ROOT / "tools") not in sys.path:
        sys.path.insert(0, str(ROOT / "tools"))
    import recovery_dcu_retirement as dcu_v1  # noqa: E402
    import recovery_dcu_retirement_v2 as dcu_v2  # noqa: E402
    import recovery_source_revision_v3 as source_revision  # noqa: E402
    import recovery_source_revision_history_v7 as history  # noqa: E402
    import project_manifest  # noqa: E402
    dcu_v1.normalize_previous = dcu_v2.normalize_previous

    route_runner = load("route_runner_mod", route_dir / "runner.py")
    batch_path = route_dir / "batch.json"
    batch = json.loads(batch_path.read_bytes())

    git, invoke, require = common.git, common.invoke, common.require
    require(git("rev-parse", "HEAD").decode().strip() == head, "Wrong checkpoint snapshot")
    git("merge-base", "--is-ancestor", base_rev, head)
    git("diff", "--quiet", "HEAD", "--")

    ledger_file = ROOT / "recovery/accepted.json"
    ledger = json.loads(ledger_file.read_bytes())
    prior = json.loads(git("show", base_rev + ":recovery/accepted.json"))
    verifiers = ledger["experiment_verifiers"]
    require(set(ledger["experiments"]) == set(verifiers), "Incomplete proof assignments")
    require(all(verifiers.get(name) == path for name, path in prior["experiment_verifiers"].items()),
            "Historical verifier assignment changed")
    fresh = sorted({verifiers[name] for name in set(verifiers) - set(prior["experiment_verifiers"])})
    require(len(fresh) == batch["fresh_verifiers"], "Fresh proof assignments differ from the batch")

    current = json.loads((ROOT / "decomp/recovered/project.json").read_bytes())
    record = history.load_record(lambda path: (ROOT / path).read_bytes())
    history.check_record(lambda path: (ROOT / path).read_bytes(), current, record)
    views = route_runner.chained_views(project_manifest.load_git(ROOT, base_rev), current, record, fresh)

    output_dir.mkdir(parents=True, exist_ok=True)
    phase_timings = {}

    def timed_invoke(label, *cmd_args):
        ts = time.perf_counter()
        invoke(*cmd_args)
        phase_timings[label] = round(time.perf_counter() - ts, 3)

    # 1. Audit
    timed_invoke("audit", common.SCRIPT, "audit", "--stage", route_dir.name, "--previous", base_rev, "--head", head)

    # 2. Fresh code verifiers: parallel for independent verifiers, sequential for revision_view mutations
    plain_fresh = [v for v in fresh if v not in views]
    view_fresh = [v for v in fresh if v in views]
    with route_runner.owned_temp():
        if plain_fresh:
            ts = time.perf_counter()
            if verify_workers > 1 and len(plain_fresh) > 1:
                with ThreadPoolExecutor(max_workers=verify_workers) as ex:
                    futs = {ex.submit(invoke, TRANSPORT, v): v for v in plain_fresh}
                    for fut in as_completed(futs):
                        fut.result()
            else:
                for v in plain_fresh:
                    invoke(TRANSPORT, v)
            phase_timings["fresh_verifiers_parallel"] = round(time.perf_counter() - ts, 3)
        for v in view_fresh:
            with route_runner.revision_view(current, record, views[v]):
                timed_invoke("proof/" + Path(v).parent.name, TRANSPORT, v)

    # 3. Data checks: swap route check_data.py for check_data_fast.py (inventory v12 + cmw_fast_evidence + data_layers)
    for verifier in batch["data_checks"]:
        if Path(verifier).name == "check_data.py":
            timed_invoke(
                "data/check_data_fast",
                CHECK_DATA_FAST,
                "--batch", str(batch_path),
                "--inventory", str(output_dir / "physical"),
                "--workers", str(workers),
            )
        else:
            transport = [TRANSPORT] if verifier in batch["dcc_checks"] else []
            timed_invoke("data/" + Path(verifier).parent.name, *transport, verifier)

    # 4. Catalog check
    timed_invoke("catalog", CATALOG, "--check")

    # 5. Whole-EXE canonical build with parallel --workers N (clamped to baseline.py's max 4, vs hardcoded 1!)
    build_workers = max(1, min(4, workers))
    timed_invoke("exe_build", BUILD, "--cache", str(cache), "--workers", str(build_workers), "--nonce", nonce)

    image = (ROOT / "decomp/recovered/build/cossacks.exe").read_bytes()
    reference = (ROOT / "decomp/game/cossacks.exe").read_bytes()
    receipt = json.loads((ROOT / ".local/baseline95/current.json").read_bytes())
    require(len(image) == 5768048 and image == reference and hashlib.sha256(image).hexdigest() == common.BASELINE,
            "Pinned whole image differs")
    require(receipt["route"] == "canonical-cache95" and receipt["request_nonce"] == nonce
            and receipt["whole_file_byte_exact"] and receipt["sha256"] == common.BASELINE,
            "Canonical receipt differs")

    # 6. DRM-free + ledger
    timed_invoke("drm_free", "decomp/experiments/drm-free-reference-20261127/verify.py",
                 "--inventory", str(output_dir / "physical"))
    timed_invoke("ledger", "tools/recovery.py", "ledger", "--check")

    if with_map:
        map_script = (route_dir / "map.py").relative_to(ROOT).as_posix()
        timed_invoke("map", map_script, "--reuse-inventory")

    changes = set(git("diff", "--name-only", "HEAD").decode().splitlines())
    require(changes <= {"decomp/recovered/build/report.json"}, "Unexpected working tree changes")

    phase_timings["total_seconds"] = round(time.perf_counter() - t0, 3)
    result = dict(
        head=head, base=base_rev, nonce=nonce, image_bytes=len(image), sha256=common.BASELINE,
        source_bytes=batch["source_bytes"], workers=workers, verify_workers=verify_workers,
        phase_timings=phase_timings,
    )
    (output_dir / "fast-receipt.json").write_text(json.dumps(result, indent=2), encoding="utf-8")
    print(json.dumps(result, indent=2), flush=True)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--route-dir", type=Path, required=True, help="publication route directory containing batch.json & runner.py")
    parser.add_argument("--base", required=True, help="base commit SHA")
    parser.add_argument("--head", required=True, help="target HEAD commit SHA")
    parser.add_argument("--cache", type=Path, required=True, help="canonical-cache95 directory")
    parser.add_argument("--output", type=Path, default=ROOT / ".local/fast-pub", help="output directory")
    parser.add_argument("--nonce", default=None)
    parser.add_argument("--workers", type=int, default=min(8, os.cpu_count() or 1))
    parser.add_argument("--verify-workers", type=int, default=min(4, os.cpu_count() or 1))
    parser.add_argument("--with-map", action="store_true")
    args = parser.parse_args()
    run_fast_checkpoint(
        route_dir=args.route_dir.resolve(),
        base_rev=args.base,
        output_dir=args.output.resolve(),
        head=args.head,
        cache=args.cache.resolve(),
        nonce=args.nonce or uuid.uuid4().hex,
        with_map=args.with_map,
        workers=args.workers,
        verify_workers=args.verify_workers,
    )


if __name__ == "__main__":
    main()
