#!/usr/bin/env python3
"""Opt-in validated cache54 path. The original recovery CLI remains unchanged."""
import argparse,importlib,json,sys,types
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Validation54 requires enabled assertions')
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'decomp/toolchain/c3'))
import fixed_image_cached
engine=importlib.import_module('_c3_validation54.engine')
def main():
 ap=argparse.ArgumentParser();ap.add_argument('action',choices=['execute','benchmark','validate','check','build'])
 ap.add_argument('--cache',type=Path,required=True);ap.add_argument('--claim');ap.add_argument('--storage',type=Path);ap.add_argument('--workers',type=int,default=2)
 ap.add_argument('--project',type=Path,default=ROOT/'decomp/recovered');ap.add_argument('--output',type=Path);ap.add_argument('--allow-changes',action='store_true')
 a=ap.parse_args();fixed_image_cached.configure(a.cache)
 if a.action=='build':print(json.dumps(fixed_image_cached.build_project(a.project,a.project/'tools/nasm.exe',a.output,a.allow_changes,a.workers),indent=2))
 elif a.action=='execute':
  result=engine.run(a.workers);(ROOT/'.local/cache54-execution.json').write_text(json.dumps(result,indent=2)+'\n',newline='\n');print(json.dumps(result,indent=2))
 elif a.action=='check':
  checks=importlib.import_module('_c3_validation54.checks');print(json.dumps(checks.run(),indent=2))
 elif a.action=='benchmark':
  benchmark=importlib.import_module('_c3_validation54.benchmark');print(json.dumps(benchmark.run(a.workers),indent=2))
 else:
  if not a.claim or not a.storage:raise ValueError('validate requires --claim and owned --storage')
  # Existing protocol guards are unchanged; only the obligation execution command differs.
  sys.path.insert(0,str(ROOT/'decomp/experiments/save-replay-37'))
  spec=importlib.util.spec_from_file_location('_v54_short_protocol',ROOT/'decomp/experiments/save-replay-37/validate_short.py');m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
  repo=m.short_repository()(ROOT);original=repo.local;storage=a.storage.resolve();common=Path(repo.git('rev-parse','--git-common-dir').stdout.strip())
  if not common.is_absolute():common=ROOT/common
  common=common.resolve();storage.relative_to(common.parent)
  if common==storage or common in storage.parents:raise ValueError('Storage overlaps Git metadata')
  marker=storage/'.recovery-short-validation.json';expected={'schema':1,'purpose':'recovery-short-validation','git_common_dir':str(common)}
  if not marker.exists()or json.loads(marker.read_bytes())!=expected:raise ValueError('Use existing owned short validation storage')
  repo.current(a.claim)
  if repo.dirty():raise ValueError('Commit proposed source/checks first')
  repo.local=storage;target=repo.token_path(a.claim)
  repo.local=original;token=repo.token_path(a.claim).read_bytes();repo.local=storage
  if target.exists()and target.read_bytes()!=token:raise ValueError('Different stored token')
  target.write_bytes(token)
  commands=[[sys.executable,'tools/recovery.py','setup','--skip-venv'],[sys.executable,'tools/recovery_fast.py','check','--cache',str(a.cache)], [sys.executable,'tools/recovery_fast.py','execute','--cache',str(a.cache),'--workers',str(a.workers)], [sys.executable,'tools/recovery.py','ledger','--check']]
  result=repo.validate(a.claim,commands)
  data=(storage/(a.claim+'.validation.json')).read_bytes();(original/(a.claim+'.validation.json')).write_bytes(data)
  if result['head']!=repo.rev()or any(q['exit_code']for q in result['commands']):raise ValueError('Invalid optimized guarded receipt')
  print(json.dumps(dict(status='passed',head=result['head'],commands_passed=len(commands),receipt=str(storage/(a.claim+'.validation.json'))),indent=2))
if __name__=='__main__':main()
