"""Four-way IDR/lazy replay with the same ordering, clocks and oracle as the preceding trial."""
import json
import os
from pathlib import Path
import runpy
import subprocess
import sys
from tempfile import TemporaryDirectory
from time import perf_counter
from types import ModuleType

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
BASE = '8fd3f159'
prior = runpy.run_path(str(HERE.parent/'controls-boundary-plan-20261119/measure.py'))
bench = runpy.run_path(str(HERE.parent/'controls-proof-files-20261119/measure.py'))['bench']
MODES = ('base','idr','lazy','both')
MODULES = ('recovery_prebind','recovery_family_evidence','recovery_queue_witnesses','recovery_controls_witnesses')


def snapshot(folder):
    for name in MODULES:
        rel = 'tools/'+name+'.py'
        (folder/(name+'.py')).write_bytes(subprocess.check_output(['git','show',BASE+':'+rel],cwd=ROOT))


def load(name,folder,alias=None):
    module = ModuleType(alias or name)
    module.__file__ = str(ROOT/'tools'/(name+'.py'))
    sys.modules[module.__name__] = module
    exec(compile((folder/(name+'.py')).read_bytes(),module.__file__,'exec'),module.__dict__)
    return module


def implementation(mode,base):
    tools = ROOT/'tools'
    sys.path.insert(0,str(tools))
    lazy = mode in ('both','lazy')
    idr = mode in ('both','idr')
    load('recovery_controls_witnesses',base)
    baseline_pre = load('recovery_prebind',base)
    load('recovery_controls_witnesses',tools)
    current_pre = load('recovery_prebind',tools)
    pre = baseline_pre if mode=='base' else current_pre
    sys.modules['recovery_prebind'] = pre
    before = load('recovery_family_evidence',base,'legacy_family')
    after = load('recovery_family_evidence',tools,'current_family')
    family = after if lazy else before
    family.FamilyEvidence.menu_dependencies = (after if idr else before).FamilyEvidence.menu_dependencies
    sys.modules['recovery_family_evidence'] = family
    queue = load('recovery_queue_witnesses',tools if idr else base)
    return pre,family,queue


def worker(mode,out,args):
    pre,_,_ = implementation(mode,Path(os.environ['IDR_LAZY_BASELINE']))
    times = []
    prove = pre.Carrier.prove
    def record(c,b,pairs):
        proof = prove(c,b,pairs)
        times.append(perf_counter())
        return proof
    pre.Carrier.prove = record
    from recovery import main
    result = main(args)
    out.write_text(json.dumps(dict(times=times,peak=prior['peak_memory']())))
    return result


if __name__=='__main__':
    if sys.argv[1:2]==['worker']:
        sys.exit(worker(sys.argv[2],Path(sys.argv[4]),sys.argv[5:]))
    with TemporaryDirectory(dir=ROOT/'.local') as directory:
        snapshot(Path(directory))
        os.environ['IDR_LAZY_BASELINE'] = directory
        run = prior['run']
        run.__globals__.update(HERE=HERE,BASE=BASE,MODES=MODES,__file__=__file__)
        (HERE/'results.json').write_text(json.dumps(run(),indent=2)+'\n',encoding='utf-8')
