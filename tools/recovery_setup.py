"""Portable checkout setup and diagnostics. No account secrets are stored."""
import hashlib,importlib.metadata,json,os,platform,shutil,subprocess,sys,urllib.request,venv,zipfile,io
from pathlib import Path

RPC_REV='5b5cb7ba4666215122718ce1ac5a1299ea3db722'
RPC_URL='https://codeload.github.com/cellebrite-labs/ghidra-rpc/zip/'+RPC_REV
RPC_SHA='f06bf9dd00b9977a8cf1fdf823ead734913ded6b2a23c81d49aca81714fe48f3'
BINARY_SHA='1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
# Primary target since 27 November 2026: the official DRM-free release, the Steam image without its SteamStub `.bind`
# section. It is derived from the pinned Steam reference by the described header edits and checked by its hash.
PRIMARY='decomp/game-g/cossacks.exe'
PRIMARY_SHA='60cec73b8cb61cbf4f4d75a5f4467f9c3c31f2622c56a0a1e7b504ecf888d178'
def primary_image(root):
    import importlib.util
    spec=importlib.util.spec_from_file_location('_drm_free_reference',Path(root)/'decomp/experiments/drm-free-reference-20261127/verify.py')
    module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
    return module.strip_wrapper((Path(root)/'decomp/game/cossacks.exe').read_bytes())[0]
def sha(path):return hashlib.sha256(Path(path).read_bytes()).hexdigest()
def config_path(root):return Path(root)/'.local/recovery-config.json'
def load_config(root):
    path=config_path(root);return json.loads(path.read_text())if path.exists()else{}
def setup(root,ghidra_install=None,uv=None,reference=None,install_rpc=False,skip_venv=False,ghidra_project=None):
    root=Path(root).resolve();local=root/'.local';local.mkdir(exist_ok=True)
    from project_manifest import ensure
    ensure(root/'decomp/recovered')
    config=load_config(root)
    if not skip_venv:
        environment=local/'recovery-venv'
        if not environment.exists():venv.EnvBuilder(with_pip=True).create(environment)
        python=environment/('Scripts/python.exe'if os.name=='nt'else'bin/python')
        subprocess.run([str(python),'-m','pip','install','-r',str(root/'tools/requirements-recovery.txt')],check=True)
        config['core_python']=str(python)
    binary=root/'decomp/game/cossacks.exe';source=Path(reference)if reference else root/'decomp/recovered/build/cossacks.exe'
    if not binary.exists():
        if sha(source)!=BINARY_SHA:raise ValueError('Reference EXE does not match the pinned private snapshot')
        binary.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(source,binary)
    if sha(binary)!=BINARY_SHA:raise ValueError('Existing reference EXE changed; it was not overwritten')
    primary=root/PRIMARY
    if not primary.exists():
        image=primary_image(root)
        if hashlib.sha256(image).hexdigest()!=PRIMARY_SHA:raise ValueError('Derived DRM-free image differs from the pinned primary target')
        primary.parent.mkdir(parents=True,exist_ok=True);primary.write_bytes(image)
    if sha(primary)!=PRIMARY_SHA:raise ValueError('Existing primary DRM-free EXE changed; it was not overwritten')
    if ghidra_install:config['ghidra_install']=str(Path(ghidra_install).resolve())
    if ghidra_project:config['ghidra_project']=str(Path(ghidra_project).resolve())
    if uv:config['uv']=str(Path(uv).resolve())
    elif 'uv'not in config and shutil.which('uv'):config['uv']=shutil.which('uv')
    config.setdefault('ghidra_project',str(root/'decomp/.local/ghidra/cossacks.gpr'))
    if install_rpc:
        if not config.get('uv'):raise ValueError('Install uv or supply --uv; RPC commands always use uv from their package directory')
        destination=local/'tools/ghidra-rpc';destination.parent.mkdir(exist_ok=True)
        lock=json.loads((root/'recovery/toolchain-lock.json').read_bytes())
        if destination.exists():
            changed=[name for name,value in lock['rpc_files'].items()if name!='uv.lock'and(not(destination/name).exists()or sha(destination/name)!=value)]
            if changed:raise ValueError('Existing RPC source differs; preserved: '+str(changed))
        else:
            data=urllib.request.urlopen(RPC_URL,timeout=60).read()
            if hashlib.sha256(data).hexdigest()!=RPC_SHA:raise ValueError('Pinned RPC source archive hash changed')
            archive=zipfile.ZipFile(io.BytesIO(data));prefix=archive.namelist()[0]
            for name in archive.namelist():
                relative=name[len(prefix):]
                if not relative or name.endswith('/'):continue
                target=destination/relative;target.resolve().relative_to(destination.resolve())
                target.parent.mkdir(parents=True,exist_ok=True);target.write_bytes(archive.read(name))
        pinned=root/'tools/ghidra-rpc.uv.lock';target=destination/'uv.lock'
        if target.exists()and sha(target)!=sha(pinned):raise ValueError('Existing RPC dependency freeze differs; preserved')
        if not target.exists():shutil.copyfile(pinned,target)
        subprocess.run([config['uv'],'sync','--frozen','--python','3.14'],cwd=destination,check=True)
        config['ghidra_rpc_dir']=str(destination);config['ghidra_rpc_revision']=RPC_REV;config['ghidra_rpc_archive_sha256']=RPC_SHA
    config_path(root).write_bytes((json.dumps(config,indent=2)+'\n').encode());return config

def doctor(root):
    root=Path(root).resolve();config=load_config(root);checks=[]
    from project_manifest import ensure
    ensure(root/'decomp/recovered')
    def add(name,ready,detail,required='build'):checks.append({'check':name,'ready':bool(ready),'detail':detail,'required_for':required})
    add('platform',os.name=='nt','Native Delphi/NASM build and engine tests require Windows x64')
    add('python',sys.version_info>=(3,10),platform.python_version())
    for package,expected in [('pefile','2024.8.26'),('capstone','5.0.9'),('requests','2.34.2')]:
        try:actual=importlib.metadata.version(package)
        except importlib.metadata.PackageNotFoundError:actual=None
        add(package,actual==expected,{'actual':actual,'pinned':expected})
    project=root/'decomp/recovered';manifest=json.loads((project/'project.json').read_text(encoding='utf-8'))
    add('nasm',sha(project/'tools/nasm.exe')==manifest['nasm_sha256'],'Pinned repo-owned NASM')
    settings=manifest['pascal'];failures=[]
    for row in [settings['compiler'],*settings['libraries'],*settings.get('compiler_support',[])]:
        if isinstance(row,str):row={'path':row,'sha256':settings['compiler_sha256']}
        path=project/row['path']
        if not path.exists()or sha(path)!=row['sha256']:failures.append(row['path'])
    add('delphi_snapshot',not failures,failures or 'Pinned private compiler/DCUs/support files')
    binary=root/'decomp/game/cossacks.exe'
    add('reference_exe',binary.exists()and sha(binary)==BINARY_SHA,'Run setup to materialize the already included pinned baseline, or supply --reference-exe')
    add('primary_exe',(root/PRIMARY).exists()and sha(root/PRIMARY)==PRIMARY_SHA,'Run setup to derive the primary DRM-free target from the reference EXE')
    index=root/'decomp/reference/native_ranges.json';accepted=root/'recovery/accepted.json'
    ledger=json.loads(accepted.read_bytes())if accepted.exists()else{}
    add('accepted_ledger',ledger.get('index_sha256')==sha(index),'Versioned source-only ledger; sync before work')
    add('git',bool(shutil.which('git')),'Git identity and remote write access are required for shared claims')
    if shutil.which('git'):
        identity=all(subprocess.run(['git','config','--get',key],cwd=root,capture_output=True).returncode==0 for key in ['user.name','user.email'])
        add('git_identity',identity,'Configured author identity; write access is confirmed only by a successful remote claim/push')
    for key in ['uv','ghidra_rpc_dir','ghidra_install','ghidra_project']:
        path=Path(config[key])if config.get(key)else None
        add(key,path is not None and path.exists(),str(path)if path else'Not configured: use setup',required='analysis')
    props=Path(config.get('ghidra_install','missing'))/'Ghidra/application.properties'
    if props.exists():
        text=props.read_text(encoding='utf-8');add('ghidra_version','application.version=12.1'in text,'Tested Ghidra 12.1; JDK >=21 required',required='analysis')
    add('rpc_pin',config.get('ghidra_rpc_revision')==RPC_REV and config.get('ghidra_rpc_archive_sha256')==RPC_SHA,'Installed source must match the recorded pinned archive',required='analysis')
    lock=json.loads((root/'recovery/toolchain-lock.json').read_bytes());rpc=Path(config.get('ghidra_rpc_dir','missing'))
    changed=[name for name,value in lock['rpc_files'].items()if not(rpc/name).exists()or sha(rpc/name)!=value]
    add('rpc_source_hashes',not changed,changed or 'Pinned Python/package/lock/skill files match',required='analysis')
    java=subprocess.run(['java','-version'],capture_output=True,text=True)if shutil.which('java')else None
    import re
    version=re.search(r'version "(\d+)',java.stderr+java.stdout)if java else None
    add('java',version and int(version[1])>=21,(java.stderr+java.stdout).strip()if java else'JDK >=21 required',required='analysis')
    add('runtime_assets',False,'Runtime is separate: licensed game assets, full owned snapshot, owned mod/profile config and VS2022 x86 build tools; installed Workshop mods can break script compilation',required='runtime')
    return {'build_ready':all(r['ready']for r in checks if r['required_for']=='build'),
            'analysis_ready':all(r['ready']for r in checks if r['required_for']in ('build','analysis')),
            'checks':checks,'claim':'A ChatGPT subscription alone does not install local tools, grant Git access, or guarantee any particular model/quota.'}

def initialize_ghidra(root):
    root=Path(root).resolve();config=load_config(root)
    for key in ['uv','ghidra_rpc_dir','ghidra_install','ghidra_project']:
        if key not in config:raise ValueError('Missing setup field: '+key)
    project=Path(config['ghidra_project']);existed=project.exists()
    def call(*args):
        return subprocess.run([config['uv'],'run','--frozen','ghidra-rpc',*map(str,args),'--project',str(project)],cwd=config['ghidra_rpc_dir'],check=True,capture_output=True,text=True,encoding='utf-8')
    if existed:
        # Existing saved analysis is not reimported or reanalyzed by setup.
        state=json.loads(call('status').stdout)
        if not state.get('result',{}).get('running'):call('start','--detach','--headless','--ghidra-install-dir',config['ghidra_install'])
        return {'existing_project_preserved':True}
    project.parent.mkdir(parents=True,exist_ok=True)
    call('start','--detach','--headless','--ghidra-install-dir',config['ghidra_install'])
    call('load',root/'decomp/game/cossacks.exe','--analysis-timeout','600')
    return {'new_project_initialized':True}
