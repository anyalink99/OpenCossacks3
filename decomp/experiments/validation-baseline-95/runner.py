"""Versioned routing adapter: retain checkpoint87 execution, replace only current baseline."""
import argparse,contextlib,importlib.util,json,sys,uuid
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3];HERE=Path(__file__).resolve().parent
def load(name,path):
 spec=importlib.util.spec_from_file_location(name,path);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module);return module
r=load('_baseline95_checkpoint87',ROOT/'decomp/experiments/validation-checkpoint-87/runner.py');p=r.p
SCRIPT=HERE.relative_to(ROOT).as_posix()+'/runner.py'
BASELINE=HERE.relative_to(ROOT).as_posix()+'/baseline.py'
active=False

class CurrentBaseline:
 def __init__(self,command,cache,nonce=None):self.command=command;self.cache=Path(cache).resolve();self.calls=0;self.nonce=nonce or uuid.uuid4().hex
 def __call__(self,args,root,output):
  args=list(args);expected=[sys.executable,'decomp/decomp.py','mixed','build','--project','recovered']
  is_legacy=len(args)>2 and args[1:3]==['decomp/decomp.py','mixed']
  if not is_legacy:return self.command(args,root,output)
  p.require(args==expected and Path(root).resolve()==ROOT and Path(output).resolve()==ROOT/'.local/policy80/baseline.log','Unexpected baseline command or scope')
  p.require(self.calls==0,'Duplicate current baseline');self.calls+=1
  return self.command([sys.executable,BASELINE,'--cache',str(self.cache),'--project',str(ROOT/'decomp/recovered'),'--output',str(ROOT/'decomp/recovered/build/cossacks.exe'),'--nonce',self.nonce],root,output)

@contextlib.contextmanager
def route(cache):
 global active
 p.require(not active,'Nested baseline route');active=True;original=p.command;adapter=CurrentBaseline(original,cache);p.command=adapter
 try:yield adapter
 finally:p.command=original;active=False

def check_evidence(evidence,nonce,binary):
 p.require(evidence.get('route')=='canonical-cache95'and evidence.get('request_nonce')==nonce and evidence.get('whole_file_byte_exact')is True and evidence.get('sha256')==binary,'Missing or stale cached baseline evidence')

def execute(storage,cache,certify=False,maintenance=False):
 with route(cache)as adapter:
  result=r.execute(storage,cache,certify,maintenance)
  p.require(adapter.calls==1,'Current baseline not executed exactly once')
 evidence=json.loads((ROOT/'.local/baseline95/current.json').read_bytes())
 check_evidence(evidence,adapter.nonce,result['full_EXE_sha256'])
 result['current_baseline']=evidence;(ROOT/'.local/policy80/execution.json').write_bytes(p.ENC(result));return result

def guarded(repo,claim,storage,cache,certify=False,maintenance=False):
 repo.current(claim);original=repo.local;token=repo.token_path(claim).read_bytes();repo.local=storage;target=repo.token_path(claim)
 p.require(not target.exists()or target.read_bytes()==token,'Foreign claim owner');target.write_bytes(token)
 commands=[[sys.executable,'tools/recovery.py','setup','--skip-venv'],[sys.executable,SCRIPT,'execute','--storage',str(storage),'--cache',str(cache)]]
 if certify:commands[1].append('--certify')
 if maintenance:commands[1].append('--maintenance')
 receipt=repo.validate(claim,commands);result=json.loads((Path(receipt['worktree'])/'.local/policy80/execution.json').read_bytes())
 p.require(result['passed']and result['complete']and result['head']==receipt['head'],'Incomplete current execution')
 p.require(result.get('current_baseline',{}).get('route')=='canonical-cache95','Wrong baseline route in receipt')
 if maintenance:p.require(result['audit']['checkpoint']==receipt['remote_base'],'Maintenance base differs')
 (original/(claim+'.validation.json')).write_bytes((storage/(claim+'.validation.json')).read_bytes());return receipt

def main():
 p.require(not sys.flags.optimize,'Enabled assertions required');p.raw_git_environment()
 ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('action',choices=['audit','history','execute','validate']);ap.add_argument('--storage',type=Path,required=True);ap.add_argument('--cache',type=Path,required=True);ap.add_argument('--claim');ap.add_argument('--certify',action='store_true');ap.add_argument('--maintenance',action='store_true');a=ap.parse_args()
 p.require(not(a.maintenance and a.certify),'Maintenance cannot certify history');p.require(not a.maintenance or a.action in ('execute','validate'),'Maintenance requires execute/validate')
 storage=p.owned_storage(a.storage);cache=a.cache.resolve()
 if a.action=='audit':
  before,historical,fresh=r.audit();print(json.dumps(dict(audit=before,historical=historical,fresh=fresh),indent=2));return
 if a.action=='history':print(json.dumps(r.history(storage,cache,r.audit()[1],a.certify)));return
 if a.action=='execute':print(json.dumps(execute(storage,cache,a.certify,a.maintenance)));return
 p.require(a.claim,'Claim required');adapter=load('_baseline95_guard',ROOT/'decomp/experiments/validation-flow-63-v3/driver.py');repo=adapter.repository()(ROOT)
 receipt=guarded(repo,a.claim,storage,cache,a.certify,a.maintenance);print(json.dumps(dict(passed=True,head=receipt['head'],route='canonical-cache95')))
if __name__=='__main__':main()
