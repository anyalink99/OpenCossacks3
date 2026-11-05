"""Fresh immutable batch49-era obligations across the versioned CLI step.

No historical file, verifier, input hash or __file__ is patched. The old tree
is executed as its own project; the current complete EXE is checked separately.
"""
import hashlib,importlib.util,io,json,subprocess,sys,tarfile,tempfile,time
if sys.flags.optimize:raise RuntimeError('3DS50 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;ROOT=EXP.parents[2]
HISTORICAL='9801a1871c217aa8911692bebc4d21bba9403c65'
SCRIPT='decomp/experiments/3ds-material-50/archive.py'
EXCEPTIONS={'README.md','decomp/README.md','decomp/decomp.py','decomp/recovered/project.json','recovery/accepted.json'}
sha=lambda data:hashlib.sha256(data).hexdigest()

def historical(path):return subprocess.check_output(['git','show',HISTORICAL+':'+path],cwd=ROOT)
def old_ledger():return json.loads(historical('recovery/accepted.json'))

def materialize():
 out=Path(tempfile.mkdtemp(prefix='c3h50-'))
 blob=subprocess.check_output(['git','archive','--format=tar',HISTORICAL],cwd=ROOT)
 with tarfile.open(fileobj=io.BytesIO(blob))as tf:
  for member in tf.getmembers():
   target=(out/member.name).resolve()
   assert target.is_relative_to(out.resolve())and not(member.issym()or member.islnk())
   tf.extract(member,out)
 # The historical DAG reads older Git objects. Supply a fresh local metadata
 # directory with a read-only object-store alternate, not a borrowed working
 # tree/index or a fabricated __file__. No shared Git ref is written.
 subprocess.run(['git','init','--quiet',str(out)],check=True)
 common=Path(subprocess.check_output(['git','rev-parse','--git-common-dir'],cwd=ROOT).decode().strip())
 if not common.is_absolute():common=ROOT/common
 objects=(common.resolve()/'objects');assert objects.is_dir()
 (out/'.git/objects/info/alternates').write_text(objects.as_posix()+'\n',encoding='utf-8',newline='\n')
 subprocess.run(['git','update-ref','refs/heads/archive',HISTORICAL],cwd=out,check=True)
 subprocess.run(['git','symbolic-ref','HEAD','refs/heads/archive'],cwd=out,check=True)
 assert subprocess.check_output(['git','rev-parse','HEAD'],cwd=out).decode().strip()==HISTORICAL
 (out/'.owned-3ds50-archive.json').write_text(json.dumps({'commit':HISTORICAL,'purpose':'fresh immutable historical verification'})+'\n',encoding='utf-8',newline='\n')
 return out

def preservation(out):
 helper_path=ROOT/'decomp/experiments/save-replay-38/archival_verify.py'
 assert sha(helper_path.read_bytes())==sha(historical('decomp/experiments/save-replay-38/archival_verify.py'))
 spec=importlib.util.spec_from_file_location('_3ds50_old_output_roles',helper_path);helper=importlib.util.module_from_spec(spec);spec.loader.exec_module(helper)
 is_output,roles=helper.generated_roles(ROOT);roles.update(helper.role_negative(ROOT))
 files=subprocess.check_output(['git','ls-tree','-rz','--name-only',HISTORICAL],cwd=ROOT).decode().split('\0')
 compared={};generated=[]
 for rel in filter(None,files):
  if rel in EXCEPTIONS:continue
  a=out/rel;b=ROOT/rel
  if rel==helper.GENERATED_REPORT:
   if a.read_bytes()!=b.read_bytes():helper.generated_output(ROOT)
   continue
  if is_output(rel):generated.append(rel);continue
  assert a.is_file()and b.is_file()and a.read_bytes()==b.read_bytes(),('Historical input changed',rel)
  compared[rel]=sha(a.read_bytes())
 old=json.loads((out/'decomp/recovered/project.json').read_bytes());new=json.loads((ROOT/'decomp/recovered/project.json').read_bytes())
 before=old.pop('pascal_layers');after=new.pop('pascal_layers');assert old==new and after[:len(before)]==before
 ledger=json.loads((out/'recovery/accepted.json').read_bytes());current=json.loads((ROOT/'recovery/accepted.json').read_bytes())
 old_entries={q['va']:q for q in ledger['functions']};new_entries={q['va']:q for q in current['functions']}
 assert all(new_entries.get(va)==q for va,q in old_entries.items())
 assert ledger['binary_sha256']==current['binary_sha256']and ledger['index_sha256']==current['index_sha256']and ledger['denominator']==current['denominator']
 sys.path.insert(0,str(EXP));import compatibility
 return {'historical_commit':HISTORICAL,'preserved_files':len(compared),'preserved_files_digest':sha(json.dumps(compared,sort_keys=True).encode()),'preserved_layers':len(before),'preserved_functions':len(old_entries),'generated_role_contract':roles,'regenerated_output_count':len(generated),'compatibility':compatibility.verify()},ledger

def installed(ledger=None):
 old=old_ledger()if ledger is None else ledger
 current=json.loads((ROOT/'recovery/accepted.json').read_bytes())
 assert set(old['experiments'])<=set(current['experiments'])
 assert all(current['experiment_verifiers'].get(report)==SCRIPT for report in old['experiments'])
 assert current['experiment_verifiers']['decomp/experiments/3ds-material-50/proof.json']=='decomp/experiments/3ds-material-50/verify.py'
 assert current['experiment_verifiers']['decomp/experiments/3ds-material-50/edit-demo.json']=='decomp/experiments/3ds-material-50/edit_demo.py'
 return {'historical_reports':len(old['experiments']),'historical_standalone_commands':len(set(old['experiment_verifiers'].values())),'new_source_and_edit_checks_separate':True}

def run():
 assert not sys.flags.optimize,'3DS50 requires enabled assertions'
 if len(sys.argv)!=1:raise ValueError('Archive verifier accepts no partial/bypass flags')
 started=time.perf_counter();out=materialize();preserved,ledger=preservation(out);installation=installed(ledger)
 storage=ROOT/'.local'/('archive50-'+out.name);storage.mkdir(parents=True)
 scripts=sorted(set(ledger['experiment_verifiers'].values()))
 receipt={'historical_commit':HISTORICAL,'archive':str(out),'storage':str(storage),'preservation':preserved,'installation':installation,'commands':[],'all_passed':False,'reused_previous_run_results':0}
 def command(args,label):
  print(json.dumps({'event':'archive50_start','label':label,'completed':len(receipt['commands']),'total':len(scripts)+1}),flush=True)
  begin=time.perf_counter();log=storage/('%02d.log'%len(receipt['commands']))
  with log.open('w',encoding='utf-8')as target:r=subprocess.run(args,cwd=out,stdout=target,stderr=subprocess.STDOUT)
  receipt['commands'].append({'label':label,'exit_code':r.returncode,'seconds':time.perf_counter()-begin,'output_sha256':sha(log.read_bytes())})
  (storage/'progress.json').write_text(json.dumps(receipt,indent=2)+'\n',encoding='utf-8',newline='\n')
  if r.returncode:raise RuntimeError('Historical verifier failed: '+label+'; log '+str(log))
 command([sys.executable,'tools/recovery.py','setup','--skip-venv'],'setup')
 for script in scripts:command([sys.executable,script],script)
 assert preservation(out)[0]==preserved,'Historical inputs changed during execution'
 assert len(receipt['commands'])==len(scripts)+1 and all(q['exit_code']==0 for q in receipt['commands'])
 receipt.update(all_passed=True,elapsed_seconds=time.perf_counter()-started)
 (storage/'receipt.json').write_text(json.dumps(receipt,indent=2)+'\n',encoding='utf-8',newline='\n')
 (ROOT/'.local/archive50-receipt.json').write_text(json.dumps(receipt,indent=2)+'\n',encoding='utf-8',newline='\n')
 print(json.dumps({'status':'passed','historical_reports':len(ledger['experiments']),'commands_passed':len(receipt['commands']),'all_fresh':True,'seconds':receipt['elapsed_seconds']}),flush=True)
 return receipt

if __name__=='__main__':run()
