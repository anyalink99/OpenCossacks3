"""Freeze three rankings from each pre-claim Git snapshot, grade later receipts in a separate pass."""
from collections import defaultdict
import hashlib
import json
from pathlib import Path
import sys
from time import perf_counter

from queue_run import HERE, EXP, estimates, ordered, save, require
sys.path.insert(0,str(EXP/"precompile-ranking-20261118"))
from backtest import accepted, measured_window
from dependency_rank import rank_dependencies
from snapshot import Snapshot, datasets

STRATEGIES = ("size","ready","rate")
CUTOFFS = (3,5,10)


def freeze(scale):
    result = []
    for case in datasets():
        start = perf_counter()
        snap = Snapshot(case["selection"])
        families,inputs = rank_dependencies(snap,snap.ranking())
        options = []
        for f in families:
            # Only bindings classed as already established at this decision boundary.
            bs = f["bodies"]
            known = {(d["compiled"],d["native"]) for b in bs for d in b["bindings"]
                     if d["statuses"]==["recorded_pair"]}
            options.append(dict(rank=f["plan"]["previous_rank"],storage=f["storage_va"],bodies=bs,
                                score=estimates(bs,known,scale)))
        orders = {s:[f["storage"] for f in ordered(options,s)] for s in STRATEGIES}
        result.append(dict(label=case["label"],selection=snap.selection,archive_sha256=snap.archive_digest,
                           evidence_inputs=inputs,options=options,orders=orders,prepare_seconds=perf_counter()-start))
        print("freeze",case["label"],len(options),flush=True)
    save(HERE/"historical-forecast.json",result)


def grade():
    raw = (HERE/"historical-forecast.json").read_bytes()
    forecasts = json.loads(raw)
    results = []
    for forecast,case in zip(forecasts,datasets(),strict=True):
        require(forecast["selection"]==case["selection"],"Forecast boundary changed")
        snap = Snapshot(case["selection"])
        actual,proof_sha = accepted(snap,case["observation"])
        opts = {f["storage"]:f for f in forecast["options"]}
        def overlap(bodies):
            return {b["va"]:b["size"] for b in bodies if b["va"] in actual and
                    actual[b["va"]]["ranges"]==[[b["va"],b["va"]+b["size"]]] and actual[b["va"]]["symbol"]==b["symbol"]}
        policies = {}
        for strategy,order in forecast["orders"].items():
            seen = {}
            curve = []
            cumulative_estimate = 0.
            for pos,storage in enumerate(order,1):
                f = opts[storage]
                observed = overlap(f["bodies"])
                seen.update(observed)
                cumulative_estimate += f["score"]["estimated_seconds"]
                curve.append(dict(position=pos,storage=storage,observed=list(observed),
                                  unique_bytes=sum(seen.values()),estimated_seconds=cumulative_estimate))
            policies[strategy] = dict(top={str(k):curve[min(k,len(curve))-1]["unique_bytes"] if curve else 0
                                           for k in CUTOFFS},observed_ranks=[p["position"] for p in curve if p["observed"]],
                                      projected_budget={str(t):max((p["unique_bytes"] for p in curve
                                            if p["estimated_seconds"]<=t),default=0) for t in (5,7,10)},curve=curve)
        results.append(dict(label=case["label"],eligible=len(opts),observed_bytes=sum(r["size"] for r in actual.values()),
                            later_sha=proof_sha,historical_window=measured_window(snap,case["observation"],actual),
                            policies=policies))
    save(HERE/"historical-results.json",dict(forecast_sha256=hashlib.sha256(raw).hexdigest(),snapshots=results))


if __name__=="__main__":
    if sys.argv[1]=="freeze":
        freeze(float(sys.argv[2]))
    elif sys.argv[1]=="grade":
        grade()
