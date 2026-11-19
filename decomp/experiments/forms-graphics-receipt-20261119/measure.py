"""Compare complete fresh and authenticated repeat commands on the same VCL sources."""
from collections import Counter
from contextlib import contextmanager
import json
import os
from pathlib import Path
import re
import runpy
from statistics import median
import subprocess
import sys
from tempfile import TemporaryDirectory
from time import perf_counter


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def worker(counter,argv):
    observed = []
    def audit(event,args):
        if event!='subprocess.Popen':
            return
        executable,command,cwd,_ = args
        if not executable:
            match = re.match(r'^\s*(?:"([^"]+)"|(\S+))',command)
            executable = match[1] or match[2]
        if Path(executable).name.casefold()=='dcc32.exe':
            observed.append(str(executable))
            if argv[0]=='repeat':
                raise AssertionError('Compiler launched during reuse')
    sys.addaudithook(audit)
    sys.path.insert(0,str(ROOT/'tools'))
    sys.argv = [str(ROOT/'tools/recovery.py'),'vcl-receipt',*argv]
    try:
        runpy.run_path(sys.argv[0],run_name='__main__')
    finally:
        counter.write_text(json.dumps(observed))


def command(project,mode,receipt=None,refusal=None):
    counter = project.parent/'compiler-count.json'
    args = [sys.executable,__file__,'worker',str(counter),mode,str(project)]
    if receipt:
        args.extend(['--receipt',receipt])
    start = perf_counter()
    result = subprocess.run(args,cwd=ROOT,capture_output=True)
    wall = perf_counter()-start
    launches = len(json.loads(counter.read_bytes()))
    if refusal:
        message = (result.stderr+result.stdout).decode(errors='replace')
        if not result.returncode or refusal not in message or launches:
            raise ValueError('Unexpected negative control: '+message[-1200:])
        return dict(reason=message.strip().splitlines()[-1],compiler_launches=launches)
    if result.returncode:
        raise ValueError((result.stdout+result.stderr).decode(errors='replace')[-2200:])
    record = json.loads(result.stdout)
    if mode!='init' and launches!=record['compiler_launches']:
        raise ValueError('Unexpected DCC32 process count')
    return record,wall


def git(project,*args):
    return subprocess.check_output(['git','-c','core.autocrlf=false','-c','user.name=Archive fixture',
        '-c','user.email=fixture@localhost','-c','commit.gpgsign=false',*args],cwd=project,text=True).strip()


@contextmanager
def changed(path):
    original = path.read_bytes()
    stat = path.stat()
    data = bytearray(original)
    data[len(data)//2] ^= 1
    path.write_bytes(data)
    os.utime(path,ns=(stat.st_atime_ns,stat.st_mtime_ns))
    try:
        if path.stat().st_size!=stat.st_size or path.stat().st_mtime_ns!=stat.st_mtime_ns:
            raise ValueError('Could not preserve input size/mtime')
        yield
    finally:
        path.write_bytes(original)
        os.utime(path,ns=(stat.st_atime_ns,stat.st_mtime_ns))


def run():
    with TemporaryDirectory(dir=ROOT/'.local',prefix='fg-receipt-') as temp:
        project = Path(temp)/'project'
        _,setup = command(project,'init')
        git(project,'init','-q')
        note = project/'notes.md'
        note.write_text('Before archive review\n')
        git(project,'add','--','notes.md','inputs/graphics','inputs/vcl','inputs/pascal-vcl-142','inputs/include1','inputs/include2')
        git(project,'commit','-qm','Original archived VCL source and include search')
        before = git(project,'rev-parse','HEAD')
        produced,cold = command(project,'produce')
        receipt = produced['receipt_sha256']
        archive = project/'receipts'/receipt
        selected = json.loads((archive/'selection.json').read_bytes())
        packet = json.loads((archive/'receipt.json').read_bytes())
        note.write_text('After independent archive review\n')
        git(project,'add','--','notes.md')
        git(project,'commit','-qm','Unrelated review note')
        after = git(project,'rev-parse','HEAD')
        diff = git(project,'diff','--name-only',before,after)
        assert before!=after and diff=='notes.md'
        expected = produced['proofs']
        samples = []
        for i in range(6):
            pair = {}
            for mode in (('repeat','fresh') if i%2==0 else ('fresh','repeat')):
                result,wall = command(project,mode,receipt if mode=='repeat' else None)
                assert result['proofs']==expected and len(expected)==6 and result['bytes']==504
                pair[mode] = dict(wall=wall,prepare=result['preparation_seconds'],inside=result['seconds'],
                                  compiler_launches=result['compiler_launches'],strict_trials=result['strict_trials'])
            samples.append(pair)
            print('paired round',i+1,flush=True)
        tests = {}
        lib = next(r['path'] for r in selected if r['path'].casefold()=='lib/windows.dcu')
        for path,reason in ((project/'inputs/vcl/Forms.pas','Installed source differs'),
                            (project/'inputs/graphics/Graphics.pas','Installed source differs'),
                            (project/'inputs'/lib,'Compiler dependency changed'),
                            (project/'inputs/include2/SecondTrace.inc','Compiler include changed'),
                            (project/'inputs/vcl/CONTROLS.RES','Installed source differs'),
                            (archive/'VCLProbe142.dll','Changed saved product'),
                            (archive/'VCLProbe142.map','Changed saved product'),
                            (archive/'graphics/Graphics.dcu','Changed saved product'),
                            (archive/'proofs.json','Changed saved product'),
                            (archive/'receipt.json','Untrusted saved receipt')):
            with changed(path):
                tests[path.relative_to(project).as_posix().replace(receipt,'receipt')] = command(project,'repeat',receipt,reason)
        shadow = project/'inputs/graphics/Windows.dcu'
        shadow.write_bytes((project/'inputs'/lib).read_bytes())
        try:
            tests['higher priority DCU'] = command(project,'repeat',receipt,'Unexpected search-path inputs')
        finally:
            shadow.unlink()
        restored,_ = command(project,'repeat',receipt)
        assert restored['proofs']==expected and restored['compiler_launches']==0
        medians = {mode:median(s[mode]['wall'] for s in samples) for mode in ('repeat','fresh')}
        best = sum(s['repeat']['wall']<s['fresh']['wall'] for s in samples)
        selection = dict(ordered_dependencies=selected,compiler_sha256=packet['inputs']['bin/DCC32.EXE'],
                         flags=packet['key']['flags'],counts=dict(Counter(r['kind'] for r in selected)))
        (HERE/'selection.json').write_text(json.dumps(selection,indent=2)+'\n')
        return dict(before=before,after=after,only_changed=diff,receipt_sha256=receipt,proofs=expected,
                    proved_bytes=504,source_credit=0,setup_seconds=setup,first_producer_seconds=cold,
                    samples=samples,medians=medians,repeat_pair_wins=best,substitutions=tests,restored=True)


if __name__=='__main__':
    if sys.argv[1:2]==['worker']:
        worker(Path(sys.argv[2]),sys.argv[3:])
    else:
        (HERE/'results.json').write_text(json.dumps(run(),indent=2)+'\n')
