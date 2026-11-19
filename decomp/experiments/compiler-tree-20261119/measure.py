"""Measure path resolution and run the saved VCL CLI against the frozen before/after loaders."""
import importlib.util
import json
from pathlib import Path
from statistics import median
import subprocess
from tempfile import TemporaryDirectory
from time import perf_counter

from profile_tree import HERE, ROOT, inputs, old_context, pre, trace
from recovery_compiler_context import saved_context

spec=importlib.util.spec_from_file_location('prep',HERE.parent/'carrier-preparation-20261119/measure.py')
prep=importlib.util.module_from_spec(spec)
spec.loader.exec_module(prep)
shared=prep.shared
BASE='6bd25cae'


def path_evidence():
    profiles={}
    for mode,fn in [('before',old_context),('after',saved_context)]:
        profiles[mode]=trace(fn)
    # Put the per-path evidence in one inventory shared between before and after.
    before=profiles['before'].pop('paths')
    after=profiles['after'].pop('paths')
    assert before.keys()==after.keys()
    groups={}
    for name in before:
        key=tuple(mapping[name].get(method,0) for method in ('resolve','read_bytes','file_hash') for mapping in (before,after))
        groups.setdefault(key,[]).append(name)
    return profiles,[dict(counts=k,paths=names) for k,names in groups.items()]


def next_index():
    rows=prep.inputs()
    exact=shared.read(HERE.parent/'last-dependency-20261119/queue-results.json')['proofs']
    passed=[r for r in rows if r['pooled_proof'] or r['symbol'] in exact]
    assert len(passed)==38
    scans=[]
    for _ in range(3):
        start=perf_counter()
        raw=(pre.v.D/'reference/native_ranges.json').read_bytes()
        index=json.loads(raw)
        loaded=perf_counter()-start
        result={'read_and_parse':loaded}
        for label,targets in [('one',[r for r in passed if r['rank']==26]),
                              ('two',[r for r in passed if r['rank'] in shared.RANKS]),('all',passed)]:
            start=perf_counter()
            for r in targets:
                va,end=r['va'],r['va']+r['size']
                assert not any(a['start']<end and a['end']>va for k,owner in index['ranges'].items()
                               if int(k)!=va for a in owner['chunks'])
            result[label]=perf_counter()-start
        scans.append(result)
    return dict(bytes=len(raw),ranges=len(index['ranges']),bodies=len(passed),samples=scans)


def run():
    home,manifest,sources=inputs()
    producer=pre.read(home/'producer.json')['context']
    stages={'before':[], 'after':[]}
    profiles,paths=path_evidence()
    for rep in range(7):
        variants=[('before',old_context),('after',saved_context)]
        for mode,fn in variants if rep%2==0 else reversed(variants):
            start=perf_counter()
            ctx=fn(home,manifest,sources)
            stages[mode].append(perf_counter()-start)
            assert ctx==producer
    expected=prep.inputs()
    samples=[]
    with TemporaryDirectory(dir=ROOT/'.local') as directory:
        tmp=Path(directory)
        reference=tmp/'reference.py'
        reference.write_bytes(subprocess.check_output(['git','show',BASE+':tools/recovery_prebind.py'],cwd=ROOT))
        versions={'before':reference,'after':ROOT/'tools/recovery_prebind.py'}
        warmup=pre.Carrier(home,shared.RECEIPT).manifest_mode
        assert warmup in ('verified_cold','verified_hit')
        for rep in range(7):
            for ranks in ((26,),shared.RANKS) if rep%2==0 else (shared.RANKS,(26,)):
                for mode in (('before','after') if rep%2==0 else ('after','before')):
                    samples.append(prep.sample(versions[mode],tmp,ranks,expected,mode,rep))
            print('round',rep+1,flush=True)
    summary=[]
    for n in (1,2):
        for mode in versions:
            rows=[r for r in samples if r['families']==n and r['mode']==mode]
            summary.append(dict(mode=mode,families=n,**{k:median(r[k] for r in rows) for k in
                ('wall','first','last','carrier','size','attempts','bytes_hour')}))
    return dict(base=BASE,receipt=shared.RECEIPT,profiles=profiles,path_counts=paths,
                stages=stages,samples=samples,summary=summary,full_queue=prep.full_queue(),next_index=next_index())


if __name__=='__main__':
    (HERE/'results.json').write_text(json.dumps(run(),indent=2)+'\n',encoding='utf-8')
