"""Counterbalance fresh-process timing runs, then grade them against archived owners/proofs."""
import json
from pathlib import Path
from statistics import median
import subprocess
import sys
import tempfile

from replay import ARMS, DESIGN, HERE, OLD, POOLED, proof_digest, roster, save
from holdout import END, LEDGER, obj


def measure(ready_only=False):
    samples = []
    # Reverse the one/two order in the middle repetition; run exactly one process at a time.
    arms = ("one","two") if ready_only else ARMS
    orders = [arms,tuple(reversed(arms)),arms[2:]+arms[:2]]
    with tempfile.TemporaryDirectory(dir=HERE.parents[2]/".local") as tmp:
        for rep,order in enumerate(orders):
            for arm in order:
                out = Path(tmp)/"sample.json"
                args = [sys.executable,str(HERE/"replay.py"),arm,str(out)]
                if ready_only:
                    args.append("--ready-only")
                subprocess.run(args,check=True)
                result = json.loads(out.read_bytes())
                result["rep"] = rep
                samples.append(result)
                print(rep+1,arm,round(result["wall"],3),flush=True)
    return samples


def metrics(s):
    events = s["events"]
    passes = [e for e in events if e["proof"]]
    report = dict(attempts=len(events),bodies=len(passes),bytes=sum(e["bytes"] for e in passes),
                  decisions=len(s["groups"]),pairs=sum(len(g["ranks"])==2 for g in s["groups"]),
                  first=passes[0]["seconds"],last=passes[-1]["seconds"],wall=s["wall"],setup=s["setup"])
    report["bytes_hour"] = report["bytes"]*3600/s["wall"]
    for k in DESIGN["cutoffs"]:
        ranks = [r for g in s["groups"] for r in g["ranks"]]
        first_groups = {r for g in s["groups"][:k] for r in g["ranks"]}
        for name,subset in (("families",set(ranks[:k])),("decisions",first_groups)):
            prefix = [e for e in events if e["rank"] in subset]
            report[f"{name}_{k}_bytes"] = sum(e["bytes"] for e in prefix)
            report[f"{name}_{k}_attempts"] = len(prefix)
            report[f"{name}_{k}_seconds"] = prefix[-1]["seconds"]
    for seconds in DESIGN["wall_budgets_seconds"]:
        report[f"budget_{seconds}_bytes"] = sum(e["bytes"] for e in events if e["seconds"]<=seconds)
    for target in (315,1000,2000):
        count = 0
        for i,e in enumerate(events,1):
            count += e["bytes"]
            if count>=target:
                report[f"to_{target}_attempts"] = i
                report[f"to_{target}_seconds"] = e["seconds"]
                break
    return report


def grade(samples):
    fs = roster()
    old = json.loads((OLD/"heldout.json").read_bytes())["records"]
    cohort = {r["va"] for r in old if r["heldout"]}
    owners = {r["va"]:r for r in obj(END,LEDGER)["functions"]}
    diagnostics = json.loads((HERE/"diagnostics.json").read_bytes())
    proof_files = {}
    rows = {r["va"]:r for r in diagnostics["rows"]}
    baseline = {r["va"]:r["prepared"].get("proof_sha256") for r in old}
    folds = {}
    for name,ranks in (("development",DESIGN["development_ranks"]),
                       ("other",set(fs)-set(DESIGN["development_ranks"])),
                       ("constructor_transfer",DESIGN["cross_unit_constructor_test"])):
        selected = [r for r in rows.values() if r["rank"] in ranks]
        accepted = [r for r in selected if r["pooled_proof"]]
        folds[name] = dict(candidates=len(selected),later_accepted=sum(r["va"] in cohort for r in selected),
            previous=sum(bool(baseline[r["va"]]) for r in selected),passed=len(accepted),
            local=sum(bool(r["proof"]) for r in selected),bytes=sum(r["size"] for r in accepted),
            false_ready=sum(r["pooled_ready"] and not r["pooled_proof"] for r in selected))
    for r in rows.values():
        asserted = {d for d in (r["proof"],r["pooled_proof"]) if d}
        if not asserted:
            continue
        owner = owners[r["va"]]
        if owner["ranges"] != [[r["va"],r["va"]+r["size"]]] or r["va"] not in cohort:
            raise ValueError("Changed ownership "+r["symbol"])
        matches = []
        for p in owner["proof_sources"]:
            if not p.startswith("decomp/experiments/") or not p.endswith(".json"):
                continue
            if p not in proof_files:
                proof_files[p] = obj(END,p)["functions"]
            matches.extend(proof_digest(f) for f in proof_files[p] if f["va"]==r["va"])
        if not asserted.issubset(matches):
            raise ValueError("Frozen full proof mismatch: "+r["symbol"])
    summary = {}
    for arm in ARMS:
        ms = []
        for s in (s for s in samples if s["arm"]==arm):
            if len(s["events"])!=49 or {e["va"] for e in s["events"]}!=set(rows):
                raise ValueError("Cohort coverage differs")
            for e in s["events"]:
                expected = baseline[e["va"]] if arm=="previous" else rows[e["va"]]["pooled_proof" if arm in POOLED else "proof"]
                if e["proof"]!=expected:
                    raise ValueError("Grouping changed acceptance at "+hex(e["va"]))
            ms.append(metrics(s))
        if len(ms)!=DESIGN["repetitions"]:
            raise ValueError("Missing repetition")
        summary[arm] = {k:median(m[k] for m in ms) for k in ms[0]}
    return dict(medians=summary,folds=folds,verified_full_proofs=sum(bool(r["pooled_proof"]) for r in rows.values()),
                false_ready=sum(bool(r["pooled_ready"] and not r["pooled_proof"]) for r in rows.values()))


if __name__=="__main__":
    if "--selective" in sys.argv:
        samples = measure(ready_only=True)
        exhaustive = json.loads((HERE/"diagnostics.json").read_bytes())["rows"]
        expected = {r["va"]:r["pooled_proof"] for r in exhaustive if r["pooled_proof"]}
        for s in samples:
            if len(s["events"])!=len(expected) or {e["va"]:e["proof"] for e in s["events"]}!=expected:
                raise ValueError("Selective schedule changed proofs")
        save(HERE/"selective.json",samples)
    else:
        path = HERE/"samples.json"
        if "--grade" not in sys.argv:
            save(path,measure())
        save(HERE/"summary.json",grade(json.loads(path.read_bytes())))
