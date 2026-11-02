"""Complete smoothing and captured-frame proofs with the entire previous chain."""
import argparse,copy,importlib.util,json,subprocess,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def module(name,path):
 spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
sys.path.insert(0,str(D/'experiments/save-replay-29'))
previous=module('_smoothing_preserved_verify29',D/'experiments/save-replay-29/verify.py');core=previous.core
build=module('_geometry_build29',EXP/'build.py')
metadata=module('_geometry_preserved_metadata20',D/'experiments/save-replay-20/metadata_contract.py')
services=module('_geometry_services28',EXP/'native_contract.py')
from address_link import sha
from fixed_image import compile_pascal
COUNT=1;LIMIT=10000;UNIT='pascal-route-smoothing';encoded=core.encoded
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
 paths+=['../save-replay-29/'+x for x in ['verify.py','build.py','proof.json','inputs-sha256.json']]
 paths+=['../save-replay-20/'+x for x in ['verify.py','build.py','metadata_contract.py','runtime_contract.py','proof.json','inputs-sha256.json']]
 paths+=['../save-replay-13/scalar_result_bounds.py']
 paths+=['../../toolchain/c3/'+x for x in core.ORIGINAL_CHECKERS]
 paths+=['../../toolchain/c3/'+x for x in ['fixed_image.py','ghidra_rpc_pilot.py']]
 paths+=['../../reference/'+x for x in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return {p:sha((EXP/p).read_bytes())for p in sorted(paths)}
def preserved_stage():
 assert json.loads((previous.EXP/'inputs-sha256.json').read_bytes())==previous.inputs()
 r,n=previous.produce();r['production_installation']=previous.installed(r,n)
 assert json.loads((previous.EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 return {'stage':'save-replay-29','proof_sha256':sha(encoded(r)),'fixture_checks':r['carriers'][0]['fixture']['checks'],'previous_stage':r['preserved_previous_verification'],'contract':'The entire unchanged batch29 proof, prerequisites, original metadata and allocator tests are freshly reproduced.'}
def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='SmoothingChecks.dpr',output_image='SmoothingChecks.exe');compile_pascal(out,cfg)
 r=subprocess.run([str(out/'src/build/SmoothingChecks.exe')],capture_output=True,text=True,timeout=45);assert r.returncode==0,r.stdout+r.stderr
 words=next(x for x in r.stdout.splitlines()if x.startswith('checks ')).split();assert tuple(map(int,[words[1],words[3]]))==(26975,4170),r.stdout
 return {'program':'SmoothingChecks','checks':26975,'model_calls':4170,'scope':'Owned CPU fixtures execute the actual complete Smooth and its natural captured helpers: exhaustive enabled-point masks with valid enabled endpoints; equal/direct segments; compaction across disabled points; zero-to-five contour points; endpoint cell equality and first/second/failed intersections; partial False results; natural-frame advancement through a blocked point; zero direction/candidate boundary; full raw marker/padding preservation; exception cleanup and opt-in model guards. Geometry services use explicit callbacks. Uninitialized vector Y, malformed/NaN inputs, absent following enabled endpoints and natural game/save/replay behavior remain unverified.'}
def installed(r,n):
 layers=[x for x in json.loads((D/'recovered/project.json').read_bytes())['pascal_layers']if x.get('module')=='save-replay-30-smoothing'];assert len(layers)==1
 x=layers[0];assert x['origin']=='recovered_pascal'and x['source_directory']==UNIT and x['unit_directories']==DEPENDENCY_UNITS
 assert x['entry_point']=='SmoothingProbe.dpr'and x['output_image']=='SmoothingProbe.dll'
 assert x['sources']==[{'path':p,'sha256':h}for p,h in sorted(r['sources'].items())]
 assert x['functions']==core.layer_functions(r,'smoothing',n)
 return {'layers':1,'functions':COUNT,'status':'Exact complete production whitelist. Only complete Smooth is installed. Reproved nested helper aliases, native-service models, point views and fixture VMTs receive no duplicate installation or source credit.'}
def produce():
 gate=preserved_stage();targets=json.loads((EXP/'targets.json').read_bytes());assert len(targets)==len(set(targets.values()))==3
 r,c,n,index,names,bindings,out,cfg,entries=build.run();all_rows=r['functions'];assert len(all_rows)==3 and all(x['status']=='proved'for x in all_rows),[(x['map_symbol'],x['status'])for x in all_rows]
 rows=[q for q in all_rows if q['va']==0x7db9c8];aux=[q for q in all_rows if q['va']!=0x7db9c8];assert len(rows)==COUNT and len(aux)==2
 assert sum(q['size']for q in all_rows)==3620<=LIMIT
 for row in all_rows:
  code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native']);assert len(code)==len(raw)==row['size']
  row.update(name=row['map_symbol'].split('.',1)[1],carrier='smoothing',status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in build.p.decode(code,row['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']])
  chunks=index['ranges'][str(row['va'])]['chunks'];assert min(q['start']for q in chunks)==row['va']
  assert all(row['va']<=q['start']<q['end']<=row['va']+row['size']for q in chunks)
  row['native_chunks']=[{'start':q['start'],'end':q['end']}for q in chunks];row['indexed_bytes']=sum(q['end']-q['start']for q in chunks);row['outside_index_bytes']=row['size']-row['indexed_bytes'];assert row['outside_index_bytes']>=0
  for key,other in index['ranges'].items():
   if int(key)!=row['va']:assert not any(q['start']<row['va']+row['size']and row['va']<q['end']for q in other['chunks'])
  assert core.replay(code,row,c,core.link_proof(row))==raw
 accepted={q['va']for q in json.loads((EXP/'prior-source-bindings.json').read_bytes())['functions']};assert not(accepted&{q['va']for q in rows})
 assert accepted<={q['va']for q in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']}
 prior=json.loads((previous.EXP/'proof.json').read_bytes());old_helpers={q['va']:q for q in prior['functions']if q['va']in {0x7db764,0x7db7a8}}
 assert len(old_helpers)==2
 for q in aux:
  assert q['va']in accepted and q['size']==old_helpers[q['va']]['size']and q['native_sha256']==old_helpers[q['va']]['native_sha256']
  q.update(source_credit=False,accepted_origin='decomp/experiments/save-replay-29/proof.json')
 used={q['native_target']for row in rows for q in row['patches']}
 carrier={'group':'smoothing','entry_point':cfg['entry_point'],'output_image':cfg['output_image'],'functions':COUNT,'dependencies':core.dependencies(all_rows,c,n,names,bindings,entries,targets),'accepted_dependency_origins':[{'native_va':at,'source_credit':False,'contract':'Previously accepted code reused without duplicate coverage'}for at in sorted(used&accepted)],'negative_checks':core.mutation_checks(all_rows,c),'metadata':r['typeinfo_bindings'],'retained_native_contract':services.check(n,index),'retained_native_negative_checks':services.negative_checks(n,index),'captured_frame_contract':services.frame_contract(c,n,names),'captured_frame_negative_checks':services.frame_negative_checks(c,n,names),'metadata_negative_checks':metadata.negative_checks(c,n,names,index),'fixture':fixture(out,cfg)}
 result={'schema':1,'module':'save-replay-30','functions':rows,'reused_helpers':aux,'carriers':[carrier],'binding_names':r['binding_names'],'sources':sources(),'pins':r['pins'],'accepted_count':COUNT,'hard_full_native_byte_limit':LIMIT,'preserved_previous_verification':gate,'full_native_bytes':sum(x['size']for x in rows),'indexed_bytes':sum(x['indexed_bytes']for x in rows),'outside_index_bytes':sum(x['outside_index_bytes']for x in rows),'deferred':json.loads((EXP/'retained-native.json').read_bytes())}
 assert result['full_native_bytes']==3013<=LIMIT and result['indexed_bytes']==2996 and result['outside_index_bytes']==17
 return result,n
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not a.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce();r['production_installation']=installed(r,n)
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
