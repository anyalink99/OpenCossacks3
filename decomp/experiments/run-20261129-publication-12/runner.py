"""Twelfth FG publication of 2026-11-29: template rounds 203 onwards and the data batches of 2026-11-29 on 41f53920.

The rounds carry the extension profiles of builder iteration 149 (two-level case v1/v2, case in finally, except with
procedure-variable calls, besides the earlier ones): the whole EXE is built through its chain head, the checkpoint-speed-3
entry. Round 202 retires 38 stock-DCU slots for proved RTL sources (recovery_dcu_retirement_v2 on the pinned v1)."""
import argparse
import hashlib
import importlib.util
import json
from pathlib import Path
import sys
import uuid


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
SCRIPT = Path(__file__).resolve().relative_to(ROOT).as_posix()
BASE = "41f53920edc679f882bf0e47421ea3b77908b9df"
OUTPUT = ROOT / ".local/coverage29p12"


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


common = load("combined_checkpoint", HERE.parent / "combined-53-20261124/checkpoint.py")

# The manifest transition of this route retires DCU slots by recovery_dcu_retirement_v2 (System `@Name` is `_Name`):
# the historical transition chain imports `normalize_previous` from the SHA-pinned v1 module at call time, so the v1
# module object carries the v2 exchange in this process only; v1's file stays unchanged.
if str(ROOT / "tools") not in sys.path:
    sys.path.insert(0, str(ROOT / "tools"))
import recovery_dcu_retirement as dcu_v1  # noqa: E402
import recovery_dcu_retirement_v2 as dcu_v2  # noqa: E402
dcu_v1.normalize_previous = dcu_v2.normalize_previous
ninth = load("ninth_route", HERE.parent / "run-20261127-publication-9/runner.py")
previous = ninth.previous
base = previous.base
base.route.prior.checkpoint.growth.tooling.INVENTORY = HERE / "reviewed-inputs.json"
base.process.SCRIPT = base.legacy.old.SCRIPT = SCRIPT
previous_metadata = ninth.previous_metadata  # the second route's transition policy, not the ninth's peel
batch = json.loads((HERE / "batch.json").read_bytes())


def metadata(old, new, old_ledger, ledger):
    peeled = new
    for experiment in reversed(batch["data_overlays"]):
        adapter = load("physical_" + experiment.replace("-", "_"),
                       HERE.parent / experiment / "physical.py")
        peeled = adapter.prior_manifest(lambda path: (ROOT / path).read_bytes(), peeled)
    common.require(peeled["chunks"] == old["chunks"], "Unreviewed chunk transition")
    return previous_metadata(old, peeled, old_ledger, ledger)


base.process.p.metadata = metadata


def execute(head, cache, nonce, with_map=False):
    git, invoke, require = common.git, common.invoke, common.require
    require(git("rev-parse", "HEAD").decode().strip() == head, "Wrong checkpoint snapshot")
    git("merge-base", "--is-ancestor", BASE, head)
    git("diff", "--quiet", "HEAD", "--")
    ledger_file = ROOT / "recovery/accepted.json"
    ledger = json.loads(ledger_file.read_bytes())
    prior = json.loads(git("show", BASE + ":recovery/accepted.json"))
    verifiers = ledger["experiment_verifiers"]
    require(set(ledger["experiments"]) == set(verifiers), "Incomplete proof assignments")
    require(all(verifiers.get(name) == path for name, path in prior["experiment_verifiers"].items()),
            "Historical verifier assignment changed")
    fresh = sorted({verifiers[name] for name in set(verifiers) - set(prior["experiment_verifiers"])})
    total = len(fresh) + len(batch["data_checks"]) + (6 if with_map else 5)
    completed = 0
    OUTPUT.mkdir(parents=True, exist_ok=True)

    def progress(phase):
        stage = dict(head=head, nonce=nonce, phase=phase, completed=completed, total=total)
        path = OUTPUT / "stage.json"
        temp = path.with_suffix(".tmp")
        temp.write_text(json.dumps(stage), encoding="utf-8")
        temp.replace(path)

    def step(phase, *args):
        nonlocal completed
        progress(phase)
        invoke(*args)
        completed += 1

    step("audit", common.SCRIPT, "audit", "--stage", HERE.name, "--previous", BASE, "--head", head)
    for verifier in fresh:
        step("proof/" + Path(verifier).parent.name, "decomp/experiments/validation-catalog-122/compiler_paths.py", verifier)
    for verifier in batch["data_checks"]:
        transport = ["decomp/experiments/validation-catalog-122/compiler_paths.py"] if verifier in batch["dcc_checks"] else []
        step("data/" + Path(verifier).parent.name, *transport, verifier)
    step("catalog", "decomp/experiments/native-index-integration-20261122/generate.py", "--check")
    step("EXE", "decomp/experiments/checkpoint-speed-3-20261127/build_speed.py", "--cache", cache,
           "--workers", "1", "--nonce", nonce)
    image = (ROOT / "decomp/recovered/build/cossacks.exe").read_bytes()
    reference = (ROOT / "decomp/game/cossacks.exe").read_bytes()
    receipt = json.loads((ROOT / ".local/baseline95/current.json").read_bytes())
    require(len(image) == 5768048 and image == reference and hashlib.sha256(image).hexdigest() == common.BASELINE,
            "Pinned whole image differs")
    require(receipt["route"] == "canonical-cache95" and receipt["request_nonce"] == nonce
            and receipt["whole_file_byte_exact"] and receipt["sha256"] == common.BASELINE, "Canonical receipt differs")
    step("ledger", "tools/recovery.py", "ledger", "--check")
    census = None
    if with_map:  # the coverage map is built on request only (--with-map); check_data.py checks the numerator
        step("map", "decomp/experiments/map-speed-2-20261128/map_speed.py", OUTPUT, "--snapshot",
               OUTPUT / "index.html", "--physical", OUTPUT / "physical", "--accepted-base", BASE)
        census = json.loads((OUTPUT / "summary.json").read_bytes())
        require(census["revision"] == head[:12] and census["source"] == batch["source_bytes"]
                and census["ledger_sha256"] == hashlib.sha256(ledger_file.read_bytes()).hexdigest(),
                "Coverage census differs")
        progress("artifacts")
        for name, tracked in (("index.html", "decomp/experiments/semantic-coverage-map/index.html"),
                              ("preview.svg", "decomp/experiments/semantic-coverage-map/preview.svg"),
                              ("history/daily.csv", "docs/recovery-progress-history/daily.csv"),
                              ("history/progress.svg", "docs/recovery-progress-history/progress.svg")):
            require((OUTPUT / name).read_bytes() == git("show", head + ":" + tracked), "Stale artifact " + tracked)
    changes = set(git("diff", "--name-only", "HEAD").decode().splitlines())
    require(changes <= {"decomp/recovered/build/report.json"}, "Unexpected working tree changes")
    result = dict(head=head, base=BASE, nonce=nonce, image_bytes=len(image), sha256=common.BASELINE,
                  source_bytes=batch["source_bytes"], coverage_map=bool(census), verifiers=fresh, data_checks=batch["data_checks"])
    (OUTPUT / "receipt.json").write_text(json.dumps(result, indent=2), encoding="utf-8")
    completed += 1
    require(completed == total, "Incomplete checkpoint")
    progress("passed")
    print(json.dumps(result), flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("validate", "execute"))
    parser.add_argument("--claim")
    parser.add_argument("--head")
    parser.add_argument("--nonce")
    parser.add_argument("--cache", type=Path, required=True)
    parser.add_argument("--with-map", action="store_true", help="also rebuild and compare the coverage map (off by default)")
    args = parser.parse_args()
    cache = args.cache.resolve()
    if args.action == "execute":
        execute(args.head, cache, args.nonce, args.with_map)
    else:
        repo = common.Repository(ROOT)
        _, remote, _ = repo.current(args.claim)
        common.require(remote == BASE, "Upstream changed. Integrate the new base.")
        result = repo.validate(args.claim, [
            [sys.executable, "tools/recovery.py", "setup", "--skip-venv"],
            [sys.executable, SCRIPT, "execute", "--head", repo.rev(),
             "--cache", str(cache), "--nonce", uuid.uuid4().hex, *(["--with-map"] if args.with_map else [])],
        ])
        print(json.dumps(result), flush=True)
