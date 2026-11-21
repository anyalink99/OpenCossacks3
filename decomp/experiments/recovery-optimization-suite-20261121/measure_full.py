"""Time the full pre-install selection through the first published fresh VMT batch."""
import argparse
from functools import partial
from pathlib import Path
from types import SimpleNamespace
from time import monotonic
import subprocess
import sys

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
sys.path.insert(0,str(ROOT/'tools'))
import project_manifest
import recovery_confirm_vmt as confirm
from recovery_scan import atomic_json
from recovery_scan_inputs import PROJECT,native_inputs,read

def measure(args):
    directory=args.out.resolve()
    directory.mkdir(parents=True,exist_ok=True)
    if any(directory.iterdir()): raise ValueError('Use a new directory for the cold full-pipeline measurement')
    clocks={}
    start=monotonic()
    def execute(name,*argv):
        before=monotonic()
        with (directory/(name+'.log')).open('w') as log:
            subprocess.run([sys.executable,'-B',*map(str,argv)],cwd=ROOT,stdout=log,stderr=log,check=True)
        clocks[name]=round(monotonic()-before,3)
    flags=['--coordination',args.coordination,'--carrier-root',args.carriers,'--replay-selection',args.base,'--workers',str(args.workers)]
    first=directory/'discovery.json'
    plan=directory/'plan.json'
    scan=directory/'scan.json'
    execute('initial_scan','tools/recovery.py','scan',*flags,'--cache',directory/'discovery-cache','--out',first)
    execute('plan','tools/recovery_frontier.py','--graph',args.graph,'--scan',first,'--coordination',args.coordination,
            '--since','c0047432','--replay-selection',args.base,'--out',plan,
            '--archive',HERE.parent/'vcl-app-multicast-20261120/proof.json','--archive',HERE.parent/'vcl-shared-controls-events-20261119/proof.json')
    execute('anchored_scan','tools/recovery.py','scan',*flags,'--cache',directory/'anchored-cache','--frontier',plan,'--out',scan)
    before=monotonic()
    # Same frozen local and remote occupancy as the two screening stages.
    project=project_manifest.load_git(ROOT,args.base)
    original=confirm.native_inputs
    confirm.native_inputs=lambda pe,unused,coordination:native_inputs(pe,project,coordination,args.base)
    try:
        confirm.verify(SimpleNamespace(scan=scan,coordination=args.coordination,out=directory/'proofs.json'))
    finally: confirm.native_inputs=original
    clocks['fresh_compiler_and_proofs']=round(monotonic()-before,3)
    seconds=monotonic()-start
    proofs=read(directory/'proofs.json')
    assert proofs==read(HERE/'vmt-replay.json')
    result=dict(base=args.base,seconds=round(seconds,3),seconds_to_first_complete_batch=round(seconds,3),stages=clocks,
                bodies=len(proofs['proved']),bytes=proofs['unique_bytes'],bytes_per_hour=round(3600*proofs['unique_bytes']/seconds,1))
    atomic_json(directory/'summary.json',result)
    print(result,flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    for key in ('coordination','carriers','graph','out'): p.add_argument('--'+key,type=Path,required=True)
    p.add_argument('--base',default='3de036d0')
    p.add_argument('--workers',type=int,default=2,choices=[1,2,4])
    measure(p.parse_args())
