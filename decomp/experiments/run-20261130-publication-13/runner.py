"""Thirteenth FG publication route of 2026-11-30: template rounds 247-326, the XDScriptSteamAPP source revision and
the data/metadata families of 2026-11-30 on 938a58bf (publication 12).

Same steps as publication 12, none dropped: audit of the manifest/ledger/input transition, every new round proof, every
new data layer on its own manifest view, the catalog, the whole EXE through the authenticated canonical cache (builder
iteration 149 chain head, the checkpoint-speed-3 entry, which also replays the rules-wave profiles), the pinned image
comparison and the ledger. Additions, each versioned in this directory and leaving frozen modules untouched:

- the manifest transition authorizes the declared source revisions (rounds 248, 249, 250, 258, 260, 290 and
  XDScriptSteamAPP) by tools/recovery_source_revision.py exactly as tools/recovery_preflight.py does: the earlier layers
  lose only the declared rows, and a revised VA's ledger entry may only move its proof source to the revision layer
  (`revised_entry`); such an entry is compared as its accepted version in the historical chain;
- DCU slot retirements (rounds 301, 302, 304, 306) use recovery_dcu_retirement_v2 on the pinned v1, as routes 11 and 12;
- the data checks go through source-revision-views-20261130/check_data.py (inventory v2 with pre-revision views);
  the initialized-globals verifiers build their private mixed projects through mixed_runner.py (decomp.py without
  the refresh of the shared project.json, which holds the layer's manifest view during its check);
- the proof transport is compiler_paths_v2.py: v1 authenticates only the Delphi 7.0 compiler, so it refuses every
  Delphi 7.1 round; v2 admits that one more compiler, pinned through the Delphi71 manifest in inputs-sha256.json;
- the whole EXE is built through build.py: the unchanged checkpoint-speed-3 entry
  (decomp/experiments/checkpoint-speed-3-20261127/build_speed.py) and iteration-149 chain, SHA-pinned in
  inputs-sha256.json, with iteration-149 baseline's TRANSPORT bound to compiler_paths_v2.py instead of v1 (which refuses
  the first Delphi 7.1 layer of the image); v2 keeps v1's cache-context entry for validation-manifest-121/baseline.py
  and adds its own, and the canonical receipt and the whole-image checks below are unchanged;
- `--with-map` builds the coverage map through map.py (map-speed-2 on the inventory v2 and its index-merge-v1 ledger
  view); the owner's order is a separate, timed `map.py --copy` after `validate` instead.
"""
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
BASE = "938a58bfd5d4586a80ce9d219dbb7696216e007c"
OUTPUT = ROOT / ".local/coverage30p13"
TRANSPORT = (HERE / "compiler_paths_v2.py").relative_to(ROOT).as_posix()
MAP = (HERE / "map.py").relative_to(ROOT).as_posix()
BUILD = (HERE / "build.py").relative_to(ROOT).as_posix()  # wraps checkpoint-speed-3-20261127/build_speed.py


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


common = load("combined_checkpoint", HERE.parent / "combined-53-20261124/checkpoint.py")

# As in routes 11 and 12: the historical transition chain imports `normalize_previous` from the SHA-pinned v1 module
# at call time, so the v1 module object carries the v2 exchange (System `@Name` is `_Name`) in this process only.
if str(ROOT / "tools") not in sys.path:
    sys.path.insert(0, str(ROOT / "tools"))
import recovery_dcu_retirement as dcu_v1  # noqa: E402
import recovery_dcu_retirement_v2 as dcu_v2  # noqa: E402
import recovery_source_revision as source_revision  # noqa: E402
from recovery_preflight import installed_labels  # noqa: E402
dcu_v1.normalize_previous = dcu_v2.normalize_previous
ninth = load("ninth_route", HERE.parent / "run-20261127-publication-9/runner.py")
previous = ninth.previous
base = previous.base
base.route.prior.checkpoint.growth.tooling.INVENTORY = HERE / "reviewed-inputs.json"
base.process.SCRIPT = base.legacy.old.SCRIPT = SCRIPT
previous_metadata = ninth.previous_metadata  # the second route's transition policy, not the ninth's peel
batch = json.loads((HERE / "batch.json").read_bytes())


def revise(old, new, old_ledger, ledger):
    """(old manifest with the declared source revisions applied, ledger with revised entries in accepted form).

    The rule of tools/recovery_preflight.py: retirements() checks every declaration and the identical interval of
    each replacement; a revised VA's ledger entry must satisfy revised_entry() (only its proof sources move, to the
    revision layer's label and at most a newly registered experiment with its own verifier). Every revised VA must
    pass; it is then compared as its accepted entry by the historical chain, whose prefix checks stay unchanged.
    """
    revised = source_revision.retirements(old, new)
    if not revised:
        return old, ledger
    labels = installed_labels(new, new["pascal_layers"][len(old["pascal_layers"]):])
    verifiers = ledger.get("experiment_verifiers", {})
    labels |= {r for r in set(ledger.get("experiments", [])) - set(old_ledger.get("experiments", [])) if r in verifiers}
    accepted = {f["va"]: f for f in old_ledger["functions"]}
    current = {f["va"]: f for f in ledger["functions"]}
    for va in revised:
        common.require(va in accepted and source_revision.revised_entry(accepted[va], current.get(va), revised, labels),
                       f"Ledger entry of revised {va:08X} differs beyond its proof-source move")
    functions = [accepted[f["va"]] if f["va"] in revised else f for f in ledger["functions"]]
    return source_revision.normalize_previous(old, new), dict(ledger, functions=functions)


def metadata(old, new, old_ledger, ledger):
    peeled = new
    for experiment in reversed(batch["data_overlays"]):
        adapter = load("physical_" + experiment.replace("-", "_"),
                       HERE.parent / experiment / "physical.py")
        peeled = adapter.prior_manifest(lambda path: (ROOT / path).read_bytes(), peeled)
    common.require(peeled["chunks"] == old["chunks"], "Unreviewed chunk transition")
    common.require({k: v for k, v in peeled.items() if k not in ("chunks", "pascal_layers")}
                   == {k: v for k, v in old.items() if k not in ("chunks", "pascal_layers")},
                   "Unreviewed manifest transition")
    old, ledger = revise(old, peeled, old_ledger, ledger)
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
    require(len(fresh) == batch["fresh_verifiers"], "Fresh proof assignments differ from the batch")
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
        step("proof/" + Path(verifier).parent.name, TRANSPORT, verifier)
    for verifier in batch["data_checks"]:
        transport = [TRANSPORT] if verifier in batch["dcc_checks"] else []
        step("data/" + Path(verifier).parent.name, *transport, verifier)
    step("catalog", "decomp/experiments/native-index-integration-20261122/generate.py", "--check")
    step("EXE", BUILD, "--cache", cache, "--workers", "1", "--nonce", nonce)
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
        # map.py: map-speed-2 on the inventory v2 that check_data.py wrote (its index-merge-v1 ledger view bound to
        # the ledger file); it checks the census (revision, source bytes, ledger view) itself.
        step("map", MAP, "--reuse-inventory")
        census = json.loads((OUTPUT / "map-receipt.json").read_bytes())
        require(census["head"] == head and census["source_bytes"] == batch["source_bytes"]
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
                  source_bytes=batch["source_bytes"], coverage_map=bool(census), verifiers=fresh,
                  transport=TRANSPORT, build=BUILD, data_checks=batch["data_checks"])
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
