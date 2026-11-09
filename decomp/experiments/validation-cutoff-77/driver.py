"""Guarded checkpoint76 validation; exact original protocol with local log adapter."""
import argparse,json,sys,importlib.util
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Enabled assertions required')
import cutoff
flow=cutoff.flow;ROOT=cutoff.ROOT

def main():
    p=argparse.ArgumentParser();p.add_argument('action',choices=['execute','validate','check','audit'])
    p.add_argument('--cache',type=Path,required=True);p.add_argument('--storage',type=Path,required=True)
    p.add_argument('--claim');p.add_argument('--workers',type=int,default=2);p.add_argument('--certify',action='store_true');a=p.parse_args()
    flow.fixed_image_cached.configure(a.cache)
    if a.action=='check':
        checks=flow.legacy.load(cutoff.EXP/'checks.py','_cutoff77_checks_cli')
        print(json.dumps(checks.run()));return
    if a.action=='audit':cutoff.audit();print(json.dumps(cutoff.preservation()));return
    if a.action=='execute':
        result=cutoff.execute(a.cache,a.storage,a.workers,a.certify)
        (ROOT/'.local/cutoff77-execution.json').write_bytes(flow.ENC(result))
        print(json.dumps({k:v for k,v in result.items()if k!='source_execution'}));return
    if not a.claim:raise ValueError('Claim required')
    cutoff.audit();cutoff.assignments(json.loads((ROOT/'recovery/accepted.json').read_bytes()))
    spec=importlib.util.spec_from_file_location('_cutoff77_local_log_adapter',ROOT/'decomp/experiments/validation-flow-63-v3/driver.py')
    adapter=importlib.util.module_from_spec(spec);spec.loader.exec_module(adapter)
    repo=adapter.repository()(ROOT);original=repo.local;repo.current(a.claim)
    if repo.dirty():raise ValueError('Commit proposal first')
    common=Path(repo.git('rev-parse','--git-common-dir').stdout.strip())
    if not common.is_absolute():common=ROOT/common
    common=common.resolve();storage=a.storage.resolve();storage.relative_to(common.parent)
    if storage==common or common in storage.parents:raise ValueError('Git storage overlap')
    expected=dict(schema=1,purpose='recovery-short-validation',git_common_dir=str(common))
    if json.loads((storage/'.recovery-short-validation.json').read_bytes())!=expected:raise ValueError('Foreign storage')
    flow.preflight(storage,a.workers)
    token=repo.token_path(a.claim).read_bytes();repo.local=storage;target=repo.token_path(a.claim)
    if target.exists()and target.read_bytes()!=token:raise ValueError('Different owner token')
    target.write_bytes(token);script=Path(__file__).resolve().relative_to(ROOT).as_posix()
    commands=[[sys.executable,'tools/recovery.py','setup','--skip-venv'],
              [sys.executable,script,'check','--cache',str(a.cache),'--storage',str(storage)],
              [sys.executable,script,'execute','--cache',str(a.cache),'--storage',str(storage),'--workers',str(a.workers)],
              [sys.executable,'tools/recovery.py','ledger','--check']]
    if a.certify:commands[2].append('--certify')
    result=repo.validate(a.claim,commands)
    execution=json.loads((Path(result['worktree'])/'.local/cutoff77-execution.json').read_bytes())
    if not execution['passed']or not execution['complete']or execution['head']!=result['head']:raise ValueError('Incomplete checkpoint execution')
    if result['head']!=repo.rev()or any(q['exit_code']for q in result['commands']):raise ValueError('Invalid guarded receipt')
    (original/(a.claim+'.validation.json')).write_bytes((storage/(a.claim+'.validation.json')).read_bytes())
    print(json.dumps(dict(status='passed',head=result['head'],commands_passed=4,historical=execution['historical_verifiers'],fresh=len(execution['fresh_obligations']),reused=execution['checkpoint_reused'])))

if __name__=='__main__':main()
