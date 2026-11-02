"""Cached contour routes, preserving the complete previous proof chain."""
import argparse,copy,importlib.util,json,subprocess,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def module(name,path):
 spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
sys.path.insert(0,str(D/'experiments/save-replay-26'))
previous=module('_preserved_contours_verify26',D/'experiments/save-replay-26/verify.py')
core=previous.core
build=module('_contours_build27',EXP/'build.py')
metadata=module('_preserved_paths_metadata20',D/'experiments/save-replay-20/metadata_contract.py')
services=module('_contours_native27',EXP/'native_contract.py')
from address_link import sha
from fixed_image import compile_pascal
COUNT=6;LIMIT=10000;UNIT='pascal-topology-contours';encoded=core.encoded

def sources():
 paths=list((D/'recovered'/UNIT).iterdir())+[D/'recovered/pascal-topology-storage/C3TopologyStorage.pas',D/'recovered/pascal-topology-paths/C3TopologyPaths.pas']
 return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(paths)if p.suffix in ['.pas','.dpr','.inc']}

def inputs():
 paths=[p.name for p in EXP.iterdir()if p.suffix=='.py']+['targets.json','native-bindings.json','retained-native.json','prior-source-bindings.json']
 paths+=['../save-replay-26/'+x for x in ['verify.py','build.py','proof.json','inputs-sha256.json']]
 paths+=['../save-replay-20/'+x for x in ['verify.py','build.py','metadata_contract.py','runtime_contract.py','proof.json','inputs-sha256.json']]
 paths+=['../../toolchain/c3/'+x for x in core.ORIGINAL_CHECKERS]
 paths+=['../../toolchain/c3/'+x for x in ['fixed_image.py','ghidra_rpc_pilot.py']]
 paths+=['../../reference/'+x for x in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return {p:sha((EXP/p).read_bytes())for p in sorted(paths)}

def preserved_stage():
 assert json.loads((previous.EXP/'inputs-sha256.json').read_bytes())==previous.inputs()
 r,n=previous.produce();r['production_installation']=previous.installed(r,n)
 assert json.loads((previous.EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 return {'stage':'save-replay-26','proof_sha256':sha(encoded(r)),'fixture_checks':r['carriers'][0]['fixture']['checks'],
 'previous_stage':r['preserved_previous_verification'],'contract':'Entire unchanged batch26 proof, its previous-stage prerequisites and original metadata/allocator tests are freshly reproduced.'}

def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='TopologyContoursChecks.dpr',output_image='TopologyContoursChecks.exe');compile_pascal(out,cfg)
 r=subprocess.run([str(out/'src/build/TopologyContoursChecks.exe')],capture_output=True,text=True,timeout=45);assert r.returncode==0,r.stdout+r.stderr
 words=next(x for x in r.stdout.splitlines()if x.startswith('checks ')).split()
 assert tuple(map(int,[words[1],words[3]]))==(227577,52697),r.stdout
 return {'program':'TopologyContoursChecks','checks':227577,'model_calls':52697,
 'scope':'Owned CPU fixtures: exhaustive nine-cell predicate grids and independent neighborhood intersection; independent cache lookup; arithmetic cyclic distances and direction-change compression; open-chain failure, duplicate endpoints, raw markers, fresh traces and label consumption; interior rollback, retained boundary roots and label-blind foreign rollback. All five helper copies in the CPU-only host are separately byte-proved under the same captured frame. Geometry predicates and finite scalar services remain explicit models. No natural game/save/replay execution.'}

def installed(r,n):
 m=json.loads((D/'recovered/project.json').read_bytes());layers=[x for x in m['pascal_layers']if x.get('module')=='save-replay-27-contours'];assert len(layers)==1
 layer=layers[0];assert layer['origin']=='recovered_pascal'and layer['source_directory']==UNIT
 assert layer['entry_point']=='TopologyContoursProbe.dpr'and layer['output_image']=='TopologyContoursProbe.dll'
 assert layer['unit_directories']==['pascal-topology-storage','pascal-topology-paths']
 assert layer['sources']==[{'path':p,'sha256':h}for p,h in sorted(r['sources'].items())]
 assert layer['functions']==core.layer_functions(r,'contours',n)
 return {'layers':1,'functions':COUNT,'status':'Exact complete source whitelist. Existing native metadata/visibility boundaries retained; fixture VMTs and inherited borrowed-view lifetime are not installed.'}

def produce():
 gate=preserved_stage();targets=json.loads((EXP/'targets.json').read_bytes());assert len(targets)==len(set(targets.values()))==COUNT
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=r['functions'];assert len(rows)==COUNT and all(x['status']=='proved'for x in rows)
 for row in rows:
  code=bytes.fromhex(row['code']);native=bytes.fromhex(row['native']);assert len(code)==len(native)==row['size']
  row.update(name=row['map_symbol'].split('.',1)[1],carrier='contours',status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(native),instruction_sizes=[i.size for i in build.p.decode(code,row['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']])
  chunks=index['ranges'][str(row['va'])]['chunks'];row['native_chunks']=[{'start':x['start'],'end':x['end']}for x in chunks]
  row['indexed_bytes']=sum(x['end']-x['start']for x in chunks);row['outside_index_bytes']=row['size']-row['indexed_bytes'];assert row['outside_index_bytes']==0
  assert min(x['start']for x in chunks)==row['va']and max(x['end']for x in chunks)==row['va']+row['size']
  for key,other in index['ranges'].items():
   if int(key)!=row['va']:assert not any(x['start']<row['va']+row['size']and row['va']<x['end']for x in other['chunks'])
  assert core.replay(code,row,c,core.link_proof(row))==native
 aliases=r['fixture_helpers'];aux=r['reused_auxiliary'];assert len(aliases)==5 and len(aux)==1
 assert {x['va']for x in aliases}==set(targets.values())-{0x7dfe14}
 assert aux[0]['va']==0x7d93cc and aux[0]['size']==aux[0]['native_size']==107
 for dep in aliases+aux:
  assert dep['status']=='proved';code=bytes.fromhex(dep['code']);raw=bytes.fromhex(dep['native']);assert len(code)==len(raw)==dep['size']
  dep.update(compiled_finally_handlers=[names['System.@HandleFinally']],compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in build.p.decode(code,dep['compiled_va'])],source_credit=False)
  chunks=index['ranges'][str(dep['va'])]['chunks'];assert chunks==[{'start':dep['va'],'end':dep['va']+dep['size']}]
  assert core.replay(code,dep,c,core.link_proof(dep))==raw
  if dep in aliases:assert raw==bytes.fromhex(next(x['native']for x in rows if x['va']==dep['va']))
 accepted={x['va']for x in json.loads((EXP/'prior-source-bindings.json').read_bytes())['functions']}
 assert 0x7d93cc in accepted
 assert accepted<={x['va']for x in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']}
 used={p['native_target']for row in rows for p in row['patches']}
 origins=[{'native_va':at,'source_credit':False,'contract':'Previously accepted source reused; no duplicate coverage'}for at in sorted(used&accepted)]
 carrier={'group':'contours','entry_point':cfg['entry_point'],'output_image':cfg['output_image'],'functions':COUNT,
 'dependencies':core.dependencies(rows,c,n,names,bindings,entries,targets),'accepted_dependency_origins':origins,
 'negative_checks':core.mutation_checks(rows+aliases+aux,c),'metadata':r['typeinfo_bindings'],
 'retained_native_contract':services.check(n,index),'retained_native_negative_checks':services.negative_checks(n,index),'metadata_negative_checks':metadata.negative_checks(c,n,names,index),'fixture':fixture(out,cfg)}
 result={'schema':1,'module':'save-replay-27','functions':rows,'cpu_helper_aliases':aliases,'reused_coordinate_conversion':aux,'carriers':[carrier],'binding_names':r['binding_names'],'sources':sources(),'pins':r['pins'],'accepted_count':COUNT,'hard_full_native_byte_limit':LIMIT,
 'preserved_previous_verification':gate,'full_native_bytes':sum(x['size']for x in rows),'indexed_bytes':sum(x['indexed_bytes']for x in rows),'outside_index_bytes':0,'deferred':json.loads((EXP/'retained-native.json').read_bytes())}
 assert result['full_native_bytes']==result['indexed_bytes']==4402<=LIMIT
 return result,n

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args()
 if not args.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce();r['production_installation']=installed(r,n)
 if args.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
