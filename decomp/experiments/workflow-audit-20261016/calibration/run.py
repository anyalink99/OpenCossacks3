"""Isolated deterministic 24-body Sol calibration. Never edits reference/checkers."""
import sys, json, random, time, os, shutil, hashlib
from pathlib import Path
ROOT=Path('C:/projects/other/cossacks-deep/decomp')
OUT=ROOT/'experiments/workflow-audit-20261016/calibration'
SCRATCH=ROOT/'.local/sol-calibration-20261016'
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as pilot
from address_link import image_bytes,decode,sha
from fixed_image import pascal_sets,write_json
pilot.PILOT=SCRATCH
os.environ['GHIDRA_INSTALL_DIR']='C:/re/ghidra'
os.environ['JAVA_HOME']='C:/Program Files/Eclipse Adoptium/jdk-25.0.3.9-hotspot'
def select():
    if (OUT/'selection.json').exists(): raise ValueError('Frozen')
    native,index,manifest,pins=pilot.inputs()
    baseline={f['va'] for s in pascal_sets(manifest) for f in s['functions']}
    prior=set(); prior_files=[]
    for base in [ROOT/'experiments',ROOT/'.local']:
        for dirname in ['ghidra-rpc-pilot-20261011','ghidra-rpc-medium-20261011','rea-pilot-20261012']:
            p=base/dirname/'selection.json'
            if p.exists():
                d=pilot.read(p);prior.update(r['va'] for r in d['functions'])
                prior_files.append({'path':str(p),'sha256':sha(p.read_bytes()),'count':len(d['functions'])})
    if len(prior_files)<3: raise ValueError('Missing prior selections')
    hard={'indirect_calls','indirect_jumps','segmented_memory_or_seh','relocated_image_data','image_immediate','absolute_memory','x87'}
    boundary={'external_tail_edges','multi_span_or_nonentry_start','incomplete_decode'}
    groups=['simple','branches','loops','directcalls','hard','boundary_or_large']
    pools={g:[] for g in groups};tail=[]
    census=ROOT/'experiments/mass-census/report.jsonl'
    for line in census.read_text().splitlines():
        r=json.loads(line);va=r['va'];size=r['declared_bytes']
        if va in baseline or va in prior: continue
        f=set(r['features']);chunks=index['ranges'].get(str(va),{}).get('chunks',[])
        contiguous=chunks==[{'start':va,'end':va+size}]
        g=('boundary_or_large' if size>500 or not contiguous or boundary & f or r['cfg']!='closed_under_supported_static_rules' else
           'hard' if hard & f else 'directcalls' if 'direct_calls' in f else 'loops' if 'back_edges' in f else
           'branches' if 'conditional_branches' in f else 'simple')
        r={**r,'group':g,'chunks':chunks,'contiguous':contiguous,'name':'sub_%08X'%va}
        if size>1200: tail.append(r);continue
        pools[g].append(r)
    rng=random.Random(20261016); selected=[]
    for g in groups:
        pool=sorted(pools[g],key=lambda r:r['va'])
        if len(pool)<4: raise ValueError('Scarce group '+g)
        selected.extend(rng.sample(pool,4))
    # Hash each owned chunk independently, and concatenate owned bytes for body pin.
    for r in selected:
        code=b''.join(image_bytes(native,c['start'],c['end']-c['start']) for c in r['chunks'])
        r['owned_bytes_sha256']=sha(code)
        r['native_sha256']=sha(image_bytes(native,r['va'],r['declared_bytes'])) if r['contiguous'] else None
        r['chunk_pins']=[{**c,'sha256':sha(image_bytes(native,c['start'],c['end']-c['start']))} for c in r['chunks']]
    report={'schema':1,'frozen_utc':time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime()),'seed':20261016,'pins':pins,
     'model':'GPT-6.1 Sol','reasoning':'high','speed':'unknown','service_tier':'unknown',
     'selection_rule':'Exclude baseline and union of all prior selections; cap declared owned size <=1200. Precedence: difficult boundaries/nonclosed CFG or >500; hard data/indirect/FPU/SEH; direct calls; loops; branches; simple. Four random VAs per stratum from VA-sorted pools using random.Random(20261016), sequential groups as listed. No replacements.',
     'groups':groups,'baseline_count':len(baseline),'prior_unique_count':len(prior),'prior_files':prior_files,
     'census_sha256':sha(census.read_bytes()),'pools':{g:{'count':len(pools[g]),'bytes':sum(r['declared_bytes'] for r in pools[g])} for g in groups},
     'excluded_tail':{'count':len(tail),'bytes':sum(r['declared_bytes'] for r in tail),'functions':[{'va':r['va'],'declared_bytes':r['declared_bytes'],'group':r['group']} for r in tail]},
     'count':24,'selected_bytes':sum(r['declared_bytes'] for r in selected),'functions':selected}
    write_json(OUT/'selection.json',report);write_json(SCRATCH/'selection.json',report)
    print(json.dumps({k:report[k] for k in ['pools','baseline_count','prior_unique_count','selected_bytes']}))
    print([(r['name'],r['group'],r['declared_bytes']) for r in selected])
def collect():
    frozen=pilot.read(OUT/'selection.json');native,_,_,pins=pilot.inputs()
    assert pins==frozen['pins']
    pilot.connect()
    evdir=OUT/'evidence';evdir.mkdir(exist_ok=True)
    for n,r in enumerate(frozen['functions'],1):
        p=evdir/(r['name']+'.json')
        if p.exists():continue
        started=time.perf_counter(); e={'va':r['va'],'name':r['name'],'reference_asm':[]}
        for c in r['chunks']:
            e['reference_asm'] += [{'address':i.address,'bytes':i.bytes.hex(),'text':i.mnemonic+' '+i.op_str} for i in decode(image_bytes(native,c['start'],c['end']-c['start']),c['start'])]
        a='0x%08X'%r['va']
        e['bytes']=[]
        for c in r['chunks']:
            b=pilot.rpc('read-bytes','cossacks.exe','0x%08X'%c['start'],c['end']-c['start'])
            b['match_reference']=b['response'].get('result',{}).get('hex','').replace(' ','').lower()==image_bytes(native,c['start'],c['end']-c['start']).hex()
            e['bytes'].append(b)
        e['decompile']=pilot.rpc('decompile','cossacks.exe',a,'--timeout',20)
        if r['group'] in ['loops','boundary_or_large']:
            e['cfg']=pilot.rpc('basic-blocks','cossacks.exe',a,'--limit',100)
        e['collection_seconds']=time.perf_counter()-started
        write_json(p,e)
        print(n,r['name'],r['group'],'bytes',all(b['match_reference'] for b in e['bytes']),'decompile',e['decompile']['response'].get('ok'),flush=True)
def prepare(submissions):
    # The untouched harness validates contiguous bodies. Its compilation subset
    # excludes diagnosis-only bodies rather than hashing fictional adjacent data.
    full=pilot.read(OUT/'selection.json'); names={p['name'] for p in pilot.read(submissions)}
    selected=[r for r in full['functions'] if r['name'] in names]
    assert all(r['contiguous'] and r['native_sha256'] for r in selected)
    subset={**full,'functions':selected,'count':len(selected),'scope':'Compilation subset only; full frozen sample remains 24, no replacements', 'parent_selection_sha256':sha((OUT/'selection.json').read_bytes())}
    write_json(SCRATCH/'selection.json',subset);write_json(OUT/'compilation-subset.json',subset)
    from graph_link import bounded_body
    from address_link import LinkFailure
    native,_,_,_=pilot.inputs();rows=[]
    for r in full['functions']:
        result={'va':r['va'],'name':r['name']}
        if not r['contiguous']:result.update(status='blocked',reason='not_one_contiguous_entry_span')
        else:
            try:
                code,fields=bounded_body(native,r['va'],r['va']+r['declared_bytes'])
                result.update(status='supported',size=len(code),complete_size=len(code)==r['declared_bytes'])
            except (ValueError,LinkFailure) as e:result.update(status='blocked',reason=getattr(e,'reason',str(e)),detail=str(e))
        rows.append(result)
    write_json(OUT/'native-checker-preflight.json',rows)
if __name__=='__main__':
    if sys.argv[1]=='select': select()
    elif sys.argv[1]=='collect': collect()
    elif sys.argv[1]=='prepare': prepare(Path(sys.argv[2]))
    elif sys.argv[1]=='evaluate': pilot.evaluate_batch(Path(sys.argv[2]),sys.argv[3])
