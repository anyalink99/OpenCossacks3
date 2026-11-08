"""Versioned guard CLI; v1 execution code with a strictly extended audit context."""
import argparse,json,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Flow63 requires assertions')
import common,checks
flow=common.flow;ROOT=common.ROOT

def main():
    p=argparse.ArgumentParser();p.add_argument('action',choices=['execute','validate','check','audit'])
    p.add_argument('--cache',type=Path,required=True);p.add_argument('--storage',type=Path,required=True);p.add_argument('--claim')
    p.add_argument('--workers',type=int,default=2);p.add_argument('--certify',action='store_true');a=p.parse_args()
    flow.fixed_image_cached.configure(a.cache)
    if a.action=='check':
        spec=flow.legacy.load(common.V1/'checks.py','_old_checks_v2_cli');print(json.dumps(dict(v1=spec.run(),v2=checks.run())));return
    if a.action=='audit':common.audit();print(json.dumps(common.epoch62.preservation()));return
    script=Path(__file__).resolve().relative_to(ROOT).as_posix()
    if a.action=='execute':
        result=common.execute(a.cache,a.storage,a.workers,a.certify)
        (ROOT/'.local/epoch62-execution.json').write_bytes(flow.ENC(result))
        print(json.dumps(dict(passed=True,complete=True,seconds=result['seconds'],fresh=len(result['fresh_obligations']),historical_verifiers=result['historical_verifiers'],epoch62_reused=result['epoch62_reused'],epoch62_certified=result['epoch62_certified'])));return
    if not a.claim:raise ValueError('Claim required')
    common.audit();common.assignments(json.loads((ROOT/'recovery/accepted.json').read_bytes()))
    sys.path.insert(0,str(ROOT/'decomp/experiments/save-replay-37'));import validate_short
    repo=validate_short.short_repository()(ROOT);original=repo.local;repo.current(a.claim)
    if repo.dirty():raise ValueError('Commit proposed source first')
    git_common=Path(repo.git('rev-parse','--git-common-dir').stdout.strip())
    if not git_common.is_absolute():git_common=ROOT/git_common
    storage=a.storage.resolve();storage.relative_to(git_common.resolve().parent)
    if storage==git_common.resolve()or git_common.resolve()in storage.parents:raise ValueError('Git overlap')
    if json.loads((storage/'.recovery-short-validation.json').read_bytes())!=dict(schema=1,purpose='recovery-short-validation',git_common_dir=str(git_common.resolve())):raise ValueError('Foreign storage')
    flow.preflight(storage,a.workers);token=repo.token_path(a.claim).read_bytes();repo.local=storage;target=repo.token_path(a.claim)
    if target.exists()and target.read_bytes()!=token:raise ValueError('Owner token mismatch')
    target.write_bytes(token)
    commands=[[sys.executable,'tools/recovery.py','setup','--skip-venv'],[sys.executable,script,'check','--cache',str(a.cache),'--storage',str(storage)],
              [sys.executable,script,'execute','--cache',str(a.cache),'--storage',str(storage),'--workers',str(a.workers)],
              [sys.executable,'tools/recovery.py','ledger','--check']]
    if a.certify:commands[2].append('--certify')
    result=repo.validate(a.claim,commands);execution=json.loads((Path(result['worktree'])/'.local/epoch62-execution.json').read_bytes())
    if not execution['passed']or not execution['complete']or execution['head']!=result['head']:raise ValueError('Incomplete execution')
    (original/(a.claim+'.validation.json')).write_bytes((storage/(a.claim+'.validation.json')).read_bytes())
    if result['head']!=repo.rev()or any(q['exit_code']for q in result['commands']):raise ValueError('Invalid receipt')
    print(json.dumps(dict(status='passed',head=result['head'],commands_passed=4,fresh=len(execution['fresh_obligations']),historical_verifiers=execution['historical_verifiers'],epoch62_reused=execution['epoch62_reused'],receipt=str(storage/(a.claim+'.validation.json')))))

if __name__=='__main__':main()
