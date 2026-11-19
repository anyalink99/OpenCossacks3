"""Compare isolated saved-carrier workers running the ordinary proof queue."""
from concurrent.futures import ThreadPoolExecutor
from contextlib import ExitStack
from hashlib import sha256
import hashlib
import io
import json
import os
from pathlib import Path
import runpy
import shutil
from statistics import median
import subprocess
import sys
from tempfile import TemporaryDirectory
from time import perf_counter, process_time
from unittest.mock import patch
import zipfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
shared = runpy.run_path(str(EXP/'shared-carrier-sequence-20261119/measure.py'))
oracle = runpy.run_path(str(EXP/'controls-boundary-plan-20261119/measure.py'))
JOBS = ((26,), (39,), (26,39), ())
BASE = '6b275dea'


def digest(data):
    return sha256(data).hexdigest()


def worker(directory, ranks, trace):
    from contextlib import redirect_stdout
    sys.path.insert(0,str(ROOT/'tools'))
    from recovery import main
    import recovery_prebind
    receipt = directory/'producer.json'
    args = shared['command'](ranks, directory/'forecast.json', directory, digest(receipt.read_bytes()))
    out = io.StringIO()
    measured = dict(hash_calls=0,hashed_bytes=0,hash_time=0.0,proof_calls=0,proof_time=0.0)
    def timed_hash(data=b'',*args,**kw):
        start = perf_counter()
        obj = sha256(data,*args,**kw)
        measured['hash_time'] += perf_counter()-start
        measured['hash_calls'] += 1
        measured['hashed_bytes'] += len(data)
        return obj
    original = recovery_prebind.Carrier.prove
    def timed_proof(*args,**kw):
        start = perf_counter()
        try:
            return original(*args,**kw)
        finally:
            measured['proof_calls'] += 1
            measured['proof_time'] += perf_counter()-start
    with ExitStack() as stack,redirect_stdout(out):
        if trace:
            stack.enter_context(patch.object(hashlib,'sha256',timed_hash))
            stack.enter_context(patch.object(recovery_prebind.Carrier,'prove',timed_proof))
        code = main(args)
    result = json.loads(out.getvalue())
    if code != (0 if ranks else 2) or 'queue' not in result:
        raise ValueError(result.get('message','unexpected archive verdict'))
    if result['producer_sha256']!=digest(receipt.read_bytes()) or result['source_credit']!=0:
        raise ValueError('Unexpected producer or credit')
    # The authenticated copy differs in its absolute working_directory field alone.
    result['producer_sha256'] = shared['RECEIPT']
    return dict(plan=oracle['sha'](oracle['normalized'](result)), timings=result['timings'],
                cpu=process_time(), peak_MiB=oracle['peak_memory']()/2**20,
                proofs={a['symbol']:a['proof_sha256'] for a in result['queue']['attempts']},
                decisions=len(result['verdicts']),bindings=len(result['bindings']),
                **({'profile':measured} if trace else {}))


def batch(n, expected, plans, trace):
    with TemporaryDirectory(dir=ROOT/'.local') as temp:
        def prepare(i):
            start = perf_counter()
            directory = Path(temp)/str(i)
            forecast = shared['ARCHIVE'].relative_to(ROOT).as_posix()
            archive = subprocess.check_output(['git','archive','--format=zip',BASE,forecast],cwd=ROOT)
            with zipfile.ZipFile(io.BytesIO(archive)) as files:
                raw = files.read(forecast)
            shutil.copytree(shared['CARRIER'],directory)
            (directory/'forecast.json').write_bytes(raw)
            copied = (directory/'producer.json').read_bytes()
            if digest(copied)!=shared['RECEIPT']:
                raise ValueError('Archived producer changed')
            data = json.loads(copied)
            data['context']['working_directory'] = str(directory/data['context']['settings']['source_directory'])
            (directory/'producer.json').write_text(json.dumps(data))
            return directory,perf_counter()-start

        start = perf_counter()
        with ThreadPoolExecutor(max_workers=n) as pool:
            copies = list(pool.map(prepare,range(n)))
            prepared = perf_counter()
            def run_jobs(i):
                rows = []
                for j in range(i,len(JOBS),n):
                    t = perf_counter()
                    proc = subprocess.run([sys.executable,__file__,'worker',str(copies[i][0]),
                                           *(['--trace'] if trace else []),
                                           *map(str,JOBS[j])],cwd=ROOT,capture_output=True)
                    if proc.returncode:
                        raise ValueError(proc.stderr.decode(errors='replace'))
                    row = json.loads(proc.stdout)
                    if row.pop('proofs')!=expected[j]:
                        raise ValueError('Proof hashes changed')
                    scenario = {0:'one',2:'two',3:'queue'}.get(j)
                    if scenario and row['plan']!=plans[scenario]['plan_sha256']:
                        raise ValueError('Plan changed for '+scenario)
                    rows.append(dict(job=j,worker=i,wall=perf_counter()-t,**row))
                return rows
            groups = list(pool.map(run_jobs,range(n)))
        return dict(workers=n,wall=perf_counter()-start,checkout_and_copy=prepared-start,
                    checkout_per_worker=[v for _,v in copies],jobs=sum(groups,[]))


def measure(trace):
    ref = json.loads((EXP/'idr-lazy-plan-20261119/results.json').read_bytes())
    diag = json.loads((EXP/'linked-family-replay-20261119/diagnostics.json').read_bytes())['rows']
    expected = [{r['symbol']:ref['proof_sha256'][r['symbol']] for r in diag
                 if (not ranks or r['rank'] in ranks) and r['symbol'] in ref['proof_sha256']} for ranks in JOBS]
    orders = ((1,2,4),) if trace else ((1,2,4),(2,4,1),(4,1,2))
    samples = [batch(n,expected,ref['plans'],trace) for order in orders for n in order]
    for j in range(len(JOBS)):
        if len({r['plan'] for s in samples for r in s['jobs'] if r['job']==j})!=1:
            raise ValueError('Worker-dependent plan')
    summary = {}
    for n in (1,2,4):
        runs = [s for s in samples if s['workers']==n]
        summary[n] = dict(wall=median(s['wall'] for s in runs),
                          checkout=median(s['checkout_and_copy'] for s in runs),
                          cpu=median(sum(j['cpu'] for j in s['jobs']) for s in runs),
                          max_worker_MiB=median(max(j['peak_MiB'] for j in s['jobs']) for s in runs))
    return dict(base=BASE,logical_cpus=os.cpu_count(),source_credit=0,plans=ref['plans'],
                jobs=JOBS,summary=summary,samples=samples)


if __name__=='__main__':
    if sys.argv[1:2]==['worker']:
        print(json.dumps(worker(Path(sys.argv[2]),tuple(int(s) for s in sys.argv[3:] if s!='--trace'),'--trace' in sys.argv)))
    else:
        trace = '--trace' in sys.argv
        (HERE/('worker-profile.json' if trace else 'workers.json')).write_text(json.dumps(measure(trace),indent=2)+'\n')
