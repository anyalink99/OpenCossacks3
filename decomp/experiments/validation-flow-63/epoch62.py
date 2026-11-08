"""Separately audited, opt-in epoch62 certificate. Never imports an old run receipt."""
import copy,hashlib,json,os,subprocess,time
from pathlib import Path
import flow
BASE=flow.BASE
EXCEPTIONS={'README.md','decomp/README.md','decomp/recovered/project.json','recovery/accepted.json'}
NEW_FILES={'RECOVERY_WORKFLOW.md','tools/recovery_flow.py','tools/recovery_task.py','tools/recovery_epoch.py'}

def metadata(old_project,current_project,old_ledger,current_ledger):
    before=copy.deepcopy(old_project);after=copy.deepcopy(current_project)
    a=before.pop('pascal_layers');b=after.pop('pascal_layers')
    if before!=after or b[:len(a)]!=a:raise ValueError('Epoch62 project prefix changed')
    entries={row['va']:row for row in current_ledger['functions']}
    if len(entries)!=len(current_ledger['functions'])or any(entries.get(row['va'])!=row for row in old_ledger['functions']):raise ValueError('Epoch62 accepted interval changed')
    for key in ['binary_sha256','index_sha256','denominator']:
        if old_ledger[key]!=current_ledger[key]:raise ValueError('Epoch62 binary/index/denominator changed')
    old=old_ledger['experiment_verifiers'];current=current_ledger['experiment_verifiers']
    scripts=set(old.values())
    if any(current.get(k)!=v for k,v in old.items()):raise ValueError('Epoch62 verifier assignment removed/changed')
    if {k:v for k,v in current.items()if v in scripts}!=old:raise ValueError('New proof assigned to a historical verifier')
    if not set(old_ledger['experiments'])<=set(current_ledger['experiments']):raise ValueError('Epoch62 experiment removed')
    return sorted(scripts)

def blob(path,expected):
    if path.is_symlink()or getattr(path.lstat(),'st_file_attributes',0)&0x400:raise ValueError('Linked historical input')
    data=path.read_bytes();actual=hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()
    if actual!=expected:raise ValueError('Epoch62 immutable input changed')
    return flow.SHA(data)

def tree():
    result={}
    for row in flow.git('ls-tree','-rz',BASE).split(b'\0'):
        if not row:continue
        meta,name=row.split(b'\t',1);mode,kind,identity=meta.split()
        if mode not in (b'100644',b'100755')or kind!=b'blob':raise ValueError('Unsupported epoch62 Git entry')
        result[name.decode()]=identity.decode()
    return result

def immutable_snapshot(entries):
    parent=flow.backend.store().root/'epoch62';parent.mkdir(exist_ok=True)
    root=parent/BASE;index=parent/'snapshot.json'
    if not index.exists():
        archive=flow.Archive(root,BASE);snapshot=archive.snapshot()
        index.write_bytes(flow.ENC(dict(epoch=BASE,directory=snapshot.name)))
        archive.path.unlink()
    value=json.loads(index.read_bytes())
    if value['epoch']!=BASE or not value['directory'].startswith('s-')or Path(value['directory']).name!=value['directory']:raise ValueError('Foreign epoch62 snapshot')
    snapshot=root/value['directory']
    if snapshot.is_symlink()or not snapshot.resolve().is_relative_to(root.resolve()):raise ValueError('Linked epoch62 snapshot')
    for name,identity in entries.items():blob(snapshot/name,identity)
    return snapshot

def additions(root,entries,is_output,frozen=()):
    # New modules may append new directories. Existing source/checker directories
    # cannot gain hidden inputs or shadow modules. Tool/native contents are also
    # keyed in the original complete runtime inventory.
    directories={'.'}
    for name in entries:
        directories.update(p.as_posix()for p in Path(name).parents)
    inside=lambda rel:any(rel==prefix or rel.startswith(prefix+'/')for prefix in frozen)
    for base,dirs,names in os.walk(root):
        relative=Path(base).relative_to(root).as_posix()
        dirs[:]=[name for name in dirs if name not in {'.git','.local','__pycache__'}and ((Path(relative)/name).as_posix()in directories or inside((Path(relative)/name).as_posix()))]
        for name in names:
            path=Path(base)/name;rel=path.relative_to(root).as_posix()
            if name=='.git'or rel in entries or rel in NEW_FILES:continue
            if rel.startswith('decomp/recovered/tools/')or rel=='decomp/game/cossacks.exe':continue
            if is_output(rel):continue
            # DRC/DCU output classification is paired with an actual old source,
            # never an arbitrary extension-based exclusion.
            if path.suffix.lower()in {'.dcu','.drc'}:
                source=path.with_suffix('.pas'if path.suffix.lower()=='.dcu'else'.dpr').relative_to(root).as_posix()
                if source in entries:continue
            raise ValueError('New input/shadow file in historical directory: '+rel)

def preservation():
    flow.legacy.preservation()  # Original epoch53 checks remain mandatory.
    entries=tree();old=immutable_snapshot(entries);root=flow.ROOT
    helper=flow.legacy.load(old/'decomp/experiments/save-replay-38/archival_verify.py','_flow63_epoch62_roles')
    old_output,_=helper.generated_roles(old);current_output,_=helper.generated_roles(root);helper.role_negative(root)
    old_project=json.loads((old/'decomp/recovered/project.json').read_bytes());current_project=json.loads((root/'decomp/recovered/project.json').read_bytes())
    old_ledger=json.loads((old/'recovery/accepted.json').read_bytes());current_ledger=json.loads((root/'recovery/accepted.json').read_bytes())
    scripts=metadata(old_project,current_project,old_ledger,current_ledger);protected={}
    for name,identity in entries.items():
        if name in EXCEPTIONS:continue
        if old_output(name)!=current_output(name):raise ValueError('Historical file role changed')
        if name==helper.GENERATED_REPORT:
            if (root/name).read_bytes()!=(old/name).read_bytes():helper.generated_output(root)
        elif not old_output(name):protected[name]=blob(root/name,identity)
    frozen={'tools'}
    for name in entries:
        parts=Path(name).parts
        if parts[:2]==('decomp','experiments')and len(parts)>3:frozen.add('/'.join(parts[:3]))
    for cfg in [old_project.get('pascal',{})]+old_project['pascal_layers']:
        if not cfg:continue
        for name in [cfg.get('source_directory','pascal'),*cfg.get('unit_directories',[])]:
            if Path(name).is_absolute()or '..'in Path(name).parts:raise ValueError('Unmodelled historical source directory')
            frozen.add('decomp/recovered/'+name.replace('\\','/'))
    additions(root,entries,old_output,frozen)
    return dict(epoch=BASE,tree=flow.git('rev-parse',BASE+'^{tree}').decode().strip(),protected_files=len(protected),
                protected_digest=flow.SHA(flow.ENC(protected)),historical_scripts=scripts,
                old_source_functions=len(old_ledger['functions']))

def context():
    # Full original environment/tool/runtime inventory, plus the frozen new audit.
    manifest=flow.EXP/'inputs-sha256.json';flow.audit_implementation()
    return dict(runtime=flow.legacy.runtime(),audit_inputs=flow.digest(manifest))

def certificate(row,scripts):
    if not row.get('passed')or row.get('epoch')!=BASE or row.get('historical_scripts')!=scripts or not row.get('ledger_checked'):
        raise ValueError('Incomplete epoch62 certificate')
    projected=row.get('fresh_projection',[])
    native=json.loads((flow.ROOT/'decomp/recovered/project.json').read_bytes())['original_sha256']
    if row.get('full_EXE_sha256')!=native:raise ValueError('Epoch62 baseline changed')
    old=set(flow.legacy.epoch_ledger()['experiment_verifiers'].values())
    expected=set(scripts)-old
    if len(projected)!=len(expected)or{q['script']for q in projected}!=expected or any(q.get('kind')!='fresh'or q.get('exit_code')!=0 or not q.get('isolated_snapshot')or len(q.get('output_sha256',''))!=64 for q in projected):raise ValueError('Missing/duplicate/failed epoch62 obligation')
    if not row.get('history53_reused'):raise ValueError('Missing authenticated original history')

def execute(cache,storage,workers=2,certify=False):
    start=time.perf_counter();flow.fixed_image_cached.configure(cache)
    flow.preflight(storage,workers);before=preservation();runtime=context();store=flow.backend.store()
    key=dict(schema=1,preservation=before,context=runtime)
    identity=store.key('history62',key);hit=store.read(store.root/'entries/history62'/identity,'history62',identity,key)
    current=flow.legacy.plan();old=set(before['historical_scripts'])
    if not old<=set(current['required']):raise ValueError('Historical obligations missing')
    source=None;created=False
    if hit is None and certify:
        def produce():
            nonlocal source
            print('epoch62: explicit certification; complete current graph executes fresh after original history',flush=True)
            source=flow.run(cache,storage,workers)
            if not source['passed']or not source['complete']:raise ValueError('Partial run cannot certify an epoch')
            subprocess.run([flow.sys.executable,'tools/recovery.py','ledger','--check'],cwd=flow.ROOT,check=True,stdout=subprocess.DEVNULL)
            previous=set(flow.legacy.epoch_ledger()['experiment_verifiers'].values())
            rows=[q for q in source['results']if q['kind']=='fresh'and q['script']in old-previous]
            value=dict(schema=1,epoch=BASE,passed=True,historical_scripts=before['historical_scripts'],
                       fresh_projection=rows,history53_reused=source['results'][0]['reused'],
                       full_EXE_sha256=source['full_EXE_sha256'],ledger_checked=True)
            certificate(value,before['historical_scripts'])
            if preservation()!=before or context()!=runtime:raise ValueError('Epoch62 context changed during certification')
            return value,{'certificate.json.bin':flow.ENC(value)}
        value,files,reused=store.get('history62',key,produce)
        hit=(value,files);created=not reused
    if hit is None:
        print('epoch62: no matching certificate; full fresh graph, no implicit promotion',flush=True)
        source=flow.run(cache,storage,workers)
        reused=False
    else:
        value,files=hit;certificate(value,before['historical_scripts'])
        if json.loads(files['certificate.json.bin'])!=value:raise ValueError('Epoch62 certificate payload differs')
        reused=not created
        if reused:
            remaining=sorted(set(current['required'])-old)
            print('epoch62: authenticated reuse; fresh obligations '+str(remaining),flush=True)
            if not remaining:raise ValueError('Maintenance verifier must remain fresh')
            source=flow.run(cache,storage,workers,include=remaining)
            plan=dict(required=current['required'],historical=before['historical_scripts'],additional_fresh=remaining)
            results=[dict(kind='history',epoch=BASE,reused=True)]+[q for q in source['results']if q['kind']=='fresh']
            flow.check_results(plan,results)
    if preservation()!=before or context()!=runtime:raise ValueError('Epoch62 source/runtime context changed')
    if not source['passed']or source['head']!=flow.git('rev-parse','HEAD').decode().strip():raise ValueError('Execution changed/failed')
    return dict(schema=1,passed=True,complete=True,head=source['head'],epoch62_reused=reused,
                epoch62_certified=created,historical_verifiers=len(old)if reused else len(current['historical']),
                fresh_obligations=[q['script']for q in source['results']if q['kind']=='fresh'],
                full_EXE_sha256=source['full_EXE_sha256'],seconds=time.perf_counter()-start,
                source_execution=source,old_checkers_unchanged=True)
