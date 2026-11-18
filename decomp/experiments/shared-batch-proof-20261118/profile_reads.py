"""Count whole-file pathlib reads separately from uninstrumented wall-time runs."""
import argparse
from collections import Counter
import json
from pathlib import Path
import runpy
import subprocess
import sys
import tempfile

from benchmark_retry import BASELINE, CASES, HERE, ROOT, save


def observe(driver, output, args):
    counts = Counter()
    sizes = Counter()
    original_bytes, original_text = Path.read_bytes, Path.read_text
    def track(path, size):
        frame = sys._getframe(2)
        phase = 'startup_or_output'
        while frame:
            if frame.f_code.co_name=='repair':
                phase = ('final' if 'finished_body' in frame.f_locals else
                         'witness_or_body' if 'ready' in frame.f_locals else 'preparation')
                break
            frame = frame.f_back
        key = (phase,str(path.absolute()))
        counts[key] += 1
        sizes[key] += size
    def read_bytes(path):
        data = original_bytes(path)
        track(path,len(data))
        return data
    def read_text(path,*a,**kw):
        data = original_text(path,*a,**kw)
        track(path,path.stat().st_size)
        return data
    Path.read_bytes, Path.read_text = read_bytes, read_text
    sys.argv = [str(driver),*args]
    try:
        runpy.run_path(str(driver),run_name='__main__')
    except SystemExit as exc:
        if exc.code:
            raise
    finally:
        Path.read_bytes, Path.read_text = original_bytes, original_text
    result = {}
    for phase in sorted({k[0] for k in counts}):
        keys = [k for k in counts if k[0]==phase]
        result[phase] = dict(reads=sum(counts[k] for k in keys),distinct_paths=len(keys),
                             bytes=sum(sizes[k] for k in keys),top=[
            dict(file=Path(k[1]).name,reads=counts[k],bytes=sizes[k]) for k in sorted(keys,key=sizes.get,reverse=True)[:4]])
    save(output,result)


if __name__=='__main__':
    if sys.argv[1]=='--observe':
        observe(Path(sys.argv[2]),Path(sys.argv[3]),sys.argv[4:])
    else:
        p = argparse.ArgumentParser(description=__doc__)
        p.add_argument('run_id')
        p.add_argument('--receipt',required=True)
        p.add_argument('--output',required=True,type=Path)
        a = p.parse_args()
        results = {}
        with tempfile.TemporaryDirectory(dir=ROOT/'.local') as t:
            temp = Path(t)
            current = HERE/'retry.py'
            old = temp/'retry.py'
            old.write_bytes(subprocess.check_output(['git','show',BASELINE+':'+current.relative_to(ROOT).as_posix()],cwd=ROOT))
            for unit,scenario,symbol,binding in CASES:
                results[unit] = {}
                for version,driver in [('before',old),('after',current)]:
                    output = temp/'observations.json'
                    subprocess.run([sys.executable,__file__,'--observe',str(driver),str(output),a.run_id,
                                    '--receipt',a.receipt,'--scenario',scenario,'--body',symbol,'--binding',binding],
                                   check=True,cwd=ROOT,capture_output=True)
                    results[unit][version] = json.loads(output.read_bytes())
        save(a.output,results)
