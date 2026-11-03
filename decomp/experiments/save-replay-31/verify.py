"""Complete object planning proof with the unchanged full previous chain."""
import argparse,copy,importlib.util,json,subprocess,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def module(name,path):
 spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
sys.path.insert(0,str(D/'experiments/save-replay-30'))
previous=module('_smoothing_preserved_verify29',D/'experiments/save-replay-30/verify.py');core=previous.core
build=module('_geometry_build29',EXP/'build.py')
metadata=module('_geometry_preserved_metadata20',D/'experiments/save-replay-20/metadata_contract.py')
services=module('_geometry_services28',EXP/'native_contract.py')
from address_link import sha
from fixed_image import compile_pascal
COUNT=1;LIMIT=10044;UNIT='pascal-route-planning';encoded=core.encoded
DEPENDENCY_UNITS=['pascal-topology-storage']
FIXTURE_UNITS=[]
def sources():
 paths=list((D/'recovered'/UNIT).iterdir())
 for unit in DEPENDENCY_UNITS+FIXTURE_UNITS:paths+=list((D/'recovered'/unit).glob('*.pas'))+list((D/'recovered'/unit).glob('*.inc'))
 # The contour CPU helper host is not a dependency of this carrier.
 paths=[p for p in paths if p.name!='C3ContourFixtures.pas']
 return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(paths)if p.suffix in ['.pas','.dpr','.inc']}
def inputs():
 paths=[p.name for p in EXP.iterdir()if p.suffix=='.py']+['targets.json','native-bindings.json','retained-native.json','prior-source-bindings.json']
 paths+=['../save-replay-30/'+x for x in ['verify.py','build.py','proof.json','inputs-sha256.json']]
 paths+=['../save-replay-20/'+x for x in ['verify.py','build.py','metadata_contract.py','runtime_contract.py','proof.json','inputs-sha256.json']]
 paths+=['../save-replay-30/native_contract.py']
 paths+=['../../toolchain/c3/'+x for x in core.ORIGINAL_CHECKERS]
 paths+=['../../toolchain/c3/'+x for x in ['fixed_image.py','ghidra_rpc_pilot.py']]
 paths+=['../../reference/'+x for x in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return {p:sha((EXP/p).read_bytes())for p in sorted(paths)}
def preserved_stage():
 assert json.loads((previous.EXP/'inputs-sha256.json').read_bytes())==previous.inputs()
 r,n=previous.produce();r['production_installation']=previous.installed(r,n)
 assert json.loads((previous.EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 return {'stage':'save-replay-30','proof_sha256':sha(encoded(r)),'fixture_checks':r['carriers'][0]['fixture']['checks'],'previous_stage':r['preserved_previous_verification'],'contract':'The entire unchanged batch30 proof, prerequisites, original metadata and allocator tests are freshly reproduced.'}
def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='PlanningChecks.dpr',output_image='PlanningChecks.exe');compile_pascal(out,cfg)
 r=subprocess.run([str(out/'src/build/PlanningChecks.exe')],capture_output=True,text=True,timeout=45);assert r.returncode==0,r.stdout+r.stderr
 words=next(x for x in r.stdout.splitlines()if x.startswith('checks ')).split();assert tuple(map(int,[words[1],words[3],words[5]]))==(148370,71044,580),r.stdout
 return {'program':'PlanningChecks','checks':148370,'model_calls':71044,'cases':580,'scope':'Owned CPU fixtures execute the complete natural-frame Plan. Independent golden targets/paths and contiguous partitions cover direct routes, empty inputs, explicit/graphical position, target snapping, fallback jitter, category-zero and matching-category target recovery, start-zone sorting, counts, restored context/flags, one obstructed direct segment followed by visible tail/head trimming, opt-in guards and observed no-finally failure state. Geometry, list, movement, route generation/filter/smoothing services use explicit callbacks; hard alternative/clip repairs, malformed indices/NaNs and natural game/save/replay behavior remain unverified.'}

def installed(r,n):
 layers=[x for x in json.loads((D/'recovered/project.json').read_bytes())['pascal_layers']if x.get('module')=='save-replay-31-planning'];assert len(layers)==1
 x=layers[0];assert x['origin']=='recovered_pascal'and x['source_directory']==UNIT and x['unit_directories']==DEPENDENCY_UNITS
 assert x['entry_point']=='PlanningProbe.dpr'and x['output_image']=='PlanningProbe.dll'
 assert x['sources']==[{'path':p,'sha256':h}for p,h in sorted(r['sources'].items())]
 assert x['functions']==core.layer_functions(r,'planning',n)
 return {'layers':1,'functions':COUNT,'status':'Exact complete production whitelist. Only complete Plan is installed. Previously accepted callees, native-service models, borrowed views and fixture VMTs receive no duplicate installation or source credit.'}
def produce():
 gate=preserved_stage();targets=json.loads((EXP/'targets.json').read_bytes());assert len(targets)==len(set(targets.values()))==COUNT
 for name,digest in core.ORIGINAL_CHECKERS.items():assert sha((D/'toolchain/c3'/name).read_bytes())==digest
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=r['functions'];assert len(rows)==COUNT and all(q['status']=='proved'for q in rows)
 for row in rows:
  code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native']);assert len(code)==len(raw)==row['size']==10044
  row.update(name=row['map_symbol'].split('.',1)[1],carrier='planning',status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in build.p.decode(code,row['compiled_va'])],compiled_finally_handlers=[])
  chunks=index['ranges'][str(row['va'])]['chunks'];assert chunks==[{'start':row['va'],'end':row['va']+10044}]
  row['native_chunks']=chunks;row['indexed_bytes']=10044;row['outside_index_bytes']=0
  for key,other in index['ranges'].items():
   if int(key)!=row['va']:assert not any(q['start']<row['va']+row['size']and row['va']<q['end']for q in other['chunks'])
  assert core.replay(code,row,c,core.link_proof(row))==raw
 accepted={q['va']for q in json.loads((EXP/'prior-source-bindings.json').read_bytes())['functions']};assert not(accepted&{q['va']for q in rows})
 assert accepted<={q['va']for q in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']}
 saved=core.EXP
 try:core.EXP=EXP;dependencies=core.dependencies(rows,c,n,names,bindings,entries,targets)
 finally:core.EXP=saved
 import large_body_bounds
 carrier={'group':'planning','entry_point':cfg['entry_point'],'output_image':cfg['output_image'],'functions':COUNT,'dependencies':dependencies,'negative_checks':core.mutation_checks(rows,c),'metadata':r['typeinfo_bindings'],'retained_native_contract':services.check(n,index),'retained_native_negative_checks':services.negative_checks(n,index),'frame_contract':services.frame_contract(c,n,names),'frame_negative_checks':services.frame_negative_checks(c,n,names),'bounds_negative_checks':services.bounds_negative_checks(c,rows[0],large_body_bounds),'metadata_negative_checks':metadata.negative_checks(c,n,names,index),'fixture':fixture(out,cfg)}
 result={'schema':1,'module':'save-replay-31','functions':rows,'carriers':[carrier],'binding_names':r['binding_names'],'sources':sources(),'pins':r['pins'],'accepted_count':COUNT,'hard_full_native_byte_limit':LIMIT,'unchanged_original_checkers':core.ORIGINAL_CHECKERS,'preserved_previous_verification':gate,'full_native_bytes':10044,'indexed_bytes':10044,'outside_index_bytes':0,'deferred':json.loads((EXP/'retained-native.json').read_bytes())['remaining_scope']}
 return result,n

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not a.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce();r['production_installation']=installed(r,n)
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
