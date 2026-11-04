"""Scheduler contract negatives; frozen checkers and reports are never edited."""
import ast,copy,json,subprocess,sys
from pathlib import Path
import dominance
EXP=Path(__file__).resolve().parent;ROOT=EXP.parents[2]

def negative_checks():
 cert=json.loads((EXP/'contract.json').read_bytes());scripts=cert['required_scripts'];rows=[]
 def reject(name,call):
  try:call()
  except(ValueError,AssertionError,KeyError):rows.append({'case':name,'rejected':True})
  else:raise AssertionError('Bad scheduler accepted '+name)
 for stage in range(20,37):
  p=dominance.SCRIPT(stage);data=(ROOT/p).read_bytes()
  reject('changed_verifier_%02d'%stage,lambda p=p,data=data:dominance.audit(ROOT,scripts,{p:data+b'\n'}))
 reject('missing_required_root',lambda:dominance.audit(ROOT,scripts[:-1]))
 reject('duplicate_required_root',lambda:dominance.audit(ROOT,scripts+[scripts[-1]]))
 bad=copy.deepcopy(cert);del bad['scripts'][dominance.SCRIPT(20)]
 reject('missing_chain_certificate',lambda:dominance.audit(ROOT,scripts,certificate=bad))
 bad=copy.deepcopy(cert);bad['scripts'][dominance.SCRIPT(20)]='0'*64
 reject('repinned_historical_verifier',lambda:dominance.audit(ROOT,scripts,certificate=bad))
 bad=copy.deepcopy(cert);bad['required_scripts']=bad['required_scripts'][1:]
 reject('repinned_required_inventory',lambda:dominance.audit(ROOT,scripts,certificate=bad))
 bad=copy.deepcopy(cert);bad['historical_commit']='4b5a4a90d6080c69a16f4e0d97fcf76a39efe113'
 reject('wrong_epoch',lambda:dominance.audit(ROOT,scripts,certificate=bad))
 reject('empty_certificate',lambda:dominance.audit(ROOT,scripts,certificate={}))
 # These exercise the semantic shape validators independently of file hashes.
 t=ast.parse((ROOT/dominance.SCRIPT(22)).read_bytes())
 for phrase in ['previous.inputs()',"previous.installed(r,n)","json.loads((previous.EXP/'proof.json').read_bytes())"]:
  source=(ROOT/dominance.SCRIPT(22)).read_text();tree=ast.parse(source.replace(phrase,'None'))
  reject('missing_obligation_'+phrase,lambda tree=tree:compare(tree,t))
 for source in ["def main():\n pass", "def main():\n ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();print('skip')"]:
  tree=ast.parse(source)
  reject('incomplete_CLI_'+str(len(source)),lambda tree=tree:compare(tree,t,main=True))
 source=(ROOT/dominance.SCRIPT(22)).read_text().replace('print(json.dumps(', 'print(extra_check(),json.dumps(')
 reject('validation_hidden_in_print',lambda:dominance.main_core(ast.parse(source)))
 import runner,os
 plan=dominance.audit(ROOT,scripts);commands=[{'label':s,'exit_code':0}for s in ['setup']+plan['selected_roots']]
 runner.validate_commands(plan,commands,'optimized')
 reject('missing_executed_root',lambda:runner.validate_commands(plan,commands[:-1],'optimized'))
 bad=copy.deepcopy(commands);bad[-1]['label']=bad[-2]['label']
 reject('duplicate_executed_root',lambda:runner.validate_commands(plan,bad,'optimized'))
 bad=copy.deepcopy(commands);bad[-1]['exit_code']=1
 reject('failed_root_cannot_pass',lambda:runner.validate_commands(plan,bad,'optimized'))
 reject('unknown_receipt_mode',lambda:runner.validate_commands(plan,commands,'unproved'))
 badplan=copy.deepcopy(plan);badplan['selected_roots'][-1]='unproved.py';bad=copy.deepcopy(commands);bad[-1]['label']='unproved.py'
 reject('changed_plan_and_matching_fake_receipt',lambda:runner.validate_commands(badplan,bad,'optimized'))
 before=os.environ.get('PYTHONOPTIMIZE')
 try:
  os.environ['PYTHONOPTIMIZE']='1';reject('disabled_assertions',runner.require_assertions)
 finally:
  if before is None:os.environ.pop('PYTHONOPTIMIZE',None)
  else:os.environ['PYTHONOPTIMIZE']=before
 for label,args,marker in [('actual_optimized_python',['-O',str(EXP/'runner.py'),'--audit-only'],'Assertions must remain enabled'),('mandatory_partial_flag',[str(EXP/'verify.py'),'--audit-only'],'No bypass/partial-run flags')]:
  trial=subprocess.run([sys.executable,*args],capture_output=True,text=True,timeout=30)
  if trial.returncode==0 or marker not in trial.stderr:raise AssertionError('CLI bypass accepted '+label)
  rows.append({'case':label,'rejected':True})
 return rows

def compare(changed,original,main=False):
 a=dominance.main_core(changed)if main else dominance.preserved_core(changed,22)
 b=dominance.main_core(original)if main else dominance.preserved_core(original,22)
 if a!=b:raise ValueError('Required verification shape changed')

if __name__=='__main__':print(json.dumps(negative_checks(),indent=2))
