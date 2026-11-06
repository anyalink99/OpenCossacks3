"""Unmodified complete epoch53 reference run; no result reuse or patched checker."""
import hashlib,importlib.util,io,json,subprocess,sys,tarfile,tempfile,time
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Validation54 requires enabled assertions')
ROOT=Path(__file__).resolve().parents[3]
EPOCH='38eb420a56bf2555be8aa3248ff3c2bdaea6ccca'
sha=lambda x:hashlib.sha256(x).hexdigest()
def snapshot(destination=None):
 out=Path(destination)if destination else Path(tempfile.mkdtemp(prefix='c3r54-'))
 out.mkdir(parents=True,exist_ok=True)
 data=subprocess.check_output(['git','archive','--format=tar',EPOCH],cwd=ROOT)
 with tarfile.open(fileobj=io.BytesIO(data))as stream:
  for member in stream.getmembers():
   target=(out/member.name).resolve()
   if not target.is_relative_to(out.resolve())or member.issym()or member.islnk():raise ValueError('Unsafe archive entry')
   stream.extract(member,out)
 subprocess.run(['git','init','--quiet',str(out)],check=True)
 common=Path(subprocess.check_output(['git','rev-parse','--git-common-dir'],cwd=ROOT).decode().strip())
 if not common.is_absolute():common=ROOT/common
 (out/'.git/objects/info/alternates').write_text((common.resolve()/'objects').as_posix()+'\n',newline='\n')
 subprocess.run(['git','update-ref','refs/heads/archive',EPOCH],cwd=out,check=True)
 subprocess.run(['git','symbolic-ref','HEAD','refs/heads/archive'],cwd=out,check=True)
 return out
def inventory(out):
 path=out/'decomp/experiments/save-replay-38/archival_verify.py'
 sp=importlib.util.spec_from_file_location('_v54_original_roles',path);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m)
 is_output,roles=m.generated_roles(out);m.role_negative(out)
 paths=subprocess.check_output(['git','ls-tree','-rz','--name-only',EPOCH],cwd=ROOT).decode().split('\0')
 return {p:sha((out/p).read_bytes())for p in paths if p and not is_output(p)and p!=m.GENERATED_REPORT}
def run(storage):
 storage=Path(storage).resolve();storage.mkdir(parents=True,exist_ok=True);out=snapshot();started=time.perf_counter();before=inventory(out)
 ledger=json.loads((out/'recovery/accepted.json').read_bytes())
 scripts=sorted(set(ledger['experiment_verifiers'].values()))
 commands=[['tools/recovery.py','setup','--skip-venv'],['decomp/decomp.py','mixed','build','--project','recovered'],['tools/recovery.py','ledger','--check']]+[[s]for s in scripts]
 result=dict(schema=1,epoch=EPOCH,tree=subprocess.check_output(['git','rev-parse',EPOCH+'^{tree}'],cwd=ROOT).decode().strip(),snapshot=str(out),source_inputs=before,expected_commands=commands,commands=[],all_passed=False)
 for i,args in enumerate(commands):
  begin=time.perf_counter();print('reference',i+1,'/',len(commands),args,flush=True);log=storage/('%02d.log'%i)
  with log.open('w',encoding='utf8')as target:p=subprocess.run([sys.executable,*args],cwd=out,stdout=target,stderr=subprocess.STDOUT)
  result['commands'].append(dict(args=args,exit_code=p.returncode,seconds=time.perf_counter()-begin,output_sha256=sha(log.read_bytes())))
  (storage/'progress.json').write_text(json.dumps(result,indent=2)+'\n',newline='\n')
  if p.returncode:raise RuntimeError('Reference failed: '+str(log))
 if inventory(out)!=before:raise ValueError('Reference inputs changed during execution')
 result.update(all_passed=True,seconds=time.perf_counter()-started)
 (storage/'receipt.json').write_text(json.dumps(result,indent=2)+'\n',newline='\n');print('reference passed',result['seconds'],flush=True);return result
if __name__=='__main__':run(ROOT/'.local/reference54')
