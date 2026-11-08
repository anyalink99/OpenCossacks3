#!/usr/bin/env python3
"""Opt-in flow63 orchestration. Machine profiles and mutable receipts remain local."""
import argparse,importlib.util,json,sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
if sys.flags.optimize:raise RuntimeError('Flow63 requires assertions')
spec=importlib.util.spec_from_file_location('flow63',ROOT/'decomp/experiments/validation-flow-63/flow.py')
flow=importlib.util.module_from_spec(spec);spec.loader.exec_module(flow)

def main():
    p=argparse.ArgumentParser();p.add_argument('action',choices=['execute','validate','worker','pilot','check'])
    p.add_argument('--cache',type=Path,required=True);p.add_argument('--storage',type=Path)
    p.add_argument('--claim');p.add_argument('--workers',type=int,default=2);p.add_argument('--script',action='append',default=[])
    p.add_argument('--allow-cold-history',action='store_true')
    a=p.parse_args()
    if a.action=='worker':
        if len(a.script)!=1:raise ValueError('One worker script required')
        flow.worker(a.script[0],a.cache);return
    if a.action=='check':
        sys.path.insert(0,str(ROOT/'decomp/experiments/validation-flow-63'))
        import checks
        print(json.dumps(checks.run()));return
    if not a.storage:raise ValueError('Owned storage required')
    if a.action in ('execute','pilot'):
        if a.action=='pilot'and not a.script:raise ValueError('Explicit pilot scripts required')
        result=flow.run(a.cache,a.storage,a.workers,a.script if a.action=='pilot'else(),a.allow_cold_history)
        (ROOT/'.local'/('flow63-pilot.json'if a.action=='pilot'else'flow63-execution.json')).write_bytes(flow.ENC(result))
        print(json.dumps(dict(passed=result['passed'],complete=result['complete'],seconds=result['seconds'],fresh=len(result['results'])-1)));return
    if not a.claim:raise ValueError('Owned maintenance/source claim required')
    sys.path.insert(0,str(ROOT/'tools'));sys.path.insert(0,str(ROOT/'decomp/experiments/save-replay-37'))
    import validate_short
    repo=validate_short.short_repository()(ROOT);original=repo.local
    common=Path(repo.git('rev-parse','--git-common-dir').stdout.strip())
    if not common.is_absolute():common=ROOT/common
    storage=a.storage.resolve();storage.relative_to(common.resolve().parent)
    if storage==common.resolve()or common.resolve()in storage.parents:raise ValueError('Git storage overlap')
    marker=storage/'.recovery-short-validation.json'
    if json.loads(marker.read_bytes())!=dict(schema=1,purpose='recovery-short-validation',git_common_dir=str(common.resolve())):raise ValueError('Foreign validation storage')
    repo.current(a.claim)
    if repo.dirty():raise ValueError('Commit source/proofs first')
    flow.preflight(storage,a.workers)
    token=repo.token_path(a.claim).read_bytes();repo.local=storage;target=repo.token_path(a.claim)
    if target.exists()and target.read_bytes()!=token:raise ValueError('Different owner token')
    target.write_bytes(token)
    commands=[[sys.executable,'tools/recovery.py','setup','--skip-venv'],
              [sys.executable,'tools/recovery_flow.py','check','--cache',str(a.cache)],
              [sys.executable,'tools/recovery_flow.py','execute','--cache',str(a.cache),'--storage',str(storage),'--workers',str(a.workers)],
              [sys.executable,'tools/recovery.py','ledger','--check']]
    if a.allow_cold_history:commands[2].append('--allow-cold-history')
    result=repo.validate(a.claim,commands)
    execution=json.loads((Path(result['worktree'])/'.local/flow63-execution.json').read_bytes())
    if not execution['passed']or not execution['complete']or execution['head']!=result['head']:raise ValueError('Incomplete execution')
    (original/(a.claim+'.validation.json')).write_bytes((storage/(a.claim+'.validation.json')).read_bytes())
    if result['head']!=repo.rev()or any(q['exit_code']for q in result['commands']):raise ValueError('Invalid guarded receipt')
    print(json.dumps(dict(status='passed',head=result['head'],commands_passed=len(commands),fresh=len(execution['results'])-1,receipt=str(storage/(a.claim+'.validation.json')))))

if __name__=='__main__':main()
