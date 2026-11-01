"""Replay frozen batch17 with its original dependency provenance, not today's ledger.

The original checker/proof files remain unchanged. Only the descriptive native
versus reused-source classification uses the pinned historical snapshot. Every
body, runtime span, native prefix hash, input hash and production whitelist is
freshly checked by the original producer and compared to the complete old proof.
"""
import json,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'experiments/save-replay-17'))
import verify as prior
from address_link import sha,image_bytes
from runtime_identity import normalized
FROZEN=json.loads((prior.EXP/'proof.json').read_bytes())
HISTORICAL_SOURCE={x['native_va']for c in FROZEN['carriers']for x in c['dependencies']['reused_source']}
ORIGINAL_VERIFIER='2a60cb716fdde3b056e6372614f04df32646c8e7e90496f18dcec05e4fd0416a'

def dependencies(rows,c,n,names,bindings,entries,targets):
 used={x['compiled_target']for row in rows for x in row['patches']};stock=[];native=[];prior=[]
 accepted=HISTORICAL_SOURCE
 for name,at in sorted(names.items()):
  if at not in used or at not in bindings or name in targets:continue
  target=bindings[at]
  if name.startswith('C3'):
   row={'symbol':name,'native_va':target,'source_credit':False}
   if target in accepted or target in set(targets.values()):prior.append(row|{'contract':'Target proved by this increment or prior accepted ledger; this helper receives no duplicate credit'})
   else:native.append(row|{'native_prefix_size':32,'native_prefix_sha256':sha(image_bytes(n,target,32))})
  elif name.startswith(('System.','Classes.','SysUtils.')):
   upper=min(x['address']for x in entries if x['segment']==1 and x['address']>at)
   code=image_bytes(c,at,upper-at);raw=image_bytes(n,target,len(code));a,al=normalized(c,code,at);b,bl=normalized(n,raw,target)
   assert a==b and al==bl,('Runtime ABI mismatch',name,hex(target))
   stock.append({'symbol':name,'native_va':target,'map_span':len(code),'compiled_sha256':sha(code),'native_sha256':sha(raw),'normalized_sha256':sha(a),'source_credit':False})
 return{'stock_abi_spans':stock,'native_facades':native,'reused_source':prior}
def main():
 assert sha((prior.EXP/'verify.py').read_bytes())==ORIGINAL_VERIFIER
 assert json.loads((prior.EXP/'inputs-sha256.json').read_bytes())==prior.input_hashes()
 prior.dependencies=dependencies
 result=prior.produce();n,*_=prior.build.p.inputs()
 result['production_installation']=prior.installed(result,n)
 assert json.loads(prior.encoded(result))==FROZEN,'Fresh historical proof differs'
 print(json.dumps({'module':'save-replay-17','status':'passed','accepted_count':result['accepted_count'],'full_native_bytes':result['full_native_bytes'],'fixture':result['fixture'],'provenance':'Pinned historical native/reused dependency classification; all original byte, ABI and installation checks remain active'},indent=2))
if __name__=='__main__':main()
