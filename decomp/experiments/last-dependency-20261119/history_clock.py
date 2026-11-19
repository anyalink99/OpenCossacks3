"""Trace-driven equal-time comparison on compatible VCL142 snapshots using real archive work."""
from collections import defaultdict
import hashlib
import json
from pathlib import Path
import re
import runpy
from statistics import median
from time import perf_counter

from queue_run import HERE, EXP, FAMILY_JOB, TARGETS, FamilyEvidence, Witnesses, carrier, digest, proof_digest, require, roster, save, trial, v
from holdout import END, LEDGER, obj
from history import CUTOFFS, STRATEGIES


def setdown(c,b):
    """Use the historical Boolean-indexed span and call witnesses on the authenticated DLL/MAP."""
    home = EXP/"vcl-setdown-20261118"
    pins = json.loads((home/"inputs-sha256.json").read_bytes())
    original = home/"verify.py"
    require(digest(original)==pins[original.relative_to(v.D).as_posix()],"Changed SetDown checker")
    sd = runpy.run_path(str(original))
    for p in (home/"storage_xrefs.py",sd["RTL"]/"Messages.pas",sd["RTL"]/"CommCtrl.pas",sd["RTL"]/"Windows.pas",
              *(sd["callee_report"](i) for i in sd["CALLEES"].values())):
        require(digest(p)==pins[p.relative_to(v.D).as_posix()],"Changed SetDown witness")
    ca, = c.mapped[1,b["symbol"].lower()]
    va,size = b["va"],b["size"]
    require(c.idr[b["symbol"].lower()]=={va} and size==94 and c.index["ranges"][str(va)]["chunks"]==[
            dict(start=va,end=va+size)],"SetDown owner differs")
    require(not any(seg["start"]<va+size and va<seg["end"] for key,row in c.index["ranges"].items()
                    if int(key)!=va for seg in row["chunks"]),"Overlapping SetDown owner")
    source, = c.sources[b["symbol"].lower()]
    require("DownMessage: array[Boolean] of Integer = (TB_PRESSBUTTON, TB_CHECKBUTTON);" in source
            and "DownMessage[Style = tbsCheck]" in source,"SetDown source changed")
    messages = (sd["RTL"]/"Messages.pas").read_text(encoding="latin1")
    controls = (sd["RTL"]/"CommCtrl.pas").read_text(encoding="latin1")
    wm, = re.findall(r"^\s*WM_USER\s*=\s*\$([\da-fA-F]+);",messages,re.M)
    table = b""
    for name in ("TB_PRESSBUTTON","TB_CHECKBUTTON"):
        offset, = re.findall(r"^\s*"+name+r"\s*=\s*WM_USER\s*\+\s*(\d+);",controls,re.M)
        table += (int(wm,16)+int(offset)).to_bytes(4,"little")
    locations = [sd["data_location"](img,table) for img in c.images]
    require(c.mapped[2,"comctrls.downmessage"]=={locations[0]},"SetDown MAP differs")
    upper = c.bounds["ComCtrls"][ca]["upper_bound"]
    built,native = c.images
    code,cfg = v.s.managed.bounded(built,ca,upper,0)
    raw,ncfg = v.s.managed.bounded(native,va,va+size,0)
    require(len(raw)==len(code)==size,"SetDown CFG differs")
    for img,data,start,at in zip(c.images,(code,raw),(ca,va),locations):
        require(not any(at-3<=r<at+8 for r in v.relocation_types(img)),"Relocated table")
        access = sd["check_access"](img,data,start,at)
    query = sd["x"].query(native,c.index,locations[1],2,4)
    require(any(r["field_va"]==access["field_va"] and any(o.get("instruction_va")==access["instruction_va"]
                and o["indexed_entry_va"]==va for o in r["owners"]) for r in query["highlow_fields"]),
            "SetDown operand owner differs")
    pairs,_ = sd["resolve_calls"](native,built,c.index,c.entries)
    patches = v.prove_body(code,ca,built,raw,va,native,pairs,spans=[dict(rebuilt=locations[0],native=locations[1],size=8)])
    row = dict(symbol=b["symbol"],map_symbol=b["symbol"],name="TToolButton.SetDown",va=va,compiled_va=ca,
               size=size,indexed_bytes=size,outside_index_bytes=0,native_chunks=[dict(start=va,end=va+size)],
               code=code.hex(),native=raw.hex(),graph=cfg,native_graph=ncfg,compiled_sha256=v.sha(code),
               native_sha256=v.sha(raw),patches=patches,compiled_finally_handlers=[],
               instruction_sizes=[i.size for i in v.decode(code,ca)],profile="ordinary",status="full_pascal_exact")
    require(v.replay_link(code,ca,built,va,v.proof(row))==raw,"SetDown replay differs")
    return row


def trace(c,f,jobs):
    begin = perf_counter()
    bs = f["bodies"]
    base,extra,plan = c.plan(bs,FamilyEvidence(c))
    bindings = base | {a:n for a,(n,_) in extra.items()}
    open_pairs = {(r["compiled"],r["native"]) for r in plan["bindings"] if not r["basis"]}
    witnesses = Witnesses(c)
    for job in dict.fromkeys(jobs[b["symbol"]] for b in bs if b["symbol"] in jobs):
        for a,n,_ in witnesses.get(job):
            if (a,n) in open_pairs:
                require(bindings.get(a,n)==n,"Conflicting historical replay")
                bindings[a]=n
    events = []
    for b in bs:
        # Exhaustive archive control also times refusals. No verdict is used to rank the family.
        if b["symbol"]=="ComCtrls.TToolButton.SetDown":
            proof,error = setdown(c,b),None
        else:
            proof,error = trial(c,b,bindings)
        events.append(dict(va=b["va"],size=b["size"],seconds=perf_counter()-begin,
                           proof=proof_digest(proof) if proof else None,error=error))
    return dict(seconds=perf_counter()-begin,events=events)


def signature(f):
    return proof_digest(f["bodies"])


def measure():
    snapshots = json.loads((HERE/"historical-forecast.json").read_bytes())
    archive = (EXP/"official-vcl-142/excluded.json").read_bytes()
    compatible = [s for s in snapshots if s["archive_sha256"]==hashlib.sha256(archive).hexdigest()]
    cases = {signature(f):f for s in compatible for f in s["options"]}
    jobs = {b["symbol"]:FAMILY_JOB[r] for r,bs in roster().items() if r in FAMILY_JOB
            for b in bs if b["symbol"] in TARGETS}
    samples = defaultdict(list)
    startup = []
    for rep in range(3):
        t = perf_counter()
        c = carrier()
        for unit in sorted({b["symbol"].split(".")[0] for f in cases.values() for b in f["bodies"]}):
            c.bounds[unit]=v.code_symbols(c.map_text,c.images[0],unit,allow_methods=True)
        startup.append(perf_counter()-t)
        order = list(cases) if rep!=1 else list(reversed(cases))
        for key in order:
            samples[key].append(trace(c,cases[key],jobs))
        print("historical timed trace",rep+1,len(cases),flush=True)
    return compatible,samples,startup


def run():
    compatible,samples,startup = measure()
    ledger = {r["va"]:r for r in obj(END,LEDGER)["functions"]}
    cache = {}
    def match(e):
        if not e["proof"] or e["va"] not in ledger:
            return False
        owner = ledger[e["va"]]
        if owner["ranges"]!=[[e["va"],e["va"]+e["size"]]]:
            return False
        for p in owner["proof_sources"]:
            if not p.startswith("decomp/experiments/") or not p.endswith("/proof.json"):
                continue
            if p not in cache:
                cache[p] = {r["va"]:proof_digest({k:x for k,x in r.items() if k!="source"})
                            for r in obj(END,p)["functions"]}
            if cache[p].get(e["va"])==e["proof"]:
                return True
        return False
    for group in samples.values():
        for sample in group:
            for e in sample["events"]:
                e["verified_core"] = match(e)
    outcomes = []
    for s in compatible:
        fs = {f["storage"]:signature(f) for f in s["options"]}
        policies = {}
        for policy,order in s["orders"].items():
            rounds = []
            for rep in range(3):
                elapsed = startup[rep]
                seen = set()
                accepted = []
                tries = 0
                for pos,at in enumerate(order,1):
                    measurement = samples[fs[at]][rep]
                    for e in measurement["events"]:
                        tries += 1
                        if e["verified_core"] and e["va"] not in seen:
                            seen.add(e["va"])
                            accepted.append(dict(pos=pos,at=elapsed+e["seconds"],va=e["va"],size=e["size"]))
                    elapsed += measurement["seconds"]
                size = sum(e["size"] for e in accepted)
                rounds.append(dict(first=accepted[0]["at"] if accepted else None,
                    last=accepted[-1]["at"] if accepted else None,wall=elapsed,attempts=tries,
                    bytes=size,bytes_hour=3600*size/elapsed,
                    budgets={t:sum(e["size"] for e in accepted if e["at"]<=t) for t in (5,7,10)},
                    setdown_time=next((e["at"] for e in accepted if e["va"]==0x45a5e8),None)))
            policies[policy]=rounds
        outcomes.append(dict(label=s["label"],policies=policies))
    save(HERE/"historical-clock.json",dict(startup=startup,traces=samples,snapshots=outcomes))


if __name__=="__main__":
    run()
