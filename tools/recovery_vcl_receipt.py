"""Produce or consume a trusted receipt for the six historical Forms/Graphics bodies."""
import argparse
from contextlib import contextmanager
from hashlib import sha256
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
from importlib.util import module_from_spec, spec_from_file_location
from tempfile import TemporaryDirectory
from time import perf_counter


ROOT = Path(__file__).resolve().parents[1]
D = ROOT/'decomp'
SHARED = D/'experiments/shared-batch-proof-20261118'
UNIT = 'pascal-vcl-142'
ENTRY = 'VCLProbe142'
SOURCE = D/'recovered'/UNIT
TOOLCHAIN = D/'recovered/tools/Delphi7'
INCLUDE_ONE = b'{$DEFINE VCL_TRACE_FIRST}\r\n'
INCLUDE_TWO = b'{$IFNDEF VCL_TRACE_FIRST}{$MESSAGE ERROR \'missing first include\'}{$ENDIF}\r\n'
FLAGS = ['-B','-Q','-GD','-Ebuild','-Nbuild','-U../graphics;../vcl;../../inputs/lib',
         '-I../include1;../include2','-R../graphics;../vcl','-$O+','-$R-','-$Q-','-$B-','-$C-',
         '--depends',ENTRY+'.dpr']
sys.path.insert(0,str(SHARED))
import run as shared


def fingerprint(value):
    return sha256(json.dumps(value,sort_keys=True,separators=(',',':')).encode()).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def directory_files(root):
    if not root.is_dir():
        raise ValueError('Missing search root: '+str(root))
    files = {}
    def fail(exc):
        raise exc
    for base, dirs, names in os.walk(root,onerror=fail):
        for name in [*dirs,*names]:
            path = Path(base)/name
            if path.resolve()!=path.absolute():
                raise ValueError('Linked search input: '+str(path))
        for name in names:
            path = Path(base)/name
            files[path.relative_to(root).as_posix()] = shared.digest(path)
    return files


def compiler_env():
    windows = os.environ['SystemRoot']
    return {'SystemRoot':windows,'WINDIR':windows,'PATH':str(Path(windows)/'System32')}


def init(project):
    project.mkdir(parents=True,exist_ok=False)
    destination = project/'inputs'
    for name in (UNIT,'vcl','graphics','include1','include2'):
        (destination/name).mkdir(parents=True)
    for name in ('bin','lib'):
        shutil.copytree(TOOLCHAIN/name,destination/name)
    spec = shared.read(shared.RECIPE)
    oracles = shared.check_pins(spec)
    sources = oracles['Forms']['sources']
    if sources!=oracles['Graphics']['sources']:
        raise ValueError('Forms/Graphics source inventories disagree')
    for rel,pin in sources.items():
        src = D/'recovered'/rel
        raw = src.read_bytes()
        if sha256(raw).hexdigest()!=pin:
            raise ValueError('Changed installed source: '+rel)
        name = src.name
        if src.suffix.lower()=='.dpr':
            # Keep all original lines and procedure order. Compile-time include witnesses exercise
            # Delphi's include search without affecting any of the proved Pascal routines.
            first,sep,rest = raw.partition(b'\n')
            if not sep or b'library VCLProbe142;' not in first:
                raise ValueError('Unexpected carrier header')
            raw = first+sep+b'{$I FirstTrace.inc}{$I SecondTrace.inc}\r\n'+rest
            folder = UNIT
        else:
            folder = 'graphics' if name.casefold()=='graphics.pas' else 'vcl'
        (destination/folder/name).write_bytes(raw)
    (destination/'include1/FirstTrace.inc').write_bytes(INCLUDE_ONE)
    (destination/'include2/SecondTrace.inc').write_bytes(INCLUDE_TWO)


@contextmanager
def empty_work(project):
    work = project/'work'
    if work.resolve()!=project.resolve()/'work':
        raise ValueError('Unexpected compiler work path')
    work.mkdir()  # refuses an unfinished or concurrent producer
    try:
        for name in (UNIT,'graphics','vcl','include1','include2'):
            shutil.copytree(project/'inputs'/name,work/name)
        (work/UNIT/'build').mkdir()
        yield work
    finally:
        if work.resolve()!=project.resolve()/'work':
            raise ValueError('Compiler work path changed')
        shutil.rmtree(work)


def compile_carrier(project,work):
    cwd = work/UNIT
    command = [str(project/'inputs/bin/DCC32.EXE'),*FLAGS]
    result = subprocess.run(command,cwd=cwd,env=compiler_env(),capture_output=True,timeout=90)
    if result.returncode:
        raise ValueError(result.stdout.decode('latin1')+result.stderr.decode('latin1'))
    return (cwd/(ENTRY+'.d')).read_text(encoding='latin1')


def selection(project,work,trace,inputs):
    cwd = work/UNIT
    targets,sep,lines = trace.strip().partition(': ')
    if not sep or targets!=f'{ENTRY}.d build\\{ENTRY}.dll {ENTRY}.dcp':
        raise ValueError('Unexpected DCC dependency output')
    rows = []
    produced = {}
    names = lines.replace('\\\n','\n').splitlines()
    for name in map(str.strip,names):
        if not name:
            continue
        path = (cwd/name).resolve()
        if name.lower().endswith('.inc'):
            candidates = [p/name for p in (cwd,work/'include1',work/'include2') if (p/name).is_file()]
            if len(candidates)!=1:
                raise ValueError('Cannot assign include uniquely: '+name)
            path, = candidates
        if path.is_relative_to(project/'inputs/lib'):
            rel = path.relative_to(project/'inputs').as_posix()
            rows.append(dict(kind='library_dcu',path=rel,sha256=shared.digest(path)))
        else:
            rel = path.relative_to(work).as_posix()
            ext = path.suffix.lower()
            if ext=='.dcu':
                source = path.with_suffix('.pas')
                if not source.is_file() or rel.casefold() in {n.casefold() for n in inputs}:
                    raise ValueError('Unproven fresh PAS/DCU origin: '+rel)
                source_rel = source.relative_to(work).as_posix()
                rows.append(dict(kind='compiled_pas',path=source_rel,sha256=shared.digest(source),
                                 output=rel,output_sha256=shared.digest(path)))
                produced[rel] = path
            elif ext in ('.inc','.dpr'):
                rows.append(dict(kind=ext[1:],path=rel,sha256=shared.digest(path)))
            else:
                raise ValueError('Unrecognized compiler dependency: '+name)
    inventory = {k.casefold():v for k,v in inputs.items()}
    for row in rows:
        if inventory.get(row['path'].casefold())!=row['sha256']:
            raise ValueError('Selected compiler input differs: '+row['path'])
    if {r['path'].casefold() for r in rows if r['kind']=='compiled_pas'}!={n for n in inventory if n.endswith('.pas')}:
        raise ValueError('Dependency output does not cover every carrier PAS')
    return rows,produced


def repo_inputs(oracles,spec):
    from evidence import forms,graphics
    paths = set(shared.protected_files()) | {Path(__file__),SHARED.parent/'validation-cache-54/inputs.py',
        forms.FROZEN,forms.IDR,graphics.forecast,
        D/'reference/native_ranges.json',D/'game/cossacks.exe'}
    for f in spec['families']:
        exp = SHARED.parent/f['module']
        pins = exp/'inputs-sha256.json'
        paths.update([pins,exp/'proof.json'])
        paths.update(D/n for n in read(pins))
    paths.update(D/'recovered'/p for o in oracles.values() for p in o['sources'])
    for module in list(sys.modules.values()):
        name = getattr(module,'__file__',None)
        if name:
            p = Path(name).resolve()
            if p.suffix=='.py' and p.is_relative_to(ROOT) and not p.is_relative_to(ROOT/'.local'):
                paths.add(p)
    return {p.relative_to(ROOT).as_posix():shared.digest(p) for p in sorted(paths)}


def runtime():
    import locale
    loader = spec_from_file_location('vcl_runtime_inventory',SHARED.parent/'validation-cache-54/inputs.py')
    inventory = module_from_spec(loader)
    loader.loader.exec_module(inventory)
    return dict(interpreter=sys.version,executable=sys.executable,exe_sha256=shared.digest(Path(sys.executable)),
                host=inventory.python_runtime(),locale=locale.getpreferredencoding(False),compiler_env=compiler_env(),
                environment_sha256=inventory.environment()['environment'],
                optimize=sys.flags.optimize)


def input_key(project,oracles,spec,inputs,settings,environment):
    # The certificate is local to this exact compiler CWD, configuration and frozen
    # verification scope. Unknown files on any search path invalidate it as well.
    return dict(files=fingerprint(inputs),settings=fingerprint(settings),flags=FLAGS,
                cwd=str(project/'work'/UNIT),compiler=str(project/'inputs/bin/DCC32.EXE'),
                verifier=fingerprint(repo_inputs(oracles,spec)),runtime=fingerprint(environment))


def matches_install(inputs,settings,oracles):
    allowed = {'include1/FirstTrace.inc','include2/SecondTrace.inc'}
    for slot in ('bin','lib'):
        for name,pin in directory_files(TOOLCHAIN/slot).items():
            rel = slot+'/'+name
            if inputs.get(rel)!=pin:
                raise ValueError('Compiler dependency changed: '+rel)
            allowed.add(rel)
    for path,raw in [('include1/FirstTrace.inc',INCLUDE_ONE),('include2/SecondTrace.inc',INCLUDE_TWO)]:
        if inputs.get(path)!=sha256(raw).hexdigest():
            raise ValueError('Compiler include changed: '+path)
    for f in [dict(path=settings['compiler'],sha256=settings['compiler_sha256']),
              *settings['compiler_support'],*settings['libraries']]:
        p = Path(f['path'])
        rel = p.relative_to(TOOLCHAIN).as_posix()
        if inputs.get(rel)!=f['sha256']:
            raise ValueError('Compiler dependency changed: '+rel)
    for name,pin in oracles['Forms']['sources'].items():
        p = Path(name)
        if p.suffix.lower()=='.dpr':
            raw = (D/'recovered'/name).read_bytes()
            if sha256(raw).hexdigest()!=pin:
                raise ValueError('Installed DPR differs')
            first,sep,rest = raw.partition(b'\n')
            pin = sha256(first+sep+b'{$I FirstTrace.inc}{$I SecondTrace.inc}\r\n'+rest).hexdigest()
            slot = UNIT
        else:
            slot = 'graphics' if p.name.casefold()=='graphics.pas' else 'vcl'
        rel = slot+'/'+p.name
        allowed.add(rel)
        if inputs.get(rel)!=pin:
            raise ValueError('Installed source differs: '+p.name)
    if set(inputs)!=allowed:
        raise ValueError('Unexpected search-path inputs: '+', '.join(sorted(set(inputs)^allowed)))


def proof_rows(work,built,native,index,manifest,spec,oracles):
    from evidence import resolve,v
    # These two original adapters expect both source files adjacent. Project only the
    # exact compiler inputs after DCC exits. The emitted DLL/MAP stay in build/.
    for name,folder in [('Forms','vcl'),('Graphics','graphics')]:
        shutil.copyfile(work/folder/(name+'.pas'),work/UNIT/(name+'.pas'))
    ctx = shared.context_from_artifacts(work,built,native,index,manifest,oracles)
    rows = {}
    for family in spec['families']:
        unit = family['unit']
        bindings,spans = resolve(ctx,unit,oracles[unit])
        frozen = {r['symbol']:r for r in oracles[unit]['functions']}
        for name,profile in family['profiles'].items():
            rows[name] = shared.verify_body(ctx,family,name,profile,bindings,spans,frozen[name],{})
    return rows


def run_mode(mode,project,trusted=None):
    from evidence import v
    started = perf_counter()
    spec = read(shared.RECIPE)
    oracles = shared.check_pins(spec)
    native,index,manifest,pins,sources = shared.installed_inputs(spec,oracles)
    settings = v.settings(manifest)
    inputs = directory_files(project/'inputs')
    matches_install(inputs,settings,oracles)
    environment = runtime()
    key = input_key(project,oracles,spec,inputs,settings,environment)
    prepared = perf_counter()
    if mode=='repeat':
        if not trusted or not re.fullmatch('[a-f0-9]{64}',trusted):
            raise ValueError('A trusted producer receipt SHA256 is required')
        archive = project/'receipts'/trusted
        raw = (archive/'receipt.json').read_bytes()
        if sha256(raw).hexdigest()!=trusted:
            raise ValueError('Untrusted saved receipt')
        receipt = json.loads(raw)
        if receipt['key']!=key:
            raise ValueError('Receipt input differs: '+', '.join(k for k in key if receipt['key'].get(k)!=key[k]))
        for name,expected in receipt['outputs'].items():
            if shared.digest(archive/name)!=expected:
                raise ValueError('Changed saved product: '+name)
        rows = read(archive/'proofs.json')
        frozen = {r['symbol']:r for oracle in oracles.values() for r in oracle['functions']}
        if rows!=frozen:
            raise ValueError('Saved proof differs from frozen strict results')
        from types import SimpleNamespace
        ctx = SimpleNamespace(native=native,manifest=manifest,ledger=read(ROOT/'recovery/accepted.json'))
        for family in spec['families']:
            for symbol in family['profiles']:
                shared.ownership(ctx,family,rows[symbol],v)
        counts = dict(compiler_launches=0,strict_trials=0)
    else:
        with empty_work(project) as work:
            copied = directory_files(work)
            if copied!={n:h for n,h in inputs.items() if not n.startswith(('lib/','bin/'))}:
                raise ValueError('Staged source snapshot differs')
            trace = compile_carrier(project,work)
            selected,generated = selection(project,work,trace,inputs)
            from address_link import load_pe
            build = work/UNIT/'build'
            dll = build/(ENTRY+'.dll')
            built = load_pe(dll.read_bytes())
            rows = proof_rows(work,built,native,index,manifest,spec,oracles)
            counts = dict(compiler_launches=1,strict_trials=len(rows))
            if mode=='produce':
                receipts = project/'receipts'
                receipts.mkdir(exist_ok=True)
                with TemporaryDirectory(dir=receipts) as tmp:
                    target = Path(tmp)/'archive'
                    target.mkdir()
                    shared.save(target/'proofs.json',rows)
                    shared.save(target/'selection.json',selected)
                    products = {**generated,dll.name:dll,dll.with_suffix('.map').name:dll.with_suffix('.map'),
                                ENTRY+'.d':work/UNIT/(ENTRY+'.d')}
                    for name,path in products.items():
                        dest = target/name
                        dest.parent.mkdir(parents=True,exist_ok=True)
                        shutil.copyfile(path,dest)
                    receipt = dict(version=1,key=key,outputs=directory_files(target),inputs=inputs,selection=selected)
                    shared.save(target/'receipt.json',receipt)
                    trusted = shared.digest(target/'receipt.json')
                    # Expose the complete directory only after the final input audit below.
                    final_audit(project,spec,oracles,settings,environment,key)
                    dest = receipts/trusted
                    if dest.exists():
                        if directory_files(dest)!=directory_files(target):
                            raise ValueError('Existing certificate contents differ')
                    else:
                        target.rename(dest)
    if mode!='produce':
        final_audit(project,spec,oracles,settings,environment,key)
    return dict(mode=mode,receipt_sha256=trusted,proofs={n:fingerprint(r) for n,r in rows.items()},
                bytes=sum(r['size'] for r in rows.values()),source_credit=0,**counts,
                seconds=perf_counter()-started,preparation_seconds=prepared-started)


def final_audit(project,spec,oracles,settings,environment,key):
    if input_key(project,oracles,spec,directory_files(project/'inputs'),settings,environment)!=key:
        raise ValueError('Compilation or verification inputs changed during operation')


def main(argv=None):
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('mode',choices=('init','produce','repeat','fresh'))
    p.add_argument('project',type=Path)
    p.add_argument('--receipt',help='Previously trusted producer receipt SHA256')
    args = p.parse_args(argv)
    project = args.project.resolve()
    if not project.is_relative_to(ROOT/'.local') or project==ROOT/'.local':
        p.error('Use a dedicated project under .local')
    if args.mode=='init':
        init(project)
        print(json.dumps(dict(project=str(project))))
    else:
        print(json.dumps(run_mode(args.mode,project,args.receipt)))


if __name__=='__main__':
    main()
