"""Validate both approved producer transitions in a single checkout and build the final EXE once."""
import argparse
import hashlib
import importlib.util
import json
from pathlib import Path
import subprocess
import sys
import uuid


ROOT = Path(__file__).resolve().parents[3]
EXPERIMENTS = ROOT / "decomp/experiments"
SCRIPT = Path(__file__).resolve().relative_to(ROOT).as_posix()
BASE = "43419b64f8f58c40369c9b84a8a3d9f16e6a0219"
MIDDLE = "6d495578d857663321c7e53f748b6f6b2b0d9112"
STAGES = ("coverage-data-checkpoint-20261124", "delphi-wave2-checkpoint-20261124")
BASELINE = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"
PY = sys.executable
sys.path.insert(0, str(ROOT / "tools"))
import project_manifest
from recovery_coordination import Repository


def require(condition, message):
    if not condition:
        raise ValueError(message)


def git(*args):
    return subprocess.check_output(["git", "-c", "core.autocrlf=false", *args], cwd=ROOT)


def invoke(*args):
    print("Running", *args, flush=True)
    subprocess.run([PY, *map(str, args)], cwd=ROOT, check=True)


def audit(stage, previous, current):
    # Each immutable stage loads its own transition adapter in a separate process.
    path = EXPERIMENTS / stage / "runner.py"
    spec = importlib.util.spec_from_file_location("stage_runner", path)
    route = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(route)
    policy = route.base.process.p
    before, after = (policy.tree(ref, ROOT) for ref in (previous, current))
    route.base.legacy.old.compare(before, after)
    tooling = route.base.route.prior.checkpoint.growth.tooling
    reviewed = json.loads((path.parent / "reviewed-inputs.json").read_bytes())["files"]
    for name, row in reviewed.items():
        require(after.get(name) == row["after"] and before.get(name) in (row["before"], row["after"]),
                "Unreviewed input transition: " + name)
    changed = {name for name in reviewed if name in before and before[name] != after.get(name)}
    pin_files = [k for k in before if k.endswith(("/inputs-sha256.json", "/validation-inputs.json"))]
    immutable = tooling.historical_pin_paths(ROOT, tuple(sorted({before[k] for k in pin_files})))
    for name in pin_files:
        require(not changed.intersection(immutable[before[name]]), "Modified frozen proof input: " + name)
    ledger_path = "recovery/accepted.json"
    old_ledger, ledger = (json.loads(git("show", ref + ":" + ledger_path)) for ref in (previous, current))
    projects = [project_manifest.load_git(ROOT, ref) for ref in (previous, current)]
    policy.metadata(*projects, old_ledger, ledger)
    route.base.legacy.old.intervals(ledger)
    # These are the exact experiments, source descriptions and assembler inputs replayed by the
    # two targeted transition tests. Historical dependencies must also match the final working tree.
    for name, digest in json.loads((path.parent / "inputs-sha256.json").read_bytes()).items():
        require(hashlib.sha256((ROOT / name).read_bytes()).hexdigest() == digest, "Data proof pin: " + name)
    print("Verified", stage, len(pin_files), "historical pin manifests", flush=True)


def execute(head, cache, nonce):
    require(git("rev-parse", "HEAD").decode().strip() == head, "Different snapshot")
    git("merge-base", "--is-ancestor", BASE, MIDDLE)
    git("merge-base", "--is-ancestor", MIDDLE, head)
    git("diff", "--quiet", "HEAD", "--")
    for stage, previous, current in zip(STAGES, (BASE, MIDDLE), (MIDDLE, head)):
        invoke(SCRIPT, "audit", "--stage", stage, "--previous", previous, "--head", current)
    ledger = json.loads((ROOT / "recovery/accepted.json").read_bytes())
    previous = json.loads(git("show", BASE + ":recovery/accepted.json"))
    require(set(ledger["experiments"]) == set(ledger["experiment_verifiers"]), "Incomplete proof assignments")
    fresh = sorted(set(ledger["experiment_verifiers"].values()) - set(previous["experiment_verifiers"].values()))
    # The committed verifiers check their own frozen proofs, compiler inputs, CFG, ABI and replay.
    for verifier in fresh:
        invoke(verifier)
    invoke("decomp/experiments/checkpoint-speed-2-20261124/build_speed.py", "--cache", cache,
           "--workers", "1", "--nonce", nonce)
    native = (ROOT / "decomp/game/cossacks.exe").read_bytes()
    image = (ROOT / "decomp/recovered/build/cossacks.exe").read_bytes()
    baseline = json.loads((ROOT / ".local/baseline95/current.json").read_bytes())
    require(len(image) == 5768048 and image == native and hashlib.sha256(image).hexdigest() == BASELINE,
            "Full EXE differs from the pinned image")
    require(baseline["route"] == "canonical-cache95" and baseline["request_nonce"] == nonce
            and baseline["whole_file_byte_exact"] and baseline["sha256"] == BASELINE, "Invalid canonical receipt")
    invoke("tools/recovery.py", "ledger", "--check")
    output = ROOT / ".local/coverage53"
    invoke("decomp/experiments/checkpoint-speed-20261124/map_speed.py", output, "--snapshot",
           output / "index.html", "--accepted-base", BASE)
    summary = json.loads((output / "summary.json").read_bytes())
    require(summary["source"] == 3087407 and summary["revision"] == head[:12]
            and summary["ledger_sha256"] == hashlib.sha256((ROOT / "recovery/accepted.json").read_bytes()).hexdigest(),
            "Coverage census differs")
    for name, original in (("index.html", "decomp/experiments/semantic-coverage-map/index.html"),
                           ("preview.svg", "decomp/experiments/semantic-coverage-map/preview.svg"),
                           ("history/daily.csv", "docs/recovery-progress-history/daily.csv"),
                           ("history/progress.svg", "docs/recovery-progress-history/progress.svg")):
        require((output / name).read_bytes() == git("show", head + ":" + original), "Coverage artifact: " + name)
    changes = set(git("diff", "--name-only", "HEAD").decode().splitlines())
    require(changes <= {"decomp/recovered/build/report.json"}, "Unexpected changes during checkpoint")
    result = dict(head=head, remote_base=BASE, nonce=nonce, full_EXE_sha256=BASELINE,
                  file_bytes=len(image), source_bytes=summary["source"], new_verifiers=fresh, passed=True)
    (output / "receipt.json").write_text(json.dumps(result, indent=2), encoding="utf-8")
    print(json.dumps(result), flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("validate", "execute", "audit"))
    for field in ("claim", "head", "nonce", "stage", "previous"):
        parser.add_argument("--" + field)
    parser.add_argument("--cache", type=Path)
    args = parser.parse_args()
    if args.action == "audit":
        audit(args.stage, args.previous, args.head)
    elif args.action == "execute":
        execute(args.head, args.cache.resolve(), args.nonce)
    else:
        repo = Repository(ROOT)
        _, base, _ = repo.current(args.claim)
        require(base == BASE, "Integrate the new remote base")
        head = repo.rev()
        nonce = uuid.uuid4().hex
        commands = [[PY, "tools/recovery.py", "setup", "--skip-venv"],
                    [PY, SCRIPT, "execute", "--head", head, "--cache", str(args.cache.resolve()), "--nonce", nonce]]
        result = repo.validate(args.claim, commands)
        print(json.dumps(result), flush=True)
