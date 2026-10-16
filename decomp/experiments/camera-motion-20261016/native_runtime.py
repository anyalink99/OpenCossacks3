"""Drive exact native updates synchronously on the window thread."""
import argparse,json,math,shutil,subprocess,sys,time
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'));sys.path.insert(0,str(ROOT.parent/'native_mods/dev'))
from runtime_verify import prepare,deployment_image
from attach import find_pid_by_name
from address_link import sha
def main():
    parser=argparse.ArgumentParser();parser.add_argument('--artifacts',type=Path);args=parser.parse_args()
    artifacts=args.artifacts or OUT/'runtime-artifacts'
    if args.artifacts and artifacts.exists():raise RuntimeError('Artifact destination must be new')
    if find_pid_by_name(b'cossacks.exe') is not None:raise RuntimeError('An existing game is outside test ownership')
    scratch=ROOT/'.local'/('camera-motion-native-'+str(time.time_ns()));scratch.mkdir()
    batch=scratch/'build-probe.bat'
    batch.write_text('@echo off\ncall "C:\\Program Files\\Microsoft Visual Studio\\2022\\Community\\VC\\Auxiliary\\Build\\vcvars32.bat"\n'
        'if errorlevel 1 exit /b 1\n'+f'cl /nologo /W4 /O2 /EHsc /LD "{OUT/"native_probe.cpp"}" /Fe:camera-probe.dll /link user32.lib\n')
    build=subprocess.run(['cmd','/c',str(batch)],cwd=scratch,capture_output=True,text=True)
    (scratch/'compiler.log').write_text(build.stdout+build.stderr)
    if build.returncode:raise RuntimeError(build.stdout+build.stderr)
    dll=scratch/'camera-probe.dll';baseline=ROOT/'game/cossacks.exe';package=scratch/'game'
    installed=Path('C:/Program Files (x86)/Steam/steamapps/common/Cossacks 3')
    prepare(baseline,installed,package,None,baseline);deployment=deployment_image(package)
    if find_pid_by_name(b'cossacks.exe') is not None:raise RuntimeError('Another game appeared; stop testing')
    report={'probe_source_sha256':sha((OUT/'native_probe.cpp').read_bytes()),'probe_dll_sha256':sha(dll.read_bytes()),
      'exe_sha256':deployment['exe_sha256'],'scratch':str(scratch),
      'scope':'Owned isolated original game. No user process or installation edits. Every engine call runs on the main window thread. Manual updates exercise the recovered component, not the renderer.'}
    game=None
    try:
        game=subprocess.Popen([str(package/'cossacks.exe')],cwd=package);report['pid']=game.pid
        for _ in range(24):
            if game.poll() is not None:raise RuntimeError('Game exited during startup')
            time.sleep(.5)
        attach=subprocess.run([sys.executable,str(ROOT.parent/'native_mods/dev/attach.py'),'--pid',str(game.pid),'--dll',str(dll)],capture_output=True,text=True,timeout=25)
        (scratch/'attach.log').write_text(attach.stdout+attach.stderr)
        if attach.returncode:raise RuntimeError('Owned PID injection failed')
        path=package/'camera-probe.json'
        for _ in range(100):
            if path.exists():break
            if game.poll() is not None:raise RuntimeError('Game exited during probe')
            time.sleep(.5)
        if not path.exists():raise RuntimeError('Window-thread probe did not complete; no reinjection')
        data=json.loads(path.read_text(encoding='utf-8'));report['observation']=data
        assert data['pid']==game.pid and data['engine_thread']!=data['worker_thread']
        assert data['ready']==1 and data['error']==0
        assert data['count_before']==data['count_after']
        assert len(data['natural'])==1 and len(data['manual'])==7
        manual=data['manual'];start=manual[0]['smooth_x'];dest=data['destination_x']
        for i,s in enumerate(manual):
            elapsed=min(i*.15,.6);expected=start+(dest-start)*(-math.cos(elapsed/.6*math.pi)/2+.5)
            assert abs(s['elapsed']-elapsed)<.0001,(i,s)
            assert abs(s['smooth_x']-expected)<.02,(i,s,expected)
        assert manual[0]['moving']==1 and manual[-1]['moving']==0
        assert abs(manual[2]['smooth_x']-(start+dest)/2)<.02
        natural=data['natural'];report['spontaneous_elapsed_advanced']=max(s['elapsed']for s in natural)>natural[0]['elapsed']+.001
        report['spontaneous_transform_advanced']=max(abs(s['transform_x']-natural[0]['transform_x'])for s in natural)>.01
        report['status']='passed'
        if not report['spontaneous_elapsed_advanced']:
            report['limitation']='Synchronous main-thread step test only. The earlier asynchronous menu attempt failed after preset-list mutation; loaded-map/rendered-frame progression remains unverified.'
        print(json.dumps({k:v for k,v in report.items()if k not in ['scope','probe_source_sha256','probe_dll_sha256','exe_sha256']}),flush=True)
    except Exception as e:
        report.update(status='failed',error=str(e));raise
    finally:
        if game is not None and game.poll() is None:
            game.terminate()
            try:game.wait(timeout=5)
            except subprocess.TimeoutExpired:game.kill();game.wait(timeout=5)
        report['owned_process_stopped']=game is not None and game.poll() is not None
        (OUT/'native-runtime-report.json').write_text(json.dumps(report,indent=2)+'\n')
        if args.artifacts or not artifacts.exists():
            artifacts.mkdir(parents=True,exist_ok=False)
            for name in ['camera-probe.dll','compiler.log','attach.log']:
                if (scratch/name).exists():shutil.copyfile(scratch/name,artifacts/name)
            if (package/'camera-probe.json').exists():shutil.copyfile(package/'camera-probe.json',artifacts/'camera-probe.json')
            (artifacts/'report.json').write_text(json.dumps(report,indent=2)+'\n')
if __name__=='__main__':main()
