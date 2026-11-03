"""Pool collision increment; invokes unchanged strict linker/CFG checkers.

A separate exact eight-byte constructor envelope adds no changes to old checkers.
Original graph/address proofs cover all ordinary bodies; strict constructors and
structural factory/array contracts cover allocation and managed data.
"""
import argparse,copy,importlib.util,json,subprocess,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent

def module(name,path):
 spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
sys.path.insert(0,str(D/'experiments/save-replay-31'))
previous=module('_collision_preserved32',D/'experiments/save-replay-32/verify.py');core=previous.core
build=module('_collision_build33',EXP/'build.py')
# Reuse generic native preimage checks unchanged, with this increment's pins.
services=module('_navigation_native_preimages31',D/'experiments/save-replay-31/native_contract.py')
from address_link import sha,load_pe
from graph_link import bounded_body
from fixed_image import compile_pascal
COUNT=11;LIMIT=3195;UNIT='pascal-pool-collision';encoded=core.encoded
DEPENDENCY_UNITS=[]

def sources():
 paths=list((D/'recovered'/UNIT).iterdir())
 return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(paths)if p.suffix in ['.pas','.dpr','.inc']}

def inputs():
 paths=[p.name for p in EXP.iterdir()if p.suffix=='.py']+['targets.json','native-bindings.json','retained-native.json','prior-source-bindings.json']
 paths+=['../save-replay-32/'+x for x in ['verify.py','build.py','proof.json','inputs-sha256.json']]
 paths+=['../save-replay-31/native_contract.py','../save-replay-18/metadata_contract.py','../glscene-lifecycle-20261025/constructor_bounds.py']
 paths+=['../save-replay-20/'+x for x in ['verify.py','build.py','metadata_contract.py','runtime_contract.py','proof.json','inputs-sha256.json']]
 paths+=['../../toolchain/c3/'+x for x in core.ORIGINAL_CHECKERS]
 paths+=['../../toolchain/c3/'+x for x in ['fixed_image.py','ghidra_rpc_pilot.py']]
 paths+=['../../reference/'+x for x in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return {p:sha((EXP/p).read_bytes())for p in sorted(paths)}

def preserved_stage():
 assert json.loads((previous.EXP/'inputs-sha256.json').read_bytes())==previous.inputs()
 r,n=previous.produce();r['production_installation']=previous.installed(r,n)
 assert json.loads((previous.EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 return {'stage':'save-replay-32','proof_sha256':sha(encoded(r)),'fixture_checks':r['carriers'][0]['fixture']['checks'],'previous_stage':r['preserved_previous_verification'],'contract':'The entire unchanged batch32 proof and its complete preceding proof chain are freshly reproduced.'}

def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='CollisionChecks.dpr',output_image='CollisionChecks.exe');compile_pascal(out,cfg)
 test=subprocess.run([str(out/'src/build/CollisionChecks.exe')],capture_output=True,text=True,timeout=45);assert test.returncode==0,test.stdout+test.stderr
 words=next(x for x in test.stdout.splitlines()if x.startswith('checks ')).split();assert tuple(map(int,[words[1],words[3],words[5]]))==(5558,10350,72),test.stdout
 return {'program':'CollisionChecks','checks':5558,'model_calls':10350,'cases':72,'scope':'Owned CPU fixtures execute all eleven complete source bodies: exact layouts/defaults, 15 occupancy/label combinations, cached versus explicit refresh semantics, callback ordering, rectangle refresh, all 25 dimension pairs 0..8, independent dyadic profile sizes and preserved settings, node clears and cell replacement, non-square full/point masks at zero/quarter-turn, clipping, nearest-even FPU rounding, 22 constructor factory failures and a service failure. A model destructor tracks owned synthetic resources; live model allocations return to zero. Native factories, collection storage, destructors, mask reads, topology and profile-delta services remain explicit models. Natural engine lifetime, rendering, allocation failures during destructive resize and natural map/save/replay execution remain unverified.'}

def prepare_rows(r,c,n,index,names):
 rows=r['functions'];assert len(rows)==COUNT and all(q['status']=='proved'for q in rows)
 for row in rows:
  code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native']);expected=sum(q['end']-q['start']for q in index['ranges'][str(row['va'])]['chunks'])
  assert len(code)==len(raw)==row['size']==expected
  row.update(name=row['map_symbol'].split('.',1)[1],carrier='collision',status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in build.p.decode(code,row['compiled_va'])],compiled_finally_handlers=[])
  row['native_chunks']=index['ranges'][str(row['va'])]['chunks'];row['indexed_bytes']=sum(q['end']-q['start']for q in row['native_chunks']);row['outside_index_bytes']=row['size']-row['indexed_bytes']
  assert row['outside_index_bytes']==0
  for key,other in index['ranges'].items():
   if int(key)!=row['va']:assert not any(q['start']<row['va']+row['size']and row['va']<q['end']for q in other['chunks'])
  assert core.replay(code,row,c,core.link_proof(row))==raw
 return rows

def bounds_negatives(c,rows,names):
 checks=[]
 for row in rows:
  at=row['compiled_va'];upper=at+row['size']-1;helpers=(names['System.@ClassCreate'],names['System.@AfterConstruction'])
  try:
   if row['va']==0x7d719c:
    import frame8_constructor;frame8_constructor.bounded(c,at,upper,helpers)
   elif row['va']==0x7d715c:build.constructor_body(c,at,upper,helpers)
   else:bounded_body(c,at,upper,profile='recovery')
  except(AssertionError,ValueError):checks.append({'case':'truncated_%08X'%row['va'],'rejected':True})
  else:raise AssertionError('Accepted truncated complete body')
 return checks

def installed(r,n):
 layers=[x for x in json.loads((D/'recovered/project.json').read_bytes())['pascal_layers']if x.get('module')=='save-replay-33-collision'];assert len(layers)==1
 x=layers[0];assert x['origin']=='recovered_pascal'and x['source_directory']==UNIT and x['unit_directories']==DEPENDENCY_UNITS
 assert x['entry_point']=='CollisionProbe.dpr'and x['output_image']=='CollisionProbe.dll'
 assert x['sources']==[{'path':p,'sha256':h}for p,h in sorted(r['sources'].items())]
 assert x['functions']==core.layer_functions(r,'collision',n)
 return {'layers':1,'functions':COUNT,'status':'Exact complete production whitelist. Only the eleven complete pool bodies are installed; previously accepted grid helpers, native/model facades, borrowed views and fixture VMTs receive no duplicate installation or credit.'}

def produce():
 gate=preserved_stage();targets=json.loads((EXP/'targets.json').read_bytes());assert len(targets)==len(set(targets.values()))==COUNT
 for name,digest in core.ORIGINAL_CHECKERS.items():assert sha((D/'toolchain/c3'/name).read_bytes())==digest
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=prepare_rows(r,c,n,index,names)
 accepted={q['va']for q in json.loads((EXP/'prior-source-bindings.json').read_bytes())['functions']};assert not(accepted&{q['va']for q in rows})
 assert accepted<={q['va']for q in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']}
 saved=core.EXP
 try:core.EXP=EXP;dependencies=core.dependencies(rows,c,n,names,bindings,entries,targets)
 finally:core.EXP=saved
 saved=services.EXP
 try:services.EXP=EXP;preimages=services.check(n,index);preimage_negatives=services.negative_checks(n,index);preimages['contract']='Complete native service preimages and indirect factory/default preimages; retained methods, CPU models and fixture VMTs receive no source credit. Prefix views never authorize native allocation, destruction or managed copying.'
 finally:services.EXP=saved
 carrier={'group':'collision','entry_point':cfg['entry_point'],'output_image':cfg['output_image'],'functions':COUNT,'dependencies':dependencies,'negative_checks':core.mutation_checks(rows,c),'metadata':r['typeinfo_bindings'],'retained_native_contract':preimages,'retained_native_negative_checks':preimage_negatives,'bounds_negative_checks':bounds_negatives(c,rows,names),'contract_negative_checks':module('_collision_negatives',EXP/'checks.py').negative(c,n,names,rows),'fixture':fixture(out,cfg)}
 result={'schema':1,'module':'save-replay-33','functions':rows,'carriers':[carrier],'binding_names':r['binding_names'],'sources':sources(),'pins':r['pins'],'accepted_count':COUNT,'hard_full_native_byte_limit':LIMIT,'unchanged_original_checkers':core.ORIGINAL_CHECKERS,'preserved_previous_verification':gate,'full_native_bytes':3195,'indexed_bytes':3195,'outside_index_bytes':0,'deferred':json.loads((EXP/'retained-native.json').read_bytes())['remaining_scope']}
 return result,n

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not a.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce();r['production_installation']=installed(r,n)
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
