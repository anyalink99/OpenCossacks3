"""Sixteenth FG publication route of 2026-12-02: the rounds, data families, source revisions and tooling commits
on 60005bf87 (publication 15). batch.json, reviewed-inputs.json and inputs-sha256.json are generated from HEAD by
prepare.py.

Route 15's runner (route 14's steps) with this route's BASE, OUTPUT (.local/coverage30p16) and build entry; the same
steps, none dropped: audit of the manifest/ledger/input transition, every new round proof (fresh verifier through the
DCC transport v2), every new data layer on its own manifest view (check_data.py, which also recounts the guarded
inventory v4 against batch.json source_bytes), the catalog, the whole EXE through the authenticated canonical cache
(build.py: route 13's build.py with this route's chain pins and cache_inputs.py as iteration-149's TRANSPORT entry, i.e.
the checkpoint-speed-3-20261127/build_speed.py entry and the iteration-149 chain with transport v2, which also replays
the rules-wave profiles of tools/d7_lifter/installed_profiles.py EXTENSIONS; cache_inputs.py puts the installer head's
replay modules that iteration 149 does not list, RULES4's two and wave 10's d7_rtl_except_handler.py, into the cache
context), the pinned image comparison and the ledger. Route 13's transport compiler_paths_v2.py stays the proof
transport. revise() and the refusal of `source_extension` layers are route 14's, revise() through source revision v2 (v1 + chained
revisions inside the transition, owner decision 2026-12-03; tools/recovery_source_revision_v2.py). `--with-map` builds the coverage map
through map.py; the owner's order is a separate, timed `map.py` run instead.

Chained revisions (v2): the fresh verifier of an appended revision layer that a later revision of this transition chains
on was frozen before that later revision took its row. Like check_data.py's frozen layer checks it runs, unchanged, on
decomp/recovered/project.json replaced by the pre-revision view of tools/recovery_source_revision_history_v2.py (record
checked first; revisions[first:] undone, first = the first recorded revision retiring a row from that layer) and
restored byte for byte afterwards. Every other verifier runs on the current manifest; the later revision layer's own
verifier checks the current rows.
"""
import argparse
import contextlib
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import sys
import tempfile
import uuid


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
SCRIPT = Path(__file__).resolve().relative_to(ROOT).as_posix()
BASE = "60005bf87837fa890474f530c565671d2f37607b"
OUTPUT = ROOT / ".local/coverage30p16"
ROUTE13 = HERE.parent / "run-20261130-publication-13"
TRANSPORT = (ROUTE13 / "compiler_paths_v2.py").relative_to(ROOT).as_posix()
MAP = (HERE / "map.py").relative_to(ROOT).as_posix()
BUILD = (HERE / "build.py").relative_to(ROOT).as_posix()  # route 13 build.py: checkpoint-speed-3-20261127/build_speed.py


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


common = load("combined_checkpoint", HERE.parent / "combined-53-20261124/checkpoint.py")

# As in routes 11-13: the historical transition chain imports `normalize_previous` from the SHA-pinned v1 module at
# call time, so the v1 module object carries the v2 exchange (System `@Name` is `_Name`) in this process only.
if str(ROOT / "tools") not in sys.path:
    sys.path.insert(0, str(ROOT / "tools"))
import recovery_dcu_retirement as dcu_v1  # noqa: E402
import recovery_dcu_retirement_v2 as dcu_v2  # noqa: E402
import recovery_source_revision_v2 as source_revision  # noqa: E402  (v2: v1 + chained revisions in one transition)
import recovery_source_revision_history_v2 as history  # noqa: E402
import project_manifest  # noqa: E402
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

    Route 13's rule (tools/recovery_preflight.py): retirements() checks every declaration and the identical interval
    of each replacement; a revised VA's ledger entry must satisfy revised_entry() (only its proof sources move, to the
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
    common.require(not any("source_extension" in layer for layer in new["pascal_layers"][len(old["pascal_layers"]):]),
                   "Source extension layers are not part of this route")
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
PROJECT = ROOT / "decomp/recovered/project.json"


def chained_views(old, new, record, fresh):
    """{fresh verifier: first recorded revision to undo} for every appended revision layer a later revision of this
    transition chains on (source revision v2 links of BASE -> HEAD). The layer's verifier is the fresh verifier of the
    experiment of the same name; a chained layer without one, or a link the record lacks, is refused."""
    chained = {new["pascal_layers"][earlier]["module"] for _, earlier, _ in source_revision.links(old, new)}
    cuts = {}
    for index, item in enumerate(record["revisions"]):
        for entry in item["retired"]:
            if entry["module"] in chained:
                cuts.setdefault(entry["module"], index)
    common.require(set(cuts) == chained, "Chained revision missing from the record")
    named = {Path(verifier).parent.name: verifier for verifier in fresh}
    common.require(chained <= set(named), "Chained revision layer without its fresh verifier")
    return {named[module]: first for module, first in cuts.items()}


@contextlib.contextmanager
def revision_view(current, record, first):
    """project.json replaced by `current` with revisions[first:] undone; restored byte for byte afterwards."""
    original = PROJECT.read_bytes()
    view = history.pre_revision_manifest(current, record, first)
    with tempfile.TemporaryDirectory(dir=ROOT / ".local", prefix="route16-revision-view-") as work:
        saved = Path(work) / "complete.json"
        os.replace(PROJECT, saved)
        try:
            with PROJECT.open("w", encoding="utf-8", newline="\n") as stream:
                json.dump(view, stream, separators=(",", ":"), ensure_ascii=False)
            yield view
        finally:
            os.replace(saved, PROJECT)
    common.require(PROJECT.read_bytes() == original, "project.json was not restored")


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
    current = json.loads(PROJECT.read_bytes())
    record = history.load_record(lambda path: (ROOT / path).read_bytes())
    history.check_record(lambda path: (ROOT / path).read_bytes(), current, record)
    views = chained_views(project_manifest.load_git(ROOT, BASE), current, record, fresh)
    total =len(fresh) + len(batch["data_checks"]) + (6 if with_map else 5)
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
        if verifier in views:
            with revision_view(current, record, views[verifier]):
                step("proof/" + Path(verifier).parent.name, TRANSPORT, verifier)
        else:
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
                  revision_views={v: len(record["revisions"]) - first for v, first in sorted(views.items())},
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
