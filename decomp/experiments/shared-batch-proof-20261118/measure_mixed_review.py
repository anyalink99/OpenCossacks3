"""Compare the same frozen dispatch replay and exercise the mixed public CLI."""
from collections import Counter
import json
from pathlib import Path
import pstats
from statistics import median
import subprocess
import sys
from tempfile import TemporaryDirectory
from time import perf_counter

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
BASE='6281b42a'


def call(command, expected=0):
    start=perf_counter()
    proc=subprocess.run(command,cwd=ROOT,text=True,capture_output=True)
    if proc.returncode!=expected:
        raise RuntimeError(proc.stderr+'\n'+proc.stdout[-2500:])
    return json.loads(proc.stdout),round(perf_counter()-start,4)


def profile(path):
    terms={'read':('pathlib.py','read_bytes'),'hash':('~','<built-in method _hashlib.openssl_sha256>'),
           'prepare_inputs':('ghidra_rpc_pilot.py','inputs'),'parse_pe':('address_link.py','load_pe'),
           'parse_map':('library_batch.py','map_entries'),'strict_link':('address_link.py','prove_body'),
           'byte_replay':('address_link.py','replay_link'),'ownership':('verify.py','install'),
           'lookup_archives':('dispatch_layout.py','read_archives'),'layout_binding':('verify.py','layout'),
           'resolve_calls':('call_bindings.py','resolve'),'source_audit':('verify.py','source_audit'),
           'abi_contract':('verify.py','contracts'),'map_forecast':('map_requirements.py','forecast')}
    stats=pstats.Stats(str(path)).stats
    result={}
    for label,(file,name) in terms.items():
        matches=[v for (p,_,fn),v in stats.items() if Path(p).name==file and fn==name]
        result[label]=dict(calls=sum(v[1] for v in matches),inclusive_seconds=round(sum(v[3] for v in matches),4))
    return result


def dispatch(tmp):
    src='decomp/experiments/shared-batch-proof-20261118/dispatch_layout.py'
    old=tmp/'original.py'
    old.write_bytes(subprocess.check_output(['git','show',BASE+':'+src],cwd=ROOT))
    inputs=dict(before=old,after=ROOT/src)
    times={k:[] for k in inputs}
    oracle=json.loads((HERE/'dispatch-layout-results.json').read_bytes())
    for order in (['before','after'],['after','before'],['before','after']):
        for mode in order:
            out,sec=call([sys.executable,str(__file__),'--dispatch-source',str(inputs[mode])])
            assert out==oracle
            times[mode].append(sec)
    phases={}
    for mode,p in inputs.items():
        log=tmp/(mode+'.prof')
        out,_=call([sys.executable,'-m','cProfile','-o',str(log),str(__file__),'--dispatch-source',str(p)])
        assert out==oracle
        phases[mode]=profile(log)
    return dict(baseline=BASE,unprofiled_seconds=times,medians={k:median(v) for k,v in times.items()},
                profiles=phases,strict_proof_sha256=oracle['full_proof_sha256'])


def other_baselines(tmp):
    result={}
    archived=str(ROOT/'.local/binding-reuse-action-audit')
    for name,script,args in [('calls','action_archive.py',['--archives',archived]),
        ('forecast','property_series.py',['--archives',archived,'--rtl-archive',str(ROOT/'.local/fast-classes-103/proof-0xg4fi6p')])]:
        cmd=[str(HERE/script),*args]
        plain,seconds=call([sys.executable,*cmd])
        log=tmp/(name+'.prof')
        profiled,_=call([sys.executable,'-m','cProfile','-o',str(log),*cmd])
        assert plain==profiled
        result[name]=dict(single_command_seconds=seconds,profile=profile(log))
    return result


def mixed(tmp):
    names=[]
    for module in ['forms-hints','graphics-dpi','action-family','vcl-click','vcl-setdown']:
        proof=HERE.parent/(module+'-20261118')/'proof.json'
        names.extend(r['symbol'] for r in json.loads(proof.read_bytes())['functions'])
    names.extend(('Classes.TBasicAction.Execute','Classes.TBasicAction.Update'))
    listing=tmp/'names.txt'
    listing.write_text('\n'.join(names),encoding='utf-8')
    cmd=[sys.executable,str(ROOT/'tools/recovery.py'),'review-refusals','--list',str(listing),'--replay']
    # An unavailable carrier for one family must preserve every other result.
    partial,t0=call(cmd+['--dispatch-archives',str(tmp/'absent')],2)
    assert partial['archive_reviews']['dispatch']['error'] and partial['strict']['status']=='passed'
    full,t1=call(cmd+['--previous-review',partial['report_sha256']],2)
    fresh,t2=call(cmd,2)
    resume,t3=call(cmd+['--previous-review',fresh['report_sha256']],2)
    def work(r):
        return {k:{s:w['via'] for s,w in a['work'].items()} for k,a in r['archive_reviews'].items()}
    assert work(full)=={'family':{'forecast':'reused','calls':'reused'},'dispatch':{'dispatch':'executed'}}
    assert not full['strict']['verified_now'] and all(v=='reused' for task in work(resume).values() for v in task.values())
    assert len(fresh['strict']['verified_now'])==6
    for k in ('family','dispatch'):
        for name,body in fresh['archive_reviews'][k]['bodies'].items():
            assert all({a:b for a,b in body.items() if a!='via'}==
                       {a:b for a,b in r['archive_reviews'][k]['bodies'][name].items() if a!='via'} for r in (full,resume))
    statuses={s:b['status'] for r in fresh['archive_reviews'].values() for s,b in r['bodies'].items()}
    statuses.update({s:b['status'] for s,b in fresh['strict']['bodies'].items()})
    statuses.update({r['symbol']:'missing DCU receipt' for r in fresh['cases'] if 'archive_gap' in r})
    assert set(statuses)==set(names) and len(fresh['historical_avoidable_run_ids'])==3
    return dict(requested=len(names),statuses=statuses,counts=dict(Counter(statuses.values())),timings_seconds=dict(
                missing_dispatch=t0,restore_dispatch=t1,fresh=t2,resume=t3),repaired_work=work(full),
                resumed_work=work(resume),vcl_verified_after_repair=full['strict']['verified_now'],
                checked_compiler_runs=fresh['historical_avoidable_run_ids'],newly_attributed_compiler_runs=[],
                map_probes=fresh['archive_reviews']['family']['map_probes'],compiler_launches=0)


if __name__=='__main__':
    if sys.argv[1:2]==['--dispatch-source']:
        source=Path(sys.argv[2]).read_bytes()
        original=HERE/'dispatch_layout.py'
        sys.path.insert(0,str(HERE))
        sys.argv=[str(original),'--archives',str(ROOT/'.local/dispatch-layout-replay')]
        exec(compile(source,str(original),'exec'),dict(__name__='__main__',__file__=str(original)))
    else:
        with TemporaryDirectory(dir=ROOT/'.local') as folder:
            result=dict(dispatch=dispatch(Path(folder)),other_baselines=other_baselines(Path(folder)),mixed=mixed(Path(folder)))
        print(json.dumps(result,indent=2))
