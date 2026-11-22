"""Fresh source proof, interval ownership and installed-layer check for the pilot bodies.

    python decomp/experiments/pilot-bodies-20261122/verify.py            # check
    python decomp/experiments/pilot-bodies-20261122/verify.py --freeze   # first install only
"""
import argparse,copy,json,sys
from pathlib import Path
import build,prepare
from address_link import sha
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
PILOT_REPORTS={'experiments/ghidra-rpc-pilot-20261011/summary.json','experiments/ghidra-rpc-medium-20261011/summary.json',
               'experiments/workflow-audit-20261016/calibration/report.json','experiments/recovery-pipeline-20261016/sol-repeat/report.json',
               'experiments/complex-recovery-20261016/archive.json','experiments/rea-pilot-20261012/summary.json',
               'experiments/recovery-pipeline-20261016/first-report.json','experiments/recovery-pipeline-20261016/division-regression.json'}
COUNT,BYTES=80,4826


def sources():
    home=D/'recovered'/build.UNIT
    return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(home.iterdir())if p.suffix in('.pas','.dpr')}


def inputs():
    paths=set(EXP.glob('*.py'))|set(EXP.glob('*.json'))-{EXP/'proof.json',EXP/'inputs-sha256.json'}
    paths|={EXP/'README.md',D/'recovered'/build.UNIT/'README.md'}
    paths.update(D/'recovered'/p for p in sources())
    paths.update(D/q['origin']for q in prepare.selection())
    for module in list(sys.modules.values()):
        value=getattr(module,'__file__',None)
        if value:
            p=Path(value).resolve()
            if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
    return {p.relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}


def ownership(report):
    """Each body reuses exactly its own accepted ledger interval and overlaps nothing else."""
    rows=report['functions'];spans=[(q['va'],q['va']+q['size'])for q in rows];vas={q['va']for q in rows}
    assert len(vas)==len(rows)==COUNT and sum(q['indexed_bytes']for q in rows)==BYTES and all(q['outside_index_bytes']==0 for q in rows)
    def overlaps(lo,hi):return any(lo<b and a<hi for a,b in spans)
    idx=json.loads((D/'reference/native_ranges.json').read_bytes())
    for k,q in idx['ranges'].items():
        for part in q['chunks']:
            if overlaps(part['start'],part['end']):assert int(k)in vas,k
    m=json.loads((D/'recovered/project.json').read_bytes());labels=set()
    for n,layer in enumerate([m['pascal']]+m['pascal_layers']):
        if layer.get('module')!=build.MODULE:
            for q in layer.get('functions',[]):assert not overlaps(q['va'],q['va']+q['size']),hex(q['va'])
        else:labels.add('recovered/project.json:set%d'%n)
    assert len(labels)<=1
    labels.add('decomp/experiments/pilot-bodies-20261122/proof.json')
    seen=set()
    for q in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
        if q['va']in vas:
            row=next(r for r in rows if r['va']==q['va'])
            assert q['ranges']==[[row['va'],row['va']+row['size']]],hex(q['va'])
            assert set(q['proof_sources'])-labels<=PILOT_REPORTS and set(q['proof_sources'])&PILOT_REPORTS,hex(q['va'])
            seen.add(q['va'])
        else:
            for lo,hi in q['ranges']:assert not overlaps(lo,hi),hex(q['va'])
    assert seen==vas


def install(report,n,write):
    p=D/'recovered/project.json';m=json.loads(p.read_bytes());functions=[]
    for q in report['functions']:
        functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['map_symbol'].split('.')[0],va=q['va'],size=q['size'],
                              indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),
                              baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.link_proof(q)))
    layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.base.carrier_compile.PROFILE,
               source_directory=build.UNIT,entry_point=build.ENTRY,output_image=build.IMAGE,functions=functions,
               sources=[dict(path=k,sha256=v)for k,v in sorted(sources().items())])
    layer.pop('skipped',None);layer.pop('unit_directories',None)
    layer['claim']='Exact October pilot bodies over declared native call boundaries; reuses their accepted ledger intervals; edited behavior pending'
    old=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
    if write:
        assert not old;m['pascal_layers'].append(layer);p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
    else:assert old==[json.loads(ENC(layer))]


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--freeze',action='store_true');args=parser.parse_args()
    if not args.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
    files=prepare.expected();home=D/'recovered'/build.UNIT
    assert {k for k in sources()}=={build.UNIT+'/'+k for k in files}
    assert all((home/k).read_bytes()==v.encode('latin-1')for k,v in files.items())
    before=inputs();report,n=build.run();ownership(report);assert inputs()==before
    report.update(sources=sources(),accepted_count=COUNT,indexed_bytes=BYTES,full_native_bytes=BYTES,outside_index_bytes=0,
                  new_source_credit_bytes=0,source_edit_completed=False,behavior_tested=False,full_image_tested=False)
    report=json.loads(ENC(report))
    if args.freeze:
        assert not(EXP/'proof.json').exists();install(report,n,True)
        (EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
    else:
        install(report,n,False);assert json.loads((EXP/'proof.json').read_bytes())==report
    print(json.dumps(dict(passed=True,functions=COUNT,indexed_bytes=BYTES,new_source_credit_bytes=0,behavior_tested=False,full_image_tested=False)),flush=True)


if __name__=='__main__':main()
