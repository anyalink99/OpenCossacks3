#!/usr/bin/env python3
"""Opt-in audited epoch62; explicit fresh certification or authenticated reuse."""
import argparse,importlib.util,json,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Flow63 requires assertions')
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'decomp/experiments/validation-flow-63'))
import epoch62,flow

def main():
    p=argparse.ArgumentParser();p.add_argument('action',choices=['execute','validate','audit'])
    p.add_argument('--cache',type=Path,required=True);p.add_argument('--storage',type=Path,required=True)
    p.add_argument('--claim');p.add_argument('--workers',type=int,default=2);p.add_argument('--certify',action='store_true');a=p.parse_args()
    flow.fixed_image_cached.configure(a.cache)
    if a.action=='audit':print(json.dumps(epoch62.preservation()));return
    if a.action=='execute':
        result=epoch62.execute(a.cache,a.storage,a.workers,a.certify)
        (ROOT/'.local/epoch62-execution.json').write_bytes(flow.ENC(result))
        print(json.dumps(dict(passed=True,complete=True,seconds=result['seconds'],fresh=len(result['fresh_obligations']),historical_verifiers=result['historical_verifiers'],epoch62_reused=result['epoch62_reused'],epoch62_certified=result['epoch62_certified'])));return
    if not a.claim:raise ValueError('Current claim required')
    sys.path.insert(0,str(ROOT/'decomp/experiments/save-replay-37'));import validate_short
    repo=validate_short.short_repository()(ROOT);original=repo.local;repo.current(a.claim)
    if repo.dirty():raise ValueError('Commit proposal first')
    common=Path(repo.git('rev-parse','--git-common-dir').stdout.strip())
    if not common.is_absolute():common=ROOT/common
    storage=a.storage.resolve();storage.relative_to(common.resolve().parent)
    if storage==common.resolve()or common.resolve()in storage.parents:raise ValueError('Git storage overlap')
    expected=dict(schema=1,purpose='recovery-short-validation',git_common_dir=str(common.resolve()))
    if json.loads((storage/'.recovery-short-validation.json').read_bytes())!=expected:raise ValueError('Foreign storage')
    flow.preflight(storage,a.workers)
    token=repo.token_path(a.claim).read_bytes();repo.local=storage;target=repo.token_path(a.claim)
    if target.exists()and target.read_bytes()!=token:raise ValueError('Different owner token')
    target.write_bytes(token)
    commands=[[sys.executable,'tools/recovery.py','setup','--skip-venv'],
              [sys.executable,'tools/recovery_flow.py','check','--cache',str(a.cache)],
              [sys.executable,'tools/recovery_epoch.py','execute','--cache',str(a.cache),'--storage',str(storage),'--workers',str(a.workers)],
              [sys.executable,'tools/recovery.py','ledger','--check']]
    if a.certify:commands[2].append('--certify')
    result=repo.validate(a.claim,commands)
    execution=json.loads((Path(result['worktree'])/'.local/epoch62-execution.json').read_bytes())
    if not execution['passed']or not execution['complete']or execution['head']!=result['head']:raise ValueError('Incomplete epoch execution')
    (original/(a.claim+'.validation.json')).write_bytes((storage/(a.claim+'.validation.json')).read_bytes())
    if result['head']!=repo.rev()or any(q['exit_code']for q in result['commands']):raise ValueError('Invalid guarded receipt')
    print(json.dumps(dict(status='passed',head=result['head'],commands_passed=len(commands),fresh=len(execution['fresh_obligations']),historical_verifiers=execution['historical_verifiers'],epoch62_reused=execution['epoch62_reused'],receipt=str(storage/(a.claim+'.validation.json')))))

if __name__=='__main__':main()
