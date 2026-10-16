"""A/B engine-state test in two owned, isolated game processes."""
import json
from pathlib import Path
import subprocess
import sys
import time

OUT=Path(__file__).resolve().parent
ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
sys.path.insert(0,str(ROOT.parent/'native_mods/dev'))
from runtime_verify import prepare,deployment_image
from attach import find_pid_by_name
from address_link import sha


def main():
    if find_pid_by_name(b'cossacks.exe') is not None:
        raise RuntimeError('Existing user game is outside test scope')
    scratch=ROOT/'.local'/('camera-native-'+str(time.time_ns()))
    scratch.mkdir()
    # A batch file is used solely to load the compiler environment, never for file deletion.
    batch=scratch/'build-probe.bat'
    batch.write_text('@echo off\ncall "C:\\Program Files\\Microsoft Visual Studio\\2022\\Community\\VC\\Auxiliary\\Build\\vcvars32.bat"\n'
                     'if errorlevel 1 exit /b 1\n'
                     f'cl /nologo /W4 /O2 /EHsc /LD "{OUT / "native_probe.cpp"}" /Fe:camera-probe.dll /link user32.lib\n')
    build=subprocess.run(['cmd','/c',str(batch)],cwd=scratch,capture_output=True,text=True)
    (scratch/'compiler.log').write_text(build.stdout+build.stderr)
    if build.returncode:raise RuntimeError(build.stdout+build.stderr)
    dll=scratch/'camera-probe.dll'
    installed=Path('C:/Program Files (x86)/Steam/steamapps/common/Cossacks 3')
    baseline=ROOT/'game/cossacks.exe'
    report={'probe_source_sha256':sha((OUT/'native_probe.cpp').read_bytes()),'probe_dll_sha256':sha(dll.read_bytes()),
            'scratch':str(scratch),'runs':{},'scope':'Real engine calls on window thread; synchronous state before next frame. No rendered animation or full-game equivalence claim.'}
    output=OUT/'native-runtime-report.json'
    try:
        for name,image in [('baseline',baseline),('instant',OUT/'instant-demo/cossacks.exe')]:
            if find_pid_by_name(b'cossacks.exe') is not None:raise RuntimeError('Another game started; stop testing')
            package=scratch/name
            prepare(image,installed,package,OUT/'instant-demo/report.json' if name=='instant' else None,baseline)
            deployment=deployment_image(package)
            game=None
            try:
                game=subprocess.Popen([str(package/'cossacks.exe')],cwd=package)
                run={'pid':game.pid,'exe_sha256':deployment['exe_sha256']};report['runs'][name]=run
                for _ in range(24):
                    if game.poll() is not None:raise RuntimeError(f'{name} exited during startup: {game.returncode}')
                    time.sleep(.5)
                attach=subprocess.run([sys.executable,str(ROOT.parent/'native_mods/dev/attach.py'),'--pid',str(game.pid),'--dll',str(dll)],
                                      capture_output=True,text=True,timeout=25)
                (package/'attach.log').write_text(attach.stdout+attach.stderr)
                if attach.returncode:raise RuntimeError('Owned-process probe injection failed')
                path=package/'camera-probe.json'
                for _ in range(100):
                    if path.exists():break
                    if game.poll() is not None:raise RuntimeError(f'{name} exited during probe: {game.returncode}')
                    time.sleep(.5)
                if not path.exists():raise RuntimeError('Window-thread probe did not complete; no repeat injection')
                data=json.loads(path.read_text());run['observation']=data
                print(name,json.dumps(data),flush=True)
                assert data['pid']==game.pid and data['engine_thread']!=data['worker_thread']
                assert data['error']==0 and data['ready']==1
                assert data['count_before']==data['count_after']
                assert abs(data['requested_x']-data['before_x']-128)<.01
                assert data['smoothing']==(1 if name=='baseline' else 0)
                assert data['entry_jump']==(0 if name=='baseline' else 1)
                expected=data['before_x'] if name=='baseline' else data['requested_x']
                assert abs(data['after_x']-expected)<.01
                assert data['moving']==(1 if name=='baseline' else 0)
                if name=='baseline':assert abs(data['destination_x']-data['requested_x'])<.01
                run['status']='passed'
            finally:
                if game is not None and game.poll() is None:
                    game.terminate()
                    try:game.wait(timeout=5)
                    except subprocess.TimeoutExpired:game.kill();game.wait(timeout=5)
        report['status']='passed'
    except Exception as error:
        report['status']='failed';report['error']=str(error)
        raise
    finally:
        output.write_text(json.dumps(report,indent=2)+'\n')


if __name__=='__main__':main()
