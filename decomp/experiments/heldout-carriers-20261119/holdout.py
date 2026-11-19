"""Predict from a historical candidate snapshot, then replay and grade against later proofs."""
import argparse
import hashlib
import json
import sys
from pathlib import Path
from time import perf_counter

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "tools"))
from recovery_prebind import Carrier
sys.path.insert(0, str(HERE.parent / "precompile-ranking-20261118"))
from snapshot import ARCHIVE, LEDGER, Snapshot, checked, obj
from dependency_rank import rank_dependencies

START = "837b45adb6b5f42a3c74ab9be7df5e64d8ba4eff"
END = "989ac52871a1aa9a4bc1704d0a1f6bbfe27ee84d"
COORD = "0a4646354d653cd422683fc0a9eb0caa8e7652e3"
RECEIPT = "853241ed969c3040c5854b113708e3845cd7fd8947a9445a19860055cf9d5458"


def save(path, value):
    path.write_bytes((json.dumps(value, indent=2) + "\n").encode())


def proof_digest(value):
    return hashlib.sha256(json.dumps(value, sort_keys=True, separators=(",", ":")).encode()).hexdigest()


def carrier():
    return Carrier(ROOT / ".local/paired19/12", RECEIPT)


def predict(out):
    snap = Snapshot(dict(head=START, remote_main=START, coordination=COORD, archive=ARCHIVE))
    families, inputs = rank_dependencies(snap, snap.ranking())
    c = carrier()
    rows = []
    for f in families:
        start = perf_counter()
        base, prepared, plan = c.plan(f["bodies"])
        rows.append(dict(rank=f["rank"], bodies=f["bodies"], base=base,
                         prepared={ca: va for ca, (va, _) in prepared.items()},
                         ready=plan["ready"]["symbols"], seconds=perf_counter()-start))
    save(out, dict(selection=snap.selection, inputs=inputs, producer=RECEIPT, families=rows))


def grade(prediction, out):
    raw = prediction.read_bytes()
    data = json.loads(raw)
    c = carrier()
    seen = set()
    records = []
    # The first forecast by historical rank owns duplicate candidates.
    for f in data["families"]:
        pairs = {int(k): v for k, v in f["base"].items()}
        extra = {int(k): v for k, v in f["prepared"].items()}
        for b in f["bodies"]:
            if b["va"] in seen:
                continue
            seen.add(b["va"])
            row = dict(va=b["va"], symbol=b["symbol"], size=b["size"], rank=f["rank"],
                       ready=b["symbol"] in f["ready"])
            # Alternate which arm pays for the first lazy per-unit MAP lookup.
            arms = [("base", pairs), ("prepared", pairs | extra)]
            for arm, bindings in (arms if len(records) % 2 else reversed(arms)):
                start = perf_counter()
                try:
                    proof = c.prove(b, bindings)
                except (ValueError, AssertionError, KeyError) as exc:
                    verdict = dict(error=str(exc) or repr(exc))
                else:
                    verdict = {k: proof[k] for k in ("native_sha256", "compiled_sha256", "compiled_va")}
                    verdict["proof_sha256"] = proof_digest(proof)
                row[arm] = dict(verdict, seconds=perf_counter()-start)
            records.append(row)
    # Open the end ledger and frozen proofs only after both arms have finished.
    prior = {r["va"] for r in obj(START, LEDGER)["functions"]}
    cohort = {r["va"]: r for r in obj(END, LEDGER)["functions"] if r["va"] not in prior}
    proofs = {}
    for r in records:
        owner = cohort.get(r["va"])
        r["heldout"] = owner is not None
        if not owner:
            continue
        checked(owner["ranges"] == [[r["va"], r["va"]+r["size"]]], "Owner extent changed")
        if "error" in r["prepared"]:
            continue
        for path in owner["proof_sources"]:
            if not path.startswith("decomp/experiments/") or not path.endswith(".json"):
                continue
            if path not in proofs:
                proofs[path] = obj(END, path)
            for p in proofs[path].get("functions", []):
                if p.get("va") == r["va"] and all(p.get(k) == r["prepared"][k]
                        for k in ("native_sha256", "compiled_sha256", "compiled_va")):
                    r["matching_proof"] = path
                    r["identical_proof"] = proof_digest(p) == r["prepared"]["proof_sha256"]
    save(out, dict(prediction_sha256=hashlib.sha256(raw).hexdigest(), cohort=len(cohort), records=records))


if __name__ == "__main__":
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("mode", choices=("predict", "grade"))
    ap.add_argument("predictions", type=Path)
    ap.add_argument("--results", type=Path)
    args = ap.parse_args()
    if args.mode == "predict":
        predict(args.predictions)
    else:
        grade(args.predictions, args.results)
