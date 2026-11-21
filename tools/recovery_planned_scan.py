"""Run discovery, the bidirectional frontier and strict screening with one local command."""
import argparse
import hashlib
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

from recovery_scan import atomic_json
from recovery_scan_inputs import BASELINE,LEDGER,ROOT,fingerprint,read


def hash_file(path):
    digest=hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda:stream.read(1<<20),b''): digest.update(block)
    return digest.hexdigest()

def run(args):
    directory=args.output.resolve()
    directory.mkdir(parents=True,exist_ok=True)
    previous=directory/'previous-accepted.json'
    ledger=read(LEDGER)
    if ledger['binary_sha256']!=BASELINE: raise ValueError('Unexpected native ledger')
    with TemporaryDirectory(dir=directory) as temp:
        old=Path(temp)/'accepted.json'
        if previous.exists(): atomic_json(old,read(previous))
        else:
            data=subprocess.check_output(['git','show',args.since+':recovery/accepted.json'],cwd=ROOT)
            old.write_bytes(data)
        plan=directory/'frontier.json'
        initial=directory/'initial.json'
        final=directory/'scan.json'
        flags=['--coordination',args.coordination]
        for item in args.carrier_root: flags.extend(['--carrier-root',item])
        def call(*cmd):
            subprocess.run([sys.executable,'-B',*map(str,cmd)],cwd=ROOT,check=True)
        call('tools/recovery.py','scan',*flags,'--cache',directory/'initial-cache','--workers',args.workers or 2,'--out',initial)
        archives=[v for p in args.archive for v in ('--archive',p)]
        last=directory/'frontier-receipt.json'
        first=read(initial)
        inputs=[args.graph,ROOT/'decomp/reference/delphi_metadata.json',*args.archive,
                *(ROOT/'tools').glob('recovery_*py')]
        key=fingerprint((first['inputs'],first['results'],[(str(f),hash_file(f)) for f in sorted(inputs)]))
        saved=read(last) if last.is_file() else {}
        reusable=(previous.exists() and read(previous)==ledger and saved.get('key')==key
                  and plan.is_file() and hash_file(plan)==saved.get('plan_sha256'))
        if not reusable:
            call('tools/recovery_frontier.py','--graph',args.graph,'--scan',initial,'--coordination',args.coordination,
                 '--previous-ledger',old,'--out',plan,*archives)
        if args.workers: flags.extend(['--workers',args.workers])
        if args.scaling: flags.extend(['--scaling',args.scaling])
        call('tools/recovery.py','scan',*flags,'--cache',directory/'anchored-cache','--frontier',plan,'--out',final)
        if read(LEDGER)!=ledger: raise RuntimeError('Installed ledger changed while planning; retry this pass')
        atomic_json(previous,ledger)
        atomic_json(last,dict(key=key,plan_sha256=hash_file(plan),reused_plan=reusable))
    print(final,flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    for name in ('graph','coordination','output'): p.add_argument('--'+name,type=Path,required=True)
    p.add_argument('--carrier-root',type=Path,action='append',required=True)
    p.add_argument('--archive',type=Path,action='append',default=[])
    p.add_argument('--since',default='HEAD',help='Initial ledger revision on the first pass')
    p.add_argument('--workers',type=int,choices=range(1,5))
    p.add_argument('--scaling',type=Path)
    run(p.parse_args())
