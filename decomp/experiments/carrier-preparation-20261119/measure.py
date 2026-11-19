"""Alternate frozen and current carrier loaders in fresh processes using identical CLI inputs."""
import importlib.util
import json
from pathlib import Path
from statistics import median
import subprocess
import sys
from tempfile import TemporaryDirectory
from time import perf_counter
from types import ModuleType

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
TOOLS = ROOT/'tools'
BASE = '4224d69b'
sys.path.insert(0,str(TOOLS))


def load(name, path):
    spec = importlib.util.spec_from_file_location(name,path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


shared = load('shared_carrier', HERE.parent/'shared-carrier-sequence-20261119/measure.py')


def worker(path, action, args):
    real = TOOLS/'recovery_prebind.py'
    module = ModuleType('recovery_prebind')
    module.__file__ = str(real)
    sys.modules[module.__name__] = module
    exec(compile(path.read_bytes(),str(real),'exec'),module.__dict__)
    if action == 'profile':
        from profile_carrier import profile
        print(json.dumps(profile()))
        return
    # Both variants record the same start and finish events around the ordinary unchanged strict call.
    clock = Path(args[0])
    checked = []
    original = module.Carrier.prove
    def record(carrier, body, pairs):
        proof = original(carrier,body,pairs)
        checked.append(perf_counter())
        return proof
    module.Carrier.prove = record
    from recovery import main
    status = main(args[1:])
    clock.write_text(json.dumps(checked))
    sys.exit(status)


def invoke(path, action, args):
    proc = subprocess.run([sys.executable,str(HERE/'measure.py'),'worker',str(path),action,*args],
                          cwd=ROOT,capture_output=True)
    if proc.returncode:
        raise RuntimeError(proc.stderr.decode(errors='replace')+proc.stdout.decode(errors='replace')[-500:])
    return json.loads(proc.stdout)


def full_queue():
    rows = shared.read(HERE.parent/'linked-family-replay-20261119/diagnostics.json')['rows']
    hashes = {r['symbol']:r['pooled_proof'] for r in rows if r['pooled_proof']}
    later = shared.read(HERE.parent/'last-dependency-20261119/queue-results.json')['proofs']
    hashes.update({n:r['core'] for n,r in later.items()})
    status, report = shared.plain(shared.command([]))
    attempts = report['queue']['attempts']
    assert status==2 and len(attempts)==len(hashes)==38
    assert {a['symbol']:a['proof_sha256'] for a in attempts}==hashes
    assert len(report['queue']['remaining'])==9 and len(report['ineligible'])==2
    return dict(candidates=len(rows),matches=len(hashes),bytes=sum(r['size'] for r in rows if r['symbol'] in hashes),
                waiting=len(report['queue']['remaining']),ineligible=len(report['ineligible']))


def controls(tmp):
    archive = load('archive_bounds', HERE.parent/'queued-prebind-20261119/benchmark.py')
    bounds = archive.compare_bounds()
    assert bounds == dict(units=66,method_bounds=6042,ambiguous=[])
    expected = shared.read(archive.PREVIOUS/'queue-results.json')['proofs']
    families = []
    for family in shared.read(shared.ARCHIVE)['families']:
        bodies = [b for b in family['bodies'] if b['symbol'] in expected]
        if bodies:
            families.append(dict(rank=family['rank'],bodies=bodies))
    forecast = tmp/'intact.json'
    forecast.write_text(json.dumps(dict(families=families)))
    code, good = shared.plain(shared.command([],forecast))
    rows = good['queue']['attempts']
    assert code==0 and len(rows)==11 and {a['symbol']:a['proof_sha256'] for a in rows}=={
        n:r['core'] for n,r in expected.items()}
    negatives = shared.controls(tmp)
    copied = tmp/'carrier'
    receipt = shared.sha(copied/'producer.json')
    map_path = shared.PRODUCT.with_suffix('.map')
    (copied/map_path).write_bytes((shared.CARRIER/map_path).read_bytes())
    dll = copied/shared.PRODUCT.with_suffix('.dll')
    with dll.open('r+b') as stream:
        stream.seek(-1,2)
        byte = stream.read(1)[0]
        stream.seek(-1,2)
        stream.write(bytes([byte^1]))
    code, bad = shared.plain(shared.command(shared.RANKS,carrier=copied,receipt=receipt))
    assert code==2 and bad['message']=='Changed DLL/MAP/DCU'
    return dict(bounds=bounds,full_queue=full_queue(),proofs={a['symbol']:a['proof_sha256'] for a in rows},
                changed_dll=bad['message'],**negatives)


def sample(path, tmp, ranks, expected, mode, rep):
    clock = tmp/'clock.json'
    start = perf_counter()
    report = invoke(path,'time',[str(clock),*shared.command(ranks)])
    wall = perf_counter()-start
    times = shared.read(clock)
    wanted = {r['symbol']:r['proof'] for r in expected if r['rank'] in ranks}
    trials = report['queue']['attempts']
    assert len(trials)==len(times)==len(wanted)
    assert {r['symbol']:r['proof_sha256'] for r in trials}==wanted
    size = sum(r['size'] for r in expected if r['rank'] in ranks)
    return dict(round=rep+1,mode=mode,families=len(ranks),wall=wall,first=min(times)-start,
                last=max(times)-start,attempts=len(trials),size=size,bytes_hour=3600*size/wall,
                carrier=sum(report['timings']['carrier'].values()))


def implementations(tmp):
    reference = tmp/'baseline.py'
    reference.write_bytes(subprocess.check_output(['git','show',BASE+':tools/recovery_prebind.py'],cwd=ROOT))
    return dict(before=reference, after=TOOLS/'recovery_prebind.py')


def inputs():
    return shared.read(HERE.parent/'linked-family-replay-20261119/diagnostics.json')['rows']


def confirm_pair():
    samples = []
    expected = inputs()
    with TemporaryDirectory(dir=ROOT/'.local') as directory:
        tmp = Path(directory)
        paths = implementations(tmp)
        for rep in range(5):
            for mode in (('after','before') if rep%2==0 else ('before','after')):
                samples.append(sample(paths[mode],tmp,shared.RANKS,expected,mode,rep))
    return samples


def run():
    expected = inputs()
    series = []
    profiles = {'before':[], 'after':[]}
    with TemporaryDirectory(dir=ROOT/'.local') as directory:
        tmp = Path(directory)
        paths = implementations(tmp)
        for i in range(3):
            for mode, path in paths.items():
                profiles[mode].append(invoke(path,'profile',[]))
        for rep in range(5):
            for ranks in ((26,),shared.RANKS) if rep%2==0 else (shared.RANKS,(26,)):
                for mode in (('before','after') if rep%2==0 else ('after','before')):
                    series.append(sample(paths[mode],tmp,ranks,expected,mode,rep))
            print('round',rep+1,flush=True)
        checks = controls(tmp)
    summary = []
    for n in (1,2):
        for mode in paths:
            rows = [r for r in series if r['families']==n and r['mode']==mode]
            summary.append(dict(mode=mode,families=n,**{k:median(r[k] for r in rows) for k in
                ('carrier','wall','first','last','attempts','size','bytes_hour')}))
    return dict(reference=BASE,receipt=shared.RECEIPT,forecast_sha256=shared.sha(shared.ARCHIVE),
                profiles=profiles,samples=series,summary=summary,checks=checks,confirmation=confirm_pair())


if __name__=='__main__':
    if sys.argv[1:2]==['worker']:
        worker(Path(sys.argv[2]),sys.argv[3],sys.argv[4:])
    else:
        (HERE/'results.json').write_text(json.dumps(run(),indent=2)+'\n',encoding='utf-8')
