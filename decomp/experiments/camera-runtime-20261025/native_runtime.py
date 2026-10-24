"""Owned map/camera evidence. One bounded attempt; never alters an installed game."""
import argparse
import json
import math
import os
from pathlib import Path
import shutil
import subprocess
import sys
import time

OUT=Path(__file__).resolve().parent
ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
sys.path.insert(0,str(ROOT.parent/'native_mods/dev'))
from address_link import sha
from attach import find_pid_by_name
from runtime_verify import NativeClient,prepare,deployment_image


def check_samples(data,curve,groups=('manual','frame','natural')):
    if not(data['ready']==1 and data['error']==0):raise ValueError('Camera probe not ready: '+str(data))
    if data['engine_thread']<=0 or data['worker_thread']<=0 or data['engine_thread']==data['worker_thread']:
        raise ValueError('Camera probe did not confirm a separate engine thread')
    if data['count_before']!=data['count_after']:raise ValueError('Camera preset count was not restored')
    if data['duration_ms']!=600:raise ValueError('Unexpected camera duration')
    if 'natural' in groups:
        if not data.get('natural_idle_control_suspended') or not data.get('idle_control_restored'):
            raise ValueError('Natural scenario did not restore idle camera control')
        if (data.get('natural_bounded'),data.get('natural_skip_height'),data.get('natural_progress_enabled'))!=(0,0,1):
            raise ValueError('Natural scenario differs from the observed unbounded native camera mode')
        if abs(data['natural_destination_x']-data['before_x']-8)>.001:
            raise ValueError('Natural local destination was clamped or changed')
    for group in groups:
        samples=data[group]
        if group=='natural':
            # Free camera resumes after a transition. Preserve later samples
            # in the artifact, but assess interpolation through its first stop.
            stop=next((i for i,s in enumerate(samples) if s['moving']==0),None)
            if stop is None:raise ValueError('Natural transition never stopped')
            samples=samples[:stop+1]
        if len(samples)<7:raise ValueError('Insufficient camera samples: '+group)
        start=samples[0]['smooth_x'];destination=data['natural_destination_x'] if group=='natural' else data['destination_x']
        if not math.isfinite(destination):raise ValueError('Non-finite camera destination')
        for sample in samples:
            if not all(math.isfinite(sample[key])for key in ('elapsed','smooth_x','transform_x','ms','moving')):
                raise ValueError('Non-finite camera sample: '+group)
            if sample['ms']<0 or sample['moving']not in (0,1):raise ValueError('Invalid native camera sample state')
            if not -.0001<=sample['elapsed']<=.6001:raise ValueError('Camera elapsed time outside transition')
            t=min(max(sample['elapsed']/.6,0),1)
            factor=t*t*t if curve=='cubic' else -math.cos(t*math.pi)/2+.5
            expected=start+(destination-start)*factor
            if abs(sample['smooth_x']-expected)>.05:raise ValueError('Unexpected '+group+' smoothing curve')
            if group!='manual' and abs(sample['transform_x']-expected)>.15:
                raise ValueError('Transform differs from '+group+' smoothing')
        if not(samples[0]['moving']==1 and samples[-1]['moving']==0):
            raise ValueError('Motion start/stop was not observed: '+group)
        if abs(samples[0]['elapsed'])>.0001 or abs(samples[-1]['elapsed']-.6)>.0001:
            raise ValueError('Camera transition endpoints were not observed: '+group)
        if any(b['elapsed']+.000001<a['elapsed']for a,b in zip(samples,samples[1:])):
            raise ValueError('Camera elapsed time moved backwards: '+group)
        if group!='natural' and (data.get('explicit_delta_ms')!=100 or len(samples)!=7 or any(abs(sample['elapsed']-i*.1)>.0001 for i,sample in enumerate(samples))):
            raise ValueError('Explicit callback delta sequence differs: '+group)
    if 'natural' in groups:
        natural=data['natural']
        natural=natural[:next(i for i,s in enumerate(natural) if s['moving']==0)+1]
        if not any(0<s['elapsed']<.6 for s in natural):raise ValueError('No intermediate natural frame')
        if natural[-1]['ms']-natural[0]['ms']<600:raise ValueError('Natural samples do not span transition')
        if any(b['ms']<=a['ms']for a,b in zip(natural,natural[1:])):
            raise ValueError('Natural sample timestamps did not advance')


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--assets',type=Path,required=True)
    parser.add_argument('--baseline',type=Path,default=ROOT/'game/cossacks.exe')
    parser.add_argument('--edited-project',type=Path)
    parser.add_argument('--agent',type=Path,default=ROOT.parent/'native_mods/dist/c3agent.exe')
    parser.add_argument('--startup',type=float,default=15)
    parser.add_argument('--map-timeout',type=float,default=90)
    parser.add_argument('--diagnose-only',action='store_true')
    parser.add_argument('--hardware-info',type=Path)
    args=parser.parse_args()
    if not 5<=args.startup<=60 or not 5<=args.map_timeout<=120:parser.error('Bounded waits required')
    if find_pid_by_name(b'cossacks.exe') is not None:raise RuntimeError('Existing game is outside ownership')
    scratch=ROOT/'.local'/('camera-owned-runtime-'+str(time.time_ns()));scratch.mkdir(parents=True)
    report={'schema':1,'scratch':str(scratch),'status':'starting','runs':{},
            'scope':'Owned mod-free assets/profile/PIDs. Explicit manual/full callback checks; natural timer samples only after native map readiness. No rendered-image claim.',
            'probe_source_sha256':sha((OUT/'native_probe.cpp').read_bytes()),'agent_sha256':sha(args.agent.read_bytes())}
    batch=scratch/'build.bat'
    batch.write_text('@echo off\ncall "C:\\Program Files\\Microsoft Visual Studio\\2022\\Community\\VC\\Auxiliary\\Build\\vcvars32.bat"\nif errorlevel 1 exit /b 1\n'+f'cl /nologo /W4 /O2 /EHsc /LD "{OUT/"native_probe.cpp"}" /Fe:camera-probe.dll /link user32.lib\n')
    build=subprocess.run(['cmd','/c',str(batch)],cwd=scratch,capture_output=True,text=True)
    (scratch/'compiler.log').write_text(build.stdout+build.stderr)
    if build.returncode:raise RuntimeError('Probe compiler failed: '+build.stdout+build.stderr)
    report['probe_dll_sha256']=sha((scratch/'camera-probe.dll').read_bytes())
    guard_batch=scratch/'guard-build.bat'
    guard_batch.write_text(batch.read_text().replace('native_probe.cpp','guard_probe.cpp').replace('camera-probe.dll','guard-probe.dll'))
    guard_build=subprocess.run(['cmd','/c',str(guard_batch)],cwd=scratch,capture_output=True,text=True)
    (scratch/'guard-compiler.log').write_text(guard_build.stdout+guard_build.stderr)
    if guard_build.returncode:raise RuntimeError('Guard compiler failed: '+guard_build.stdout+guard_build.stderr)
    report['guard_probe_dll_sha256']=sha((scratch/'guard-probe.dll').read_bytes())
    artifacts=OUT/('run-'+str(time.time_ns()));artifacts.mkdir()
    images=[('baseline',args.baseline,None)]
    if args.edited_project:images.append(('cubic',args.edited_project/'build/cossacks.exe',args.edited_project/'build/camera-edit-report.json'))
    # Bridge logs and helpers are task-local; no shared trace windows or user profile.
    os.environ['C3AGENT_NO_TRACE_WINDOWS']='1'
    temp=scratch/'temp';temp.mkdir();os.environ['TEMP']=str(temp);os.environ['TMP']=str(temp)
    try:
        for name,image,evidence in images:
            if find_pid_by_name(b'cossacks.exe') is not None:raise RuntimeError('Another game appeared')
            package=scratch/name
            prepare(image,args.assets,package,evidence,args.baseline,mod_profile='none')
            # prepare just verified the source snapshot and copied owned mutable
            # files. Standalone launches recheck old packages with require_owned_assets.
            deployment=deployment_image(package)
            if deployment['runtime_environment']['active_mods_after']:raise ValueError('Enabled mods rejected')
            row={'exe_sha256':deployment['exe_sha256'],'deployment':deployment,'map_loaded':False,
                 'explicit_callback_verified':False,'natural_frames_verified':False,'rendered_output_verified':False}
            report['runs'][name]=row
            if args.hardware_info:
                from runtime_environment import bootstrap_owned_profile
                row['profile_bootstrap']=bootstrap_owned_profile(package,args.hardware_info)
            game=None;client=None
            try:
                game=subprocess.Popen([str(package/'cossacks.exe')],cwd=package);row['pid']=game.pid
                deadline=time.monotonic()+args.startup
                while time.monotonic()<deadline:
                    if game.poll() is not None:raise RuntimeError('Game exited during startup')
                    time.sleep(.25)
                guard_attach=subprocess.run([sys.executable,str(ROOT.parent/'native_mods/dev/attach.py'),'--pid',str(game.pid),'--dll',str(scratch/'guard-probe.dll')],capture_output=True,text=True,timeout=20)
                (artifacts/(name+'-guard-attach.log')).write_text(guard_attach.stdout+guard_attach.stderr)
                if guard_attach.returncode:raise RuntimeError('Owned guard diagnosis attachment failed')
                guard_file=package/'guard-probe.json';deadline=time.monotonic()+40
                while time.monotonic()<deadline and not guard_file.exists():time.sleep(.1)
                if not guard_file.exists():raise RuntimeError('Owned guard diagnosis timed out; no reinjection')
                row['guard_observation']=json.loads(guard_file.read_text())
                if row['guard_observation']['pid']!=game.pid:raise RuntimeError('Guard probe PID differs')
                client=NativeClient(args.agent,timeout=20)
                client.request('initialize',{'protocolVersion':'2024-11-05','capabilities':{},'clientInfo':{'name':'C3CameraOwnedRuntime','version':'1'}})
                def tool(method,arguments=None):
                    if game.poll() is not None or find_pid_by_name(b'cossacks.exe')!=game.pid:
                        raise RuntimeError('Owned PID is no longer the only game')
                    data=client.tool(method,arguments,allow_rejection=True)
                    if data.get('process_id')!=game.pid:raise RuntimeError('Bridge did not confirm owned PID: '+str(data))
                    row.setdefault('native_events',[]).append({'tool':method,'observation':data})
                    return data
                menu=tool('session_state')
                if args.diagnose_only:
                    row['status']='diagnosed';continue
                guard=row['guard_observation']
                if not(guard['stage']==7 and guard['fault']==0 and guard['dispatch_sent'] and
                       guard['engine_thread']>0 and guard['engine_thread']!=guard['worker_thread'] and guard['lan']==0):
                    raise RuntimeError('Native window/context or single-player readiness was not confirmed')
                if menu.get('game_mode')!=0:raise RuntimeError('Native state did not confirm menu')
                started=tool('start_skirmish',{'player_country':'rus','opponent_country':'pru','ai_difficulty':'easy','map_size':'tiny','peace_time_minutes':15})
                if not started.get('ok'):raise RuntimeError('Native skirmish start rejected')
                deadline=time.monotonic()+args.map_timeout
                while time.monotonic()<deadline:
                    time.sleep(2);state=tool('session_state')
                    if state.get('game_mode')==1 and state.get('forces',{}).get('own_units',0)>0:
                        row['map_loaded']=True;row['map_state']=state;break
                if not row['map_loaded']:raise RuntimeError('Native map readiness timed out; no retry')
                control=tool('set_simulation_control',{'enabled':True,'speed_multiplier':1,'background_progress':True})
                if not control.get('ok'):raise RuntimeError('Owned background simulation control rejected')
                # Units can exist before the first loaded-map frame. Require
                # actual advancing simulation after loading, not menu zeros.
                deadline=time.monotonic()+20;previous_time=None;steady=0
                while time.monotonic()<deadline:
                    time.sleep(.25);state=tool('session_state');game_time=state.get('game_time',0)
                    steady=steady+1 if previous_time is not None and .001<game_time-previous_time<.5 else 0
                    previous_time=game_time
                    if game_time>.75 and steady>=3:
                        row['advancing_map_state']=state;break
                if 'advancing_map_state' not in row:raise RuntimeError('Loaded map timer did not become ready; no camera injection')
                attached=subprocess.run([sys.executable,str(ROOT.parent/'native_mods/dev/attach.py'),'--pid',str(game.pid),'--dll',str(scratch/'camera-probe.dll')],capture_output=True,text=True,timeout=20)
                (artifacts/(name+'-attach.log')).write_text(attached.stdout+attached.stderr)
                if attached.returncode:raise RuntimeError('Owned camera probe attachment failed')
                probe=package/'camera-probe.json';deadline=time.monotonic()+45
                while time.monotonic()<deadline and not probe.exists():
                    if game.poll() is not None:raise RuntimeError('Owned game exited during camera probe')
                    time.sleep(.25)
                if not probe.exists():raise RuntimeError('Owned camera probe timed out; no reinjection')
                data=json.loads(probe.read_text());row['camera_observation']=data
                if data['pid']!=game.pid:raise ValueError('Camera probe PID differs')
                # Both explicit tests are checked even if the later natural assertion fails.
                check_samples(data,name,groups=('manual','frame'));row['explicit_callback_verified']=True
                check_samples(data,name);row['natural_frames_verified']=True
                row['final_state']=tool('session_state');row['status']='passed'
            finally:
                if client:client.close()
                if game and game.poll() is None:
                    game.terminate()
                    try:game.wait(timeout=5)
                    except subprocess.TimeoutExpired:game.kill();game.wait(timeout=5)
                row['owned_process_stopped']=game is not None and game.poll() is not None
                for file in list(package.glob('*.log'))+list((package/'log').glob('*.log')):
                    shutil.copyfile(file,artifacts/(name+'-'+file.name))
                if(package/'camera-probe.json').exists():shutil.copyfile(package/'camera-probe.json',artifacts/(name+'-camera.json'))
        report['status']='diagnosed' if args.diagnose_only else 'passed'
    except Exception as error:
        report.update(status='failed',error=str(error))
    finally:
        shutil.copyfile(scratch/'compiler.log',artifacts/'compiler.log')
        shutil.copyfile(scratch/'guard-compiler.log',artifacts/'guard-compiler.log')
        for source in (temp/'c3agent-runtime').glob('*.log'):
            shutil.copyfile(source,artifacts/source.name)
        for source in (temp/'c3agent-runtime').glob('*.jsonl'):
            shutil.copyfile(source,artifacts/source.name)
        for path in (artifacts/'report.json',OUT/'latest-report.json'):
            path.write_text(json.dumps(report,indent=2)+'\n')
        print(json.dumps({'status':report['status'],'error':report.get('error'),'report':str(artifacts/'report.json')},indent=2),flush=True)
    return 0 if report['status'] in ('passed','diagnosed') else 1


if __name__=='__main__':sys.exit(main())
