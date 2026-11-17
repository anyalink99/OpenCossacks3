"""Capture one producer invocation and its declared artifacts without changing proofs."""
import argparse
import contextlib
import datetime as dt
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import time
import uuid

from candidate_evidence import relative_file
import attempt_process
from attempt_process import execute

ROOT = Path(__file__).resolve().parents[1]


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def encoded(value):
    return (json.dumps(value, indent=2, ensure_ascii=False)+'\n').encode('utf-8')


def utc():
    return dt.datetime.now(dt.timezone.utc).isoformat()


def snapshot(path):
    """Reject a file that visibly changes while being read; absence is explicit."""
    try:
        before = path.stat()
    except FileNotFoundError:
        return None, dict(status='missing')
    raw = read_quiescent(path)
    after = path.stat()
    if (before.st_size, before.st_mtime_ns) != (after.st_size, after.st_mtime_ns) or len(raw) != after.st_size:
        raise ValueError('Artifact changed while reading')
    return raw, dict(status='captured', sha256=sha(raw), size=len(raw), mtime_ns=after.st_mtime_ns)


def read_quiescent(path):
    if os.name!='nt':return path.read_bytes()
    # Process accounting can reach zero before inherited file handles finish closing.
    # Deny concurrent writers while reading instead of racing that final cleanup.
    import ctypes as c
    from ctypes import wintypes as w
    import msvcrt
    api=c.WinDLL('kernel32',use_last_error=True)
    api.CreateFileW.argtypes=[w.LPCWSTR,w.DWORD,w.DWORD,c.c_void_p,w.DWORD,w.DWORD,w.HANDLE]
    api.CreateFileW.restype=w.HANDLE
    deadline=time.monotonic()+5
    while True:
        handle=api.CreateFileW(str(path),0x80000000,1,None,3,0x80,None)
        if handle!=c.c_void_p(-1).value:break
        error=c.get_last_error()
        if error!=32 or time.monotonic()>deadline:raise c.WinError(error)
        time.sleep(0.01)
    fd=msvcrt.open_osfhandle(handle,os.O_RDONLY|os.O_BINARY)
    with os.fdopen(fd,'rb') as stream:return stream.read()


def validate_spec(root, value):
    if value.get('schema') != 1:
        raise ValueError('Unsupported capture specification')
    seen = set()
    for group in ('inputs', 'outputs'):
        if not isinstance(value.get(group), list) or not value[group]:
            raise ValueError('Declare nonempty inputs and outputs lists')
        for item in value[group]:
            if not isinstance(item,dict) or set(item)-{'role','path','required'}:
                raise ValueError('Artifact declarations accept only role/path/required')
            name = item['path']
            relative_file(root, name)
            if name.casefold() in seen or not isinstance(item.get('role'), str) or not item['role']:
                raise ValueError('Duplicate path or missing artifact role')
            seen.add(name.casefold())
            if group == 'outputs':
                # Capture does not delete or relocate the producer's files.
                relative_file(root, name).relative_to((root/'.local').resolve())
                if name.startswith(('.local/recovery-attempts/', '.local/recovery-attempt-locks/')):
                    raise ValueError('Producer output overlaps archive storage')
    if not isinstance(value.get('compiler_context', {}), dict):
        raise ValueError('Compiler context must be a record')


@contextlib.contextmanager
def output_locks(root, items):
    """Prevent cooperating capture wrappers from sharing any declared output."""
    paths = []
    lock_root = relative_file(root, '.local/recovery-attempt-locks')
    lock_root.mkdir(parents=True, exist_ok=True)
    try:
        for item in sorted(items, key=lambda i:i['path'].casefold()):
            path = lock_root/(sha(str(relative_file(root,item['path'])).casefold().encode())+'.lock')
            with path.open('xb') as stream:
                stream.write(encoded(dict(pid=os.getpid(), output=item['path'])))
            paths.append(path)
        yield
    finally:
        for path in reversed(paths):
            path.unlink()


def capture(root, spec_path, command, timeout=None, runner=execute):
    root = Path(root).resolve()
    if not command or (timeout is not None and timeout <= 0):
        raise ValueError('Command and positive optional timeout required')
    raw_spec = relative_file(root,spec_path).read_bytes()
    spec = json.loads(raw_spec)
    validate_spec(root,spec)
    archive_root = relative_file(root,'.local/recovery-attempts')
    archive_root.mkdir(parents=True,exist_ok=True)
    with output_locks(root,spec['outputs']):
        identity = uuid.uuid4().hex
        archive = archive_root/identity
        archive.mkdir()
        objects = archive/'objects'
        objects.mkdir()
        def save(raw):
            path = objects/sha(raw)
            if not path.exists():
                with path.open('xb') as stream:
                    stream.write(raw)
            return path.relative_to(root).as_posix()
        def collect(item):
            raw, state = snapshot(relative_file(root,item['path']))
            result = dict(item, **state)
            if raw is not None:
                result['archive_path'] = save(raw)
            return result
        began = time.perf_counter()
        inputs = [collect(i) for i in spec['inputs']]
        previous = [snapshot(relative_file(root,i['path']))[1] for i in spec['outputs']]
        result = dict(schema=1, kind='recovery-attempt', id=identity, source_credit=0,
            started=utc(), command_sha256=sha(encoded(command)),
            spec=dict(path=spec_path,sha256=sha(raw_spec),archive_path=save(raw_spec)),
            wrapper_sha256=sha(Path(__file__).read_bytes()), inputs=inputs, outputs=[],
            executor_sha256=sha(Path(attempt_process.__file__).read_bytes()),python=sys.version.split()[0],
            compiler_context=spec.get('compiler_context',{}),
            limitations=['Only explicitly declared files are captured; dependency closure is not certified.',
                        'Freshness is a file observation, not independent proof of producer/body association.',
                        'No acceptance, body bounds, CFG or compiler settings are inferred from process exit.'])
        with (archive/'started.json').open('xb') as stream:
            stream.write(encoded(result))
        gaps = []
        for item in inputs:
            if item['status'] == 'missing':
                gaps.append('Input missing before invocation: '+item['path'])
        # Required inputs missing: preserve the observation but do not launch a misleading attempt.
        missing_required = any(i['status']=='missing' and i.get('required',True) for i in inputs)
        exit_code, status = 2, 'missing_inputs'
        log_path = archive/'producer.log'
        run_started = time.perf_counter()
        with log_path.open('xb') as log:
            if not missing_required:
                try:
                    exit_code, status = runner(command,root,log,timeout)
                except OSError as error:
                    status = 'launch_failed'
                    log.write((type(error).__name__+': '+str(error)+'\n').encode('utf-8'))
        producer_seconds = time.perf_counter()-run_started
        for item, old in zip(spec['outputs'], previous):
            try:
                row = collect(item)
                if row['status']=='captured':
                    changed = old.get('sha256') != row['sha256'] or old.get('mtime_ns') != row['mtime_ns']
                    row['freshness'] = ('created_or_changed_during_invocation' if changed and status not in ('missing_inputs','launch_failed')
                                        else 'unchanged_or_no_invocation')
                    if row['freshness'] == 'unchanged_or_no_invocation':
                        gaps.append('Output not established as fresh: '+item['path'])
                else:
                    gaps.append('Output missing: '+item['path'])
                row['before'] = old
            except (OSError,ValueError) as error:
                row = dict(item,status='capture_failed',error_type=type(error).__name__)
                gaps.append('Output could not be captured consistently: '+item['path'])
            result['outputs'].append(row)
        for item in inputs:
            try:
                _, after = snapshot(relative_file(root,item['path']))
                item['unchanged_after'] = item.get('sha256') == after.get('sha256') and item['status'] == after['status']
            except (OSError,ValueError):
                item['unchanged_after'] = False
            if not item['unchanged_after']:
                gaps.append('Declared input changed during invocation: '+item['path'])
        log_raw = read_quiescent(log_path)
        result.update(finished=utc(),exit_code=exit_code,process_status=status,
            producer_seconds=producer_seconds,total_seconds=time.perf_counter()-began,
            log=dict(path=log_path.relative_to(root).as_posix(),sha256=sha(log_raw),size=len(log_raw)),
            captured_object_bytes=sum(p.stat().st_size for p in objects.iterdir()),
            gaps=gaps, capture_status='partial' if gaps else 'declared_files_captured')
        with (archive/'manifest.json').open('xb') as stream:
            stream.write(encoded(result))
        return result, (archive/'manifest.json').relative_to(root).as_posix()


def read_attempt(root, path):
    root = Path(root).resolve()
    manifest_path = relative_file(root,path)
    data = json.loads(manifest_path.read_bytes())
    if data.get('schema')!=1 or data.get('kind')!='recovery-attempt' or data.get('source_credit')!=0:
        raise ValueError('Unsupported attempt manifest')
    for item in [data['spec'], data['log'], *data['inputs'], *data['outputs']]:
        name = item.get('archive_path') or (item['path'] if item is data['log'] else None)
        if not name:
            continue
        saved = relative_file(root,name)
        saved.relative_to(manifest_path.parent)
        if sha(saved.read_bytes()) != item['sha256']:
            raise ValueError('Captured artifact hash mismatch: '+name)
    return data


def record_failure(path, *, va, symbol, error, pins, compiled_va=None,
                   code=None, native=None, graph=None, native_graph=None, bindings=None):
    """Optional hook for new producers: call in their except block, then re-raise.

    Start each attempt's report fresh in the producer. Supply only evidence already
    available at the failure; this function does not bound, decode or prove bodies.
    """
    path=Path(path)
    result=json.loads(path.read_bytes()) if path.exists() else dict(pins=pins,deferred=[])
    if result.get('pins')!=pins or not isinstance(result.get('deferred'),list):
        raise ValueError('Failure report identity/shape changed')
    row=dict(va=va,symbol=symbol,error=str(error))
    if compiled_va is not None:row['compiled_va']=compiled_va
    for name,raw in [('code',code),('native',native)]:
        if raw is not None:
            if not isinstance(raw,bytes):raise ValueError('Failure body must be explicit bytes')
            row[name]=raw.hex();row['compiled_sha256' if name=='code' else 'native_sha256']=sha(raw)
    for name,value in [('graph',graph),('native_graph',native_graph),('patches',bindings)]:
        if value is not None:row[name]=value
    result['deferred'].append(row)
    path.parent.mkdir(parents=True,exist_ok=True)
    temporary=path.with_name(path.name+'.'+uuid.uuid4().hex+'.tmp')
    with temporary.open('xb') as stream:stream.write(encoded(result))
    temporary.replace(path)


def diagnose_attempt(root, manifest_path, target):
    """Use only a fresh structured report; a process failure is not a body verdict."""
    from proof_diagnostics import explain, records, va, archive_side
    data = read_attempt(root,manifest_path)
    overview = dict(manifest=manifest_path,id=data['id'],exit_code=data['exit_code'],
        process_status=data['process_status'],capture_status=data['capture_status'],
        log=data['log'],artifacts=[{k:i[k] for k in ('role','path','archive_path','status','freshness','sha256') if k in i}
                                  for i in data['inputs']+data['outputs']],gaps=data['gaps'])
    reports = [i for i in data['outputs'] if i['role']=='report' and i.get('freshness')=='created_or_changed_during_invocation']
    if len(reports)!=1:
        return dict(schema=1,source_credit=0,attempt=overview,diagnostic_status='partial',
                    gaps=['Exactly one fresh structured report is needed for per-body diagnostics.'],
                    next_fact='Inspect the captured log and artifacts; no per-body verdict inferred from exit code.')
    report_path = reports[0]['archive_path']
    report_raw = relative_file(root,report_path).read_bytes()
    report = json.loads(report_raw)
    selected = [(p,r,k) for p,r,k in records(report) if 'va' in r and va(r['va'])==target]
    if len(selected)!=1:
        return dict(schema=1,source_credit=0,attempt=overview,diagnostic_status='partial',
                    gaps=['Fresh report does not contain exactly one record for the selected VA.'],
                    next_fact='Inspect the captured report and log; no per-body failure invented.')
    pointer,row,_ = selected[0]
    pins = report.get('pins',{}) if isinstance(report,dict) else {}
    sides = {k:archive_side(row,k=='native',pins) for k in ('native','compiled')}
    artifacts = []
    for role, group in [('native_image',data['inputs']), ('compiled_image',data['outputs']), ('map',data['outputs'])]:
        matches = [i for i in group if i['role']==role and i['status']=='captured' and
                   (group is data['inputs'] or i.get('freshness')=='created_or_changed_during_invocation')]
        if len(matches)==1:
            item = matches[0]
            if role.endswith('_image'):
                side = sides[role.split('_')[0]]
                if side is None:
                    continue  # Image captured, but report supplied no body bytes/entry.
                side['module'] = dict(name=role,sha256=item['sha256'])
            artifacts.append(dict(role=role,path=item['archive_path'],sha256=item['sha256']))
    context = dict(data['compiler_context'])
    context.setdefault('unresolved',['Capture spec declares context; effective settings/dependency resolution not independently established.'])
    bundle = dict(schema=1,report_sha256=sha(report_raw),record=pointer,association='recorded',
                  sides=sides,bindings=row.get('patches',[]),artifacts=artifacts,compiler_context=context)
    result = explain(root,report_path,target,bundle_data=bundle)
    result['attempt'] = overview
    result['gaps'].extend(data['gaps'])
    if data['gaps'] and result['diagnostic_status']!='blocked':
        result['diagnostic_status']='partial'
    return result


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--repo',type=Path,default=ROOT)
    parser.add_argument('--spec',required=True)
    parser.add_argument('--timeout',type=float)
    parser.add_argument('command',nargs=argparse.REMAINDER)
    args = parser.parse_args(argv)
    command = args.command[1:] if args.command[:1]==['--'] else args.command
    result,path = capture(args.repo,args.spec,command,args.timeout)
    print(json.dumps(dict(attempt=path,exit_code=result['exit_code'],capture_status=result['capture_status'],
                          gaps=result['gaps'],source_credit=0)))
    return result['exit_code']


if __name__=='__main__':
    raise SystemExit(main())
