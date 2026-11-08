#!/usr/bin/env python3
"""Local phase journal and bounded discovery. Never awards source coverage."""
import argparse,datetime,hashlib,json,os,signal,subprocess,sys,time,uuid
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
if sys.flags.optimize:raise RuntimeError('Flow63 requires assertions')
PHASES=['discovery','pilot-proof','pilot-build','pilot-behavior','recover','proof','integrate','validate','cleanup']
PILOT={'pilot-proof','pilot-build','pilot-behavior'}
NOW=lambda:datetime.datetime.now(datetime.timezone.utc).isoformat()

def local_path(path):
    raw=Path(path)
    if raw.is_symlink():raise ValueError('Journal symlink refused')
    path=raw.resolve()
    common=Path(subprocess.check_output(['git','rev-parse','--git-common-dir'],cwd=ROOT,text=True).strip())
    if not common.is_absolute():common=ROOT/common
    owner=common.resolve().parent
    roots=[(ROOT/'.local').resolve(),(owner/'.local').resolve()]
    if not any(path.is_relative_to(q)for q in roots):raise ValueError('Journal must remain in ignored .local')
    nearest=path.parent
    while not nearest.exists():nearest=nearest.parent
    check_root=Path(subprocess.check_output(['git','rev-parse','--show-toplevel'],cwd=nearest,text=True).strip()).resolve()
    if not path.is_relative_to(check_root/'.local'):
        raise ValueError('Journal cannot overwrite a worktree input')
    if subprocess.run(['git','check-ignore','--quiet',str(path)],cwd=check_root).returncode:
        raise ValueError('Journal is not Git-ignored')
    path.parent.mkdir(parents=True,exist_ok=True)
    return path

def emit(path,event):
    with path.open('a',encoding='utf8',newline='\n')as out:out.write(json.dumps({'utc':NOW(),**event},sort_keys=True)+'\n')

def read_state(state_path,journal):
    state=json.loads(state_path.read_bytes())
    starts=[row for row in (json.loads(line)for line in journal.read_text(encoding='utf8').splitlines())if row.get('event')=='start']
    if not starts or any(starts[-1].get(key)!=state.get(key)for key in ['name','kind']):
        raise ValueError('Foreign/mismatched journal or state')
    if starts[-1].get('utc')!=state.get('started'):
        delta=abs((datetime.datetime.fromisoformat(starts[-1]['utc'])-datetime.datetime.fromisoformat(state['started'])).total_seconds())
        if state.get('schema')or delta>=1:raise ValueError('Journal/state start mismatch')
        # Version0 emitted its start timestamp a few microseconds after state creation.
        state['started']=starts[-1]['utc']
    state['schema']=1
    return state

def save_state(path,state):
    temporary=path.with_name(path.name+'.'+uuid.uuid4().hex+'.tmp')
    try:
        temporary.write_text(json.dumps(state,indent=2)+'\n',encoding='utf8');os.replace(temporary,path)
    finally:
        if temporary.exists():temporary.unlink()

def report(state,journal):
    rows=[json.loads(line)for line in journal.read_text(encoding='utf8').splitlines()]
    index=max(i for i,row in enumerate(rows)if row.get('event')=='start');rows=rows[index:]
    phases={};start=datetime.datetime.fromisoformat(state['started'])
    end=datetime.datetime.fromisoformat(state.get('finished',NOW()))
    for row in rows:
        if row.get('event')=='phase':
            phases[row['phase']]=phases.get(row['phase'],0)+row['seconds']
            if row.get('started'):start=min(start,datetime.datetime.fromisoformat(row['started']))
    active=None
    if not state.get('finished'):
        boundaries=[row for row in rows if row.get('event')in ('phase-start','phase')and row.get('phase')not in ('bootstrap-implementation','pilot-diagnosis')]
        if boundaries and boundaries[-1]['event']=='phase-start':
            row=boundaries[-1];active=dict(phase=row['phase'],label=row.get('label',''),seconds=(end-datetime.datetime.fromisoformat(row['utc'])).total_seconds())
    total=(end-start).total_seconds();recorded=sum(phases.values())
    return dict(phase_seconds=phases,total_seconds=total,recorded_seconds=recorded,in_progress=active,
                unattributed_seconds=max(0,total-recorded-(active['seconds']if active else 0)),
                failed_commands=sum(row.get('event')=='phase'and row.get('exit_code',0)!=0 for row in rows),
                reported_indexed_bytes=state.get('indexed_bytes',0))

def gate(state,phase):
    if state.get('kind')=='maintenance':return
    if phase in ('discovery','recover')and state.get('last_progress'):
        anchor=max(state['last_progress'],state.get('last_decision',state['last_progress']))
        if (datetime.datetime.now(datetime.timezone.utc)-datetime.datetime.fromisoformat(anchor)).total_seconds()>=3600:
            raise ValueError('One hour without growth: record a change of approach or a concrete continuation decision')
    if phase=='discovery'and state.get('dead_ends',0)>=2:
        raise ValueError('Two dead ends: record a decision returning to a productive family before more discovery')
    if phase=='recover'and not PILOT<=set(state.get('pilot',[])):
        raise ValueError('Complete pilot proof, full build and behavior commands before scaling recovery')

def stop_owned(process):
    if process.poll()is not None:return
    if os.name=='nt':
        subprocess.run(['taskkill','/PID',str(process.pid),'/T','/F'],stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL,check=True)
    else:os.killpg(process.pid,signal.SIGKILL)
    process.wait()

def execute(command,seconds=None):
    # New group; timeout terminates only the tree created for this command.
    kwargs={'start_new_session':True}if os.name!='nt'else{'creationflags':subprocess.CREATE_NEW_PROCESS_GROUP}
    process=subprocess.Popen(command,**kwargs)
    try:return process.wait(timeout=seconds),False
    except subprocess.TimeoutExpired:
        stop_owned(process);return 124,True
    except BaseException:
        stop_owned(process);raise

def run_phase(state,phase,command,claim,seconds=None,label='',runner=execute):
    gate(state,phase)
    if not command:raise ValueError('Command required')
    if phase=='discovery':
        seconds=1200 if seconds is None else seconds
        if not 0<seconds<=1200:raise ValueError('Discovery limit must be at most20 minutes')
    begin=time.perf_counter()
    args=[sys.executable,str(ROOT/'tools/recovery.py'),'run','--claim',claim,'--',*command]
    error=None
    try:code,timeout=runner(args,seconds)
    except BaseException as failure:code,timeout,error=130,False,type(failure).__name__
    event=dict(event='phase',phase=phase,label=label,seconds=time.perf_counter()-begin,exit_code=code,
               timeout=timeout,command_sha256=hashlib.sha256(json.dumps(command).encode()).hexdigest())
    if error:event['error_type']=error
    if phase in PILOT and code==0:state['pilot']=sorted(set(state.get('pilot',[]))|{phase})
    if phase=='discovery':state['dead_ends']=state.get('dead_ends',0)+1 if code else 0
    state['last_phase']=phase
    return event

def main():
    p=argparse.ArgumentParser();p.add_argument('--journal',type=Path,default=ROOT/'.local/recovery-phases.jsonl')
    sub=p.add_subparsers(dest='action',required=True)
    start=sub.add_parser('start');start.add_argument('--kind',choices=['recovery','maintenance'],default='recovery');start.add_argument('--name',required=True)
    run=sub.add_parser('run');run.add_argument('--phase',choices=PHASES,required=True);run.add_argument('--claim',required=True);run.add_argument('--seconds',type=float);run.add_argument('--label',default='');run.add_argument('command',nargs=argparse.REMAINDER)
    decision=sub.add_parser('decision');decision.add_argument('--family',required=True);decision.add_argument('--reason',required=True)
    abandon=sub.add_parser('abandon');abandon.add_argument('--label',required=True);abandon.add_argument('--reason',required=True)
    progress=sub.add_parser('progress');progress.add_argument('--indexed-bytes',type=int,required=True);progress.add_argument('--evidence',type=Path,required=True)
    sub.add_parser('status');sub.add_parser('report');sub.add_parser('finish')
    a=p.parse_args();journal=local_path(a.journal);state_path=local_path(journal.with_suffix('.state.json'))
    if a.action=='start':
        if journal.exists()or state_path.exists():
            if not journal.exists()or not state_path.exists():raise ValueError('Existing unowned journal/state refused')
            if not read_state(state_path,journal).get('finished'):raise ValueError('Task already active')
        state=dict(schema=1,kind=a.kind,name=a.name,started=NOW(),dead_ends=0,pilot=[],last_progress=NOW(),indexed_bytes=0)
        emit(journal,dict(event='start',kind=a.kind,name=a.name,utc=state['started']))
    else:
        state=read_state(state_path,journal)
        if state.get('finished'):raise ValueError('Task already finished')
        if a.action=='run':
            command=a.command[1:]if a.command[:1]==['--']else a.command
            emit(journal,dict(event='phase-start',phase=a.phase,label=a.label))
            event=run_phase(state,a.phase,command,a.claim,a.seconds,a.label);emit(journal,event)
            save_state(state_path,state);print(json.dumps(event));return event['exit_code']
        if a.action=='decision':
            state['dead_ends']=0;state['last_decision']=NOW();emit(journal,dict(event='decision',family=a.family,reason=a.reason))
        elif a.action=='abandon':
            state['dead_ends']=state.get('dead_ends',0)+1;emit(journal,dict(event='abandon',label=a.label,reason=a.reason))
        elif a.action=='progress':
            if a.indexed_bytes<state['indexed_bytes']or not a.evidence.is_file():raise ValueError('Invalid progress evidence')
            if a.indexed_bytes>state['indexed_bytes']:state['last_progress']=NOW()
            state['indexed_bytes']=a.indexed_bytes
            emit(journal,dict(event='progress',indexed_bytes=a.indexed_bytes,evidence_sha256=hashlib.sha256(a.evidence.read_bytes()).hexdigest()))
        elif a.action=='finish':state['finished']=NOW();emit(journal,dict(event='finish'))
        elif a.action=='status':
            elapsed=(datetime.datetime.now(datetime.timezone.utc)-datetime.datetime.fromisoformat(state['last_progress'])).total_seconds()
            print(json.dumps(dict(state=state,no_progress_seconds=elapsed,change_approach=state['kind']=='recovery'and elapsed>=3600)));return 0
        elif a.action=='report':print(json.dumps(report(state,journal),indent=2));return 0
    save_state(state_path,state);return 0

if __name__=='__main__':raise SystemExit(main())
