"""Run the twenty ActionFamily MAP checks from one reference graph and four saved carriers."""
import argparse
import json
from pathlib import Path
import sys

from grade_map_requirements import (DPR, HERE, RESULT_COMMIT, UNIT, checked, forecast, grade,
                                   helper, read_blobs, reference, require, sha)
from map_reachability import ReferenceGraph, applies, check_units, refine
from property_tables import PropertyGraph, plan


def counts(score):
    return {k:len(score[k]) for k in ('correctly_warned','false_warnings','missed')}


def run(archives,rtl):
    ref = reference()
    journal,inventory = ('decomp/experiments/action-family-20261118/'+n for n in ('journal.jsonl','artifact-inventory.json'))
    records = read_blobs(RESULT_COMMIT,[journal,inventory],False)
    events = [json.loads(line) for line in records[journal].splitlines()]
    batch = json.loads(records[inventory])[:4]
    def guard(event, _):
        if event in ('subprocess.Popen','os.system','os.spawn','os.posix_spawn'):
            raise RuntimeError('External process attempted during archive analysis')
    sys.addaudithook(guard)
    require(applies(HERE.parent/'action-family-20261118/build.py'),'Wrong producer contract')
    prior = ReferenceGraph(rtl,ref)
    graph = PropertyGraph(rtl,ref)
    predictions = {}
    for record in batch:
        dpr = archives/record['archive']/DPR
        raw = checked(dpr,record['files'][DPR]['sha256'])
        check_units(dpr)
        if sha(raw) not in predictions:
            base = forecast(dpr,ref)
            require(base['cutoff']==events[0]['environment']['start_head'],'Decision cutoff differs')
            predictions[sha(raw)] = (refine(base,prior),plan(base,graph))

    # All forecasts are fixed at this point. Only the grading half opens the candidate images.
    checks = []
    workloads = []
    original = helper().build
    native,_,_,_ = original.b.base.p.inputs()
    for i,record in enumerate(batch,1):
        folder = archives/record['archive']
        def data(path):
            return checked(folder/path,record['files'][path]['sha256'])
        old,new = predictions[record['files'][DPR]['sha256']]
        image = original.b.base.p.load_pe(data(UNIT+'build/ActionFamily.dll'))
        text = data(UNIT+'build/ActionFamily.map').decode('cp1252')
        entries = original.b.base.b.b.b.map_entries(text,image)
        previous,score = grade(old,entries),grade(new,entries)
        try:
            original.b.terminals(image,native,{e['symbol']:e['address'] for e in entries})
            missing = None
        except KeyError as exc:
            missing, = exc.args
        require(missing==next(iter(score['missing']),None),'Original terminal lookup disagrees with MAP')
        workloads.append(dict(probe=i,archive=record['archive'],dpr_sha256=new['dpr_sha256'],
                              dll_sha256=record['files'][UNIT+'build/ActionFamily.dll']['sha256'],
                              map_sha256=record['files'][UNIT+'build/ActionFamily.map']['sha256'],
                              required=score['required'],missing_at_lookup=missing,before=counts(previous),
                              after=counts(score), warned=list(new['warning_by_symbol']),missing=score['missing'],
                              false_warnings=score['false_warnings'],missed=score['missed']))
        if i!=1:
            continue
        for contract in new['property_cases']:
            checks.append(dict(check='property case',name=contract['table']['owner'],result=contract))
        for symbol,evidence in new['helper_paths'].items():
            checks.append(dict(check='Variant helper',name=symbol,predicted_missing=symbol in new['warning_by_symbol'],
                               actually_missing=symbol in score['missing'], evidence=evidence))
        for symbol in previous['false_warnings']:
            checks.append(dict(check='prior false warning',name=symbol,still_warned=symbol in new['warning_by_symbol'],
                               present=symbol not in score['missing'],path=new['retained_paths'].get(symbol)))
    checks.extend(dict(check='whole MAP and frozen helper',result=w) for w in workloads)
    control = HERE.parent/'action-dispatch-20261117/verify.py'
    require(not applies(control),'ActionDispatch incorrectly selected')
    checks.append(dict(check='negative producer control',name='ActionDispatch',producer_sha256=sha(control.read_bytes()),
                       applicable=False,warnings=0))
    return dict(reference_dll=new['reference_dll_sha256'],reference_map=new['reference_map_sha256'],
                cutoff=new['cutoff'],reference_inputs=new['reference_inputs'],unit_roots=new['unit_roots'],
                archive_commit=RESULT_COMMIT,unique_dprs=len(predictions),checks=checks,
                checks_run=len(checks),compiler_launches=0,source_credit=0)


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--archives',type=Path,required=True)
    parser.add_argument('--rtl-archive',type=Path,required=True)
    args = parser.parse_args()
    print(json.dumps(run(args.archives,args.rtl_archive),indent=2))
