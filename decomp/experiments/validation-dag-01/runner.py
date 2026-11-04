"""Fresh archival validation with a proved reduction of redundant CLI roots."""
import argparse,importlib.util,json,os,subprocess,sys,time,uuid
from datetime import datetime,timezone
from pathlib import Path
import dominance
EXP=Path(__file__).resolve().parent;ROOT=EXP.parents[2]

def legacy():
 path=ROOT/'decomp/experiments/save-replay-38/archival_verify.py'
 spec=importlib.util.spec_from_file_location('_unchanged_archival38',path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m

def require_assertions():
 if sys.flags.optimize or os.environ.get('PYTHONOPTIMIZE','0')not in ['','0']:raise ValueError('Assertions must remain enabled in parent and children')

def validate_commands(plan,commands,mode):
 if mode not in ['optimized','reference']:raise ValueError('Unknown receipt mode')
 required=json.loads((EXP/'contract.json').read_bytes())['required_scripts']
 selected=[s for s in required if s not in {dominance.SCRIPT(i)for i in range(20,36)}]
 if plan['required_scripts']!=required or plan['selected_roots']!=selected:raise ValueError('Execution plan changed')
 expected=['setup']+(plan['selected_roots']if mode=='optimized'else plan['required_scripts'])
 if [r['label']for r in commands]!=expected or any(r['exit_code']!=0 for r in commands):raise ValueError('Incomplete or unsuccessful execution receipt')

def run(mode='optimized'):
 require_assertions()
 if mode not in ['optimized','reference']:raise ValueError('Unknown mode')
 started=time.perf_counter();old=legacy();archive=old.materialize();preserved,ledger=old.preservation(archive)
 required=sorted(set(ledger['experiment_verifiers'].values()));plan=dominance.audit(archive,required)
 scripts=plan['selected_roots']if mode=='optimized'else required
 storage=ROOT/'.local'/('dag-run-'+uuid.uuid4().hex);storage.mkdir(parents=True)
 result={'schema':1,'mode':mode,'source_head':subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT).decode().strip(),'historical_commit':old.HISTORICAL,'started_at':datetime.now(timezone.utc).isoformat(),'archive':str(archive),'storage':str(storage),'preservation':preserved,'plan':plan,'commands':[],'all_passed':False}
 def command(args,label):
  begin=time.perf_counter();print(json.dumps({'event':'start','label':label,'completed':len(result['commands']),'total':len(scripts)+1}),flush=True)
  log=storage/('%02d.log'%len(result['commands']))
  with log.open('w',encoding='utf8')as out:
   child=subprocess.run(args,cwd=archive,stdout=out,stderr=subprocess.STDOUT)
  row={'label':label,'exit_code':child.returncode,'seconds':time.perf_counter()-begin,'output_sha256':dominance.sha(log.read_bytes())};result['commands'].append(row)
  (storage/'progress.json').write_text(json.dumps(result,indent=2)+'\n')
  print(json.dumps({'event':'finish',**row}),flush=True)
  if child.returncode:raise RuntimeError('Verifier failed: '+label+'; log '+str(log))
 command([sys.executable,'tools/recovery.py','setup','--skip-venv'],'setup')
 for script in scripts:command([sys.executable,script],script)
 # Re-audit after execution to reject changed verifier inputs during the run.
 if dominance.audit(archive,required)!=plan:raise ValueError('Verifier graph changed during execution')
 validate_commands(plan,result['commands'],mode)
 result.update(all_passed=True,finished_at=datetime.now(timezone.utc).isoformat(),elapsed_seconds=time.perf_counter()-started,fresh_obligations=48,reused_previous_run_results=0)
 (storage/'receipt.json').write_text(json.dumps(result,indent=2)+'\n')
 (ROOT/'.local'/('dag-'+mode+'-receipt.json')).write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({'all_passed':True,'mode':mode,'standalone_verifiers':len(scripts),'fresh_obligations':48,'elapsed_seconds':result['elapsed_seconds'],'receipt':str(storage/'receipt.json')}),flush=True)
 return result

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--reference',action='store_true');ap.add_argument('--audit-only',action='store_true');a=ap.parse_args();require_assertions()
 if a.audit_only:
  certificate=json.loads((EXP/'contract.json').read_bytes());print(json.dumps(dominance.audit(ROOT,certificate['required_scripts']),indent=2));return
 run('reference'if a.reference else'optimized')
if __name__=='__main__':main()
