"""Fresh cache regressions and preservation checks; zero recovered source credit."""
import importlib,json,subprocess,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Validation54 requires enabled assertions')
ROOT=Path(__file__).resolve().parents[3];EXP=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT/'decomp/toolchain/c3'))
import fixed_image_cached
backend=importlib.import_module('_c3_validation54.backend');engine=importlib.import_module('_c3_validation54.engine')
SHA=backend.SHA
encoded=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
REPORT='decomp/experiments/validation-cache-54/proof.json'
SCRIPT='decomp/experiments/validation-cache-54/verify.py'

def inputs():
 paths=list(EXP.glob('*.py'))+[EXP/q for q in ['legacy-pins.json','edit-pins.json','benchmark.json']]+[ROOT/'tools/recovery_fast.py',ROOT/'decomp/toolchain/c3/fixed_image_cached.py']
 return {p.relative_to(ROOT).as_posix():SHA(p.read_bytes())for p in sorted(paths)}

def produce():
 checks=importlib.import_module('_c3_validation54.checks').run()
 native=importlib.import_module('_c3_validation54.native_checks').run();native.pop('cache')
 preservation=importlib.import_module('_c3_validation54.preservation_checks').run()
 engine.preservation();pins=backend.audit();benchmark=json.loads((EXP/'benchmark.json').read_bytes())
 if not benchmark['reference_inputs_equal']or not benchmark['history_warm']['reused']or benchmark['history_cold']['reused']or len(benchmark['edit_results'])!=4:raise ValueError('Incomplete comparison evidence')
 rejected=[]
 for path in [Path(__file__),ROOT/'tools/recovery_fast.py']:
  p=subprocess.run([sys.executable,'-O',str(path)],capture_output=True,text=True,timeout=20)
  if p.returncode==0 or 'Validation54 requires enabled assertions'not in p.stderr:raise ValueError('Disabled assertion execution accepted')
  rejected.append(path.relative_to(ROOT).as_posix())
 ledger=engine.epoch_ledger()
 return dict(schema=1,module='validation-cache-54',functions=[],pins={k:ledger[k]for k in ['binary_sha256','index_sha256']},epoch=engine.reference.EPOCH,legacy=pins,cache_negatives=checks,native_compiler_trials=native,preservation_mutations=preservation,optimized_execution_rejected=rejected,coverage_credit=0,benchmark_sha256=SHA((EXP/'benchmark.json').read_bytes()),scope='Opt-in local authenticated artifacts and historical results. Unchanged legacy checker code; exact full baseline and four unchanged edited-EXE proofs compared. Fresh protected-input checks remain mandatory. Unknown inputs fall back to original compilation; changed historical inputs refuse cached validation.')

def main():
 if sys.argv[1:]not in [[],['--freeze']]:raise ValueError('Unknown verification arguments')
 freeze=sys.argv[1:]==['--freeze']
 if not freeze and json.loads((EXP/'inputs-sha256.json').read_bytes())!=inputs():raise ValueError('Validation54 inputs changed')
 ledger=json.loads((ROOT/'recovery/accepted.json').read_bytes())
 if not freeze and (REPORT not in ledger['experiments']or ledger['experiment_verifiers'].get(REPORT)!=SCRIPT):raise ValueError('Maintenance verifier missing')
 result=produce()
 if freeze:(EXP/'proof.json').write_bytes(encoded(result));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 elif json.loads((EXP/'proof.json').read_bytes())!=result:raise ValueError('Validation54 proof differs')
 print(json.dumps(dict(passed=True,cache_checks=result['cache_negatives']['checks'],native_trials=result['native_compiler_trials']['checks'],preservation_mutations=len(result['preservation_mutations']['cases']),coverage_credit=0)))
if __name__=='__main__':main()
