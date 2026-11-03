"""Fresh full-body topology API proof; original CFG/address/SEH checkers unchanged."""
import argparse,copy,importlib.util,json,subprocess,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def module(name,path):
 spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
sys.path.insert(0,str(D/'experiments/save-replay-31'))
previous=module('_api_preserved35',EXP.parent/'save-replay-35/verify.py');core=previous.core
build=module('_api_build36',EXP/'build.py')
services=module('_lifetime_native31',EXP.parent/'save-replay-31/native_contract.py')
layout=module('_api_factory36',EXP/'factory_contract.py')
from address_link import sha
from graph_link import bounded_body
from fixed_image import compile_pascal
COUNT=61;LIMIT=6115;UNIT='pascal-topology-api';DEPENDENCY_UNITS=['pascal-topology-storage'];encoded=core.encoded
REUSED=set()
FIXTURE_CHECKS=415;FIXTURE_CALLS=862;FIXTURE_CASES=67

def sources():
 paths=list((D/'recovered'/UNIT).iterdir())+[D/'recovered/pascal-topology-storage/C3TopologyStorage.pas']
 return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(paths)if p.suffix in ['.pas','.dpr','.inc']}

def inputs():
 paths=[p.name for p in EXP.iterdir()if p.suffix=='.py']+['targets.json','native-bindings.json','retained-native.json','prior-source-bindings.json']
 paths+=['../save-replay-35/'+x for x in ['verify.py','build.py','proof.json','inputs-sha256.json','factory_contract.py']]
 paths+=['../save-replay-31/native_contract.py','../save-replay-18/metadata_contract.py','../save-replay-20/metadata_contract.py','../save-replay-33/array_contract.py']
 paths+=['../../toolchain/c3/'+x for x in core.ORIGINAL_CHECKERS]
 paths+=['../../toolchain/c3/'+x for x in ['fixed_image.py','ghidra_rpc_pilot.py']]
 paths+=['../../reference/'+x for x in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return {p:sha((EXP/p).read_bytes())for p in sorted(paths)}

def preserved_stage():
 assert json.loads((previous.EXP/'inputs-sha256.json').read_bytes())==previous.inputs()
 saved_factory=sys.modules.get('factory_contract')
 sys.modules['factory_contract']=module('_api_preserved_factory35',previous.EXP/'factory_contract.py')
 try:r,n=previous.produce();r['production_installation']=previous.installed(r,n)
 finally:
  if saved_factory is None:sys.modules.pop('factory_contract',None)
  else:sys.modules['factory_contract']=saved_factory
 assert json.loads((previous.EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 return {'stage':'save-replay-35','proof_sha256':sha(encoded(r)),'fixture_checks':r['carriers'][0]['fixture']['checks'],'previous_stage':r['preserved_previous_verification'],'contract':'The entire unchanged batch35 proof and its complete preceding proof chain are freshly reproduced.'}

def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='TopologyAPIChecks.dpr',output_image='TopologyAPIChecks.exe');compile_pascal(out,cfg)
 test=subprocess.run([str(out/'src/build/TopologyAPIChecks.exe')],capture_output=True,text=True,timeout=45);assert test.returncode==0,test.stdout+test.stderr
 words=next(x for x in test.stdout.splitlines()if x.startswith('checks ')).split()
 assert tuple(map(int,[words[1],words[3],words[5]]))==(FIXTURE_CHECKS,FIXTURE_CALLS,FIXTURE_CASES),test.stdout
 return {'program':'TopologyAPIChecks','checks':FIXTURE_CHECKS,'model_calls':FIXTURE_CALLS,'cases':FIXTURE_CASES,'scope':'Owned CPU fixtures invoke all61 complete API bodies: borrowed layout offsets, original84-byte topology allocation contract, missing/default policies, all property pairs and real accepted setters, matrix/index/stride queries, positive/negative coordinate conversion, every retained-call argument, repeated Current lookup, object/group resolution, name reference balance including exceptions, High-1 legacy goal flags, managed contour cleanup and nontransactional angle behavior. Thread context, handles, flags lookup, constructor and geometry/search/file services are explicit models; existing storage/setter bodies execute as real Pascal. Natural script/engine/game/save/replay execution remains unverified.'}


def prepare_rows(r,c,n,index,names):
 rows=r['functions'];assert len(rows)==COUNT and all(q['status']=='proved'for q in rows)
 for row in rows:
  code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native'])
  chunks=index['ranges'][str(row['va'])]['chunks']
  expected=sum(q['end']-q['start']for q in chunks)
  assert len(code)==len(raw)==row['size']==expected
  row.update(name=row['map_symbol'].split('.',1)[1],carrier='api',status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in build.p.decode(code,row['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']])
  row['native_chunks']=chunks;row['indexed_bytes']=sum(q['end']-q['start']for q in chunks);row['outside_index_bytes']=row['size']-row['indexed_bytes']
  assert row['outside_index_bytes']==0
  for key,other in index['ranges'].items():
   if int(key)!=row['va']:assert not any(q['start']<row['va']+row['size']and row['va']<q['end']for q in other['chunks'])
  assert core.replay(code,row,c,core.link_proof(row))==raw
 assert sum(x['size']for x in rows)==LIMIT
 return rows

def bounds_negatives(c,rows,names):
 checks=[]
 for row in rows:
  try:bounded_body(c,row['compiled_va'],row['compiled_va']+row['size']-1,profile='recovery',finally_handlers=(names['System.@HandleFinally'],))
  except(AssertionError,ValueError):checks.append({'case':'truncated_%08X'%row['va'],'rejected':True})
  else:raise AssertionError('Accepted truncated complete body')
 return checks

def installed(r,n):
 layers=[x for x in json.loads((D/'recovered/project.json').read_bytes())['pascal_layers']if x.get('module')=='save-replay-36-api'];assert len(layers)==1
 x=layers[0];assert x['origin']=='recovered_pascal'and x['source_directory']==UNIT and x['unit_directories']==DEPENDENCY_UNITS
 assert x['entry_point']=='TopologyAPIProbe.dpr'and x['output_image']=='TopologyAPIProbe.dll'
 assert x['sources']==[{'path':p,'sha256':h}for p,h in sorted(r['sources'].items())]
 assert x['functions']==core.layer_functions(r,'api',n)
 return {'layers':1,'functions':COUNT,'status':'Exact61 complete API bodies; all previous layers remain unchanged and no model facade or compiler VMT is installed.'}


def current(gate):
 targets=json.loads((EXP/'targets.json').read_bytes());assert len(targets)==len(set(targets.values()))==COUNT
 for name,digest in core.ORIGINAL_CHECKERS.items():assert sha((D/'toolchain/c3'/name).read_bytes())==digest
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=prepare_rows(r,c,n,index,names)
 accepted={q['va']for q in json.loads((EXP/'prior-source-bindings.json').read_bytes())['functions']};assert accepted&{q['va']for q in rows}==REUSED
 assert accepted<={q['va']for q in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']}
 saved=core.EXP
 try:core.EXP=EXP;dependencies=core.dependencies(rows,c,n,names,bindings,entries,targets)
 finally:core.EXP=saved
 saved=services.EXP
 try:services.EXP=EXP;preimages=services.check(n,index);preimage_negatives=services.negative_checks(n,index)
 finally:services.EXP=saved
 carrier={'group':'api','entry_point':cfg['entry_point'],'output_image':cfg['output_image'],'functions':COUNT,'dependencies':dependencies,'negative_checks':core.mutation_checks(rows,c),'metadata':r['typeinfo_bindings'],'owning_layout':layout.check(c,n,names),'layout_negative_checks':layout.negative(c,n,names),'retained_native_contract':preimages,'retained_native_negative_checks':preimage_negatives,'bounds_negative_checks':bounds_negatives(c,rows,names),'fixture':fixture(out,cfg)}
 result={'schema':1,'module':'save-replay-36','functions':rows,'carriers':[carrier],'binding_names':r['binding_names'],'sources':sources(),'pins':r['pins'],'accepted_count':COUNT,'hard_full_native_byte_limit':LIMIT,'unchanged_original_checkers':core.ORIGINAL_CHECKERS,'preserved_previous_verification':gate,'full_native_bytes':6115,'indexed_bytes':6115,'outside_index_bytes':0,'new_indexed_bytes':6115,'deferred':json.loads((EXP/'retained-native.json').read_bytes())['remaining_scope']}
 return result,n

def produce():return current(preserved_stage())
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not a.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce();r['production_installation']=installed(r,n)
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes','new_indexed_bytes']},indent=2))
if __name__=='__main__':main()
