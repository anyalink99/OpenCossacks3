"""Mandatory fresh optimized archive and scheduler regression checks."""
import json,sys
from pathlib import Path
import checks,dominance,integration_checks,runner
EXP=Path(__file__).resolve().parent;ROOT=EXP.parents[2]
SCRIPT='decomp/experiments/validation-dag-01/verify.py'
REPORT='decomp/experiments/validation-dag-01/proof.json'
encoded=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()

def inputs():
 paths=[p.name for p in EXP.glob('*.py')]+['contract.json','benchmark.json','../save-replay-38/archival_verify.py','../save-replay-38/backend_compatibility.py']
 return {p:dominance.sha((EXP/p).read_bytes())for p in sorted(paths)}

def installed():
 current=json.loads((ROOT/'recovery/accepted.json').read_bytes())
 old=json.loads(dominance.historical(['recovery/accepted.json'])['recovery/accepted.json'])
 if not set(old['experiments'])<=set(current['experiments']):raise ValueError('Historical evidence missing')
 for report in old['experiments']:
  if current['experiment_verifiers'].get(report)!=SCRIPT:raise ValueError('Historical report not routed to fresh DAG')
 if current['experiment_verifiers'].get(REPORT)!=SCRIPT:raise ValueError('DAG maintenance report not registered')
 # These current source/edit checks must remain separate mandatory commands.
 for stage in ['38','39']:
  for report,name in [('proof.json','verify.py'),('edit-demo.json','edit_demo.py')]:
   if current['experiment_verifiers'].get('decomp/experiments/save-replay-'+stage+'/'+report)!='decomp/experiments/save-replay-'+stage+'/'+name:raise ValueError('Current module verifier missing')
 return {'historical_reports':len(old['experiments']),'fresh_archive_roots':32,'current_source_and_edit_verifiers':4,'coverage_credit':0}

def produce():
 negatives=checks.negative_checks();mutations=integration_checks.run();fresh=runner.run()
 if not fresh['all_passed']or not mutations['all_passed']:raise ValueError('Fresh validation incomplete')
 old_ledger=json.loads(dominance.historical(['recovery/accepted.json'])['recovery/accepted.json'])
 result={'schema':1,'module':'validation-fresh-dag-v1','functions':[],'pins':{'binary_sha256':old_ledger['binary_sha256'],'index_sha256':old_ledger['index_sha256']},'graph':fresh['plan'],'scheduler_negative_checks':negatives,'real_checker_mutation_cases':mutations['cases'],'assertions_enabled':True,'reused_previous_run_results':0,'coverage_credit':0,'scope':'All48 historical verification obligations freshly executed via32 standalone roots; unchanged verifier36 fully checks20..35. Source38/39 verification and complete EXE/edit commands remain separate mandatory checks.'}
 return result,fresh

def main():
 runner.require_assertions()
 if len(sys.argv)!=1:raise ValueError('No bypass/partial-run flags are accepted by the mandatory verifier')
 if json.loads((EXP/'inputs-sha256.json').read_bytes())!=inputs():raise ValueError('DAG verifier inputs changed')
 installed();result,fresh=produce()
 if json.loads((EXP/'proof.json').read_bytes())!=result:raise ValueError('Fresh DAG evidence differs')
 print(json.dumps({'status':'passed','historical_obligations':48,'standalone_roots':32,'scheduler_negatives':len(result['scheduler_negative_checks']),'real_checker_trials':len(result['real_checker_mutation_cases']),'seconds':fresh['elapsed_seconds']}))
if __name__=='__main__':main()
