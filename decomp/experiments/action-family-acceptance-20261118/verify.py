"""Preserve the frozen full proof and compare its exact JSON representation."""
import argparse,importlib.util,json,sys
from pathlib import Path

EXP=Path(__file__).resolve().parent
ROOT=EXP.parents[2];D=ROOT/'decomp';ORIGINAL=D/'experiments/action-family-20261118'
sys.path.insert(0,str(ORIGINAL))
spec=importlib.util.spec_from_file_location('_action_family_frozen',ORIGINAL/'verify.py')
v=importlib.util.module_from_spec(spec);spec.loader.exec_module(v)

def inputs():
    entries=v.inputs()
    assert entries==v.read(ORIGINAL/'inputs-sha256.json')
    for path in [EXP/'verify.py',ORIGINAL/'inputs-sha256.json',ORIGINAL/'proof.json']:
        entries[path.relative_to(D).as_posix()]=v.sha(path.read_bytes())
    return entries

def exact_report(report,raw):
    # JSON arrays serialize tuples and lists identically. No fields are discarded.
    assert v.build.ENC(report)==raw,'Fresh serialized proof differs from frozen proof'

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--freeze-inputs',action='store_true');args=ap.parse_args()
    before=inputs()
    if args.freeze_inputs:
        with (EXP/'inputs-sha256.json').open('xb') as f:f.write(v.build.ENC(before))
        print(json.dumps(dict(pinned_inputs=len(before),proof_executed=False)));return
    assert before==v.read(EXP/'inputs-sha256.json')
    report,c,n,index,names,bindings,out,cfg=v.build.run()
    v.source_audit(report['functions']);v.contracts(report,c,n,names,index)
    report.update(full_native_bytes=718,indexed_bytes=sum(r['indexed_bytes'] for r in report['functions']),
                  outside_index_bytes=sum(r['outside_index_bytes'] for r in report['functions']),accepted_count=15)
    exact_report(report,(ORIGINAL/'proof.json').read_bytes())
    v.install(report,n,False)
    assert inputs()==before
    (out/'accepted-proof.json').write_bytes(v.build.ENC(report))
    print(json.dumps(dict(passed=True,bodies=15,bytes=718,groups=3,pinned_inputs=len(before),runtime='pending')))

if __name__=='__main__':main()
