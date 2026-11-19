"""Paired check with just one implementation imported in each CLI process."""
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


def worker(folder, args):
    tools = ROOT/'tools'
    sys.path.insert(0, str(tools))
    for name in ('recovery_controls_witnesses', 'recovery_prebind', 'recovery_family_evidence',
                 'recovery_queue_witnesses'):
        module = ModuleType(name)
        module.__file__ = str(tools/(name+'.py'))
        sys.modules[name] = module
        exec(compile((folder/(name+'.py')).read_bytes(),module.__file__,'exec'),module.__dict__)
    from recovery import main
    return main(args)


def confirm():
    from measure import bench, prior, snapshot
    refs = json.loads((HERE/'results.json').read_bytes())['plans']
    samples = {s:{'base':[], 'both':[]} for s in refs}
    with TemporaryDirectory(dir=ROOT/'.local') as directory:
        snapshot(Path(directory))
        for i in range(6):
            scenarios = list(refs)
            for s in scenarios[i%3:]+scenarios[:i%3]:
                ranks = prior['SCENARIOS'][s]
                for mode in (('both','base') if i%2 else ('base','both')):
                    folder = directory if mode=='base' else ROOT/'tools'
                    start = perf_counter()
                    proc = subprocess.run([sys.executable,__file__,'worker',str(folder),
                                           *bench.shared.command(ranks)],cwd=ROOT,capture_output=True)
                    duration = perf_counter()-start
                    assert proc.returncode==(0 if ranks else 2),proc.stderr
                    result = json.loads(proc.stdout)
                    assert prior['sha'](prior['normalized'](result))==refs[s]['plan_sha256']
                    samples[s][mode].append(duration)
    summary = {s:dict(base=median(r['base']),both=median(r['both']),
                      wins=sum(b<a for a,b in zip(r['base'],r['both']))) for s,r in samples.items()}
    return dict(samples=samples,summary=summary)


if __name__=='__main__':
    if sys.argv[1:2]==['worker']:
        sys.exit(worker(Path(sys.argv[2]),sys.argv[3:]))
    (HERE/'confirm.json').write_text(json.dumps(confirm(),indent=2)+'\n',encoding='utf-8')
