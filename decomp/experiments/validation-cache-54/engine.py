"""Explicit epoch certificates, dependency plan and isolated bounded execution."""
import concurrent.futures,importlib.util,json,os,shutil,subprocess,sys,tempfile,time,types,uuid
from pathlib import Path
from . import backend,inputs,reference
from .store import ENC,SHA
ROOT=Path(__file__).resolve().parents[3];EXP=Path(__file__).resolve().parent
EXCEPTIONS={'README.md','decomp/README.md','decomp/recovered/project.json','recovery/accepted.json'}
def load(path,name):
 sp=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);return m
def epoch_tree():return subprocess.check_output(['git','rev-parse',reference.EPOCH+'^{tree}'],cwd=ROOT).decode().strip()
def epoch_ledger():return json.loads(subprocess.check_output(['git','show',reference.EPOCH+':recovery/accepted.json'],cwd=ROOT))
def epoch_workspace():
 path=backend.store().root/'history'/reference.EPOCH
 if not path.exists():reference.snapshot(path)
 # Verify every immutable archive file against its actual Git blob identity.
 raw=subprocess.check_output(['git','ls-tree','-rz',reference.EPOCH],cwd=ROOT)
 for entry in raw.split(b'\0'):
  if not entry:continue
  meta,name=entry.split(b'\t',1);mode,kind,blob=meta.split();rel=name.decode();file=path/rel
  if mode not in [b'100644',b'100755']or kind!=b'blob'or file.is_symlink():raise ValueError('Unexpected historical file type')
  data=file.read_bytes();actual=__import__('hashlib').sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest().encode()
  if actual!=blob:raise ValueError('Historical cache snapshot corrupted: '+rel)
 return path
def preservation():
 old=epoch_workspace();helper=load(old/'decomp/experiments/save-replay-38/archival_verify.py','_v54_roles_epoch')
 if (ROOT/'decomp/experiments/save-replay-38/archival_verify.py').read_bytes()!=(old/'decomp/experiments/save-replay-38/archival_verify.py').read_bytes():raise ValueError('Role checker changed')
 is_output,roles=helper.generated_roles(ROOT);helper.role_negative(ROOT);protected={}
 names=subprocess.check_output(['git','ls-tree','-rz','--name-only',reference.EPOCH],cwd=ROOT).decode().split('\0')
 for rel in filter(None,names):
  if rel in EXCEPTIONS:continue
  if rel==helper.GENERATED_REPORT:
   if (ROOT/rel).read_bytes()!=(old/rel).read_bytes():helper.generated_output(ROOT)
   continue
  if is_output(rel):continue
  if (ROOT/rel).is_symlink()or (ROOT/rel).read_bytes()!=(old/rel).read_bytes():raise ValueError('Historical protected input changed: '+rel)
  protected[rel]=SHA((ROOT/rel).read_bytes())
 before=json.loads((old/'decomp/recovered/project.json').read_bytes());after=json.loads((ROOT/'decomp/recovered/project.json').read_bytes());a=before.pop('pascal_layers');b=after.pop('pascal_layers')
 if before!=after or b[:len(a)]!=a:raise ValueError('Historical installed layers/base changed')
 ledger=json.loads((old/'recovery/accepted.json').read_bytes());current=json.loads((ROOT/'recovery/accepted.json').read_bytes());entries={q['va']:q for q in current['functions']}
 if any(entries.get(q['va'])!=q for q in ledger['functions']):raise ValueError('Historical source ledger changed')
 for key in ['binary_sha256','index_sha256','denominator']:
  if ledger[key]!=current[key]:raise ValueError('Baseline/index changed')
 if not set(ledger['experiments'])<=set(current['experiments'])or any(current['experiment_verifiers'].get(k)!=v for k,v in ledger['experiment_verifiers'].items()):raise ValueError('Historical obligations changed')
 return dict(epoch=reference.EPOCH,tree=epoch_tree(),protected_files=len(protected),protected_digest=SHA(ENC(protected)),preserved_layers=len(a),preserved_functions=len(ledger['functions']),roles=roles)
def runtime():
 # Include the actual interpreter, stdlib, extension modules and installed packages.
 return dict(environment=inputs.environment(),python_inputs=inputs.python_runtime(),implementation=inputs.implementation(ROOT),tools=inputs.files(ROOT/'decomp/recovered/tools'),reference=inputs.files(ROOT/'decomp/reference'),native=SHA((ROOT/'decomp/game/cossacks.exe').read_bytes()))
def history():
 before=preservation();env=runtime();ledger=epoch_ledger();expected=[['tools/recovery.py','setup','--skip-venv'],['decomp/decomp.py','mixed','build','--project','recovered'],['tools/recovery.py','ledger','--check']]+[[p]for p in sorted(set(ledger['experiment_verifiers'].values()))]
 key=dict(epoch=reference.EPOCH,tree=epoch_tree(),runtime=env,commands=expected,harness_sha256=SHA((EXP/'reference.py').read_bytes()))
 def produce():
  print('cache54: cold historical execution; all original commands run',flush=True)
  storage=ROOT/'.local'/('history54-cold-'+uuid.uuid4().hex);result=reference.run(storage)
  if runtime()!=env:raise ValueError('Runtime changed during historical execution')
  if result['expected_commands']!=expected or [q['args']for q in result['commands']]!=expected or not result['all_passed']or any(q['exit_code']for q in result['commands']):raise ValueError('Incomplete historical execution')
  return result,{'receipt.json.bin':(storage/'receipt.json').read_bytes()}
 result,files,hit=backend.store().get('history',key,produce)
 if not result['all_passed']or result['expected_commands']!=expected or len(result['commands'])!=len(expected)or any(q['exit_code']for q in result['commands']):raise ValueError('Invalid historical certificate')
 if json.loads(files['receipt.json.bin'])!=result or preservation()!=before or runtime()!=env:raise ValueError('Historical cache/context changed')
 return dict(kind='history',reused=hit,epoch=reference.EPOCH,commands=len(expected),preservation=before,execution_digest=SHA(files['receipt.json.bin']))
class Workspace:
 def __init__(self,root):self.root=Path(root).resolve();self.root.mkdir(parents=True,exist_ok=True);self.marker=self.root/'owner.json'
 def prepare(self):
  data={'purpose':'validation54-canonical-edit-workspace','schema':1}
  if self.marker.exists():
   if json.loads(self.marker.read_bytes())!=data:raise ValueError('Foreign canonical workspace')
  elif any(self.root.iterdir()):raise ValueError('Unmarked canonical workspace')
  else:self.marker.write_bytes(ENC(data))
  target=(self.root/'recovered').resolve()
  if target!=self.root/'recovered'or not target.is_relative_to(self.root):raise ValueError('Unsafe owned generated workspace')
  if target.exists():
   if any(p.is_symlink()or not p.resolve().is_relative_to(target)for p in target.rglob('*')):raise ValueError('Workspace contains an escaping link')
   shutil.rmtree(target)
  return self.root
def edit(script):
 module=load(ROOT/script,'_v54_edit_'+SHA(script.encode())[:12]);pins=json.loads((EXP/'edit-pins.json').read_bytes())
 if script not in pins or SHA((ROOT/script).read_bytes())!=pins[script]:raise ValueError('Unaudited source-edit adapter')
 if not hasattr(module,'run')or module.backend is not backend.legacy:raise ValueError('Unexpected edit backend')
 # Exact original run code. Only explicit build service and owned project factory differ.
 with backend.store().lock('workspace','canonical-edit'):
  workspace=Workspace(backend.store().root/'workspaces/edit');workspace.prepare()
  proxy=types.SimpleNamespace(mkdtemp=lambda **kwargs:str(workspace.root))
  namespace=dict(module.run.__globals__);namespace.update(backend=backend,tempfile=proxy)
  fn=backend.clone(module.run,namespace)
  if fn.__code__ is not module.run.__code__ or module.run.__globals__['backend']is not backend.legacy:raise ValueError('Original edit checker modified')
  proof=fn();frozen=json.loads((Path(module.__file__).parent/'edit-demo.json').read_bytes())
  if proof!=frozen:raise ValueError('Edited full EXE/behavior proof differs')
  return dict(kind='edit',script=script,result_sha256=SHA(ENC(proof)),original_run_code_unchanged=True)
def current_snapshot():
 # Independent verifier processes get separate full snapshots and generated outputs.
 out=Path(tempfile.mkdtemp(prefix='c3v54-'));head=subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT).decode().strip()
 data=subprocess.check_output(['git','archive','--format=tar',head],cwd=ROOT)
 import io,tarfile
 with tarfile.open(fileobj=io.BytesIO(data))as stream:
  for member in stream.getmembers():
   if member.issym()or member.islnk()or not(out/member.name).resolve().is_relative_to(out):raise ValueError('Unsafe current snapshot')
   stream.extract(member,out)
 # Root setup config supplies already installed core tools; never changes the game.
 (out/'.local').mkdir();shutil.copyfile(ROOT/'.local/recovery-config.json',out/'.local/recovery-config.json')
 subprocess.run(['git','init','--quiet',str(out)],check=True)
 common=Path(subprocess.check_output(['git','rev-parse','--git-common-dir'],cwd=ROOT).decode().strip())
 if not common.is_absolute():common=ROOT/common
 (out/'.git/objects/info/alternates').write_text((common.resolve()/'objects').as_posix()+'\n',newline='\n')
 subprocess.run(['git','update-ref','refs/heads/archive',head],cwd=out,check=True);subprocess.run(['git','symbolic-ref','HEAD','refs/heads/archive'],cwd=out,check=True)
 return out
def verifier(script):
 out=current_snapshot();begin=time.perf_counter();log=ROOT/'.local'/('verify54-'+uuid.uuid4().hex+'.log')
 with log.open('w',encoding='utf8')as target:
  setup=subprocess.run([sys.executable,'tools/recovery.py','setup','--skip-venv'],cwd=out,stdout=target,stderr=subprocess.STDOUT)
  if setup.returncode:raise RuntimeError('Isolated verifier setup failed: '+str(log))
  p=subprocess.run([sys.executable,script],cwd=out,stdout=target,stderr=subprocess.STDOUT)
 if p.returncode:raise RuntimeError('Fresh verifier failed: '+script+'; '+str(log))
 return dict(kind='fresh',script=script,seconds=time.perf_counter()-begin,output_sha256=SHA(log.read_bytes()))
def plan():
 current=json.loads((ROOT/'recovery/accepted.json').read_bytes());old=epoch_ledger()
 required=sorted(set(current['experiment_verifiers'].values()));historic=sorted(set(old['experiment_verifiers'].values()))
 if not set(historic)<=set(required):raise ValueError('Required historical obligations removed')
 extra=[s for s in required if s not in historic]
 return dict(required=required,historical=historic,additional_fresh=extra,edges=[['history','baseline'],*[["baseline",s]for s in extra]])
def validate_results(selected,results):
 if len([q for q in results if q['kind']=='history'])!=1:raise ValueError('Missing/duplicate historical certificate')
 if any(q['kind']not in ['history','fresh','edit']for q in results):raise ValueError('Unknown result mode')
 actual=[q['script']for q in results if q['kind']!='history']
 if len(actual)!=len(set(actual))or set(actual)!=set(selected['additional_fresh']):raise ValueError('Missing/duplicate/fabricated fresh obligations')
 if set(selected['historical'])|set(actual)!=set(selected['required']):raise ValueError('Incomplete obligation execution')
def run(workers=2):
 if workers not in [1,2]:raise ValueError('Verifier parallelism restricted to1 or2 isolated workers')
 selected=plan();began=time.perf_counter();print('cache54: historical preservation/certificate',flush=True);results=[history()]
 workspace=Workspace(backend.store().root/'workspaces/edit')
 print('cache54: current full EXE baseline',flush=True)
 with backend.store().lock('workspace','canonical-edit'):
  workspace.prepare();project=workspace.root/'recovered';shutil.copytree(ROOT/'decomp/recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
  baseline=backend.build_project(project,project/'tools/nasm.exe')
 if not baseline['whole_file_byte_exact']:raise ValueError('Full baseline differs')
 # Epoch already covers every historical edit. New audited edits use the common baseline.
 pins=json.loads((EXP/'edit-pins.json').read_bytes());edits=[s for s in selected['additional_fresh']if s in pins];fresh=[s for s in selected['additional_fresh']if s not in pins]
 with concurrent.futures.ThreadPoolExecutor(max_workers=workers)as pool:
  print('cache54: fresh additional obligations',fresh,edits,flush=True)
  futures=[pool.submit(verifier,s)for s in fresh]
  for script in edits:results.append(edit(script))
  for job in futures:results.append(job.result())
 validate_results(selected,results)
 return dict(schema=1,passed=True,plan=selected,results=results,full_EXE_sha256=baseline['sha256'],seconds=time.perf_counter()-began,cache=backend.store().summary(),old_checkers_unchanged=True)
