"""Compare a receipt hit with the pre-existing shared-batch fresh compiler command."""
import json
from pathlib import Path
from statistics import median
import subprocess
import sys
from tempfile import TemporaryDirectory
from time import perf_counter

from measure import HERE, ROOT, command


def fresh(expected):
    script = HERE.parent/'shared-batch-proof-20261118/run.py'
    start = perf_counter()
    result = subprocess.run([sys.executable,str(script)],cwd=ROOT,capture_output=True)
    wall = perf_counter()-start
    if result.returncode:
        raise ValueError((result.stdout+result.stderr).decode(errors='replace')[-1600:])
    last = json.loads(result.stdout.splitlines()[-1])
    assert last['status']=='passed' and last['compiler_launches']==1
    folder = Path(last['run']).parent/'baseline'
    summary = json.loads((folder/'summary.json').read_bytes())
    sys.path.insert(0,str(ROOT/'tools'))
    from recovery_vcl_receipt import fingerprint
    hashes = {n:fingerprint(json.loads((folder/r['evidence']).read_bytes())) for n,r in summary['bodies'].items()}
    assert hashes==expected
    return wall


def bench():
    with TemporaryDirectory(dir=ROOT/'.local',prefix='fg-stock-') as tmp:
        project = Path(tmp)/'project'
        command(project,'init')
        receipt,produce = command(project,'produce')
        samples = []
        for i in range(5):
            pair = {}
            for mode in (('fresh','repeat') if i%2==0 else ('repeat','fresh')):
                if mode=='fresh':
                    pair[mode] = fresh(receipt['proofs'])
                else:
                    result,pair[mode] = command(project,mode,receipt['receipt_sha256'])
                    assert result['proofs']==receipt['proofs'] and result['compiler_launches']==0
            samples.append(pair)
            print('ordinary runner pair',i+1,flush=True)
        return dict(samples=samples,median={n:median(s[n] for s in samples) for n in ('fresh','repeat')},
                    receipt_production_seconds=produce)


if __name__=='__main__':
    (HERE/'ordinary-runner.json').write_text(json.dumps(bench(),indent=2)+'\n')
