"""Injection-only runtime smoke test of an isolated mixed EXE (Windows).

Never overwrites the installed game, uses no screenshots/input/focus changes,
and only stops the process this invocation created. An edited-image smoke
result is not a full-game correctness or source-recovery verdict.
"""
import argparse
import json
import os
from pathlib import Path
import queue
import shutil
import subprocess
import sys
import threading
import time
import uuid

from fixed_image import ROOT, TARGET, digest, write_json


class NativeClient:
    def __init__(self, executable, timeout=20):
        self.timeout, self.sequence = timeout, 0
        self.lines = queue.Queue()
        self.process = subprocess.Popen([str(executable)], stdin=subprocess.PIPE,
                                        stdout=subprocess.PIPE, stderr=subprocess.DEVNULL,
                                        text=True, encoding='utf-8', bufsize=1)
        def read():
            for line in self.process.stdout:
                self.lines.put(line)
            self.lines.put(None)
        threading.Thread(target=read, daemon=True).start()

    def request(self, method, params=None):
        self.sequence += 1
        message = {'jsonrpc':'2.0','id':self.sequence,'method':method}
        if params is not None:
            message['params'] = params
        self.process.stdin.write(json.dumps(message) + '\n')
        self.process.stdin.flush()
        try:
            line = self.lines.get(timeout=self.timeout)
        except queue.Empty:
            raise RuntimeError('Native MCP response timed out; no repeated unsafe command')
        if line is None:
            raise RuntimeError('Native MCP exited')
        response = json.loads(line)
        if response.get('id') != self.sequence or 'error' in response:
            raise RuntimeError('Unexpected MCP response: ' + str(response))
        return response['result']

    def tool(self, name, arguments=None, allow_rejection=False):
        response = self.request('tools/call', {'name':name,'arguments':arguments or {}})
        content = response.get('content', [])
        if not content or content[0]['type'] != 'text':
            raise RuntimeError('Native tool returned no JSON payload')
        payload = json.loads(content[0]['text'])
        if not allow_rejection and (response.get('isError') or not payload.get('ok')):
            raise RuntimeError(str(payload))
        return payload

    def close(self):
        if self.process.poll() is None:
            self.process.terminate()
            try:
                self.process.wait(timeout=3)
            except subprocess.TimeoutExpired:
                self.process.kill()
                self.process.wait(timeout=3)


def verify_edited_image(data, evidence, baseline):
    """Reconstruct the permitted edit, rejecting unrelated executable changes."""
    import struct
    from address_link import image_bytes, load_pe
    from out_of_line import append_code_section
    if evidence.get('status')=='edited_camera_image_built':
        from camera_edit import verify_image
        return verify_image(data,evidence,baseline)
    if digest(baseline) != TARGET or evidence.get('baseline_sha256') != TARGET:
        raise ValueError('Edited runtime baseline is not pinned')
    if evidence.get('sha256') != digest(data) or evidence.get('status') != 'experimental_edited_image_built':
        raise ValueError('Edited image does not match its placement report')
    pe = load_pe(data)
    placements = evidence.get('placements') or [evidence['placement']]
    section = evidence.get('section') or placements[0]['section']
    code = image_bytes(pe, section['va'], section['code_size'])
    rebuilt, actual_section = append_code_section(baseline, code)
    if actual_section != section:
        raise ValueError('Edited section layout does not match its report')
    old = load_pe(baseline)
    ranges = []
    for entry in placements:
        va, size = entry['entry_va'], entry['old_size']
        if size < 5 or any(lo < va+size and va < hi for lo, hi in ranges):
            raise ValueError('Invalid or overlapping edited entries')
        ranges.append((va, va+size))
        offset = old.get_offset_from_rva(va-old.OPTIONAL_HEADER.ImageBase)
        target = entry.get('placed_va', section['va'])
        if not section['va'] <= target < section['va']+section['code_size']:
            raise ValueError('Entry target is outside the new section')
        thunk = b'\xe9'+struct.pack('<i', target-(va+5))+b'\x90'*(size-5)
        if thunk.hex() != entry['entry_thunk_hex']:
            raise ValueError('Entry thunk does not match its report')
        image_bytes(old, va, size)  # Require a complete backed original range.
        rebuilt[offset:offset+size] = thunk
    if bytes(rebuilt) != data:
        raise ValueError('Edited image contains changes outside the declared placement')
    return {'kind':'out_of_line_edit','baseline_sha256':TARGET,
            'placement_report':evidence,'original_equivalence_proven':False}


def deployment_image(package,require_owned_assets=False):
    from runtime_environment import verify_snapshot
    deployment=json.loads((package/'deployment.json').read_text(encoding='utf-8'))
    actual=digest((package/'cossacks.exe').read_bytes())
    if actual != deployment.get('exe_sha256'):
        raise ValueError('Runtime package EXE changed after preparation')
    if actual != TARGET and deployment.get('evidence',{}).get('kind') not in ('out_of_line_edit','camera_source_edit'):
        raise ValueError('Runtime package has no validated edited-image provenance')
    if require_owned_assets:
        environment=deployment.get('runtime_environment',{})
        if not environment.get('bulk_assets_owned') or not environment.get('bulk_asset_source') or not environment.get('asset_verification'):
            raise ValueError('Runtime package has no verified owned asset provenance')
        assets=verify_snapshot(Path(environment['bulk_asset_source']))
        if assets!=environment.get('asset_verification'):
            raise ValueError('Owned asset snapshot changed after package preparation')
    return deployment


def prepare(executable, installed, destination, evidence_path=None, baseline=None, mod_profile="copy"):
    from runtime_environment import copy_tree,configure_owned,verify_snapshot
    if os.name != 'nt':
        raise RuntimeError('Runtime probe is Windows-only')
    assets=verify_snapshot(installed)
    data=executable.read_bytes()
    evidence={'kind':'byte_exact_baseline'}
    if digest(data) != TARGET:
        if evidence_path is None or baseline is None:
            raise ValueError('Edited runtime image requires --evidence and --baseline')
        evidence=verify_edited_image(data,json.loads(evidence_path.read_text(encoding='utf-8')),baseline.read_bytes())
    if not (installed/'data').is_dir() or not (installed/'steam_api.dll').is_file():
        raise ValueError('Installed game data/DLLs not found')
    if destination.exists():
        raise ValueError('Runtime destination exists; preserve it and choose a new one')
    destination.mkdir(parents=True)
    shutil.copyfile(executable, destination/'cossacks.exe')
    for item in installed.iterdir():
        if item.is_file() and item.suffix.lower() in ('.dll','.ini','.vdf'):
            shutil.copyfile(item, destination/item.name)
        elif item.is_dir() and item.name in ('mods','scripts'):
            copy_tree(item,destination/item.name)
        elif item.is_dir() and item.name in ('data','dlcs'):
            # Scoped junctions share existing assets; no copy/delete of the
            # multi-GB installation and no recursive cleanup through junctions.
            quote = lambda text: "'" + str(text).replace("'", "''") + "'"
            command = 'New-Item -ItemType Junction -Path %s -Target %s | Out-Null' % (
                quote(destination/item.name), quote(item))
            subprocess.run(['powershell','-NoProfile','-Command',command], check=True,
                           creationflags=subprocess.CREATE_NO_WINDOW)
    environment=configure_owned(destination,mod_profile)
    config=destination/'cossacks.ini'
    if not config.is_file() or 'GameSaveDirectoryPath=cossacks-deep-owned-' not in config.read_text(encoding='utf-8-sig').replace(' ',''):
        raise ValueError('Owned runtime profile was not configured; launch refused')
    environment['bulk_assets_owned']=bool((installed/'owned-assets.json').exists())
    environment['bulk_asset_source']=str(installed.resolve())
    environment['asset_verification']=assets
    (destination/'runtime-environment.json').write_bytes((json.dumps(environment,indent=2)+'\n').encode())
    # Steam development/app identity for an owned installed title; no change
    # to Steam binaries or the installed EXE.
    (destination/'steam_appid.txt').write_text('333420\n',encoding='ascii')
    write_json(destination/'deployment.json',{'source':str(executable),'installed':str(installed),
                                            'exe_sha256':digest(data),'evidence':evidence,'runtime_environment':environment,'created_unix':time.time()})
    print('Isolated runtime package: ' + str(destination),flush=True)


def run(package, agent, duration=15, startup=12, keep_game=False):
    if os.name != 'nt':
        raise RuntimeError('Runtime probe is Windows-only')
    executable = package/'cossacks.exe'
    deployment=deployment_image(package,require_owned_assets=True)
    environment=deployment.get('runtime_environment',{})
    if not environment.get('bulk_assets_owned')or environment.get('active_mods_after'):
        raise ValueError('Runtime launch requires full owned assets and a reviewed mod-free baseline; see contributor quickstart')
    # Existing user sessions are out of scope. Do not inject an arbitrary first
    # process selected by c3agent, and do not stop it to make room for a test.
    sys.path.insert(0, str(ROOT.parent/'native_mods/dev'))
    from attach import find_pid_by_name
    if find_pid_by_name(b'cossacks.exe') is not None:
        raise RuntimeError('Another game is running; no injection/termination performed')
    report = {'schema':1,'exe_sha256':deployment['exe_sha256'],'image_kind':deployment.get('evidence',{}).get('kind'),
              'package':str(package),'started_unix':time.time(),
              'status':'starting','checks':{},'replay_tested':False,'determinism_tested':False,
              'input_method':'native MCP injection only; no screenshots, keyboard, or focus changes'}
    path, journal = package/'runtime-report.json', package/'runtime-events.jsonl'
    def save():
        write_json(path,report)
    def record(stage, payload):
        with journal.open('a',encoding='utf-8') as stream:
            stream.write(json.dumps({'time_unix':time.time(),'stage':stage,'payload':payload},ensure_ascii=False)+'\n')
        summary={k:payload[k] for k in ('ok','error','error_code','message','process_id','project_mode','game_mode','game_time') if k in payload}
        if 'forces' in payload:
            summary['own_units']=payload['forces'].get('own_units')
        if 'simulation' in payload:
            summary['simulation']={k:payload['simulation'].get(k) for k in
                                   ('cadencer_active','window_foreground','background_progress_stalled')}
        report['last_observation']={'stage':stage,**summary}
        print(stage + ': ' + json.dumps(summary,ensure_ascii=False),flush=True)
    save()
    game, client = None, None
    try:
        game = subprocess.Popen([str(executable)],cwd=package)
        report['pid'] = game.pid
        save()
        # No pre-entry injection: Delphi/FastMM must initialize normally.
        deadline=time.monotonic()+startup
        while time.monotonic()<deadline:
            if game.poll() is not None:
                raise RuntimeError('Game exited before native attachment: ' + str(game.returncode))
            time.sleep(.25)
        if find_pid_by_name(b'cossacks.exe') != game.pid:
            raise RuntimeError('The game process was replaced or another instance appeared')
        client=NativeClient(agent)
        client.request('initialize',{'protocolVersion':'2024-11-05','capabilities':{},
                                     'clientInfo':{'name':'C3DecompRuntimeProbe','version':'1'}})
        def tool(name, args=None, allow_rejection=False):
            if game.poll() is not None or find_pid_by_name(b'cossacks.exe') != game.pid:
                raise RuntimeError('Owned game process no longer available')
            payload=client.tool(name,args,allow_rejection)
            if payload.get('process_id') != game.pid:
                raise RuntimeError('MCP attached to a different PID')
            record(name,payload)
            return payload
        menu=tool('session_state',allow_rejection=True)
        if menu.get('game_mode') != 0:
            raise RuntimeError('Native state does not confirm the main menu')
        report['checks']['native_menu_state']=True
        save()
        tool('start_skirmish',{'player_country':'rus','opponent_country':'pru',
                              'ai_difficulty':'easy','map_size':'tiny','peace_time_minutes':15})
        # Do not alter the pre-map cadencer: menu/loading progress is not a
        # running match. Background control is applied only after actual units
        # confirm readiness; an unfocused loading wait can fail explicitly.
        deadline=time.monotonic()+90
        initial=None
        while time.monotonic()<deadline:
            time.sleep(2)
            # A transition briefly has project_mode=0 and no player object.
            # It is not a failed launch; do not abort the bounded readiness wait.
            state=tool('session_state',allow_rejection=True)
            if state.get('game_mode')==1 and state.get('forces',{}).get('own_units',0)>0:
                initial=state
                break
        if initial is None:
            raise RuntimeError('Map readiness was not confirmed within the bounded wait')
        report['checks']['map_loaded']=True
        report['initial_state']=initial
        save()
        # Loading initializes a new cadencer and resets pre-map control.
        tool('set_simulation_control',{'enabled':True,'speed_multiplier':2,'background_progress':True})
        deadline=time.monotonic()+duration
        samples=[]
        while time.monotonic()<deadline:
            time.sleep(2)
            samples.append(tool('simulation_status'))
        final=tool('session_state')
        report['final_state']=final
        report['checks']['simulation_progress']=bool(
            final.get('game_time',0)>initial.get('game_time',0) and
            not final.get('simulation',{}).get('background_progress_stalled') and
            all(b.get('game_time',0)>a.get('game_time',0) for a,b in zip(samples,samples[1:])) and
            final.get('simulation',{}).get('monotonic_time_ms',0)>
            initial.get('simulation',{}).get('monotonic_time_ms',0))
        if not report['checks']['simulation_progress']:
            raise RuntimeError('Native clocks did not progress; focus/minimization may be required')
        tool('set_simulation_control',{'enabled':False})
        report['status']='menu_map_smoke_passed'
    except (OSError,ValueError,RuntimeError) as error:
        report['status']='failed'
        report['error']=str(error)
        record('failure',{'error':str(error)})
    finally:
        if client:
            client.close()
        if game and game.poll() is None and not keep_game:
            game.terminate()
            try:
                game.wait(timeout=5)
            except subprocess.TimeoutExpired:
                game.kill()
                game.wait(timeout=5)
            report['owned_test_process_stopped']=True
        if game:
            report['process_exit_code']=game.poll()
        report['finished_unix']=time.time()
        save()
    print('Runtime report: ' + str(path),flush=True)
    return 0 if report['status']=='menu_map_smoke_passed' else 1


def observe(package, agent, duration=12):
    """Continue only a previous owned --keep-game test, never a user session."""
    import ctypes
    from ctypes import wintypes
    report=json.loads((package/'runtime-report.json').read_text(encoding='utf-8'))
    pid=report['pid']
    kernel=ctypes.WinDLL('kernel32',use_last_error=True)
    kernel.OpenProcess.argtypes=[wintypes.DWORD,wintypes.BOOL,wintypes.DWORD]
    kernel.OpenProcess.restype=wintypes.HANDLE
    kernel.QueryFullProcessImageNameW.argtypes=[wintypes.HANDLE,wintypes.DWORD,wintypes.LPWSTR,
                                              ctypes.POINTER(wintypes.DWORD)]
    kernel.CloseHandle.argtypes=[wintypes.HANDLE]
    handle=kernel.OpenProcess(0x1000,False,pid)
    if not handle:
        raise RuntimeError('Previous owned game is no longer available')
    try:
        name=ctypes.create_unicode_buffer(32768)
        size=wintypes.DWORD(len(name))
        if not kernel.QueryFullProcessImageNameW(handle,0,name,ctypes.byref(size)):
            raise ctypes.WinError(ctypes.get_last_error())
        if Path(name.value).resolve()!=(package/'cossacks.exe').resolve():
            raise RuntimeError('Recorded PID now belongs to another executable')
    finally:
        kernel.CloseHandle(handle)
    deployment=deployment_image(package,require_owned_assets=True)
    if report.get('owned_test_process_stopped') or report.get('exe_sha256')!=deployment['exe_sha256']:
        raise RuntimeError('Not a continuing owned image test')
    client=NativeClient(agent)
    observations=[]
    try:
        client.request('initialize',{'protocolVersion':'2024-11-05','capabilities':{},
                                     'clientInfo':{'name':'C3DecompContinueProbe','version':'1'}})
        def tool(name,args=None):
            payload=client.tool(name,args,allow_rejection=True)
            if payload.get('process_id')!=pid:
                raise RuntimeError('Native client attached to another game')
            observations.append({'time_unix':time.time(),'tool':name,'payload':payload})
            print(json.dumps({k:payload.get(k) for k in ('ok','message','game_time','game_mode','forces','simulation')},ensure_ascii=False),flush=True)
            return payload
        initial=tool('session_state')
        if not initial.get('ok') or initial.get('forces',{}).get('own_units',0)<=0:
            raise RuntimeError('Owned map is not ready')
        tool('set_simulation_control',{'enabled':True,'speed_multiplier':2,'background_progress':True})
        deadline=time.monotonic()+duration
        while time.monotonic()<deadline:
            time.sleep(2)
            final=tool('session_state')
        report['checks']['map_loaded']=True
        samples=[r['payload'] for r in observations if r['tool']=='session_state'][1:]
        report['checks']['simulation_progress']=bool(samples and final.get('game_time',0)>initial.get('game_time',0)
            and not final.get('simulation',{}).get('background_progress_stalled')
            and all(b.get('game_time',0)>a.get('game_time',0) for a,b in zip(samples,samples[1:])))
        report['initial_state'],report['final_state']=initial,final
        report['status']='menu_map_smoke_passed' if report['checks']['simulation_progress'] else 'failed'
        report['error']=None if report['checks']['simulation_progress'] else 'Map loaded but simulation clock stalled'
    finally:
        client.close()
        with (package/'runtime-events.jsonl').open('a',encoding='utf-8') as stream:
            for row in observations:
                stream.write(json.dumps(row,ensure_ascii=False)+'\n')
        report['continued_unix']=time.time()
        write_json(package/'runtime-report.json',report)
    return 0 if report['status']=='menu_map_smoke_passed' else 1


def main(args=None):
    parser=argparse.ArgumentParser(description=__doc__)
    commands=parser.add_subparsers(dest='command',required=True)
    prep=commands.add_parser('prepare')
    prep.add_argument('--executable',type=Path,default=ROOT/'.local/automation/build/cossacks.exe')
    prep.add_argument('--evidence',type=Path)
    prep.add_argument('--baseline',type=Path,default=ROOT/'recovered/build/cossacks.exe')
    prep.add_argument('--installed',type=Path,default=Path('C:/Program Files (x86)/Steam/steamapps/common/Cossacks 3'))
    prep.add_argument('--package',type=Path,default=ROOT/'.local'/('runtime-'+uuid.uuid4().hex))
    launch=commands.add_parser('run')
    launch.add_argument('--package',type=Path,required=True)
    launch.add_argument('--agent',type=Path,default=ROOT.parent/'c3ai/c3agent/server/c3agent.exe')
    launch.add_argument('--duration',type=int,default=15)
    launch.add_argument('--startup',type=int,default=12)
    launch.add_argument('--keep-game',action='store_true')
    resume=commands.add_parser('observe')
    resume.add_argument('--package',type=Path,required=True)
    resume.add_argument('--agent',type=Path,default=ROOT.parent/'c3ai/c3agent/server/c3agent.exe')
    resume.add_argument('--duration',type=int,default=12)
    opts=parser.parse_args(args)
    if opts.command=='prepare':
        prepare(opts.executable.resolve(),opts.installed.resolve(),opts.package.resolve(),
                opts.evidence.resolve() if opts.evidence else None,opts.baseline.resolve())
    elif opts.command=='observe':
        if not 1<=opts.duration<=120:
            parser.error('duration 1..120 seconds required')
        return observe(opts.package.resolve(),opts.agent.resolve(),opts.duration)
    else:
        if not 1<=opts.duration<=120 or not 5<=opts.startup<=60:
            parser.error('duration 1..120 and startup 5..60 seconds required')
        return run(opts.package.resolve(),opts.agent.resolve(),opts.duration,opts.startup,opts.keep_game)


if __name__=='__main__':
    sys.exit(main() or 0)
