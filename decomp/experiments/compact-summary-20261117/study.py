"""Frozen-packet summary comparison; assessments remain reviewer judgments."""
import argparse
import copy
import importlib.util
import json
from pathlib import Path
import subprocess
import sys

ROOT=Path(__file__).resolve().parents[3]
EXP=Path(__file__).resolve().parent
LOCAL=ROOT/'.local/compact-summary-20261117'
sys.path.insert(0,str(ROOT/'tools'))
import candidate_evidence as c
import recovery_investigation as obs


def rel(p):return p.relative_to(ROOT).as_posix()
def read(p):return json.loads(p.read_bytes())
def save(p,value):
    with p.open('xb') as stream:stream.write((json.dumps(value,indent=2)+'\n').encode())


def prepare():
    LOCAL.mkdir(parents=True,exist_ok=False)
    old=subprocess.check_output(['git','show','5fe7aa85:tools/candidate_evidence.py'],cwd=ROOT)
    (LOCAL/'old_summary.py').write_bytes(old)
    # Fixed regression cases retain their previously observed packets, not regenerated state.
    checks=[]
    for n in range(1,7):
        path=ROOT/f'.local/investigation-study-20261117/jpeg-{n:02}-packet.json'
        packet=read(path);before=copy.deepcopy(packet);row=packet['records'][0]
        text=c.summary_text(packet,rel(path));native=row['native']
        method=next(x for x in row['names'] if x.startswith('jpeg.TJPEGImage.'))
        assert f"0x{row['identity']['va']:08X} {method}" in text
        reason=native.get('evidence',{}).get('boundary',{}).get('reason')
        if reason:assert reason in text
        for source in row['source_candidates']['rows']:assert source['path'] in text
        for entry in row['local_acceptance']['entries']:
            for ref in entry['proof_sources']:assert ref in text
        for key,label in [('ranges','Established'),('candidate_ranges','Proposed (not owned)')]:
            for a,b in c.intervals(native.get(key,[])):assert f'[0x{a:08X},0x{b:08X})' in text
        assert packet==before
        checks.append(dict(case=f'jpeg-{n:02}',packet_sha256=c.digest(path.read_bytes()),summary=text))
    save(EXP/'regression.json',dict(cases=checks,packet_mutations=0,passed=6))
    packet=c.Packet(ROOT)
    population=[r for r in packet.index['rows'] if any(n.startswith('Classes.TCollectionItem.') for n in r['names'])]
    selected=sorted(population,key=lambda r:c.digest(('compact-summary-v2:'+str(r['va'])).encode()))[:4]
    cases=[]
    for i,row in enumerate(selected):
        name=f'collection-{i+1:02}';path=LOCAL/(name+'.json');full=packet.query(va=row['va'])
        save(path,full)
        cases.append(dict(id=name,va=row['va'],label=next(n for n in row['names'] if n.startswith('Classes.TCollectionItem.')),
            sequence='old-new' if i%2==0 else 'new-old',inputs=[rel(path)],questions=[
                dict(id='action',prompt='What next action is supported by this evidence?'),
                dict(id='ownership',prompt='What extent is established or proposed, and what remains unproved?'),
                dict(id='locator',prompt='Which concrete source/proof locator should be inspected next, and why?')]))
    plan=dict(schema=1,workload='compact-summary-frozen-packets-v2',cases=cases,context=dict(
        old_revision='5fe7aa85',candidate_sha256=c.digest((ROOT/'tools/candidate_evidence.py').read_bytes()),
        selection='First four SHA256(compact-summary-v2:decimalVA) of ten Classes.TCollectionItem named methods; no outcome filtering.',
        limits='Same assistant, seen family knowledge and second-pass facts; no independent review. Packet generation shared and excluded. Locator question does not ask source-body semantics.'))
    save(LOCAL/'plan.json',plan);save(EXP/'plan.json',plan)
    print(json.dumps([{k:v for k,v in r.items() if k in ('id','va','label','sequence')} for r in cases],indent=2))


def main():
    ap=argparse.ArgumentParser();ap.add_argument('action',choices=['prepare','begin','show','detail','finish'])
    ap.add_argument('--case');ap.add_argument('--variant',choices=['old','new']);args=ap.parse_args()
    if args.action=='prepare':prepare();return
    plan=read(LOCAL/'plan.json');case=next(x for x in plan['cases'] if x['id']==args.case)
    journal=LOCAL/(args.case+'-'+args.variant+'.jsonl')
    if args.action=='begin':
        position=case['sequence'].split('-').index(args.variant)+1
        obs.main(['--journal',rel(journal),'start','--plan',rel(LOCAL/'plan.json'),'--case',args.case,
            '--reviewer','reviewer-A','--variant',args.variant,'--sequence',case['sequence'],
            '--position',str(position),'--familiarity','seen'])
        print('Started',args.case,args.variant)
    elif args.action in ('show','detail'):
        packet=read(LOCAL/(args.case+'.json'))
        if args.action=='detail':
            row=packet['records'][0]
            print(json.dumps({k:row[k] for k in ('native','local_acceptance','remote_acceptance','source_candidates')},indent=2));return
        module=c
        if args.variant=='old':
            spec=importlib.util.spec_from_file_location('old_summary',LOCAL/'old_summary.py')
            module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
        print(module.summary_text(packet,rel(LOCAL/(args.case+'.json'))))
    else:
        decision=json.load(sys.stdin)
        decision['evidence']=[rel(journal.parent/r['output_file']) for r in obs.read(journal) if r['event']=='tool-end']
        path=LOCAL/(args.case+'-'+args.variant+'-decision.json');save(path,decision)
        obs.main(['--journal',rel(journal),'finish','--decision',rel(path)])
        report=obs.report(journal,obs.read(journal))
        print(json.dumps({k:report[k] for k in ('case','variant','wall_seconds','observed_commands','output_bytes','clock_consistent')}))


if __name__=='__main__':main()
