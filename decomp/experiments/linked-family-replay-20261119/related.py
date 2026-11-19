"""Measure one versus two families on every eligible edge, with identical work and order."""
from itertools import combinations
import json
from pathlib import Path
from statistics import median
import subprocess
import sys
from tempfile import TemporaryDirectory
from time import perf_counter

from replay import DESIGN, HERE, FamilyEvidence, carrier, proof_digest, roster, save, trial


def related_pairs(fs):
    cells = {rank:{(d["compiled"],d["native"]) for b in rows for d in b["bindings"]
                   if d["storage_sites"] and "unresolved" in d["statuses"]} for rank,rows in fs.items()}
    return [(a,b) for a,b in combinations(fs,2) if cells[a]&cells[b]]


def timed(fs, pair, arm):
    start = perf_counter()
    c = carrier()
    rules = FamilyEvidence(c)
    initialized = perf_counter()-start
    results = {}
    attempts = 0
    first = last = None
    def apply(rows,bindings):
        nonlocal attempts,first,last
        for b in rows:
            attempts += 1
            p,_ = trial(c,b,bindings)
            if p:
                last = perf_counter()-start
                if first is None:
                    first = last
                results[b["va"]] = proof_digest(p)
    for ranks in ([pair] if arm=="two" else [[r] for r in pair]):
        rows = [b for r in ranks for b in fs[r]]
        if arm=="previous_retry":
            base,extra,_ = c.plan(rows)
            apply(rows,base | {a:p[0] for a,p in extra.items()})
        base,extra,plan = c.plan(rows,rules)
        if arm=="previous_retry":
            rows = [b for b in rows if b["va"] not in results and b["symbol"] in plan["ready"]["symbols"]]
        apply(rows,base | {a:p[0] for a,p in extra.items()})
    wall = perf_counter()-start
    size = sum(b["size"] for r in pair for b in fs[r] if b["va"] in results)
    return dict(pair=pair,seconds=wall,prepare=initialized,first=first,last=last,
                attempts=attempts,bytes=size,proofs=results)


def run():
    orders = [("previous_retry","one","two"),("two","previous_retry","one"),("one","two","previous_retry")]
    samples = []
    with TemporaryDirectory(dir=HERE.parents[2]/".local") as tmp:
        path = Path(tmp)/"edge-sample.json"
        for rep,order in enumerate(orders):
            for arm in order:
                subprocess.run([sys.executable,__file__,arm,str(rep),str(path)],check=True)
                samples.append(dict(arm=arm,rep=rep,edges=json.loads(path.read_bytes())))
                print(rep+1,arm,flush=True)
    frozen = {r["va"]:r["proof"] for r in json.loads((HERE/"diagnostics.json").read_bytes())["rows"]}
    fs = roster()
    summary = {}
    for arm in orders[0]:
        rounds = []
        for sample in (s for s in samples if s["arm"]==arm):
            edges = sample["edges"]
            for e in edges:
                expected = {str(b["va"]):frozen[b["va"]] for r in e["pair"] for b in fs[r] if frozen[b["va"]]}
                if e["proofs"]!=expected:
                    raise ValueError("Edge verdict differs")
            wall = sum(e["seconds"] for e in edges)
            count = sum(e["bytes"] for e in edges)
            rounds.append(dict(seconds=wall,bytes=count,attempts=sum(e["attempts"] for e in edges),
                bytes_hour=3600*count/wall,median_first_seconds=median(e["first"] for e in edges),
                median_last_seconds=median(e["last"] for e in edges)))
        summary[arm] = {k:median(r[k] for r in rounds) for k in rounds[0]}
    save(HERE/"related-results.json",dict(medians=summary,samples=samples))


if __name__=="__main__":
    if len(sys.argv)==1:
        run()
    else:
        fs = roster()
        pairs = related_pairs(fs)
        rep = int(sys.argv[2])
        pairs = pairs[rep:]+pairs[:rep]
        save(Path(sys.argv[3]),[timed(fs,p,sys.argv[1]) for p in pairs])
