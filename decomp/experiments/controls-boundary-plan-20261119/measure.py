"""Balanced four-way saved-carrier comparison, including process peak working set."""
import ctypes
from ctypes import wintypes
import hashlib
import json
from pathlib import Path
import runpy
from statistics import median
import subprocess
import sys
from tempfile import TemporaryDirectory
from time import perf_counter
from types import ModuleType

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
BASE = '5a7ed0f2'
MODES = ('base','proofs','classes','both')
SCENARIOS = {'one':(26,), 'two':(26,39), 'queue':()}


def peak_memory():
    class Counters(ctypes.Structure):
        _fields_ = [('cb',wintypes.DWORD),('faults',wintypes.DWORD)]+[
            (k,ctypes.c_size_t) for k in ('peak_ws','ws','peak_paged','paged','peak_nonpaged',
                                          'nonpaged','pagefile','peak_pagefile')]
    counts = Counters()
    counts.cb = ctypes.sizeof(counts)
    get = ctypes.windll.psapi.GetProcessMemoryInfo
    get.argtypes = [wintypes.HANDLE,ctypes.POINTER(Counters),wintypes.DWORD]
    if not get(wintypes.HANDLE(-1),ctypes.byref(counts),counts.cb):
        raise ctypes.WinError()
    return counts.peak_ws


def worker(mode,source,out,args):
    tools = ROOT/'tools'
    sys.path.insert(0,str(tools))
    mod = ModuleType('recovery_prebind')
    mod.__file__ = str(tools/'recovery_prebind.py')
    sys.modules[mod.__name__] = mod
    exec(compile(source.read_bytes(),mod.__file__,'exec'),mod.__dict__)
    if mode in ('proofs','classes'):
        setup = mod.with_boundary_inputs
        mod.with_boundary_inputs = lambda fn,wanted:setup(fn,wanted,proofs=mode=='proofs',classes=mode=='classes')
    times = []
    original = mod.Carrier.prove
    def record(c,b,pairs):
        proof = original(c,b,pairs)
        times.append(perf_counter())
        return proof
    mod.Carrier.prove = record
    from recovery import main
    code = main(args)
    out.write_text(json.dumps(dict(times=times,peak=peak_memory())))
    return code


def normalized(value):
    if isinstance(value,dict):
        return {k:normalized(v) for k,v in value.items() if k not in ('seconds','timings')}
    if isinstance(value,list):
        return [normalized(v) for v in value]
    return value


def sha(value):
    return hashlib.sha256(json.dumps(value,sort_keys=True,separators=(',',':')).encode()).hexdigest()


def run():
    bench = runpy.run_path(str(HERE.parent/'controls-proof-files-20261119/measure.py'))['bench']
    refs = json.loads((HERE.parent/'controls-proof-files-20261119/controls.json').read_bytes())['cli']
    rows,expected = bench.references()
    samples = []
    with TemporaryDirectory(dir=ROOT/'.local') as directory:
        tmp = Path(directory)
        baseline = tmp/'base.py'
        baseline.write_bytes(subprocess.check_output(['git','show',BASE+':tools/recovery_prebind.py'],cwd=ROOT))
        out = tmp/'stats.json'
        for rep in range(8):
            scenarios = list(SCENARIOS)
            for scenario in scenarios[rep%3:]+scenarios[:rep%3]:
                ranks = SCENARIOS[scenario]
                selected = [r for r in rows if not ranks or r['rank'] in ranks]
                wanted = {r['symbol']:expected[r['symbol']] for r in selected if r['symbol'] in expected}
                size = sum(r['size'] for r in selected if r['symbol'] in wanted)
                # Williams design balances position and predecessor across each four rounds.
                for offset in (0,1,3,2):
                    mode = MODES[(rep+offset)%4]
                    source = baseline if mode=='base' else ROOT/'tools/recovery_prebind.py'
                    start = perf_counter()
                    proc = subprocess.run([sys.executable,__file__,'worker',mode,str(source),str(out),
                                           *bench.shared.command(ranks)],cwd=ROOT,capture_output=True)
                    wall = perf_counter()-start
                    assert proc.returncode==(0 if ranks else 2),(proc.stderr,proc.stdout[-1000:])
                    result,stats = json.loads(proc.stdout),json.loads(out.read_bytes())
                    proofs = {a['symbol']:a['proof_sha256'] for a in result['queue']['attempts']}
                    assert proofs==wanted and len(stats['times'])==len(result['queue']['attempts'])==len(proofs)
                    assert sha(normalized(result))==refs[scenario]['plan_sha256']
                    assert result['manifest_mode']=='verified_hit' and result['source_credit']==0
                    samples.append(dict(round=rep+1,scenario=scenario,mode=mode,wall=wall,
                        first=min(stats['times'])-start,last=max(stats['times'])-start,peak_MiB=stats['peak']/2**20,
                        initial_plan=result['timings']['initial_plan'],bytes_hour=size*3600/wall))
            print('round',rep+1,flush=True)
    summary = {}
    for scenario in SCENARIOS:
        summary[scenario] = {}
        base = [s['wall'] for s in samples if (s['scenario'],s['mode'])==(scenario,'base')]
        for mode in MODES:
            group = [s for s in samples if (s['scenario'],s['mode'])==(scenario,mode)]
            summary[scenario][mode] = {k:median(r[k] for r in group) for k in
                                       ('wall','first','last','peak_MiB','initial_plan','bytes_hour')}
            summary[scenario][mode]['wins_over_base'] = sum(s['wall']<b for s,b in zip(group,base))
    return dict(base=BASE,producer=bench.shared.RECEIPT,plans=refs,proof_sha256=expected,
                samples=samples,summary=summary)


if __name__=='__main__':
    if sys.argv[1:2]==['worker']:
        sys.exit(worker(sys.argv[2],Path(sys.argv[3]),Path(sys.argv[4]),sys.argv[5:]))
    (HERE/'results.json').write_text(json.dumps(run(),indent=2)+'\n',encoding='utf-8')
