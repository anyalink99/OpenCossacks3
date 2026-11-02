"""Complete geometry/query/topology state proofs with the entire previous chain."""
import argparse,copy,importlib.util,json,subprocess,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def module(name,path):
 spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
sys.path.insert(0,str(D/'experiments/save-replay-27'))
previous=module('_geometry_preserved_verify27',D/'experiments/save-replay-27/verify.py');core=previous.core
build=module('_geometry_build28',EXP/'build.py')
metadata=module('_geometry_preserved_metadata20',D/'experiments/save-replay-20/metadata_contract.py')
arrays=module('_geometry_arrays28',EXP/'array_contract.py');services=module('_geometry_services28',EXP/'native_contract.py')
from address_link import sha
from fixed_image import compile_pascal
COUNT=12;LIMIT=50000;UNIT='pascal-topology-geometry';encoded=core.encoded
DEPENDENCY_UNITS=['pascal-topology-storage','pascal-topology-paths']
FIXTURE_UNITS=['pascal-topology-search']
def sources():
 paths=list((D/'recovered'/UNIT).iterdir())
 for unit in DEPENDENCY_UNITS+FIXTURE_UNITS:paths+=list((D/'recovered'/unit).glob('*.pas'))+list((D/'recovered'/unit).glob('*.inc'))
 # The contour CPU helper host is not a dependency of this carrier.
 paths=[p for p in paths if p.name!='C3ContourFixtures.pas']
 return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(paths)if p.suffix in ['.pas','.dpr','.inc']}
def inputs():
 paths=[p.name for p in EXP.iterdir()if p.suffix=='.py']+['targets.json','native-bindings.json','retained-native.json','prior-source-bindings.json']
 paths+=['../save-replay-27/'+x for x in ['verify.py','build.py','proof.json','inputs-sha256.json']]
 paths+=['../save-replay-20/'+x for x in ['verify.py','build.py','metadata_contract.py','runtime_contract.py','proof.json','inputs-sha256.json']]
 paths+=['../../toolchain/c3/'+x for x in core.ORIGINAL_CHECKERS]
 paths+=['../../toolchain/c3/'+x for x in ['fixed_image.py','ghidra_rpc_pilot.py']]
 paths+=['../../reference/'+x for x in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return {p:sha((EXP/p).read_bytes())for p in sorted(paths)}
def preserved_stage():
 assert json.loads((previous.EXP/'inputs-sha256.json').read_bytes())==previous.inputs()
 r,n=previous.produce();r['production_installation']=previous.installed(r,n)
 assert json.loads((previous.EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 return {'stage':'save-replay-27','proof_sha256':sha(encoded(r)),'fixture_checks':r['carriers'][0]['fixture']['checks'],'previous_stage':r['preserved_previous_verification'],'contract':'The entire unchanged batch27 proof, prerequisites, original metadata and allocator tests are freshly reproduced.'}
def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='TopologyGeometryChecks.dpr',output_image='TopologyGeometryChecks.exe');compile_pascal(out,cfg)
 r=subprocess.run([str(out/'src/build/TopologyGeometryChecks.exe')],capture_output=True,text=True,timeout=45);assert r.returncode==0,r.stdout+r.stderr
 words=next(x for x in r.stdout.splitlines()if x.startswith('checks ')).split();assert tuple(map(int,[words[1],words[3]]))==(5564,1058),r.stdout
 return {'program':'TopologyGeometryChecks','checks':5564,'model_calls':1058,'scope':'Owned CPU fixtures: independent obstacle truth tables and Floyd-Warshall graphs/depth caps; vector argument/result mapping, bounded component misses and defined top-edge success; direct/graph distances, context restoration and partial exception state; independent stream prefix/grids/cells/trailer plus the previously verified zone codec; managed-name ownership supplied explicitly by a stream callback; object resolution, file cleanup and partial read failure. Corner/tie uninitialized branches, malformed streams, natural files and game execution remain unverified.'}
def installed(r,n):
 layers=[x for x in json.loads((D/'recovered/project.json').read_bytes())['pascal_layers']if x.get('module')=='save-replay-28-geometry'];assert len(layers)==1
 x=layers[0];assert x['origin']=='recovered_pascal'and x['source_directory']==UNIT and x['unit_directories']==DEPENDENCY_UNITS
 assert x['entry_point']=='TopologyGeometryProbe.dpr'and x['output_image']=='TopologyGeometryProbe.dll'
 assert x['sources']==[{'path':p,'sha256':h}for p,h in sorted(r['sources'].items())]
 assert x['functions']==core.layer_functions(r,'geometry',n)
 return {'layers':1,'functions':COUNT,'status':'Exact complete production whitelist. Reused coordinate conversions, native/model boundaries and fixture VMTs are not installed again or credited.'}
def produce():
 gate=preserved_stage();targets=json.loads((EXP/'targets.json').read_bytes());assert len(targets)==len(set(targets.values()))==COUNT
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=r['functions'];assert len(rows)==COUNT and all(x['status']=='proved'for x in rows),[(x['map_symbol'],x['status'])for x in rows]
 for row in rows:
  code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native']);assert len(code)==len(raw)==row['size']
  row.update(name=row['map_symbol'].split('.',1)[1],carrier='geometry',status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in build.p.decode(code,row['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']])
  chunks=index['ranges'][str(row['va'])]['chunks'];assert min(q['start']for q in chunks)==row['va']
  assert all(row['va']<=q['start']<q['end']<=row['va']+row['size']for q in chunks)
  row['native_chunks']=[{'start':q['start'],'end':q['end']}for q in chunks];row['indexed_bytes']=sum(q['end']-q['start']for q in chunks);row['outside_index_bytes']=row['size']-row['indexed_bytes'];assert row['outside_index_bytes']>=0
  for key,other in index['ranges'].items():
   if int(key)!=row['va']:assert not any(q['start']<row['va']+row['size']and row['va']<q['end']for q in other['chunks'])
  assert core.replay(code,row,c,core.link_proof(row))==raw
 aux=r['reused_auxiliary'];assert {(x['va'],x['size'])for x in aux}=={(0x7d9374,83),(0x7d93cc,107)}
 for row in aux:
  assert row['status']=='proved';code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native']);assert len(code)==len(raw)==row['size']
  row.update(compiled_finally_handlers=[names['System.@HandleFinally']],compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in build.p.decode(code,row['compiled_va'])],source_credit=False)
  assert core.replay(code,row,c,core.link_proof(row))==raw
 accepted={q['va']for q in json.loads((EXP/'prior-source-bindings.json').read_bytes())['functions']};assert not(accepted&set(targets.values()))
 assert {x['va']for x in aux}<=accepted<={q['va']for q in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']}
 used={q['native_target']for row in rows for q in row['patches']}
 carrier={'group':'geometry','entry_point':cfg['entry_point'],'output_image':cfg['output_image'],'functions':COUNT,'dependencies':core.dependencies(rows,c,n,names,bindings,entries,targets),'accepted_dependency_origins':[{'native_va':at,'source_credit':False,'contract':'Previously accepted code reused without duplicate coverage'}for at in sorted(used&accepted)],'negative_checks':core.mutation_checks(rows+aux,c),'metadata':r['typeinfo_bindings'],'retained_native_contract':services.check(n,index),'retained_native_negative_checks':services.negative_checks(n,index),'metadata_negative_checks':metadata.negative_checks(c,n,names,index),'array_negative_checks':arrays.negative_checks(c,n),'fixture':fixture(out,cfg)}
 result={'schema':1,'module':'save-replay-28','functions':rows,'reused_coordinate_conversions':aux,'carriers':[carrier],'binding_names':r['binding_names'],'sources':sources(),'pins':r['pins'],'accepted_count':COUNT,'hard_full_native_byte_limit':LIMIT,'preserved_previous_verification':gate,'full_native_bytes':sum(x['size']for x in rows),'indexed_bytes':sum(x['indexed_bytes']for x in rows),'outside_index_bytes':sum(x['outside_index_bytes']for x in rows),'deferred':json.loads((EXP/'retained-native.json').read_bytes())}
 assert result['full_native_bytes']==4492<=LIMIT and result['indexed_bytes']==4471 and result['outside_index_bytes']==21
 return result,n
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not a.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce();r['production_installation']=installed(r,n)
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
