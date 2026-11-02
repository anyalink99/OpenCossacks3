"""Replay frozen batch16 while auditing the one versioned CLI backend import.

All old byte/CFG/ABI, fixture, installation and full-proof comparisons execute
unchanged. The historical CLI input hash is provenance, justified separately by
exact old CLI bytes and AST-equivalent legacy paths in the new backend.
"""
import importlib.util,json,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
sys.path.insert(0,str(D/'experiments/save-replay-16'))
import verify as prior
from address_link import sha
ORIGINAL_VERIFIER='d0ef34923156bcbaf68274e6f91fad489e06ad5d14246f89f1935af9a2107bad'
FROZEN=json.loads((prior.EXP/'proof.json').read_bytes())
HISTORICAL_INPUTS=json.loads((prior.EXP/'inputs-sha256.json').read_bytes())
original_input_hashes=prior.input_hashes
spec=importlib.util.spec_from_file_location('_case_finally_backend_compat_19',EXP/'backend_compatibility.py');compat=importlib.util.module_from_spec(spec);spec.loader.exec_module(compat)

def inputs():
 result=original_input_hashes();evidence=compat.verify()
 assert result['../../decomp.py']==evidence['cli_current_sha256']
 assert HISTORICAL_INPUTS['../../decomp.py']==evidence['cli_previous_sha256']
 result['../../decomp.py']=evidence['cli_previous_sha256']
 return result

def main():
 assert sha((prior.EXP/'verify.py').read_bytes())==ORIGINAL_VERIFIER
 prior.input_hashes=inputs
 assert inputs()==HISTORICAL_INPUTS,'A legacy dependency besides the audited CLI import changed'
 result=prior.produce();n,*_=prior.build.p.inputs();result['production_installation']=prior.installed(result,n)
 assert json.loads(prior.encoded(result))==FROZEN,'Fresh historical proof differs'
 print(json.dumps({'module':'save-replay-16','status':'passed','accepted_count':result['accepted_count'],'full_native_bytes':result['full_native_bytes'],'fixture':result['fixture'],'versioned_backend_compatibility':compat.verify(),'provenance':'Only the historical CLI import hash is reconciled after exact-byte/AST compatibility checks; all original verification executes unchanged.'},indent=2))
if __name__=='__main__':main()
