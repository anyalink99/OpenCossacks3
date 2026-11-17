"""Study preparation and raw lookups. Decisions and assessments are supplied by the reviewer."""
import argparse
import contextlib
import hashlib
import importlib.util
import io
import json
from pathlib import Path
import subprocess
import sys

ROOT=Path(__file__).resolve().parents[3]
EXP=Path(__file__).resolve().parent
LOCAL=ROOT/'.local/investigation-study-20261117'
sys.path.insert(0,str(ROOT/'tools'))
import recovery_investigation as observe

BASE='0156ba19f8e55f2a05dbb1aed288a2df50e561fb'
INDEX='decomp/reference/native_index_v2.json'
META='decomp/reference/delphi_metadata.json'
LEDGER='recovery/accepted.json'
FINGERPRINTS='decomp/reference/compiler_fingerprints.json'
LIBRARY='decomp/reference/library_matches.json'


def load(path):return json.loads((ROOT/path).read_bytes())
def sha(raw):return hashlib.sha256(raw).hexdigest()
def relative(path):return path.relative_to(ROOT).as_posix()
def git(*args):return subprocess.check_output(['git',*args],cwd=ROOT)
def save(path,data):
    with path.open('xb') as stream:stream.write((json.dumps(data,indent=2,ensure_ascii=False)+'\n').encode('utf-8'))


def prepare():
    LOCAL.mkdir(parents=True,exist_ok=False)
    index=load(INDEX)
    named=lambda r:[n for n in r['names'] if n.startswith('jpeg.TJPEGImage.') and '.vmt[' not in n]
    population=[r for r in index['rows'] if named(r)]
    # Exclude the three names displayed during family feasibility inspection.
    primed={'jpeg.TJPEGImage.Create','jpeg.TJPEGImage.Destroy','jpeg.TJPEGImage.Assign'}
    eligible=[r for r in population if not primed.intersection(named(r))]
    key=lambda r:sha(('jpeg-investigation-v1:'+str(r['va'])).encode())
    selected=sorted(eligible,key=key)[:6]
    if len(selected)!=6:raise ValueError('Six eligible cases required')
    snapshots={}
    for ref,path,label in [('origin/main',LEDGER,'remote-ledger'),('origin/recovery-coordination','claims.json','claims')]:
        revision=git('rev-parse',ref).decode().strip()
        raw=git('show',f'{revision}:{path}')
        (LOCAL/(label+'.json')).write_bytes(raw)
        snapshots[ref]=dict(commit=revision,blob_sha256=sha(raw),path=relative(LOCAL/(label+'.json')))
    save(LOCAL/'refs.json',snapshots)
    (LOCAL/'old_native_index.py').write_bytes(git('show',BASE+':tools/native_index.py'))
    paths=set(index['input_sha256'])|{INDEX,META,LEDGER,FINGERPRINTS,LIBRARY,relative(LOCAL/'refs.json'),
                                  relative(LOCAL/'remote-ledger.json'),relative(LOCAL/'claims.json')}
    # Freeze candidate-unit source identities without disclosing their contents to the reviewer.
    metadata=load(META);vas={r['va'] for r in selected}
    units={e.get('unit','').casefold() for e in metadata['entrypoints'] if e.get('address') in vas and e.get('unit')}
    tracked=git('ls-files','-z','--','decomp/reference/delphi7','decomp/recovered').decode('utf-8').split('\0')
    paths.update(p for p in tracked if p.lower().endswith('.pas') and Path(p).stem.casefold() in units)
    questions=[dict(id='action',prompt='Which next action is justified: reuse, inspect integration, inspect evidence/ABI, or establish ownership?'),
        dict(id='ownership',prompt='What does the current catalog establish, and what does it not establish?'),
        dict(id='missing',prompt='Which specific missing fact should be inspected next, given source/library hints?')]
    cases=[dict(id=f'jpeg-{i+1:02}',va=r['va'],label=named(r)[0],sequence='old-new' if i%2==0 else 'new-old',
                inputs=sorted(paths),questions=questions) for i,r in enumerate(selected)]
    plan=dict(schema=1,workload='jpeg-held-out-saved-evidence-v1',context=dict(
        machine='study-host',reviewer_kind='same assistant; persistent context; self-review against raw evidence',
        tested_head=git('rev-parse','HEAD').decode().strip(),
        selection='SHA256(jpeg-investigation-v1:decimalVA), first six named jpeg.TJPEGImage methods; no status-based selection',
        eligible_cases=len(eligible),primed_names_excluded=sorted(primed),
        observation='Wrapped top-level inspection commands; elapsed time includes reading, reasoning and recording decisions. Setup, review and synthesis excluded.',
        limits='Second pass is seen. Family knowledge carries across cases. No blinding, independent reviewer, model usage receipts or native execution.'),cases=cases)
    save(LOCAL/'plan.json',plan)
    save(LOCAL/'input-hashes.json',{p:sha((ROOT/p).read_bytes()) for p in sorted(paths)})
    save(EXP/'plan.json',plan)
    print(json.dumps(dict(cases=[{k:c[k] for k in ('id','va','label','sequence')} for c in cases],eligible_cases=len(eligible)),indent=2))


def case(name):return next(c for c in load(relative(LOCAL/'plan.json'))['cases'] if c['id']==name)
def journal(name,variant):return relative(LOCAL/(name+'-'+variant+'.jsonl'))


def verify():
    for p,h in load(relative(LOCAL/'input-hashes.json')).items():
        if sha((ROOT/p).read_bytes())!=h:raise ValueError('Study input changed: '+p)
    for ref,entry in load(relative(LOCAL/'refs.json')).items():
        if git('rev-parse',ref).decode().strip()!=entry['commit']:raise ValueError('Remote snapshot changed: '+ref)


def manual(va,groups):
    result={}
    if 'catalog' in groups:
        spec=importlib.util.spec_from_file_location('study_old_catalog',LOCAL/'old_native_index.py')
        module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
        out=io.StringIO()
        with contextlib.redirect_stdout(out):module.main(['--va',hex(va)],root=ROOT)
        result['catalog']=json.loads(out.getvalue())
    if 'ledger' in groups:
        for label,path in [('local',LEDGER),('last_fetched_remote',relative(LOCAL/'remote-ledger.json'))]:
            rows=load(path)['functions']
            result[label+'_ledger']=[r for r in rows if r['va']==va or any(a<=va<b for a,b in r['ranges'])]
        claims=load(relative(LOCAL/'claims.json'))['claims']
        result['observed_claims']=[dict(id=c['id'],status=c['status'],targets=c['targets']) for c in claims
            if c['status'] in ('active','publishing') and any(t['va']==va or any(a<=va<b for a,b in t['ranges']) for t in c['targets'])]
    if 'metadata' in groups:
        rows=load(META)['entrypoints']
        result['metadata']=[dict(record=f'/entrypoints/{i}',**r) for i,r in enumerate(rows) if r.get('address')==va]
    if 'libraries' in groups:
        result['idr']=[dict(version=v['version'],**r) for v in load(FINGERPRINTS)['versions'] for r in v['matches'] if va in r['addresses']]
        result['stock_dcu']=[r for r in load(LIBRARY)['matches'] if int(r['address'],16)==va]
    if 'sources' in groups:
        units={e.get('unit','').casefold() for e in load(META)['entrypoints'] if e.get('address')==va and e.get('unit')}
        tracked=git('ls-files','-z','--','decomp/reference/delphi7','decomp/recovered').decode('utf-8').split('\0')
        paths=[p for p in tracked if p.lower().endswith('.pas') and Path(p).stem.casefold() in units]
        result['unit_basename_files']=[dict(path=p,sha256=sha((ROOT/p).read_bytes())) for p in paths]
        result['source_note']='File-name/metadata hints only; no native body or compiler compatibility proved.'
    print(json.dumps(result,indent=2,ensure_ascii=False))


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action',choices=('prepare','begin','manual','detail','finish','verify'))
    parser.add_argument('--case');parser.add_argument('--variant',choices=('old','new'))
    parser.add_argument('--groups',nargs='+',default=['catalog','ledger'])
    args=parser.parse_args()
    if args.action=='prepare':prepare();return
    if args.action=='verify':verify();print('Study inputs and refs unchanged');return
    item=case(args.case)
    if args.action=='begin':
        verify();position=item['sequence'].split('-').index(args.variant)+1
        observe.main(['--journal',journal(args.case,args.variant),'start','--plan',relative(LOCAL/'plan.json'),
            '--case',args.case,'--reviewer','reviewer-A','--variant',args.variant,'--sequence',item['sequence'],
            '--position',str(position),'--familiarity','unseen' if position==1 else 'seen'])
        print(json.dumps(dict(case=args.case,variant=args.variant,position=position,va=hex(item['va']),label=item['label'])))
    elif args.action=='manual':manual(item['va'],args.groups)
    elif args.action=='detail':
        report=load(relative(LOCAL/(args.case+'-packet.json')))
        row=report['records'][0]
        print(json.dumps({key:row[key] for key in args.groups},indent=2,ensure_ascii=False))
    elif args.action=='finish':
        supplied=json.load(sys.stdin)
        j=LOCAL/(args.case+'-'+args.variant+'.jsonl')
        rows=observe.read(j)
        supplied['evidence']=[relative(j.parent/r['output_file']) for r in rows if r['event']=='tool-end']
        path=LOCAL/(args.case+'-'+args.variant+'-decision.json');save(path,supplied)
        observe.main(['--journal',journal(args.case,args.variant),'finish','--decision',relative(path)])
        r=observe.report(j,observe.read(j))
        print(json.dumps({k:r[k] for k in ('case','variant','wall_seconds','command_seconds','observed_commands','output_bytes','clock_consistent')}))


if __name__=='__main__':main()
