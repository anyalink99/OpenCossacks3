"""Publication route 19: combined checkpoint of the wave 14 work on the route 18 base (5adbb8c2d).

Route 18's runner (route 17's, rebased) with its own BASE and OUTPUT. The source revision record stays checked by
record v7 (no recorded revision of this transition ties a pass-report proof, so record v8's point (d) is not needed
here). The data checks are route 19's check_data.py (guarded inventory v10 and its chronological views).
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
BASE = "5adbb8c2df3ff91cbe236dfdac843b22852aa965"
OUTPUT = ROOT / ".local/coverage30p19"
ROUTE13 = HERE.parent / "run-20261130-publication-13"
TRANSPORT = (HERE.parent / "run-20261205-publication-17/compiler_paths_v3.py").relative_to(ROOT).as_posix()  # route 17: v2 + the pinned xpvm compiler
MAP = (HERE / "map.py").relative_to(ROOT).as_posix()
BUILD = "tools/build_cossacks_transport.py"  # route 13 build.py: checkpoint-speed-3-20261127/build_speed.py
CATALOG = "decomp/experiments/native-index-integration-20261203/generate.py"  # catalog generator v3 (Q-DATA8-1)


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
import recovery_source_revision_v3 as source_revision  # noqa: E402  (v3: v2 + fully retired layers, Q-ANONI3)
import recovery_source_absorption as absorption  # noqa: E402  (v1, Q-EXECC-1)
import recovery_source_revision_history_v7 as history  # noqa: E402  (record v7, Q-INTEG11-1 A)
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
    """(old manifest with the declared absorptions and source revisions applied, ledger with the absorbed and revised
    entries in accepted form).

    Route 13's rule (tools/recovery_preflight.py), with the preflight's absorption step before it (route 17):
    absorption.retirements() checks every absorption declaration (the row at its declared position in the base, the one
    containing row of the absorbing layer, link proofs, no indexed bytes); each absorbed VA's accepted entry must be
    retired into its absorbing row's entry (absorbed_entry(): no entry of its own is left, the new entry's range is the
    absorbing row's interval and contains the old ranges, the old proof sources are kept except the earlier layer's
    label, the absorbing layer's label is added). The absorbed rows leave the base's earlier layers
    (absorption.normalize_previous). Then source revision v3's retirements() on that base checks every revision
    declaration and the identical interval of each replacement; a revised VA's ledger entry must satisfy
    revised_entry() (only its proof sources move, to the revision layer's label and at most a newly registered
    experiment with its own verifier). Every absorbed and revised VA must pass; each is then compared as its accepted
    entry by the historical chain, whose prefix checks stay unchanged.
    """
    absorbed = absorption.retirements(old, new)
    base_ = absorption.normalize_previous(old, new)  # absorbed rows leave their earlier layers (preflight order)
    revised = source_revision.retirements(base_, new)
    if not revised and not absorbed:
        return old, ledger
    common.require(not set(revised) & set(absorbed), "A VA is both absorbed and revised")
    labels = installed_labels(new, new["pascal_layers"][len(old["pascal_layers"]):])
    verifiers = ledger.get("experiment_verifiers", {})
    labels |= {r for r in set(ledger.get("experiments", [])) - set(old_ledger.get("experiments", [])) if r in verifiers}
    accepted = {f["va"]: f for f in old_ledger["functions"]}
    current = {f["va"]: f for f in ledger["functions"]}
    for va in absorbed:
        common.require(va in accepted and absorption.absorbed_entry(accepted[va], current, absorbed, labels),
                       f"Ledger entry of absorbed {va:08X} is not retired into its absorbing row")
    for va in revised:
        common.require(va in accepted and source_revision.revised_entry(accepted[va], current.get(va), revised, labels),
                       f"Ledger entry of revised {va:08X} differs beyond its proof-source move")
    functions = [accepted[f["va"]] if f["va"] in revised else f for f in ledger["functions"]]
    functions = sorted(functions + [accepted[va] for va in absorbed], key=lambda f: f["va"])
    return source_revision.normalize_previous(base_, new), dict(ledger, functions=functions)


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
def owned_temp():
    """TMP/TEMP of the proof steps inside this checkout (.local/route17-tmp), restored afterwards. The transport admits
    a DCC32 call only for directories inside the owned checkout (transport v1 aliases: project.relative_to(home_root));
    two fresh verifiers of this transition (delphi-system-interfaced-object-20261204, glscene-bitmap-wincolors-20261203)
    compile in a tempfile directory of the system temp, which lies outside it. Only where temporary files go changes;
    no check of the transport or of a verifier does."""
    temp = ROOT / ".local/route17-tmp"
    temp.mkdir(parents=True, exist_ok=True)
    saved = {name: os.environ.get(name) for name in ("TMP", "TEMP", "TMPDIR")}
    os.environ.update(TMP=str(temp), TEMP=str(temp), TMPDIR=str(temp))
    tempfile.tempdir = None
    try:
        yield temp
    finally:
        for name, value in saved.items():
            if value is None:
                os.environ.pop(name, None)
            else:
                os.environ[name] = value
        tempfile.tempdir = None


@contextlib.contextmanager
def revision_view(current, record, first):
    """project.json replaced by `current` with revisions[first:] undone; restored byte for byte afterwards."""
    original = PROJECT.read_bytes()
    view = history.pre_revision_manifest(current, record, first)
    with tempfile.TemporaryDirectory(dir=ROOT / ".local", prefix="route17-revision-view-") as work:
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
    with owned_temp():  # route 17: the proofs' temporary directories inside the checkout (see owned_temp)
        for verifier in fresh:
            if verifier in views:
                with revision_view(current, record, views[verifier]):
                    step("proof/" + Path(verifier).parent.name, TRANSPORT, verifier)
            else:
                step("proof/" + Path(verifier).parent.name, TRANSPORT, verifier)
    for verifier in batch["data_checks"]:
        transport = [TRANSPORT] if verifier in batch["dcc_checks"] else []
        step("data/" + Path(verifier).parent.name, *transport, verifier)
    # route 17: catalog generator v3 (owner decision Q-DATA8-1: v2, SHA-pinned and run unchanged, plus audited entries
    # whose only change is a recorded source revision's label swap); v2 refuses those entries of this transition
    step("catalog", CATALOG, "--check")
    step("EXE", BUILD, "--cache", cache, "--workers", "1", "--nonce", nonce)
    image = (ROOT / "decomp/recovered/build/cossacks.exe").read_bytes()
    reference = (ROOT / "decomp/game/cossacks.exe").read_bytes()
    receipt = json.loads((ROOT / ".local/baseline95/current.json").read_bytes())
    require(len(image) == 5768048 and image == reference and hashlib.sha256(image).hexdigest() == common.BASELINE,
            "Pinned whole image differs")
    require(receipt["route"] == "canonical-cache95" and receipt["request_nonce"] == nonce
            and receipt["whole_file_byte_exact"] and receipt["sha256"] == common.BASELINE, "Canonical receipt differs")
    invoke("decomp/experiments/drm-free-reference-20261127/verify.py", "--inventory", OUTPUT / "physical")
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
