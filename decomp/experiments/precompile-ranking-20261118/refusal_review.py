"""Batch triage of VCL142 refusal operands, with opt-in saved-carrier strict replay."""
from collections import defaultdict
import json
from pathlib import Path
import re
import subprocess
import sys

from dependencies import Evidence
from lookup_refusal import HERE, ROOT, lookup, read_blobs, sha
from snapshot import Snapshot, checked, decision
from vcl_trial_cohort import MANIFEST, PATTERN
from vcl_trial_replay import RUN, inspect_carrier, read_pinned
from refusal_state import store
from vcl_trial_plan import choose_storage
from address_link import image_bytes
from call_bindings import import_thunks, resolve

SHARED = HERE.parent/'shared-batch-proof-20261118'


def carrier_priority(members):
    named = [r for r in members if r['prediction']]
    return dict(witnessed=sum(r['action']=='binding witnessed' for r in named),
                named=len(named),named_bytes=sum(r['size'] for r in named))


def candidates(archive, symbols):
    by_name = defaultdict(list)
    for i,row in enumerate(archive):
        by_name[row['symbol'].casefold()].append((i,row))
    cases, skipped = [], []
    for key in dict.fromkeys(s.casefold() for s in symbols):
        matches = by_name[key]
        if len(matches)!=1:
            skipped.append(dict(symbol=key,action='identify a unique archived caller',matches=len(matches)))
            continue
        index,row = matches[0]
        m = PATTERN.fullmatch(row['error'])
        if not m or len(row['hits'])!=1:
            skipped.append(dict(symbol=row['symbol'],action='inspect original refusal and native candidates',reason=row['error']))
            continue
        cases.append(dict(row=index,symbol=row['symbol'],size=row['size'],va=row['hits'][0]['va'],
                          compiled=int(m[1],16),native=int(m[2],16),kind=m[3]))
    return cases, skipped


def decisions(snap, snapshot, cases, checks, entries, map_text, built, native, receipt, archive):
    from address_link import decode, prove_body, replay_link
    from functools import cache
    from evidence import v
    evidence = Evidence(snap,native)
    by_name = defaultdict(set)
    for entry in entries:
        by_name[entry['symbol'].casefold()].add(entry['address'])
    competing = defaultdict(set)
    for r in archive:
        match = PATTERN.fullmatch(r['error'])
        if match:
            competing[int(match[1],16)].add(int(match[2],16))
    requests = defaultdict(set)
    for c,ch in zip(cases,checks,strict=True):
        if c['kind']=='relative_branch' and ch['body_in_map'] and ch['all_sites_aligned']:
            requests[c['compiled'],c['native']].add(c['symbol'])
    paths = sorted({p for _,va in requests for p in evidence.owners.get(va,{}).get('proof_sources',[])
                    if p.startswith('decomp/experiments/') and p.endswith('/proof.json')})
    reports = {p:json.loads(raw) for p,raw in read_blobs(snap.head,paths,False).items()} if paths else {}
    @cache
    def bounds(unit):
        return v.code_symbols(map_text,built,unit,allow_methods=True)
    def same_carrier_callee(ca,r,_):
        # Reuse a complete frozen CFG only when both entry points, complete code
        # bytes, and the recorded address layout still match the two images.
        if ca!=r.get('compiled_va') or r.get('profile')!='ordinary' or not r.get('graph') or not r.get('native_graph'):
            return False
        va,size = r['va'],r['size']
        boundary = bounds(r['symbol'].partition('.')[0]).get(ca)
        if boundary is None or r.get('native_chunks')!=[dict(start=va,end=va+size)]:
            return False
        bindings = {}
        for p in r['patches']:
            if bindings.setdefault(p['compiled_target'],p['native_target'])!=p['native_target']:
                return False
        try:
            code,graph = v.s.managed.bounded(built,ca,boundary['upper_bound'],0)
            raw,native_graph = v.s.managed.bounded(native,va,va+size,0)
            if (code.hex()!=r['code'] or raw.hex()!=r['native'] or graph!=r['graph'] or native_graph!=r['native_graph']):
                return False
            patches = prove_body(code,ca,built,raw,va,native,bindings)
            link = dict(compiled_va=ca,native_va=va,size=size,compiled_sha256=sha(code),native_sha256=sha(raw),patches=patches,
                        instruction_sizes=[i.size for i in decode(code,ca)])
            return replay_link(code,ca,built,va,link)==raw
        except (ValueError,AssertionError):
            return False
    _,calls = resolve(requests,entries,{},snap.local,reports,{},lambda va,s:image_bytes(native,va,s),
                      same_carrier_callee,imports=(import_thunks(built),import_thunks(native)))
    calls = {(r['compiled'],r['native']):r for r in calls}
    frozen_sources = receipt['compilation_context']['copied_inputs']
    source_match = all(frozen_sources.get(Path(p).name)==h for p,h in evidence.sources.items())
    groups = defaultdict(list)
    for c,ch in zip(cases,checks,strict=True):
        ca,va = c['compiled'],c['native']
        names = ch.get('compiled_map_names',[])
        name = names[0] if len(names)==1 and len(by_name[names[0].casefold()])==1 else None
        call = calls.get((ca,va),{})
        witness = None
        state = 'inspect native identity'
        if not ch['all_sites_aligned'] or not ch['body_in_map'] or len(ch['body_map_names'])!=1:
            state = 'inspect caller and operand alignment'
        elif ch.get('compiled_import')!=ch.get('native_import') or call.get('status')=='conflict':
            state = 'inspect conflicting target or caller ownership'
        elif len(competing[ca])>1:
            state = 'resolve competing native targets'
        elif not names and c['kind']=='image_memory' and re.fullmatch(r'[A-Za-z_]\w*(?:\.[A-Za-z_]\w*)+',c['symbol']):
            trial = lookup(snapshot,c['symbol'],instructions=True)
            checked(trial['head']==snap.head,'Snapshot moved during lookup')
            lead,_ = choose_storage(trial.get('instruction_trial',{}))
            if lead:
                name = c['symbol'].partition('.')[0]+'.'+lead
                state = 'verify source declaration and native extent'
            else:
                state = 'resolve ambiguous or missing MAP symbol'
        elif not name:
            state = 'resolve ambiguous or missing MAP symbol'
        elif call.get('status')=='reused':
            state = 'binding witnessed'
            witness = {k:call[k] for k in ('basis','proof','symbol','library') if k in call}
        elif c['kind']=='image_memory' and source_match:
            prior = [(n,label,path) for base,n,size,label,path in evidence.pairs if base==ca]
            if prior and {n for n,_,_ in prior}!={va}:
                state = 'resolve competing native targets'
            elif prior and all(label is None or label.casefold()==name.casefold() for _,label,_ in prior):
                state = 'inspect recorded storage pair'
                witness = dict(basis='same VCL source inventory and recorded addresses; verify extent and ownership',
                               origins=sorted({path for _,_,path in prior}))
        proposed = name if state in ('inspect native identity','binding witnessed','inspect recorded storage pair',
                                     'verify source declaration and native extent') else None
        group = c['kind'],ca,va
        if proposed:
            reopen = f'Check {proposed} at compiled {ca:#x} against native {va:#x}'
            if c['kind']=='image_memory':
                reopen += ' using a producer or reader and the accessed extent'
        else:
            reopen = f'{state} for compiled {ca:#x} and native {va:#x}'
        groups[group].append(dict(**c,diagnostic=ch,action=state,prediction=proposed,witness=witness,
                                 next_check=reopen,native_name_hints=sorted(evidence.idr[va])))
    families = []
    for (kind,ca,va),members in groups.items():
        # Count the consumers where this is the last archived open dependency.
        # Missing archive coverage remains unknown even if one site was recovered.
        from dependency_rank import inspect_body, mark_conflicts
        candidates = [dict(va=r['va'],size=r['size'],symbol=r['symbol'],evidence=[f"{snap.path}#/{r['row']}"])
                      for r in members]
        described = evidence.describe(dict(storage_va=va,candidates=candidates))['bodies']
        bodies = [inspect_body(native,c,[d]) for c,d in zip(candidates,described,strict=True)]
        mark_conflicts(bodies)
        for r,b in zip(members,bodies,strict=True):
            pending = [s for s in b['bindings'] if s['statuses']!=['recorded_pair']]
            r['open_archived_pairs'] = None if b['blocked'] else len(pending)
            r['last_recorded_obstacle'] = bool(not b['blocked'] and len(pending)==1 and
                (pending[0]['compiled'],pending[0]['native'])==(ca,va))
        families.append(dict(kind=kind,compiled=ca,native=va,consumers=[r['symbol'] for r in members],
                             single_remaining_named=sum(bool(r['prediction']) and r['last_recorded_obstacle'] for r in members),
                             total_bytes=sum(r['size'] for r in members),**carrier_priority(members)))
    families.sort(key=lambda f:(-f['witnessed'],-f['named'],-f['named_bytes'],-f['total_bytes'],f['native'],f['compiled']))
    ordered = [r for f in families for r in sorted(groups[f['kind'],f['compiled'],f['native']],
               key=lambda r:(not bool(r['prediction']),-r['size'],r['va']))]
    return dict(families=families,cases=ordered)


def review(symbols, snapshot, run, receipt_hash, *, snap=None, diagnose_storage=False):
    if snap is None:
        snap = Snapshot(decision(snapshot))
    cohort = json.loads(MANIFEST.read_bytes())
    checked(snap.archive_digest==cohort['archive_sha256'],'Selected snapshot uses a different refusal archive')
    cases, skipped = candidates(snap.rows,symbols)
    result = dict(snapshot=snap.selection, skipped=skipped, source_credit=0,receipt_sha256=receipt_hash)
    def analyze(checks,entries,map_text,built,native,receipt,archive):
        result.update(decisions(snap,snapshot,cases,checks,entries,map_text,built,native,receipt,archive))
        storage=[r for r in result['cases'] if r['kind']=='image_memory']
        if diagnose_storage and storage:
            from recovery_storage import Archive, failure_diagnostic
            context=receipt['compilation_context']
            tool=Archive.from_verified(folder=run/context['settings']['source_directory'],
                    sources=context['copied_inputs'],built=built,native=native,index=json.loads(
                        read_pinned(ROOT/'decomp/reference/native_ranges.json',receipt['pins']['index_sha256'])),
                    entries=entries)
            for r in storage:
                r['storage_diagnostic']=failure_diagnostic(tool,r['symbol'],r['compiled'],r['native'])
    _,result['target_queries'],_ = inspect_carrier(cohort,dict(cases=cases),run=run,receipt_hash=receipt_hash,
                                                  analyze=analyze,native_data=snap.image)
    return result


def vcl_review(args,symbols):
    run = RUN.parent/args.run_id
    result = review(symbols,args.snapshot,run,args.receipt,diagnose_storage=True)
    profiles = {s for f in json.loads((SHARED/'batch.json').read_bytes())['families'] for s in f['profiles']}
    selected = []
    for r in result['cases']:
        if r['symbol'] in profiles and r['prediction']:
            r['strict_route'] = 'saved carrier and family verifier'
            selected.append(dict(symbol=r['symbol'],va=r['va'],entry=r['diagnostic']['compiled_entry'],size=r['size']))
        else:
            r['strict_route'] = ('resolve diagnosis before replay' if not r['prediction'] else
                                 'requires a compatible complete proof adapter')
    if (args.resume or args.from_scenario) and not args.replay:
        raise ValueError('--resume and --from-scenario require --replay')
    if args.replay and selected:
        request = dict(run=args.run_id,receipt=args.receipt,cases=selected,resume=args.resume,scenario=args.from_scenario)
        context = json.loads(read_pinned(run/'run.json',args.receipt))['compilation_context']
        interpreters = [Path(sys.executable),ROOT/'.local/recovery-venv/Scripts/python.exe']
        executable = next((p for p in interpreters if p.is_file() and sha(p.read_bytes())==context['python_executable_sha256']),None)
        if executable is None:
            result['strict'] = dict(status='context changed',action='restore the producer Python interpreter',
                                    expected_sha256=context['python_executable_sha256'])
        else:
            worker = subprocess.run([str(executable),str(HERE/'refusal_replay_worker.py')],input=json.dumps(request),
                                    capture_output=True,text=True,cwd=ROOT)
            result['strict'] = (dict(status='failed',reason=worker.stderr.strip() or 'Strict worker exited early')
                                if worker.returncode else json.loads(worker.stdout))
    elif args.replay:
        result['strict'] = dict(status='no compatible ready bodies',verified_now=[],compiler_launches=0)
    return result


def main(args):
    from action_review import index, review as actions, PATHS
    from time import perf_counter, time_ns
    started = perf_counter()
    directory = ROOT/'.local/refusal-review'
    registry = index()
    original = json.loads((SHARED/'vcl-archive-inventory.json').read_bytes())
    if not re.fullmatch('[0-9a-f]{32}',args.run_id) or not re.fullmatch('[0-9a-f]{64}',args.receipt):
        raise ValueError('Invalid producer ID or receipt digest')
    if args.archive_index:
        vcl=dict(run=args.run_id,receipt=args.receipt,verifier='shared-batch-proof-20261118/batch.json')
        try:
            producer = json.loads(read_pinned(RUN.parent/args.run_id/'run.json',args.receipt))
            vcl.update(artifacts=producer['artifacts'],scenarios=producer['scenarios'])
        except (OSError,KeyError,ValueError) as exc:
            vcl['error']=str(exc)
        print(json.dumps(dict(actions=registry,vcl=vcl,legacy_vcl=original),indent=2))
        return 0
    symbols = list(args.symbol or [])
    if args.list:
        symbols.extend(s.strip() for s in args.list.read_text(encoding='utf-8-sig').splitlines() if s.strip())
    if not symbols:
        raise ValueError('Provide --symbol or --list with one qualified name per line')
    prior = {}
    if args.previous_review:
        if not re.fullmatch('[0-9a-f]{64}',args.previous_review):
            raise ValueError('Invalid review digest')
        prior = json.loads(read_pinned(directory/'reports'/(args.previous_review+'.json'),args.previous_review))
    known = {s.casefold():(k,s) for k,r in registry.items() for s in r['symbols']}
    by_group = defaultdict(list)
    for s in symbols:
        k,name = known.get(s.casefold(),('vcl',s))
        if name not in by_group[k]:
            by_group[k].append(name)
    if args.dpr and not by_group['family']:
        raise ValueError('--dpr requires an ActionFamily symbol')
    if (args.resume or args.from_scenario) and (not args.replay or not by_group['vcl']):
        raise ValueError('--resume and --from-scenario require --replay and a VCL body')
    if args.replay and not args.resume:
        args.resume = prior.get('vcl_resume')
    result = dict(cases=[],skipped=[],families=[],source_credit=0)
    if by_group['vcl']:
        try:
            result=vcl_review(args,by_group['vcl'])
        except (OSError,ValueError) as exc:
            if not any(by_group[k] for k in registry):
                raise
            result['skipped']=[dict(symbol=s,reason=str(exc),action='restore authenticated VCL inputs') for s in by_group['vcl']]
            result['strict']=dict(status='context changed',reason=str(exc),verified_now=[])
    if 'strict' in result or prior.get('vcl_resume'):
        result['vcl_resume']=result.get('strict',{}).get('state_sha256') or prior.get('vcl_resume')
    gaps = {s: (k,f) for k,f in original['families'].items()
            for s in (r['symbol'] for r in json.loads((ROOT/f['proof']).read_bytes())['functions'])}
    for r in result['cases']:
        if r['symbol'] in gaps:
            k,f = gaps[r['symbol']]
            r['archive_gap']=dict(family=k,required_dcus=[u+'.dcu' for u in f['units']],
                                  candidate_folders=[a['folder'] for a in f['archives']],
                                  next_check='obtain a matching producer receipt tying these DCUs to this DLL, MAP and original invocation')
    saved = dict(prior.get('action_resume',{}))
    reviews = {}
    for kind in registry:
        if by_group[kind]:
            folder = getattr(args,kind+'_archives') or PATHS[kind]
            proposed=None
            if kind=='family' and args.dpr:
                from action_review import forecast_dpr
                proposed=forecast_dpr(args.dpr)
            current = actions(kind,registry[kind],by_group[kind],args.replay,saved.get(kind,{}),folder.resolve())
            if proposed is not None:
                current['proposed_dpr']=proposed
            reviews[kind]=current
            if current.get('inputs'):
                saved[kind]={k:current[k] for k in ('inputs','work')}
    if reviews or saved:
        result.update(archive_reviews=reviews,action_resume=saved,
                      historical_avoidable_run_ids=sorted({i for r in reviews.values() for i in r['historical_runs']}))
    if args.replay:
        verdicts={r['symbol']:r['strict_route'] for r in result['cases']}
        verdicts.update({s:b['status'] for s,b in result.get('strict',{}).get('bodies',{}).items()})
        verdicts.update({r['symbol']:'archive or input unavailable' for r in result['skipped']})
        verdicts.update({s:b['status'] for group in reviews.values() for s,b in group['bodies'].items()})
        result['requested_body_status']=verdicts
    seconds = perf_counter()-started
    report = store(directory/'reports',result)
    old_rows = {r['symbol']:r for r in prior.get('cases',[])}
    events=[]
    strict = result.get('strict',{})
    for r in result['cases']:
        outcome=strict.get('bodies',{}).get(r['symbol'],{})
        reason=r['action']
        events.append(dict(symbol=r['symbol'],reason=reason,next_check=r['next_check'],
                           prior_reason=old_rows.get(r['symbol'],{}).get('action'),status=outcome.get('status',r['strict_route']),
                           via=outcome.get('via'),changed_prediction=r['prediction']!=old_rows[r['symbol']]['prediction']
                           if r['symbol'] in old_rows else None))
    for k,r in reviews.items():
        previous=prior.get('archive_reviews',{}).get(k,{}).get('bodies',{})
        for name,outcome in r['bodies'].items():
            events.append(dict(symbol=name,reason=outcome.get('reason',('check layout and ABI' if k=='dispatch' else
                               'check required MAP entries and callee binding')),prior_status=previous.get(name,{}).get('status'),
                               **{key:value for key,value in outcome.items() if key!='reason'}))
    events.extend(result['skipped'])
    store(directory/'journal',dict(time_ns=time_ns(),seconds=round(seconds,4),report=report,previous=args.previous_review,
                                   compiler_launches=0,mode='replay' if args.replay else 'inspect',events=events))
    result['report_sha256']=report
    print(json.dumps(result,indent=2))
    failed = any(b['status'] in ('blocked','deferred','outside original claim') for r in reviews.values() for b in r['bodies'].values())
    failed |= any(r.get('proposed_dpr',{}).get('status')=='blocked' for r in reviews.values())
    return 2 if failed or strict.get('status') in ('failed','partial','context changed') else 0
