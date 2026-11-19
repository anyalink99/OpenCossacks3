"""Run the local archive experiment in decision order. Nothing is compiled or installed."""
import hashlib
import json
from pathlib import Path
from statistics import median
import subprocess
import sys
from tempfile import TemporaryDirectory

from queue_run import HERE, EXP, SOURCE_OWNER, TARGETS, carrier, digest, proof_digest, require, save, v
from holdout import obj, END, LEDGER
from history import freeze, grade, STRATEGIES


def verify_frozen(seed):
    c = carrier()
    owners = {r["va"]:r for r in obj(END,LEDGER)["functions"]}
    outcomes = json.loads((EXP/"linked-family-replay-20261119/diagnostics.json").read_bytes())
    source_path = v.D/SOURCE_OWNER
    pinned = json.loads((EXP/"vcl-dialog-flags-main-instance-20261119/inputs-sha256.json").read_bytes())[SOURCE_OWNER]
    require(digest(source_path)==pinned,"Source owner checker differs")
    checker = v.load("_queue_source_owner",source_path)
    receipts = {}
    for b in outcomes["rows"]:
        s = b["symbol"]
        if s not in TARGETS:
            continue
        owner = owners[b["va"]]
        require(owner["ranges"]==[[b["va"],b["va"]+b["size"]]],"Owner changed")
        path, = [p for p in owner["proof_sources"] if p.startswith("decomp/experiments/") and p.endswith("/proof.json")]
        archived = obj(END,path)
        body, = [p for p in archived["functions"] if p["va"]==b["va"] and p["symbol"]==s]
        core = dict(body)
        if "source" in core:
            where = core.pop("source")
            src = where["path"]
            home = HERE.parents[2]/".local/paired19/12"
            require(digest(home/src)==archived["sources"][src],"Changed Pascal owner")
            ca, = c.mapped[1,s.casefold()]
            generated = checker.source_owner((home/src).parent,s,c.map_text,c.images[0],ca,b["size"])
            require(dict(generated,path=src)==where,"Source proof differs")
        require(seed["passed"][s]==seed["exhaustive"][s]["proof"]==proof_digest(core),"Different strict proof: "+s)
        receipts[s] = dict(path=path,size=b["size"],full_proof=proof_digest(body),core=proof_digest(core),
                           source_owner_checked="source" in body)
    require(set(receipts)==TARGETS,"Incomplete grade")
    return receipts


def worker(*args):
    subprocess.run([sys.executable,str(HERE/"queue_run.py"),*map(str,args)],check=True)


def calibrate(seed):
    factors = []
    for job,rank in (("flags",23),("drag",9)):
        event = next(e for e in seed["events"] if e["job"]==job)
        forecast = next(f for f in seed["forecasts"] if f["chosen"]==job)
        score = next(f["score"] for f in forecast["options"] if f["rank"]==rank)
        cost = event["witness_seconds"]+sum(t["seconds"] for t in seed["attempts"]
                        if any(t["name"] in f["ready"] for f in event["facts"]))
        factors.append(cost/score["work_units"])
    return median(factors)


def measurements(seed,scale):
    proof = verify_frozen(seed)
    samples = []
    modes = ("seed","eager",*STRATEGIES)
    with TemporaryDirectory(dir=HERE.parents[2]/".local") as tmp:
        for rep,order in enumerate((modes,modes[::-1],modes[2:]+modes[:2])):
            for mode in order:
                path = Path(tmp)/"sampling.json"
                worker("seed" if mode=="eager" else mode,path,"--scale",scale,*(["--eager"] if mode=="eager" else []))
                sample = json.loads(path.read_bytes())
                require(sample["passed"]==seed["passed"] and not sample["remaining"],"Schedule changed proofs")
                successes = [e["at"] for e in sample["attempts"] if not e["error"] and not e["provisional"]]
                samples.append(dict(rep=rep,mode=mode,seconds=sample["wall"],first=min(successes),last=max(successes),
                    attempts=len(sample["attempts"]),bytes_hour=883*3600/sample["wall"],startup=sample["startup"],
                    witness_seconds=sum(e["witness_seconds"] for e in sample["events"]),events=sample["events"],
                    trials=sample["attempts"],order=[e["job"] for e in sample["events"]]))
                print("queue",rep+1,mode,round(sample["wall"],3),flush=True)
    summary = {m:{k:median(r[k] for r in samples if r["mode"]==m)
                  for k in ("seconds","first","last","attempts","bytes_hour","startup","witness_seconds")} for m in modes}
    save(HERE/"queue-results.json",dict(seconds_per_unit=scale,medians=summary,samples=samples,proofs=proof))


if __name__=="__main__":
    worker("seed",HERE/"seed.json","--control","--initial",HERE/"initial.json")
    seed = json.loads((HERE/"seed.json").read_bytes())
    # Training timings set a common units-to-seconds scale only. They cannot change any historical rank.
    scale = calibrate(seed)
    freeze(scale)
    measurements(seed,scale)
    grade()
    from history_clock import run
    run()
