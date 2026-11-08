"""Versioned orchestration; original verifiers and historical certificates stay intact."""
import concurrent.futures, contextlib, hashlib, importlib, io, json, os, shutil
import subprocess, sys, tarfile, time, types, uuid
from pathlib import Path

ROOT=Path(__file__).resolve().parents[3]
EXP=Path(__file__).resolve().parent
BASE='fab1b2ddee30237da6d6b3e9df327244bba51c12'
sys.path.insert(0,str(ROOT/'decomp/toolchain/c3'))
import fixed_image_cached
legacy=importlib.import_module('_c3_validation54.engine')
backend=importlib.import_module('_c3_validation54.backend')
Store=importlib.import_module('_c3_validation54.store').Store
SHA=lambda b:hashlib.sha256(b).hexdigest()
ENC=lambda d:(json.dumps(d,indent=2,sort_keys=True)+'\n').encode()
GIB=1024**3

def git(*args,root=None):
    return subprocess.check_output(['git',*args],cwd=root or ROOT)

def digest(path):
    h=hashlib.sha256()
    with Path(path).open('rb')as f:
        for b in iter(lambda:f.read(1024*1024),b''):h.update(b)
    return h.hexdigest()

def audit_adapter(script,root=ROOT):
    pins=json.loads((EXP/'adapters.json').read_bytes())
    if script not in pins:return None
    pin=pins[script]
    original=git('show',BASE+':'+script,root=root)
    if SHA(original)!=pin['sha256'] or (root/script).read_bytes()!=original:
        raise ValueError('Audited edit script changed')
    report=Path(script).parent/'edit-demo.json'
    if SHA((root/report).read_bytes())!=pin['proof_sha256']:
        raise ValueError('Audited edit proof changed')
    return pin

class WorkspaceStore:
    """Only workspace roots/locks are scoped. Authenticated artifacts stay shared."""
    def __init__(self,parent,identity,base=None):
        if len(identity)!=16 or any(c not in '0123456789abcdef'for c in identity):
            raise ValueError('Invalid workspace identity')
        self.parent=parent
        target=parent.root/'s63'/identity if base is None else Path(base)/identity[:4]
        existed=target.exists()
        # Resolve only existing paths. On Windows a first-use resolve racing
        # with directory creation can retain an extended prefix; that breaks
        # legacy asm/../include paths and D7's path buffers.
        target.mkdir(parents=True,exist_ok=True)
        self.scope=Store(target)
        if base is not None:
            routing=target/'routing.json'
            expected=dict(schema=1,identity=identity,cache_sha256=SHA(str(parent.root.resolve()).encode()))
            if routing.exists():
                if json.loads(routing.read_bytes())!=expected:raise ValueError('Workspace namespace collision/foreign cache')
            elif existed:raise ValueError('Unowned short workspace namespace')
            else:routing.write_bytes(ENC(expected))
        self.root=self.scope.root
    def lock(self,kind,key):
        return (self.scope if kind=='workspace'else self.parent).lock(kind,key)
    def __getattr__(self,name):return getattr(self.parent,name)

class WarmHistory:
    """Original authentication/preservation; missing history cannot start cold work."""
    def __init__(self,parent):self.parent=parent
    def __getattr__(self,name):return getattr(self.parent,name)
    def get(self,kind,inputs,producer):
        if kind!='history':raise ValueError('Unexpected history cache request')
        begin=time.perf_counter();key=self.parent.key(kind,inputs)
        hit=self.parent.read(self.parent.root/'entries'/kind/key,kind,key,inputs)
        if hit is None:raise RuntimeError('No authenticated warm history; explicit guarded warm-up required')
        self.parent.event(kind,'hit',time.perf_counter()-begin,key)
        result,files=hit
        return result,files,True

def history(allow_cold=False):
    if allow_cold:return legacy.history()
    parent=backend.store();backend._store=WarmHistory(parent)
    try:return legacy.history()
    finally:backend._store=parent

def adapter(script,cache):
    """Same run code, real __file__, original frozen comparison; explicit service only."""
    audit_adapter(script)
    module=legacy.load(ROOT/script,'_flow63_'+SHA(script.encode())[:16])
    if not hasattr(module,'run')or module.backend.configure is not backend.configure:
        raise ValueError('Unexpected builder service')
    original=module.run
    parent=backend.configure(cache)
    # Keep physical paths no longer than the original cache root: D7 has fixed
    # path/search buffers. Full identities in routing.json reject short collisions.
    scoped=WorkspaceStore(parent,SHA(script.encode())[:16],base=parent.root.parent/'s63')
    workspace=scoped.root/'workspaces/environment62-edit'
    if workspace.is_symlink()or (workspace.exists()and getattr(workspace.lstat(),'st_file_attributes',0)&0x400):
        raise ValueError('Linked workspace refused')
    workspace.mkdir(parents=True,exist_ok=True)
    def configure(path):
        if Path(path).resolve()!=Path(cache).resolve():raise ValueError('Cache redirection')
        backend._store=scoped
        return scoped
    service=types.SimpleNamespace(**vars(module.backend))
    service.configure=configure
    namespace=dict(original.__globals__,backend=service)
    fn=backend.clone(original,namespace)
    if fn.__code__ is not original.__code__ or original.__globals__['backend']is not module.backend:
        raise ValueError('Original run changed')
    try:
        result=fn(cache=cache)
        frozen=json.loads((Path(module.__file__).parent/'edit-demo.json').read_bytes())
        if result!=frozen:raise ValueError('Original frozen edit proof differs')
        backend.audit()
    finally:backend._store=parent
    return dict(passed=True,original_run_code_unchanged=True,
                proof_sha256=SHA(ENC(result)),workspace_identity=SHA(script.encode())[:16])

def resources(script):
    # Unknown obligations still execute, exclusively; they never earn automatic adapters.
    pins=json.loads((EXP/'resources.json').read_bytes())
    row=pins.get(script)
    if row is None:return None
    if SHA((ROOT/script).read_bytes())!=row['sha256']:return None
    return set(row['resources'])if row['resources']is not None else None

def choose(pending,running,limit,resource_fn=resources):
    if len(running)>=limit:return None
    occupied=set()
    for script in running:
        value=resource_fn(script)
        if value is None:return None
        occupied.update(value)
    for script in pending:
        value=resource_fn(script)
        if value is None:
            if not running:return script
        elif not occupied.intersection(value):return script
    return None

def preflight(storage,workers,free=None,inventory=None):
    if workers not in (1,2):raise ValueError('One or two isolated workers required')
    if inventory is None:
        rows=git('ls-tree','-r','-l','HEAD').splitlines()
        total=0
        for row in rows:
            mode,kind,blob,size=row.split(b'\t',1)[0].split()
            if mode not in (b'100644',b'100755')or kind!=b'blob':
                raise ValueError('Unsupported archive member')
            total+=int(size)+2048
    else:total=inventory
    required=max(30*GIB,8*GIB+total*(workers+1)*2+workers*2*GIB)
    available=shutil.disk_usage(storage).free if free is None else free
    if available<required:raise OSError('Insufficient space before validation: free=%d required=%d'%(available,required))
    return dict(archive_estimate_bytes=total,required_free_bytes=required,free_bytes=available,max_snapshots=workers)

def safe_remove(path,owner):
    path=Path(path);owner=Path(owner).resolve()
    if json.loads((owner/'owner.json').read_bytes()).get('purpose')!='validation-flow63':
        raise ValueError('Unowned snapshot root')
    if path.is_symlink()or path.parent.resolve()!=owner or not path.name.startswith('s-'):
        raise ValueError('Unsafe snapshot cleanup target')
    if not path.exists():return
    for p in [path,*path.rglob('*')]:
        if p.is_symlink()or getattr(p.lstat(),'st_file_attributes',0)&0x400 or not p.resolve().is_relative_to(owner):
            raise ValueError('Snapshot link/escape refused')
    shutil.rmtree(path)

class Archive:
    def __init__(self,root,head=None):
        self.root=Path(root).resolve();self.root.mkdir()
        self.head=head or git('rev-parse','HEAD').decode().strip()
        self.path=self.root/'current.tar'
        (self.root/'owner.json').write_bytes(ENC(dict(schema=1,purpose='validation-flow63',head=self.head)))
        try:
            with self.path.open('wb')as out:
                subprocess.run(['git','archive','--format=tar',self.head],cwd=ROOT,stdout=out,check=True)
        except BaseException:
            if self.path.exists():self.path.unlink()
            raise
        self.sha256=digest(self.path)
        self.size=self.path.stat().st_size
        (self.root/'owner.json').write_bytes(ENC(dict(schema=1,purpose='validation-flow63',head=self.head,archive_sha256=self.sha256)))
    def snapshot(self):
        if digest(self.path)!=self.sha256:raise ValueError('Archive changed')
        if shutil.disk_usage(self.root).free<8*GIB+self.size*2:
            raise OSError('Insufficient space before snapshot extraction')
        out=self.root/('s-'+uuid.uuid4().hex[:10]);out.mkdir()
        try:
            with tarfile.open(self.path,'r|')as archive:
                for member in archive:
                    target=out/member.name
                    if member.issym()or member.islnk()or not(member.isfile()or member.isdir())or not target.resolve().is_relative_to(out):
                        raise ValueError('Unsafe archive member')
                    archive.extract(member,out)
            if digest(self.path)!=self.sha256:raise ValueError('Archive changed during extraction')
            (out/'.local').mkdir(exist_ok=True)
            shutil.copyfile(ROOT/'.local/recovery-config.json',out/'.local/recovery-config.json')
            subprocess.run(['git','init','--quiet',str(out)],check=True)
            common=Path(git('rev-parse','--git-common-dir').decode().strip())
            if not common.is_absolute():common=ROOT/common
            (out/'.git/objects/info/alternates').write_text((common.resolve()/'objects').as_posix()+'\n',newline='\n')
            subprocess.run(['git','update-ref','refs/heads/archive',self.head],cwd=out,check=True)
            subprocess.run(['git','symbolic-ref','HEAD','refs/heads/archive'],cwd=out,check=True)
            return out
        except BaseException:
            safe_remove(out,self.root)
            raise

def worker(script,cache):
    if sys.flags.optimize:raise RuntimeError('Flow63 requires assertions')
    if audit_adapter(script):print(json.dumps(adapter(script,cache)),flush=True)
    else:raise ValueError('Unaudited worker adapter')

def verifier(script,archive,cache,logs):
    begin=time.perf_counter();out=None;log=logs/(SHA(script.encode())[:16]+'.log')
    try:
        out=archive.snapshot()
        with log.open('w',encoding='utf8')as target:
            setup=subprocess.run([sys.executable,'tools/recovery.py','setup','--skip-venv'],cwd=out,stdout=target,stderr=subprocess.STDOUT)
            if setup.returncode:raise RuntimeError('Verifier setup failed: '+script)
            # Setup rewrites its known configuration fields. Restore this supported
            # local cache setting before unchanged demos resolve cache_location().
            config=out/'.local/recovery-config.json';settings=json.loads(config.read_bytes())
            settings['validation_cache']=str(Path(cache).resolve());config.write_bytes(ENC(settings))
            args=([sys.executable,'tools/recovery_flow.py','worker','--cache',str(cache),'--script',script]
                  if audit_adapter(script)else[sys.executable,script])
            result=subprocess.run(args,cwd=out,stdout=target,stderr=subprocess.STDOUT)
        if result.returncode:raise RuntimeError('Fresh verifier failed: '+script+'; log='+log.name)
        return dict(kind='fresh',script=script,seconds=time.perf_counter()-begin,output_sha256=digest(log),exit_code=0,
                    log=log.name,isolated_snapshot=True,workspace_scoped=bool(audit_adapter(script)))
    finally:
        if out is not None:safe_remove(out,archive.root)

def check_results(selected,results):
    legacy.validate_results(selected,results)
    for row in results:
        if row['kind']=='fresh'and(row.get('exit_code')!=0 or not row.get('isolated_snapshot')or len(row.get('output_sha256',''))!=64):
            raise ValueError('Failed/unisolated/unhashed verifier result')

def audit_implementation(required=True):
    path=EXP/'inputs-sha256.json'
    if not path.exists():
        if required:raise ValueError('Freeze maintenance proof before complete validation')
        return
    for name,expected in json.loads(path.read_bytes()).items():
        source=ROOT/name
        if not source.resolve().is_relative_to(ROOT)or source.is_symlink()or digest(source)!=expected:
            raise ValueError('Flow63 implementation/input changed: '+name)

def run(cache,storage,workers=2,include=(),allow_cold=False):
    audit_implementation(required=not bool(include))
    fixed_image_cached.configure(cache)
    storage=Path(storage).resolve();storage.mkdir(parents=True,exist_ok=True)
    head=git('rev-parse','HEAD').decode().strip()
    budget=preflight(storage,workers)
    selected=legacy.plan()
    if include:
        # Pilot is explicitly partial and cannot produce a complete-validation result.
        if len(include)!=len(set(include))or not set(include)<=set(selected['additional_fresh']):raise ValueError('Unknown/duplicate pilot obligation')
        scripts=list(include)
    else:scripts=list(selected['additional_fresh'])
    adapted=[script for script in scripts if audit_adapter(script)]
    short_ids=[SHA(script.encode())[:4]for script in adapted]
    if len(short_ids)!=len(set(short_ids)):raise ValueError('Short workspace namespace collision')
    # Establish canonical existing paths sequentially before any worker starts.
    # This also catches foreign/colliding namespaces before expensive work.
    for script in adapted:
        scope=WorkspaceStore(backend.store(),SHA(script.encode())[:16],base=backend.store().root.parent/'s63')
        if len(str(scope.root))>len(str(backend.store().root)):
            raise ValueError('Use a cache directory name of at least8 characters for D7 workspace routing')
        workspace=scope.root/'workspaces/environment62-edit'
        if workspace.is_symlink()or(workspace.exists()and getattr(workspace.lstat(),'st_file_attributes',0)&0x400):raise ValueError('Linked workspace')
        workspace.mkdir(parents=True,exist_ok=True)
    begin=time.perf_counter();run_root=storage/('f63-'+uuid.uuid4().hex[:10]);logs=ROOT/'.local'/('flow63-'+run_root.name)
    logs.mkdir(parents=True)
    (logs/'status.json').write_bytes(ENC(dict(state='started',head=head,obligations=len(scripts),budget=budget)))
    results=[]
    print('flow63: authenticated history',flush=True)
    try:
        results.append(history(allow_cold))
        print('flow63: exact full EXE baseline',flush=True)
        with backend.store().lock('workspace','canonical-edit'):
            workspace=legacy.Workspace(backend.store().root/'workspaces/edit');workspace.prepare()
            project=workspace.root/'recovered'
            shutil.copytree(ROOT/'decomp/recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
            baseline=backend.build_project(project,project/'tools/nasm.exe')
        if not baseline['whole_file_byte_exact']:raise ValueError('Baseline differs')
        archive=Archive(run_root,head)
    except BaseException as error:
        (logs/'status.json').write_bytes(ENC(dict(state='failed',head=head,error_type=type(error).__name__)))
        raise
    pending=list(scripts);running={};failure=None;passed=False
    try:
        with concurrent.futures.ThreadPoolExecutor(max_workers=workers)as pool:
            while pending or running:
                if failure is None:
                    while True:
                        script=choose(pending,list(running.values()),workers)
                        if script is None:break
                        pending.remove(script)
                        print('flow63: start '+script,flush=True)
                        running[pool.submit(verifier,script,archive,Path(cache),logs)]=script
                if not running:
                    if failure:break
                    raise RuntimeError('Scheduler made no progress')
                done,_=concurrent.futures.wait(running,return_when=concurrent.futures.FIRST_COMPLETED)
                for future in done:
                    script=running.pop(future)
                    try:
                        row=future.result();results.append(row)
                        print('flow63: passed '+script,flush=True)
                        (logs/'progress.json').write_bytes(ENC(dict(head=head,completed=results,pending=pending,running=list(running.values()))))
                    except BaseException as error:
                        failure=failure or error
                if failure is not None and not running:raise failure
        if failure:raise failure
        if git('rev-parse','HEAD').decode().strip()!=head:raise ValueError('HEAD changed')
        if not include:check_results(selected,results)
        elif {q['script']for q in results if q['kind']=='fresh'}!=set(include):raise ValueError('Incomplete pilot')
        record=dict(schema=1,passed=True,complete=not bool(include),head=head,plan=selected,results=results,
                    full_EXE_sha256=baseline['sha256'],seconds=time.perf_counter()-begin,budget=budget,
                    archive_sha256=archive.sha256,snapshot_archive_creations=1,snapshots_removed=len(scripts),
                    old_checkers_unchanged=True,new_epoch_promoted=False,cache=backend.store().summary())
        (logs/'result.json').write_bytes(ENC(record));passed=True;return record
    finally:
        # Remove only this run's archive and already-owned snapshots. Keep all logs.
        for child in run_root.glob('s-*'):safe_remove(child,run_root)
        if archive.path.exists():archive.path.unlink()
        (logs/'status.json').write_bytes(ENC(dict(state='passed'if passed else'failed',head=head,complete=passed and not bool(include))))
