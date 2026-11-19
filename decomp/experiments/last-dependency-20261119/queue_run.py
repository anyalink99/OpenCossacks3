"""Time witness discovery and wake archived VCL candidates when their last operand closes."""
import argparse
import hashlib
from collections import defaultdict
from pathlib import Path
import json
import re
import runpy
import sys
import subprocess
from time import perf_counter

HERE = Path(__file__).resolve().parent
EXP = HERE.parent
sys.path.insert(0,str(EXP/"linked-family-replay-20261119"))
from replay import carrier, FamilyEvidence, preflight, proof_digest, roster, save, trial
from recovery_prebind import digest, require, v
from recovery_yield import estimates, LastDependency, ordered

JOBS = {
    "flags": ("vcl-dialog-flags-main-instance","definitions","bindings"),
    "drag": ("controls-begin-drag","verify","drag_bindings"),
    "palette": ("graphics-format-storage","verify","graphics_storage"),
    "managed": ("vcl-managed-storage","definitions","bindings"),
    "tables": ("vcl-window-control-tables","verify","window_tables"),
    "version": ("vcl-common-controls-version","definitions","bindings"),
}
FAMILY_JOB = {23:"flags",9:"drag",11:"flags",6:"palette",7:"managed",34:"managed",
              18:"tables",21:"tables",25:"tables",36:"version"}
TARGETS = {"Dialogs.TFindDialog.MessageHook","Controls.TControl.BeginDrag","Controls.TWinControl.CreateSubClass",
           "Graphics.InternalDeletePalette","WinHelpViewer.TWinHelpViewer.GetViewerName","Grids.NewStrItem",
           "Grids.DisposeStrItem","Forms.SetVisible","Forms.TScreen.MonitorFromPoint",
           "StdCtrls.TCustomMemo.CreateParams","ComCtrls.GetComCtlVersion"}
MAPS = ("fast-vcl-129/native-identities.map","terra-vcl-20261116-c/native-idr-evidence.map",
        "fast-script-98aa/native-idr-evidence.map","ui-synedit-20261116c/native-identities.map",
        "ui-unicode-20261116c/native-identities.map","fast-rtl-123/native-identities.map")
SOURCE_OWNER = "experiments/network-sockets-20261115/verify.py"
RTL = "reference/delphi7/Source/"
DEPENDENCIES = {
    "flags":[RTL+"Rtl/Sys/System.pas",RTL+"Rtl/Win/CommDlg.pas"],
    "drag":[RTL+"Vcl/Consts.pas","experiments/win32-value-helpers-20261118/proof.json"],
    "tables":[RTL+"Rtl/Win/Windows.pas","recovered/pascal-vcl-142/MultiMon.pas"],
    "version":[RTL+"Rtl/Sys/SysUtils.pas","experiments/fast-sysutils-138/native-identities.map",
               "experiments/save-replay-10/scalar_result_bounds.py"],
}


class Witnesses:
    def __init__(self,c):
        self.c = c
        self.idr = None

    def get(self, job):
        directory,script,name = JOBS[job]
        home = EXP/(directory+"-20261119")
        path = home/(script+".py")
        pins = json.loads((home/"inputs-sha256.json").read_bytes())
        inputs = [path.relative_to(v.D).as_posix(),*DEPENDENCIES.get(job,[])]
        expanded = job in ("flags","managed","version")
        for rel in inputs:
            require(digest(v.D/rel)==pins[rel],"Changed witness input "+rel)
        if expanded and self.idr is None:
            self.idr = defaultdict(set,{s:set(x) for s,x in self.c.idr.items()})
            for p in MAPS:
                raw = (EXP/p).read_bytes()
                pinned = pins["experiments/"+p]
                if hashlib.sha256(raw).hexdigest()!=pinned:
                    raw = subprocess.check_output(["git","show","HEAD:decomp/experiments/"+p],cwd=HERE)
                require(hashlib.sha256(raw).hexdigest()==pinned,"Unverified IDR "+p)
                for s,at in re.findall(r"^\s*0001:[\da-f]+\s+(\S+)_([\da-f]{8})\s*$",
                                       raw.decode("latin1"),re.I|re.M):
                    self.idr[s.casefold()].add(int(at,16))
        arguments = [self.c.images,self.c.mapped,self.idr if expanded else self.c.idr]
        if job=="flags":
            arguments.append(self.c.index)
        if job in ("managed","version"):
            arguments.append(self.c.map_text)
        yield from runpy.run_path(str(path))[name](*arguments)
        if expanded:
            # Supplemental IDR can prove direct calls as well as the designated storage witness.
            for entry in self.c.entries:
                s = entry["symbol"].casefold()
                ca = entry["address"]
                if entry["segment"]==1 and self.c.mapped[1,s]=={ca} and len(self.idr[s])==1:
                    yield ca,next(iter(self.idr[s])),"Unique supplemental IDR and MAP "+s


def start_queue():
    fs = roster()
    c = carrier()
    _,_,plan,pairs = preflight(c,FamilyEvidence(c),fs)
    targets = {b["symbol"]:b for bs in fs.values() for b in bs if b["symbol"] in TARGETS}
    require(len(targets)==11 and sum(b["size"] for b in targets.values())==883,"Wrong remainder")
    gaps = {n:set() for n in targets}
    for row in plan["bindings"]:
        if not row["basis"]:
            for n in gaps.keys() & set(row["consumers"]["symbols"]):
                gaps[n].add((row["compiled"],row["native"]))
    require(all(gaps.values()) and not any(b["blocked"] for b in targets.values()),"Invalid starting frontier")
    families = {r:[b for b in bs if b["symbol"] in targets] for r,bs in fs.items() if r in FAMILY_JOB}
    return c,targets,families,gaps,pairs


def run(strategy,eager=False,control=False,scale=1.0,initial_path=None):
    start = perf_counter()
    c,targets,families,gaps,pairs = start_queue()
    before = {s:sorted(p) for s,p in gaps.items()}
    queue = LastDependency(gaps)
    witnesses = Witnesses(c)
    accepted = {}
    attempts = []
    events = []
    forecasts = []
    jobs = list(JOBS)
    if initial_path:
        options = []
        for rank,bs in families.items():
            known = {(d["compiled"],d["native"]) for b in bs for d in b["bindings"]
                     if (d["compiled"],d["native"]) not in gaps[b["symbol"]]}
            options.append(dict(rank=rank,job=FAMILY_JOB[rank],score=estimates(bs,known,scale),
                bodies=[dict(symbol=b["symbol"],va=b["va"],size=b["size"],open=before[b["symbol"]]) for b in bs]))
        save(initial_path,dict(options=options,orders={s:[f["rank"] for f in ordered(options,s)]
                                                      for s in ("size","ready","rate")}))
    prepared_at = perf_counter()-start
    def probe(n):
        t = perf_counter()
        p,error = trial(c,targets[n],pairs)
        ended = perf_counter()-start
        provisional = bool(p and queue.waiting[n])
        if p and not provisional:
            accepted[n] = p
        attempts.append(dict(name=n,error=error,provisional=provisional,at=ended,seconds=ended+start-t))
    while jobs:
        options = []
        for rank,bs in families.items():
            if FAMILY_JOB[rank] not in jobs:
                continue
            bs = [b for b in bs if b["symbol"] not in accepted]
            known = {(d["compiled"],d["native"]) for b in bs for d in b["bindings"]
                     if (d["compiled"],d["native"]) not in queue.waiting[b["symbol"]]}
            options.append(dict(rank=rank,job=FAMILY_JOB[rank],score=estimates(bs,known,scale)))
        choice = jobs[0] if strategy=="seed" else ordered(options,strategy)[0]["job"]
        forecasts.append(dict(chosen=choice,options=options))
        jobs.remove(choice)
        t = perf_counter()
        # Validate the complete provider before exposing any returned identity to a consumer.
        found = [(a,n,str(why) if isinstance(why,str) else why["kind"])
                 for a,n,why in witnesses.get(choice) if (a,n) in queue.dependents]
        verified_seconds = perf_counter()-t
        facts = []
        for a,n,why in found:
            require(pairs.get(a,n)==n,"Conflicting verified identity")
            pairs[a] = n
            affected,ready = queue.arrive((a,n))
            if not affected:
                continue
            facts.append(dict(compiled=a,native=n,basis=why,affected=affected,ready=ready))
            for s in affected if eager else ready:
                if s not in accepted:
                    probe(s)
        events.append(dict(job=choice,witness_seconds=verified_seconds,at=perf_counter()-start,facts=facts))
    wall = perf_counter()-start
    exhaustive,negatives = {},[]
    if control:
        for s,b in targets.items():
            p,error = trial(c,b,pairs)
            exhaustive[s] = dict(proof=proof_digest(p) if p else None,error=error)
            require(bool(p)==(s in accepted),"Missed or spurious ready event "+s)
            if s in ("Dialogs.TFindDialog.MessageHook","Controls.TControl.BeginDrag"):
                require(p is not None,"Seed body failed: "+str(error))
                for a,n in before[s]:
                    _,wrong = trial(c,b,pairs|{a:n+4})
                    require(wrong and wrong.lower().startswith(f"unresolved_address_identity: {a:08x} -> {n:08x}"),
                            "Wrong address accepted or wrong refusal")
                    negatives.append(dict(symbol=s,compiled=a,native=n,wrong=n+4,error=wrong))
    return dict(strategy=strategy,eager=eager,initial=before,forecasts=forecasts,events=events,
                startup=prepared_at,wall=wall,attempts=attempts,
                passed={s:proof_digest(p) for s,p in accepted.items()},
                remaining={s:sorted(req) for s,req in queue.waiting.items() if req},
                exhaustive=exhaustive,negatives=negatives)


if __name__=="__main__":
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("order",choices=("seed","size","ready","rate"))
    ap.add_argument("out",type=Path)
    ap.add_argument("--eager",action="store_true")
    ap.add_argument("--control",action="store_true")
    ap.add_argument("--scale",type=float,default=1.)
    ap.add_argument("--initial",type=Path)
    args = ap.parse_args()
    save(args.out,run(args.order,args.eager,args.control,args.scale,args.initial))
