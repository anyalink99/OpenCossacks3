"""Main mixed-build A/B: explicit component and full callback updates on owned PIDs."""
import argparse,json,math,shutil,subprocess,sys,time
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'));sys.path.insert(0,str(ROOT.parent/'native_mods/dev'))
from runtime_verify import prepare,deployment_image
from attach import find_pid_by_name
from address_link import sha
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--edited-project',type=Path,default=ROOT/'.local/camera-edit-main-20261016');ap.add_argument('--assets',type=Path,required=True,help='Full owned asset snapshot created by recovery runtime-assets');ap.add_argument('--mod-profile',choices=['none','copy'],default='none');ap.add_argument('--startup-seconds',type=float,default=12);args=ap.parse_args()
    if not 0<args.startup_seconds<=60:raise ValueError('Startup wait must be within 0..60 seconds')
    if not(args.assets/'owned-assets.json').exists():raise ValueError('Native test requires a full owned asset snapshot')
    if find_pid_by_name(b'cossacks.exe')is not None:raise RuntimeError('Existing game is outside ownership')
    scratch=ROOT/'.local'/('camera-main-native-'+str(time.time_ns()));scratch.mkdir()
    batch=scratch/'build-probe.bat';batch.write_text('@echo off\ncall "C:\\Program Files\\Microsoft Visual Studio\\2022\\Community\\VC\\Auxiliary\\Build\\vcvars32.bat"\nif errorlevel 1 exit /b 1\n'+f'cl /nologo /W4 /O2 /EHsc /LD "{OUT/"native_probe.cpp"}" /Fe:camera-probe.dll /link user32.lib\n')
    build=subprocess.run(['cmd','/c',str(batch)],cwd=scratch,capture_output=True,text=True);(scratch/'compiler.log').write_text(build.stdout+build.stderr)
    if build.returncode:raise RuntimeError(build.stdout+build.stderr)
    baseline=ROOT/'recovered/build/cossacks.exe';edited=args.edited_project/'build/cossacks.cubic.exe';evidence=args.edited_project/'build/camera-edit-report.json'
    report={'scratch':str(scratch),'probe_source_sha256':sha((OUT/'native_probe.cpp').read_bytes()),'probe_dll_sha256':sha((scratch/'camera-probe.dll').read_bytes()),
      'scope':'Owned isolated games; main mixed EXE builds. Main window-thread explicit delta and full camera callback steps. No natural game-timer or rendered-image claim. Bounded flag disabled and height restriction skipped for this deterministic callback test, then restored.', 'runs':{}}
    try:
        for name,image in [('baseline',baseline),('cubic',edited)]:
            if find_pid_by_name(b'cossacks.exe')is not None:raise RuntimeError('Another game appeared')
            package=scratch/name;prepare(image,args.assets,package,evidence if name=='cubic'else None,baseline,mod_profile=args.mod_profile)
            deploy=deployment_image(package)
            if deploy['runtime_environment']['active_mods_after']:raise ValueError('Enabled mods require a separately reviewed runtime baseline')
            run={'exe_sha256':deploy['exe_sha256']};report['runs'][name]=run;game=None
            try:
                game=subprocess.Popen([str(package/'cossacks.exe')],cwd=package);run['pid']=game.pid
                for _ in range(int(args.startup_seconds*2)):
                    if game.poll()is not None:raise RuntimeError('Game exited during startup')
                    time.sleep(.5)
                attach=subprocess.run([sys.executable,str(ROOT.parent/'native_mods/dev/attach.py'),'--pid',str(game.pid),'--dll',str(scratch/'camera-probe.dll')],capture_output=True,text=True,timeout=25)
                (scratch/(name+'-attach.log')).write_text(attach.stdout+attach.stderr)
                if attach.returncode:raise RuntimeError('Owned PID injection failed')
                path=package/'camera-probe.json'
                for _ in range(100):
                    if path.exists():break
                    if game.poll()is not None:raise RuntimeError('Game exited during probe')
                    time.sleep(.5)
                if not path.exists():raise RuntimeError('Probe timed out; no reinjection')
                data=json.loads(path.read_text(encoding='utf-8'));run['observation']=data
                assert data['pid']==game.pid and data['engine_thread']!=data['worker_thread']
                assert data['ready']==1 and data['error']==0,(name,data)
                assert data['count_before']==data['count_after'],(name,data)
                for group in ['manual','frame']:
                    samples=data[group];assert len(samples)==7
                    start=samples[0]['smooth_x'];dest=data['destination_x']
                    for i,s in enumerate(samples):
                        elapsed=min(i*.15,.6);t=elapsed/.6;factor=t*t*t if name=='cubic'else -math.cos(t*math.pi)/2+.5
                        expected=start+(dest-start)*factor
                        assert abs(s['elapsed']-elapsed)<.0001,(name,group,i,s)
                        assert abs(s['smooth_x']-expected)<.02,(name,group,i,s,expected)
                        if group=='frame':assert abs(s['transform_x']-expected)<.02,(name,group,i,s,expected)
                    assert samples[0]['moving']==1 and samples[-1]['moving']==0
                run['status']='passed';print(name,[(s['elapsed'],s['smooth_x'],s['transform_x'])for s in data['frame']],flush=True)
            finally:
                if game is not None and game.poll()is None:
                    game.terminate()
                    try:game.wait(timeout=5)
                    except subprocess.TimeoutExpired:game.kill();game.wait(timeout=5)
                run['owned_process_stopped']=game is not None and game.poll()is not None
        report['status']='passed'
    except Exception as e:report.update(status='failed',error=str(e));raise
    finally:
        (OUT/'native-runtime-report.json').write_text(json.dumps(report,indent=2)+'\n')
        artifacts=OUT/('runtime-'+str(time.time_ns()));artifacts.mkdir()
        for name in ['camera-probe.dll','compiler.log','baseline-attach.log','cubic-attach.log']:
            if(scratch/name).exists():shutil.copyfile(scratch/name,artifacts/name)
        for name in ['baseline','cubic']:
            if(scratch/name/'camera-probe.json').exists():shutil.copyfile(scratch/name/'camera-probe.json',artifacts/(name+'.json'))
        (artifacts/'report.json').write_text(json.dumps(report,indent=2)+'\n')
if __name__=='__main__':main()
