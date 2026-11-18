"""Alternate baseline and current single-body CLI invocations on one saved carrier."""
import argparse
import json
import os
from pathlib import Path
import statistics
import subprocess
import sys
import tempfile
from time import perf_counter

from run import HERE, ROOT, digest, read, require, save

BASELINE = '8c1e0762'
CASES = [
    ('Forms', 'missing', 'Forms.HintGetMsgHook', 'Windows.CallNextHookEx'),
    ('Graphics', 'missing-2', 'Graphics.InitScreenLogPixels', 'Windows.GetDeviceCaps'),
]
PHASES = ('preparation_seconds', 'witness_seconds', 'body_check_seconds', 'final_audit_seconds')


def benchmark(run_id, receipt, rounds, destination):
    require(rounds >= 3, 'Use at least three paired rounds')
    root = ROOT/'.local/shared-batch-proof'/run_id
    current = HERE/'retry.py'
    env = dict(os.environ, PYTHONPATH=os.pathsep.join([str(HERE), os.environ.get('PYTHONPATH','')]))
    old = subprocess.check_output(['git','show',BASELINE+':'+current.relative_to(ROOT).as_posix()],cwd=ROOT)
    rows = []
    with tempfile.TemporaryDirectory(dir=ROOT/'.local') as tmp:
        baseline = Path(tmp)/'retry.py'
        baseline.write_bytes(old)
        def invoke(case, version):
            unit, scenario, symbol, binding = case
            driver = baseline if version=='before' else current
            args = [sys.executable,str(driver),run_id,'--receipt',receipt,'--scenario',scenario,'--body',symbol,'--binding',binding]
            start = perf_counter()
            proc = subprocess.run(args, cwd=ROOT, env=env, capture_output=True, text=True, check=True)
            elapsed = perf_counter()-start
            path = Path(json.loads(proc.stdout)['summary'])
            r = read(path)
            require((r['status'],r['proved_bytes'],r['passed'],r['verified_symbols'],r['compiler_launches'],
                     r['blocked_process_attempts'])==('passed',504,6,[symbol],0,0),'Proof regression')
            original = read(root/scenario/'summary.json')['bodies']
            for name, b in r['bodies'].items():
                require(digest(path.parent/b['origin']/b['evidence']) == b['sha256'], 'Invalid proof link')
                if name!=symbol:
                    require(original[name]['sha256']==b['sha256'], 'Sibling changed')
            return dict(unit=unit,version=version,wall=elapsed,proof=r['bodies'][symbol]['sha256'],
                        **{k:r[k] for k in PHASES},details=r.get('phase_seconds'),hits=r.get('input_cache_hits'))
        warmups = [invoke(case, version) for case in CASES for version in ('before','after')]
        for i in range(rounds):
            for case in (CASES if i%2==0 else reversed(CASES)):
                for version in (('before','after') if (i+CASES.index(case))%2==0 else ('after','before')):
                    rows.append(invoke(case,version))
    medians = {}
    for unit, *_ in CASES:
        group = [r for r in rows if r['unit']==unit]
        require(len({r['proof'] for r in group})==1, 'Baseline and retry proof hashes differ')
        medians[unit] = {v:{k:statistics.median(r[k] for r in group if r['version']==v) for k in ('wall',*PHASES)}
                         for v in ('before','after')}
    save(destination,dict(baseline=BASELINE,receipt=receipt,rounds=rounds,warmups=warmups,rows=rows,medians=medians))
    print(json.dumps(medians,indent=2))


if __name__=='__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('run_id')
    p.add_argument('--receipt',required=True)
    p.add_argument('--rounds',type=int,default=5)
    p.add_argument('--output',required=True,type=Path)
    a = p.parse_args()
    benchmark(a.run_id,a.receipt,a.rounds,a.output)
