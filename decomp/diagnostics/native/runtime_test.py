"""Authorized owned-snapshot runtime harness. Never edits installed assets or attaches existing PIDs."""
import argparse
import ctypes
from ctypes import wintypes as W
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import time

ROOT=Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'decomp/toolchain/c3'))
from runtime_environment import copy_tree, inventory, configure_owned, bootstrap_owned_profile
OUT=ROOT/'.local/diagnostics-runtime-20261117'
GAME=OUT/'vanilla'
BUILD=ROOT/'.local/diagnostics-native'


def save(path,obj):path.write_bytes((json.dumps(obj,indent=2,ensure_ascii=False)+'\n').encode())
def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()


def prepare(source):
    source=source.resolve()
    assert source.is_dir() and source!=GAME.resolve() and GAME.resolve() not in source.parents
    assert source not in GAME.resolve().parents,'Snapshot must not be nested in its source'
    assert sha(source/'cossacks.exe')=='1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
    OUT.mkdir(parents=True,exist_ok=True)
    rows=copy_tree(source,GAME)
    env=configure_owned(GAME,'none')
    assert not env['active_mods_after']
    build=BUILD/'no-steam'
    evidence=json.loads((build/'static-build.json').read_bytes())
    assert evidence['patch']['steam_startup_disabled']
    assert sha(build/'cossacks-diagnostics.exe')==evidence['diagnostic_sha256']
    assert sha(build/'c3diagnostics.dll')==evidence['dll_sha256']
    shutil.copyfile(build/'cossacks-diagnostics.exe',GAME/'cossacks.exe')
    shutil.copyfile(build/'c3diagnostics.dll',GAME/'c3diagnostics.dll')
    report=dict(source=str(source),owned=str(GAME),files=rows,configuration=env,
        overrides={name:sha(GAME/name) for name in ('cossacks.exe','cossacks.ini','c3diagnostics.dll')},build=evidence)
    save(OUT/'snapshot.json',report)
    print(json.dumps(dict(copied_files=len(rows),bytes=sum(r['size'] for r in rows),snapshot=str(GAME))),flush=True)


def profile():
    b=ctypes.create_unicode_buffer(32768)
    assert ctypes.windll.shell32.SHGetFolderPathW(None,5,None,0,b)==0
    result=bootstrap_owned_profile(GAME,Path(b.value)/'cossacks/hardware.info')
    save(OUT/'profile.json',result);print(json.dumps(result))


def verify():
    r=json.loads((OUT/'snapshot.json').read_bytes())
    assert Path(r['owned']).resolve()==GAME.resolve()
    expected={row['path']:row for row in r['files']}
    actual={p.relative_to(GAME).as_posix():(p,n) for p,n,_ in inventory(GAME)}
    # First launch must have exactly the copied inventory plus the explicit diagnostic DLL.
    omitted=set(r.get('omitted',[]))
    generated={name for name in actual if (name.startswith('diagnostics-') and name.split('/')[-1] in ('journal.bin','faults.bin')) or (name.startswith('log/') and name.endswith('.log') and name not in expected)}
    assert set(actual)-generated==(set(expected)-omitted)|{'c3diagnostics.dll'},'Unexpected files in snapshot'
    for rel,(p,size) in actual.items():
        if rel in generated:continue
        if rel in r['overrides']:assert sha(p)==r['overrides'][rel]
        else:
            row=expected[rel];assert size==row['size']
            if row['sha256']:assert sha(p)==row['sha256'],rel
    profile=json.loads((OUT/'profile.json').read_bytes())
    assert sha(Path(profile['destination']))==profile['sha256']
    return r


def no_steam():
    report=json.loads((OUT/'snapshot.json').read_bytes());stash=OUT/'excluded-steam-libraries'
    root=GAME.resolve();stash.mkdir(exist_ok=False)
    removed=[]
    for path in GAME.rglob('*.dll'):
        if 'steam' not in path.name.lower():continue
        path=path.resolve();assert root in path.parents
        relative=path.relative_to(root);target=(stash/relative).resolve()
        assert stash.resolve() in target.parents and not target.exists()
        target.parent.mkdir(parents=True,exist_ok=True)
        removed.append(dict(path=relative.as_posix(),sha256=sha(path)))
        path.rename(target)
    report['omitted']=[row['path'] for row in removed]
    report['steam_libraries_excluded']=removed;save(OUT/'snapshot.json',report)
    print(json.dumps(dict(excluded=removed,installed_source_modified=False)))


def select_image(kind):
    report=json.loads((OUT/'snapshot.json').read_bytes())
    build=BUILD/'no-steam' if kind=='diagnostic-no-steam' else BUILD
    if kind!='baseline':
        evidence=json.loads((build/'static-build.json').read_bytes())
        assert sha(build/'c3diagnostics.dll')==evidence['dll_sha256']
        shutil.copyfile(build/'c3diagnostics.dll',GAME/'c3diagnostics.dll')
        report['overrides']['c3diagnostics.dll']=evidence['dll_sha256'];report['build']=evidence
    source=ROOT/'decomp/game/cossacks.exe' if kind=='baseline' else build/'cossacks-diagnostics.exe'
    expected=report['build']['baseline_sha256'] if kind=='baseline' else report['build']['diagnostic_sha256']
    assert sha(source)==expected
    shutil.copyfile(source,GAME/'cossacks.exe')
    report['overrides']['cossacks.exe']=expected;report['selected_image']=kind
    save(OUT/'snapshot.json',report)
    print(json.dumps(dict(selected=kind,sha256=expected)))


def windows(pid):
    user=ctypes.WinDLL('user32',use_last_error=True)
    callback=ctypes.WINFUNCTYPE(W.BOOL,W.HWND,W.LPARAM)
    user.GetWindowThreadProcessId.argtypes=[W.HWND,ctypes.POINTER(W.DWORD)]
    user.GetWindowTextW.argtypes=[W.HWND,W.LPWSTR,ctypes.c_int]
    user.GetClassNameW.argtypes=[W.HWND,W.LPWSTR,ctypes.c_int]
    user.IsWindowVisible.argtypes=[W.HWND]
    user.EnumWindows.argtypes=[callback,W.LPARAM]
    user.EnumChildWindows.argtypes=[W.HWND,callback,W.LPARAM]
    result=[]
    def describe(hwnd):
        text=ctypes.create_unicode_buffer(4096);kind=ctypes.create_unicode_buffer(256)
        user.GetWindowTextW(hwnd,text,len(text));user.GetClassNameW(hwnd,kind,len(kind))
        return dict(hwnd=int(hwnd),title=text.value,cls=kind.value,visible=bool(user.IsWindowVisible(hwnd)))
    @callback
    def enum(hwnd,unused):
        owner=W.DWORD();thread=user.GetWindowThreadProcessId(hwnd,ctypes.byref(owner))
        if owner.value==pid:
            row=describe(hwnd);row['thread']=thread;row['children']=[]
            @callback
            def child(ch,unused):row['children'].append(describe(ch));return True
            user.EnumChildWindows(hwnd,child,0);result.append(row)
        return True
    user.EnumWindows(enum,0)
    return result


def modules(pid):
    sys.path.insert(0,str(ROOT/'native_mods/dev'))
    from inject import kernel32, MODULEENTRY32, TH32CS_SNAPMODULE, TH32CS_SNAPMODULE32, INVALID_HANDLE
    handle=kernel32.CreateToolhelp32Snapshot(TH32CS_SNAPMODULE|TH32CS_SNAPMODULE32,pid)
    if handle==INVALID_HANDLE:return []
    result=[]
    try:
        entry=MODULEENTRY32();entry.dwSize=ctypes.sizeof(entry)
        if kernel32.Module32First(handle,ctypes.byref(entry)):
            while True:
                result.append(entry.szModule.decode('mbcs',errors='replace'))
                if not kernel32.Module32Next(handle,ctypes.byref(entry)):break
    finally:kernel32.CloseHandle(handle)
    return result


def startup(seconds):
    assert 5<=seconds<=300
    report=verify();run=OUT/('startup-'+str(time.time_ns()));run.mkdir()
    # Enumerating existing games is read-only; refuse coexistence, never stop them.
    sys.path.insert(0,str(ROOT/'native_mods/dev'))
    from attach import find_pid_by_name
    assert find_pid_by_name(b'cossacks.exe') is None,'Existing game is outside test ownership'
    environment=os.environ.copy();temp=run/'temp';temp.mkdir()
    environment.update(TEMP=str(temp),TMP=str(temp))
    process=None;result=dict(authorized_runtime=True,requested_seconds=seconds,build=report['overrides']['cossacks.exe'],steam_libraries_excluded=report.get('omitted',[]),observations=[])
    try:
        process=subprocess.Popen([str(GAME/'cossacks.exe')],cwd=GAME,env=environment)
        result['pid']=process.pid;print(json.dumps(dict(pid=process.pid,run=str(run))),flush=True)
        start=time.monotonic();deadline=start+seconds
        while time.monotonic()<deadline:
            state=dict(seconds=round(time.monotonic()-start,2),exit=process.poll(),windows=windows(process.pid),
                journals=[dict(path=str(p.parent),bytes=p.stat().st_size) for p in GAME.glob('diagnostics-'+str(process.pid)+'-*/journal.bin')])
            state['modules']=modules(process.pid) if state['exit'] is None else []
            result['observations'].append(state);save(run/'report.json',result)
            print(json.dumps(dict(seconds=state['seconds'],exit=state['exit'],windows=[{k:w[k] for k in ('cls','title','visible')} for w in state['windows'] if w['visible']],journal_bytes=sum(j['bytes'] for j in state['journals']),steam_modules=[m for m in state['modules'] if 'steam' in m.lower()]),ensure_ascii=True),flush=True)
            if state['exit'] is not None:break
            if any(w['visible'] and w['cls'] in ('#32770','TMessageForm','TExceptionDialog') for w in state['windows']):
                result['stop_reason']='Modal observed; no automatic retries';break
            time.sleep(2)
        result['exit_before_stop']=process.poll()
    finally:
        if process and process.poll() is None:
            process.terminate()
            try:process.wait(timeout=5)
            except subprocess.TimeoutExpired:process.kill();process.wait(timeout=5)
        result['owned_process_stopped']=bool(process and process.poll() is not None)
        result['final_exit']=process.returncode if process else None
        save(run/'report.json',result)
    print(json.dumps(dict(report=str(run/'report.json'),exit=result['final_exit'])),flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('action',choices=['prepare','profile','startup','no-steam','baseline','diagnostic','diagnostic-no-steam'])
    p.add_argument('--source',type=Path,default=Path('C:/cos-united/rengame'));p.add_argument('--seconds',type=int,default=30)
    a=p.parse_args()
    if a.action=='prepare':prepare(a.source)
    elif a.action=='profile':profile()
    elif a.action=='no-steam':no_steam()
    elif a.action in ('baseline','diagnostic','diagnostic-no-steam'):select_image(a.action)
    else:startup(a.seconds)
