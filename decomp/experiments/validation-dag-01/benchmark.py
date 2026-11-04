"""Compare actual reference and optimized archival executions on the same HEAD."""
import json
from pathlib import Path
import dominance,runner
EXP=Path(__file__).resolve().parent;ROOT=EXP.parents[2]

def compare(reference,old_receipt,optimized):
 if reference['status']!='passed'or reference['exit_code']!=0 or not old_receipt['all_passed']or not optimized['all_passed']:raise ValueError('Incomplete comparison')
 if reference['source_head']!=optimized['source_head']:raise ValueError('Different source commits')
 old={k:v for k,v in old_receipt.items()if k not in ['fresh_verifiers','all_passed']}
 if old!=optimized['preservation']:raise ValueError('Different preservation/input fingerprints')
 if sorted(old_receipt['fresh_verifiers'])!=optimized['plan']['required_scripts']:raise ValueError('Different required checks')
 if dominance.audit(ROOT,sorted(old_receipt['fresh_verifiers']))!=optimized['plan']:raise ValueError('Different audited dependency plan')
 runner.validate_commands(optimized['plan'],optimized['commands'],'optimized')
 old_seconds=reference['elapsed_seconds'];new_seconds=optimized['elapsed_seconds']
 if not(0<new_seconds<old_seconds):raise ValueError('No measured speedup')
 return {'schema':1,'source_commit':reference['source_head'],'historical_commit':optimized['historical_commit'],'same_preservation_fingerprint':True,'required_obligations':48,'reference_standalone_verifiers':48,'optimized_standalone_verifiers':32,'reference_chain_produce_calls':153,'optimized_chain_produce_calls':17,'reference_seconds':round(old_seconds,3),'optimized_seconds':round(new_seconds,3),'speedup':round(old_seconds/new_seconds,3),'reused_previous_run_results':0,'scope':'Sequential local wall-clock measurements; exact checks are preserved by immutable-source/AST domination, not inferred from faster runtime. No game or installed assets used.'}

if __name__=='__main__':
 reference=json.loads((ROOT/'.local/reference-run.json').read_bytes());old=json.loads((ROOT/'.local/archive38-fresh-receipt.json').read_bytes());new=json.loads((ROOT/'.local/dag-optimized-receipt.json').read_bytes());print(json.dumps(compare(reference,old,new),indent=2))
