"""Stream Delphi carrier discovery and strict trials into a single deterministic work queue."""
from collections import Counter, defaultdict
from concurrent.futures import FIRST_COMPLETED, ProcessPoolExecutor, ThreadPoolExecutor, wait
from contextlib import ExitStack
import json
import os
import re
from pathlib import Path
import shutil
import sys
import tempfile
from time import monotonic

from recovery_scan_inputs import (BASELINE,IDR,INDEX,PROJECT,ROOT,carrier_inventory,
                                  digest,fingerprint,names_and_bounds,native_inputs,read)
import project_manifest

def arguments(parser):
    parser.add_argument('--carrier-root',type=Path,action='append',required=True,
                        help='Directory of Delphi producer workspaces or individual MAP; repeatable')
    parser.add_argument('--coordination',type=Path,required=True,help='Output of recovery.py sync')
    parser.add_argument('--out',type=Path,required=True)
    parser.add_argument('--live-queue',type=Path,help='Atomically updated ready queue for a concurrent reader')
    parser.add_argument('--unit',action='append',default=[])
    parser.add_argument('--min-size',type=int,help='Override the size floor for all candidates. Defaults: unique named bodies 1 byte, others 64.')
    parser.add_argument('--workers',type=int,choices=range(1,5),default=2)
    parser.add_argument('--named-only',action='store_true')
    parser.add_argument('--no-import-bindings',action='store_true',help='Control run without named PE import witnesses')
    parser.add_argument('--cache',type=Path,default=ROOT/'.local/recovery-scan/refusals')
    parser.add_argument('--retry',action='store_true',help='Ignore saved refusals and retry all selected work')
    parser.add_argument('--replay-selection',metavar='REV',help='Benchmark only: select against this historical local manifest and ledger')

def atomic_json(path,value):
    path.parent.mkdir(parents=True,exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=path.parent,delete=False) as f:
        temp=Path(f.name)
        try:
            f.write((json.dumps(value,sort_keys=True,ensure_ascii=True,separators=(',',':'))+'\n').encode())
        except BaseException:
            f.close()
            temp.unlink(missing_ok=True)
            raise
    try:
        os.replace(temp,path)
    finally:
        temp.unlink(missing_ok=True)

def cache_signature(engine):
    # Hash the executed scripts and runtime versions, not just a commit or a timestamp.
    from importlib.metadata import version
    modules={Path(m.__file__).resolve() for m in list(sys.modules.values())
             if getattr(m,'__file__',None) and str(m.__file__).endswith('.py')
             and Path(m.__file__).resolve().is_relative_to(ROOT) and '.local' not in Path(m.__file__).resolve().parts}
    modules.update((engine.MODULE,engine.imports.CHECKER,Path(engine.__file__),Path(__file__),ROOT/'decomp/toolchain/c3/recovery_seh.py'))
    files={p.relative_to(ROOT).as_posix():digest(p.read_bytes()) for p in modules}
    pins=dict(binary=BASELINE,index=digest(INDEX.read_bytes()),idr=digest(IDR.read_bytes()),
              libraries=[(pkg,version(pkg)) for pkg in ('capstone','pefile')],
              python=sys.version,tool_sources=files)
    return fingerprint(pins)

def read_cache(path,key):
    if not path.is_file():
        return {}
    doc=read(path)
    if doc.get('key')!=key or fingerprint(doc['results'])!=doc.get('digest'):
        raise ValueError(f'Invalid refusal cache {path}; use --retry to reconstruct it')
    return doc['results']

def rank(rows):
    """For alternatives at one entry, keep a reproducible best work item; count overlaps once."""
    alternatives=defaultdict(list)
    for row in rows:
        alternatives[row['va']].append(row)
    order={'ready':0,'blocked':1,'deferred':2}
    def priority(row):
        return (order[row['status']],len(row.get('missing',[])),-row.get('size',0),
                row['symbol'],row['carrier'],row['compiled'])
    chosen=[min(opts,key=priority) for _,opts in sorted(alternatives.items())]
    ready=[r for r in chosen if r['status']=='ready']
    deps=defaultdict(list)
    for r in rows:
        if r['status']=='blocked' and len(r['missing'])==1:
            ca,va,kind=r['missing'][0]
            deps[r['carrier'],ca,va,kind].append(r)
    def volume(items):
        covered=0
        end=0
        for r in sorted(items,key=lambda r:r['va']):
            last=r['va']+r['size']
            covered+=max(0,last-max(end,r['va']))
            end=max(end,last)
        return covered
    ready_vas={r['va'] for r in ready}
    ready_bytes=volume(ready)
    opportunities={}
    for (carrier,compiled,native,kind),items in sorted(deps.items()):
        by_va={r['va']:r for r in sorted(items,key=priority,reverse=True) if r['va'] not in ready_vas}
        additional_bytes=volume([*ready,*by_va.values()])-ready_bytes
        if additional_bytes:
            # Different DLLs can offer alternative routes to the same native consumers.
            # Keep their evidence separate while giving that opportunity one place in the queue.
            group=(native,kind,tuple(sorted((va,r['size']) for va,r in by_va.items())))
            if group in opportunities:
                opportunities[group]['alternatives'].append(dict(carrier=carrier,compiled=compiled))
            else:
                opportunities[group]=dict(carrier=carrier,compiled=compiled,native=native,kind=kind,
                                          consumers=sorted(by_va),unique_bytes=additional_bytes,alternatives=[])
    return dict(ready=sorted(ready,key=lambda r:(-r['size'],r['va'])),
                ready_unique_bytes=ready_bytes,
                last_dependency=sorted(opportunities.values(),key=lambda g:(-g['unique_bytes'],g['carrier'],g['native'],g['compiled'])),
                unique_status=dict(Counter(r['status'] for r in chosen)))

def discover_for_scan(item,names,blocked,search,minimum,named_only):
    import recovery_scan_engine as engine
    if minimum is not None:
        return engine.discover(item,names,blocked,search,minimum,not named_only)
    # The named pass does no signature searches. Old (explicit) size floors
    # continue to apply to ambiguous symbols as well as anonymous searches.
    named,notes=engine.discover(item,names,blocked,search,1,False)
    if named_only:
        return [r for r in named if r[4] or r[2]-r[1]>=64],notes
    original,other_notes=engine.discover(item,names,blocked,search,64,True)
    short=[r for r in named if r[4] and r[2]-r[1]<64]
    return original+short,{**notes,**other_notes}


def run_trials(item,candidates,minimum):
    import recovery_scan_engine as engine
    if minimum is not None:
        rows=engine.run_carrier(item,candidates,minimum)
    else:
        # MAP extents can include padding. Apply the floor again to the real CFG.
        named=[row for row in candidates if row[4]]
        other=[row for row in candidates if not row[4]]
        rows=engine.run_carrier(item,named,1) if named else []
        if other:
            rows.extend(engine.run_carrier(item,other,64))
    for row in rows:
        if row['status']!='ready' or row['size']>=64:
            continue
        unit,method=row['symbol'].split('.',1)
        path=item['units'][unit]
        _,declarations=engine.source(PROJECT/path,item['source_hashes'][path])
        source,=[d for d in declarations[method] if d['first_line']==row['declaration']['first_line']]
        body=re.sub(r'^\s*(?:(?:cdecl|stdcall|register|overload|inline|safecall|pascal)\s*;\s*)+',
                    '',source['body'],flags=re.I).strip()
        if engine.declarations.SCAFFOLD.fullmatch(body) or row['code'] in ('c3','cb'):
            row.update(status='deferred',reason='Empty, constant or return-only implementation')
            for key in ('proof','native','code'):
                row.pop(key,None)
    return rows


def scan(args):
    import recovery_scan_engine as engine
    if args.min_size is not None and args.min_size<1:
        raise ValueError('Choose a positive minimum body size')
    start=monotonic()
    project=project_manifest.load(PROJECT)
    native=engine.load_image()
    selection = project_manifest.load_git(ROOT,args.replay_selection) if args.replay_selection else project
    blocked,core=native_inputs(native,selection,args.coordination,args.replay_selection)
    del selection
    names,owners,spans,starts=names_and_bounds()
    common=dict(names=names,owners=owners,spans=spans,starts=starts,blocked=blocked,use_imports=not args.no_import_bindings)
    units={name.casefold() for name in args.unit}
    carriers,skipped=carrier_inventory(project,args.carrier_root,units)
    if not carriers:
        raise ValueError('No producer with matching source inputs. Check --carrier-root and --unit.')
    search=engine.SignatureSearch(native)
    context=cache_signature(engine)
    selection_hash=fingerprint(list(zip(blocked.starts,blocked.ends)))
    snapshot=fingerprint((context,selection_hash,[(item['key'],sorted(item['units'])) for item in carriers],
                          args.min_size,args.named_only,args.no_import_bindings))
    pending={}
    records=[]
    timings=[]
    events=[]
    first_ready=None
    setup=monotonic()-start
    def write_live(complete):
        if args.live_queue:
            if args.live_queue.resolve()==args.out.resolve():
                raise ValueError('Use a separate path for the live queue and the final report')
            live=rank(r for r in records if r['status']=='ready')
            atomic_json(args.live_queue,dict(complete=complete,inputs=snapshot,baseline=BASELINE,
                                            replay_selection=args.replay_selection,ready=live['ready'],
                                            ready_unique_bytes=live['ready_unique_bytes']))
    write_live(False)
    def notify(event,**values):
        item=dict(event=event,elapsed_s=round(monotonic()-start,3))
        item.update(values)
        events.append(item)
        print(json.dumps(item,separators=(',',':')),flush=True)
    notify('inventory',carriers=len(carriers),worker_limit=args.workers,free_disk_bytes=shutil.disk_usage(args.out.parent.resolve().anchor).free)
    def finish(job,result,cached=False):
        nonlocal first_ready
        item,key,path,prior,discovery,begin,local_ranges=job
        rows=prior+result
        records.extend(rows)
        if not cached:
            negatives=[r for r in rows if r['status']!='ready']
            value=dict(rows=negatives,all_failed=len(negatives)==len(rows),discovery=discovery,
                       occupied=selection_hash,local_ranges=local_ranges,ready_bytes=rank(rows)['ready_unique_bytes'])
            atomic_json(path,dict(key=key,results=value,digest=fingerprint(value)))
        elapsed=monotonic()-start
        if first_ready is None and any(r['status']=='ready' for r in rows):
            first_ready=elapsed
        if any(r['status']=='ready' for r in result):
            write_live(False)
        timings.append(dict(seed=item['seed'],carrier=item['key'],path=item['map'],elapsed_s=round(monotonic()-begin,3),
                            cached_rows=len(prior),cached_carrier=cached,scanned=discovery,fresh_results=len(result)))
        notify('carrier',seed=item['seed'],completed=len(timings),total=len(carriers),cached_refusals=len(prior),
               ready_this_carrier=sum(r['status']=='ready' for r in rows))
    jobs=[]
    for item in carriers:
        key=fingerprint((context,item['key'],sorted(item['units']),args.min_size,args.named_only,args.no_import_bindings))
        path=args.cache/(key+'.json')
        saved={} if args.retry else read_cache(path,key)
        jobs.append((item,key,path,saved))
    # Revisit the carriers with previously ready bytes first. Their positive proofs are always fresh.
    jobs.sort(key=lambda task:-task[3].get('ready_bytes',0))
    todo=iter(jobs)
    with ExitStack() as stack:
        producer=stack.enter_context(ThreadPoolExecutor(max_workers=1))
        workers=stack.enter_context(ProcessPoolExecutor(max_workers=args.workers,initializer=engine.init_worker,initargs=(common,)))
        exhausted=False
        discovery_task=None
        last_update=monotonic()
        while not exhausted or discovery_task is not None or pending:
            if not exhausted and discovery_task is None and len(pending)<args.workers+1:
                task=next(todo,None)
                if task is None:
                    exhausted=True
                else:
                    item,key,path,saved=task
                    job=(item,key,path,saved,monotonic())
                    if saved.get('all_failed') and saved['occupied']==selection_hash:
                        finish((item,key,path,saved['rows'],saved['discovery'],job[-1],saved['local_ranges']),[],True)
                        continue
                    discovery_task=producer.submit(discover_for_scan,item,names,blocked,search,args.min_size,args.named_only)
            active=set(pending)
            if discovery_task is not None:
                active.add(discovery_task)
            if not active:
                continue
            finished,_=wait(active,timeout=5,return_when=FIRST_COMPLETED)
            for future in sorted(finished,key=lambda f:f is discovery_task):
                if future is discovery_task:
                    candidates,notes=future.result()
                    item,key,path,saved,begin=job
                    old={(r['va'],r['compiled'],r['symbol']):r for r in saved.get('rows',[])}
                    prior,fresh,ranges=[],[],{}
                    for name,ca,top,va,named in candidates:
                        end=max(owners.get(va,va),va+top-ca)
                        interval_key=f'{va:x}-{end:x}'
                        if interval_key not in ranges:
                            ranges[interval_key]=[list(r) for r in blocked.intersections(va,end)]
                        row=old.get((va,ca,name))
                        if row and ranges[interval_key]==saved['local_ranges'].get(interval_key):
                            prior.append(row)
                        else:
                            fresh.append((name,ca,top,va,named))
                    work=(item,key,path,prior,dict(candidates=len(candidates),unit_diagnostics=notes),begin,ranges)
                    if fresh:
                        pending[workers.submit(run_trials,item,fresh,args.min_size)]=work
                    else:
                        finish(work,[])
                    discovery_task=None
                else:
                    finish(pending.pop(future),future.result())
            if monotonic()-last_update>=300:
                partial=rank(records)
                elapsed=monotonic()-start-setup
                eta=round(elapsed*(len(carriers)-len(timings))/len(timings)) if timings else None
                notify('progress',completed=len(timings),total=len(carriers),eta_s=eta,ready_bytes=partial['ready_unique_bytes'],
                       last_dependency=partial['last_dependency'][:1],free_disk_bytes=shutil.disk_usage(args.out.parent.resolve().anchor).free)
                last_update=monotonic()
    records.sort(key=lambda r:(r['va'],r['carrier'],r['compiled'],r['symbol']))
    result=rank(records)
    metrics=dict(setup_s=round(setup,3),elapsed_s=round(monotonic()-start,3),
                 first_ready_s=round(first_ready,3) if first_ready is not None else None,
                 signature_requests=search.requests,unique_signature_searches=len(search.hits),workers=args.workers,
                 fresh_results=sum(t['fresh_results'] for t in timings),cached_refusals=sum(t['cached_rows'] for t in timings))
    write_live(True)
    atomic_json(args.out,dict(schema=1,inputs=snapshot,evidence=context,baseline=BASELINE,replay_selection=args.replay_selection,core_integrations=core,
                              carriers=timings,unmatched_carriers=skipped,metrics=metrics,results=records,queue=result,events=events))
    notify('complete',**metrics,ready_unique_bytes=result['ready_unique_bytes'],
           ranked_dependencies=len(result['last_dependency']),out=str(args.out))
    return 0
