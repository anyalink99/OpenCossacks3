"""Complete route relocation and captured helper proofs with the entire previous chain."""
import argparse,copy,importlib.util,json,subprocess,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def module(name,path):
 spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
sys.path.insert(0,str(D/'experiments/save-replay-28'))
previous=module('_geometry_preserved_verify28',D/'experiments/save-replay-28/verify.py');core=previous.core
build=module('_geometry_build29',EXP/'build.py')
metadata=module('_geometry_preserved_metadata20',D/'experiments/save-replay-20/metadata_contract.py')
services=module('_geometry_services28',EXP/'native_contract.py')
from address_link import sha
from fixed_image import compile_pascal
COUNT=4;LIMIT=50000;UNIT='pascal-route-planner';encoded=core.encoded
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
 paths+=['../save-replay-28/'+x for x in ['verify.py','build.py','proof.json','inputs-sha256.json']]
 paths+=['../save-replay-20/'+x for x in ['verify.py','build.py','metadata_contract.py','runtime_contract.py','proof.json','inputs-sha256.json']]
 paths+=['../../toolchain/c3/'+x for x in core.ORIGINAL_CHECKERS]
 paths+=['../../toolchain/c3/'+x for x in ['fixed_image.py','ghidra_rpc_pilot.py']]
 paths+=['../../reference/'+x for x in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return {p:sha((EXP/p).read_bytes())for p in sorted(paths)}
def preserved_stage():
 assert json.loads((previous.EXP/'inputs-sha256.json').read_bytes())==previous.inputs()
 r,n=previous.produce();r['production_installation']=previous.installed(r,n)
 assert json.loads((previous.EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 return {'stage':'save-replay-28','proof_sha256':sha(encoded(r)),'fixture_checks':r['carriers'][0]['fixture']['checks'],'previous_stage':r['preserved_previous_verification'],'contract':'The entire unchanged batch28 proof, prerequisites, original metadata and allocator tests are freshly reproduced.'}
def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='RouteChecks.dpr',output_image='RouteChecks.exe');compile_pascal(out,cfg)
 r=subprocess.run([str(out/'src/build/RouteChecks.exe')],capture_output=True,text=True,timeout=45);assert r.returncode==0,r.stdout+r.stderr
 words=next(x for x in r.stdout.splitlines()if x.startswith('checks ')).split();assert tuple(map(int,[words[1],words[3]]))==(113629,11223),r.stdout
 return {'program':'RouteChecks','checks':113629,'model_calls':11223,'scope':'Owned CPU fixtures: exhaustive enabled-point masks/starts and bounded stop sequences for the nested helpers, complete 16-byte record moves and array resizing; relocation using explicit native-service callbacks for list, grid, predicate, snap, visibility and movement; zero vectors, NaN, explicit/graphic coordinates, empty lists/zones, snap and far-endpoint fallback; forwarding of default plan arguments. Native lifetime, geometry services, full planner/smoothing and natural game/save/replay execution remain unverified.'}
def installed(r,n):
 layers=[x for x in json.loads((D/'recovered/project.json').read_bytes())['pascal_layers']if x.get('module')=='save-replay-29-route'];assert len(layers)==1
 x=layers[0];assert x['origin']=='recovered_pascal'and x['source_directory']==UNIT and x['unit_directories']==DEPENDENCY_UNITS
 assert x['entry_point']=='RouteProbe.dpr'and x['output_image']=='RouteProbe.dll'
 assert x['sources']==[{'path':p,'sha256':h}for p,h in sorted(r['sources'].items())]
 assert x['functions']==core.layer_functions(r,'route',n)
 return {'layers':1,'functions':COUNT,'status':'Exact complete production whitelist. The helper host, native-service models and fixture VMTs are not installed or credited.'}
def produce():
 gate=preserved_stage();targets=json.loads((EXP/'targets.json').read_bytes());assert len(targets)==len(set(targets.values()))==COUNT
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=r['functions'];assert len(rows)==COUNT and all(x['status']=='proved'for x in rows),[(x['map_symbol'],x['status'])for x in rows]
 for row in rows:
  code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native']);assert len(code)==len(raw)==row['size']
  row.update(name=row['map_symbol'].split('.',1)[1],carrier='route',status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in build.p.decode(code,row['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']])
  chunks=index['ranges'][str(row['va'])]['chunks'];assert min(q['start']for q in chunks)==row['va']
  assert all(row['va']<=q['start']<q['end']<=row['va']+row['size']for q in chunks)
  row['native_chunks']=[{'start':q['start'],'end':q['end']}for q in chunks];row['indexed_bytes']=sum(q['end']-q['start']for q in chunks);row['outside_index_bytes']=row['size']-row['indexed_bytes'];assert row['outside_index_bytes']>=0
  for key,other in index['ranges'].items():
   if int(key)!=row['va']:assert not any(q['start']<row['va']+row['size']and row['va']<q['end']for q in other['chunks'])
  assert core.replay(code,row,c,core.link_proof(row))==raw
 accepted={q['va']for q in json.loads((EXP/'prior-source-bindings.json').read_bytes())['functions']};assert not(accepted&set(targets.values()))
 assert accepted<={q['va']for q in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']}
 used={q['native_target']for row in rows for q in row['patches']}
 carrier={'group':'route','entry_point':cfg['entry_point'],'output_image':cfg['output_image'],'functions':COUNT,'dependencies':core.dependencies(rows,c,n,names,bindings,entries,targets),'accepted_dependency_origins':[{'native_va':at,'source_credit':False,'contract':'Previously accepted code reused without duplicate coverage'}for at in sorted(used&accepted)],'negative_checks':core.mutation_checks(rows,c),'metadata':r['typeinfo_bindings'],'retained_native_contract':services.check(n,index),'retained_native_negative_checks':services.negative_checks(n,index),'captured_frame_contract':services.frame_contract(c,n,names),'captured_frame_negative_checks':services.frame_negative_checks(c,n,names),'metadata_negative_checks':metadata.negative_checks(c,n,names,index),'fixture':fixture(out,cfg)}
 result={'schema':1,'module':'save-replay-29','functions':rows,'carriers':[carrier],'binding_names':r['binding_names'],'sources':sources(),'pins':r['pins'],'accepted_count':COUNT,'hard_full_native_byte_limit':LIMIT,'preserved_previous_verification':gate,'full_native_bytes':sum(x['size']for x in rows),'indexed_bytes':sum(x['indexed_bytes']for x in rows),'outside_index_bytes':sum(x['outside_index_bytes']for x in rows),'deferred':json.loads((EXP/'retained-native.json').read_bytes())}
 assert result['full_native_bytes']==1083<=LIMIT and result['indexed_bytes']==1083 and result['outside_index_bytes']==0
 return result,n
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not a.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce();r['production_installation']=installed(r,n)
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
