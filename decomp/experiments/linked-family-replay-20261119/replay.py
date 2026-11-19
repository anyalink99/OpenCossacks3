"""Compare archived families on a shared validated carrier; never install or compile."""
import argparse
from collections import defaultdict
import hashlib
import json
from pathlib import Path
import re
import sys
from time import perf_counter

HERE = Path(__file__).resolve().parent
OLD = HERE.parent/"heldout-carriers-20261119"
sys.path.insert(0,str(OLD))
from holdout import carrier, proof_digest, save
from recovery_family_evidence import FamilyEvidence
from recovery_prebind import require

DESIGN = json.loads((HERE/"design.json").read_bytes())
ARMS = ("previous","historical","bytes","one","two","matched","pooled_historical","pooled_bytes")
POOLED = {"one","two","matched","pooled_historical","pooled_bytes"}


def roster():
    raw = (OLD/"prediction.json").read_bytes()
    require(hashlib.sha256(raw).hexdigest()==DESIGN["prediction_sha256"],"Different starting queue")
    fs = json.loads(raw)["families"]
    bodies = [b for f in fs for b in f["bodies"]]
    require(len(fs)==40 and len({b["va"] for b in bodies})==len(bodies)==49,"Archive roster changed")
    return {f["rank"]:f["bodies"] for f in fs}


def preflight(c, rules, fs):
    bodies = [b for rows in fs.values() for b in rows]
    base, extra, plan = c.plan(bodies,rules)
    missing = defaultdict(list)
    for r in plan["bindings"]:
        if not r["basis"]:
            for name in r["consumers"]["symbols"]:
                missing[name].append((r["compiled"],r["native"]))
    ready = set(plan["ready"]["symbols"])
    scores = {}
    edges = {}
    for rank, rows in fs.items():
        last = defaultdict(int)
        edges[rank] = set()
        for b in rows:
            remaining = missing[b["symbol"]]
            if not b["blocked"] and len(remaining)==1:
                last[remaining[0]] += b["size"]
            edges[rank].update((d["compiled"],d["native"]) for d in b["bindings"]
                if d["storage_sites"] and "unresolved" in d["statuses"])
        scores[rank] = (sum(b["size"] for b in rows if b["symbol"] in ready),max(last.values(),default=0))
    return scores, edges, plan, base | {a:v for a,(v,_) in extra.items()}


def schedule(fs,arm,scores,edges):
    if arm in ("one","two","matched"):
        order = sorted(fs,key=lambda r:(-scores[r][0],-scores[r][1],r))
    elif arm in ("bytes","pooled_bytes"):
        order = sorted(fs,key=lambda r:(-sum(b["size"] for b in fs[r]),r))
    else:
        order = list(fs)
    while order:
        rank = order.pop(0)
        group = [rank]
        if arm in ("two","matched"):
            partner = next((r for r in order if edges[r]&edges[rank]),None)
            if partner:
                group.append(partner)
                order.remove(partner)
        if arm=="matched":
            for r in group:
                yield [r]
        else:
            yield group


def trial(c,b,pairs):
    try:
        return c.prove(b,pairs),None
    except (ValueError,AssertionError,KeyError) as exc:
        return None,str(exc) or repr(exc)


def sample(arm,ready_only=False):
    start = perf_counter()
    fs = roster()
    c = carrier()
    rules = None if arm=="previous" else FamilyEvidence(c)
    scores,edges = {},{}
    if arm in POOLED:
        scores,edges,forecast,checked = preflight(c,rules,fs)
    setup = perf_counter()-start
    events = []
    groups = []
    for group in schedule(fs,arm,scores,edges):
        begin = perf_counter()
        bodies = [b for rank in group for b in fs[rank]]
        if arm in POOLED:
            # The queue was just checked on these exact in-memory images. Limit the
            # shared evidence to the requested operands and retain per-body strict replay.
            bindings = {d["compiled"]:checked[d["compiled"]] for b in bodies for d in b["bindings"]
                        if checked.get(d["compiled"])==d["native"]}
            ready = set(forecast["ready"]["symbols"])
        else:
            base,extra,plan = c.plan(bodies,rules)
            bindings = base | {ca:va for ca,(va,_) in extra.items()}
            ready = set(plan["ready"]["symbols"])
        for rank in group:
            for b in fs[rank]:
                if ready_only and b["symbol"] not in ready:
                    continue
                p,error = trial(c,b,bindings)
                end = perf_counter()-start
                events.append(dict(rank=rank,va=b["va"],ready=b["symbol"] in ready,
                    bytes=b["size"] if p else 0,seconds=end,proof=proof_digest(p) if p else None,error=error))
        groups.append(dict(ranks=group,seconds=perf_counter()-begin,
            shared=sorted(edges[group[0]] & edges[group[1]]) if len(group)==2 else []))
    return dict(arm=arm,setup=setup,wall=perf_counter()-start,groups=groups,events=events,ready_only=ready_only)


def diagnostics():
    fs = roster()
    c = carrier()
    rules = FamilyEvidence(c)
    scores,edges,plan,pooled = preflight(c,rules,fs)
    controls, rows = [],[]
    donor_checks = []
    for rank, bodies in fs.items():
        original, older, old_plan = c.plan(bodies)
        previous = original | {a:p[0] for a,p in older.items()}
        base,extra,new_plan = c.plan(bodies,rules)
        pairs = base | {a:p[0] for a,p in extra.items()}
        for b in bodies:
            name = b["symbol"]
            p,error = trial(c,b,pairs)
            entry = dict(rank=rank,symbol=name,va=b["va"],size=b["size"],error=error,
                ready=name in new_plan["ready"]["symbols"],proof=proof_digest(p) if p else None,
                added=[dict(compiled=a,native=v,basis=why) for a,(v,why) in extra.items()
                       if a not in previous and any(d["compiled"]==a for d in b["bindings"])])
            rows.append(entry)
            operand_pairs = {d["compiled"]:pooled[d["compiled"]] for d in b["bindings"]
                             if pooled.get(d["compiled"])==d["native"]}
            pooled_proof,pooled_error = trial(c,b,operand_pairs)
            entry.update(pooled_proof=proof_digest(pooled_proof) if pooled_proof else None,
                         pooled_ready=name in plan["ready"]["symbols"],pooled_error=pooled_error)
            if pooled_proof and not p:
                entry["shared_only"] = [dict(compiled=a,native=n) for a,n in operand_pairs.items()
                                        if pairs.get(a)!=n]
                for d in entry["shared_only"]:
                    a,n = d["compiled"],d["native"]
                    _,failure = trial(c,b,operand_pairs | {a:n+4})
                    require(failure and failure.lower().startswith(f"unresolved_address_identity: {a:08x} -> {n:08x}"),
                            "Pooled-only control passed")
                    controls.append(dict(symbol=name,original=n,wrong=n+4,kind="pooled-only adjacent address"))
            if not p:
                continue
            if name=="Controls.GetDockSiteAtPos":
                cell, = c.mapped[2,"controls.qualifyingsites"]
                altered = dict(pairs)
                del altered[cell]
                _,failure = trial(c,b,altered)
                require(failure and failure.lower().startswith(
                    f"unresolved_address_identity: {cell:08x} -> {pairs[cell]:08x}"),"Missing QualifyingSites passed")
                donor_checks.append(dict(symbol=name,removed="Controls.QualifyingSites",failure=failure))
            used = {(patch["compiled_target"],patch["native_target"]) for patch in p["patches"]
                    if patch["evidence"]=="pinned_symbol_binding"}
            for d in entry["added"]:
                a,v = d["compiled"],d["native"]
                if (a,v) not in used:
                    continue
                wrong = v+4
                label = "adjacent address"
                if name in ("Dialogs.ExplorerHook","Dialogs.DialogHook") and "CreationControl" in d["basis"]:
                    # A different verified writable 32-bit variable from the same unit.
                    wrong, = [n for _,n,why in rules.results["dialog"][0] if why.endswith("Dialogs.HelpMsg")]
                    label = "Dialogs.HelpMsg instead of CreationControl"
                require(wrong!=v,"Unchanged control")
                _,failure = trial(c,b,pairs | {a:wrong})
                require(failure and failure.lower().startswith(f"unresolved_address_identity: {a:08x} -> {v:08x}"),
                        "Wrong binding did not fail at its operand: "+name)
                controls.append(dict(symbol=name,original=v,wrong=wrong,kind=label))
            if rank==39:
                retained = dict(previous)
                cascade = []
                while True:
                    result,failure = trial(c,b,retained)
                    if result:
                        break
                    match = re.match(r"unresolved_address_identity: ([0-9a-f]+) -> ([0-9a-f]+)",failure,re.I)
                    require(match,"Unexpected cascade refusal "+failure)
                    a,v = (int(s,16) for s in match.groups())
                    require(pairs.get(a)==v and retained.get(a)!=v,"No independent next fact")
                    cascade.append(dict(compiled=a,native=v))
                    retained[a]=v
                require(proof_digest(result)==entry["proof"],"Cascade proof differs")
                entry["cascade"] = cascade
        # A failed large body still gets its pretrial dependency inventory.
        if rank==39:
            large = rows[-1]
            large["all_operands"] = [dict(compiled=d["compiled"],native=d["native"],
                prepared=pairs.get(d["compiled"])==d["native"],archive_names=d["names"])
                for d in bodies[0]["bindings"]]
            large["previous_open"] = [r for r in old_plan["bindings"] if not r["basis"]]
    return dict(rows=rows,negative_controls=controls,donor_checks=donor_checks,provider_errors={
        k:err for k,(_,err) in rules.results.items() if err},
        scores=scores,opportunities=plan["bindings"],design=DESIGN)


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode",choices=(*ARMS,"diagnostics"))
    parser.add_argument("output",type=Path)
    parser.add_argument("--ready-only",action="store_true")
    args = parser.parse_args()
    save(args.output,diagnostics() if args.mode=="diagnostics" else sample(args.mode,args.ready_only))
