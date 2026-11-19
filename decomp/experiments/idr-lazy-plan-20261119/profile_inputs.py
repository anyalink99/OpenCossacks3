"""Separate allocation and stage traces. None of these hooks run in the CLI timing series."""
from collections import Counter,defaultdict
from contextlib import ExitStack,redirect_stdout
import gc
import hashlib
import io
import json
from pathlib import Path
import re
from statistics import median
import subprocess
import sys
from tempfile import TemporaryDirectory
from time import perf_counter
import tracemalloc
from unittest.mock import patch

from measure import HERE,ROOT,MODES,bench,implementation,prior,snapshot
from controls import MENU
import recovery_supplemental_idr as maps


def idr_stages(pre,q,c,mode):
    store = maps.SupplementalMaps(c.idr)
    read,read_text,hashfn,git,parse = Path.read_bytes,Path.read_text,hashlib.sha256,subprocess.check_output,maps.parse_map
    files = set(pre.EXP/n for n in q.MAPS)
    inventory = {}
    for path in files:
        raw = read(path)
        committed = git(['git','show','HEAD:'+path.relative_to(ROOT).as_posix()],cwd=ROOT)
        inventory[path] = dict(local=hashfn(raw).hexdigest(),git=hashfn(committed).hexdigest(),size=len(raw))
    def timer(fn,key):
        def measure(*args,**kwargs):
            t = perf_counter()
            result = fn(*args,**kwargs)
            times[key] += perf_counter()-t
            counts[key] += 1
            return result
        return measure
    def read_local(p):
        calls.append(p.relative_to(pre.EXP).as_posix())
        return timer(read,'read')(p)
    def text_local(p):
        calls.append(p.relative_to(pre.EXP).as_posix())
        return timer(read_text,'read')(p)
    results = {}
    merged_queue = None
    with ExitStack() as resources:
        blob = maps.GitMapReader(ROOT,resources)
        for job in ('menu','flags','managed','version'):
            archive = job!='menu'
            if archive:
                pins = pre.read(pre.EXP/(q.JOBS[job][0]+'-20261119')/'inputs-sha256.json')
                sources = [(n,pins['experiments/'+n]) for n in q.MAPS]
            else: sources = MENU
            times,counts,calls = Counter(),Counter(),[]
            with ExitStack() as hooks:
                hooks.enter_context(patch.object(Path,'read_bytes',read_local))
                hooks.enter_context(patch.object(Path,'read_text',text_local))
                hooks.enter_context(patch.object(hashlib,'sha256',timer(hashfn,'sha')))
                hooks.enter_context(patch.object(maps,'parse_map',timer(parse,'parse')))
                start = perf_counter()
                if mode=='after':
                    merged = store.lookup(pre.EXP,sources,git_fallback=archive,read_git=timer(blob,'git'))
                elif archive and merged_queue is not None:
                    merged = merged_queue
                else:
                    merged = defaultdict(set,{n:set(a) for n,a in c.idr.items()})
                    for n,pin in sources:
                        path = pre.EXP/n
                        raw = path.read_bytes()
                        if hashlib.sha256(raw).hexdigest()!=pin:
                            assert archive
                            raw = timer(git,'git')(['git','show','HEAD:'+path.relative_to(ROOT).as_posix()],cwd=ROOT)
                        if archive: assert hashlib.sha256(raw).hexdigest()==pin
                        text = raw.decode('latin1') if archive else path.read_text()
                        for name,at in timer(re.findall,'parse')(maps.SYMBOL.pattern,text,re.M|re.I):
                            merged[name.casefold()].add(int(at,16))
                    if archive: merged_queue = merged
                wall = perf_counter()-start
            times['merge_and_other'] = wall-sum(times.values())
            results[job] = dict(seconds=wall,times=times,counts=counts,read_paths=calls,
                pins=dict(sources),names=len(merged),sets_sha256=prior['sha']({k:sorted(v) for k,v in merged.items()}))
    return dict(stages=results,files={p.relative_to(pre.EXP).as_posix():v for p,v in inventory.items()})


def view_cost(pre,q,c):
    pins = pre.read(pre.EXP/'vcl-dialog-flags-main-instance-20261119/inputs-sha256.json')
    store = maps.SupplementalMaps(c.idr)
    view = store.lookup(pre.EXP,[(n,pins['experiments/'+n]) for n in q.MAPS],git_fallback=True)
    groups = list(store.parsed.values())
    def build(full):
        out = {k:set(v) for k,v in c.idr.items()} if full else {}
        for group in groups:
            for key,va in group:
                if key in out: out[key].add(va)
                elif full or va not in c.idr.get(key,()):
                    out[key] = set(c.idr.get(key,()))
                    out[key].add(va)
        return out if full else maps.IDRView(out,c.idr,True)
    result = {}
    for full in (True,False):
        clocks = []
        for _ in range(5):
            t = perf_counter()
            candidate = build(full)
            clocks.append(perf_counter()-t)
            assert dict(candidate)==dict(view)
            del candidate
        gc.collect()
        tracemalloc.start()
        candidate = build(full)
        live = tracemalloc.get_traced_memory()[0]
        tracemalloc.stop()
        result['full' if full else 'overlay'] = dict(seconds=median(clocks),bytes=live,names=len(candidate))
    return result


def lazy_trace(mode,base):
    pre,family,queue = implementation(mode,base)
    old = mode=='base'
    fn = family.lazy_storage
    source = ((base if old else ROOT/'tools')/'recovery_family_evidence.py').read_text().splitlines()
    starts = {i:label for i,line in enumerate(source,1) for prefix,label in
              [('fields = []','instructions'),('identity =','class'),('ctors = []','constructor')]
              if line.strip().startswith(prefix) and i in {n for _,_,n in fn.__code__.co_lines()}}
    assert set(starts.values())=={'instructions','class','constructor'}
    candidates,meta,providers = {},defaultdict(Counter),{}
    raw_tag=[None]
    location=['other']
    path = pre.v.D/'reference/delphi_metadata.json'
    read,loads = Path.read_bytes,json.loads
    def read_meta(p):
        raw = read(p)
        if p==path:
            raw_tag[0]=raw
            meta[location[0]]['reads']+=1
        return raw
    def decode(raw,*args,**kwargs):
        if raw is raw_tag[0]: meta[location[0]]['decodes']+=1
        return loads(raw,*args,**kwargs)
    def lazy(c,b,*args):
        current = ['pascal',perf_counter()]
        stats = Counter()
        def local_trace(frame,event,arg):
            label = starts.get(frame.f_lineno) if event=='line' else None
            if label or event=='return':
                now=perf_counter()
                stats[current[0]]+=now-current[1]
                current[:]=label,now
            return local_trace
        def global_trace(frame,event,arg):
            return local_trace if frame.f_code is fn.__code__ else None
        trace = sys.gettrace()
        location[0]='lazy_storage'
        sys.settrace(global_trace)
        try: facts=fn(c,b,*args)
        finally:
            sys.settrace(trace)
            location[0]='other'
        candidates[b['symbol']]=dict(seconds=stats,facts=facts)
        return facts
    def observe(obj,name,key):
        original=getattr(obj,name)
        def timed(*a,**kw):
            previous=location[0]
            location[0]=key
            t=perf_counter()
            try: return original(*a,**kw)
            finally:
                providers[key]=providers.get(key,0)+perf_counter()-t
                location[0]=previous
        return patch.object(obj,name,timed)
    out=io.StringIO()
    from recovery import main
    with ExitStack() as stack,redirect_stdout(out):
        for hook in (patch.object(Path,'read_bytes',read_meta),patch.object(json,'loads',decode),
                     patch.object(family,'lazy_storage',lazy),observe(pre,'extra','Controls'),
                     observe(family.FamilyEvidence,'menu_dependencies','menu_dependencies')):
            stack.enter_context(hook)
        assert main(bench.shared.command([]))==2
    r=json.loads(out.getvalue())
    return dict(candidates=candidates,metadata=dict(meta),witness_seconds=providers,
                timings=r['timings'],providers={e['provider']:e['seconds'] for e in r['queue']['providers']})


def retained(mode,base,ranks):
    from recovery import main
    pre,family,_=implementation(mode,base)
    values={}
    init=family.FamilyEvidence.__init__
    plan=pre.Carrier.plan
    verify=pre.verify_queue
    def start(*args):
        gc.collect()
        tracemalloc.start()
        return init(*args)
    def record(fn,key):
        def sample(*a,**kw):
            result=fn(*a,**kw)
            gc.collect()
            values[key]=tracemalloc.get_traced_memory()[0]
            return result
        return sample
    try:
        with patch.object(family.FamilyEvidence,'__init__',start),patch.object(pre.Carrier,'plan',record(plan,'plan')), \
             patch.object(pre,'verify_queue',record(verify,'queue')),redirect_stdout(io.StringIO()):
            assert main(bench.shared.command(ranks))==(0 if ranks else 2)
    finally:
        tracemalloc.stop()
    return values


if __name__=='__main__':
    with TemporaryDirectory(dir=ROOT/'.local') as folder:
        base=Path(folder)
        snapshot(base)
        for job in sys.argv[1:] or ('idr','lazy','retained'):
            if job=='idr':
                pre,_,q=implementation('both',base)
                c=pre.Carrier(bench.shared.CARRIER,bench.shared.RECEIPT)
                rows={m:[idr_stages(pre,q,c,m) for _ in range(3)] for m in ('before','after')}
                for j in ('menu','flags','managed','version'):
                    assert len({r['stages'][j]['sets_sha256'] for s in rows.values() for r in s})==1
                result=dict(runs=rows,view=view_cost(pre,q,c))
            elif job=='lazy':
                result={m:lazy_trace(m,base) for m in ('base','both')}
                a,b=(result[m]['candidates'] for m in ('base','both'))
                assert len(a)==49 and {n:r['facts'] for n,r in a.items()}=={n:r['facts'] for n,r in b.items()}
            elif job=='retained':
                result={scenario:{m:retained(m,base,ranks) for m in MODES}
                        for scenario,ranks in prior['SCENARIOS'].items()}
            else: raise ValueError(job)
            (HERE/(job+'.json')).write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
            print(job,flush=True)
