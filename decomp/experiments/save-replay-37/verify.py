"""Fresh full-body save/replay tail proof; original CFG/address/SEH checkers unchanged."""
import argparse,copy,importlib.util,json,subprocess,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def module(name,path):
 spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
sys.path.insert(0,str(D/'experiments/save-replay-31'))
previous=module('_tail_preserved36',EXP.parent/'save-replay-36/verify.py');core=previous.core
build=module('_tail_build37',EXP/'build.py')
contracts=module('_tail_contracts37',EXP/'contracts.py')
from address_link import sha,image_bytes,replay_link
from graph_link import bounded_body
from fixed_image import compile_pascal
COUNT=25;LIMIT=1320;UNIT='pascal-save-tail';encoded=core.encoded
REUSED=set();FIXTURE_CHECKS=131172;FIXTURE_CALLS=21

def sources():
 paths=list(build.dependency_sources().values())+list((D/'recovered'/UNIT).glob('*.dpr'))
 return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(paths)}

def inputs():
 paths=[p.name for p in EXP.iterdir()if p.suffix=='.py']+['targets.json','retained-native.json','prior-source-bindings.json','remaining-scope.json']
 paths+=['../save-replay-36/'+x for x in ['verify.py','build.py','proof.json','inputs-sha256.json','factory_contract.py']]
 paths+=['../save-replay-19/metadata_contract.py','../save-replay-18/metadata_contract.py','../save-replay-01/runtime_identity.py','../glscene-lifecycle-20261025/constructor_bounds.py']
 paths+=['../../toolchain/c3/'+x for x in core.ORIGINAL_CHECKERS]+['../../toolchain/c3/'+x for x in ['fixed_image.py','ghidra_rpc_pilot.py']]
 paths+=['../../../tools/recovery_coordination.py','../object-graph-03/validate_short.py']
 paths+=['../../reference/'+x for x in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return {p:sha((EXP/p).read_bytes())for p in sorted(paths)}

def preserved_stage():
 assert json.loads((previous.EXP/'inputs-sha256.json').read_bytes())==previous.inputs()
 ledger=json.loads((ROOT/'recovery/accepted.json').read_bytes());report='decomp/experiments/save-replay-36/proof.json';script='decomp/experiments/save-replay-36/verify.py'
 assert ledger['experiment_verifiers'][report]==script
 return {'stage':'save-replay-36','proof_sha256':sha((previous.EXP/'proof.json').read_bytes()),'inputs_sha256':sha((previous.EXP/'inputs-sha256.json').read_bytes()),'mandatory_independent_fresh_verifier':script,'contract':'The guarded complete validation must independently run the unchanged batch36 verifier and its entire earlier proof chain. This verifier checks the new25 bodies and pins all declared previous inputs; it does not substitute a cached report for that required validation command.'}

def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='SaveTailChecks.dpr',output_image='SaveTailChecks.exe');compile_pascal(out,cfg)
 t=subprocess.run([str(out/'src/build/SaveTailChecks.exe')],capture_output=True,text=True,timeout=45);assert t.returncode==0,t.stdout+t.stderr
 words=next(x for x in t.stdout.splitlines()if x.startswith('checks ')).split();assert tuple(map(int,[words[1],words[3]]))==(FIXTURE_CHECKS,FIXTURE_CALLS),t.stdout
 return {'program':'SaveTailChecks','checks':FIXTURE_CHECKS,'model_calls':FIXTURE_CALLS,'scope':'Owned CPU fixtures execute all25 entries: exhaustive flag/word packing, nine refresh setters, game axis mapping, list gates/index failure, empty/negative/multiple track/decal counts, exact61-byte terrain output and nontransactional dirty flag on write failure, Variant numeric/text/boolean/error paths, complete40-byte variable construction and64-byte constant GC layouts. Retained child/list calls use explicit callbacks or existing recovered Pascal. Library serialization exercises its retained constructor failure boundary only; successful document serialization and natural map/save/replay/game execution remain unverified.'}

def prepare_rows(r,c,n,index,names):
 rows=r['functions'];assert len(rows)==COUNT and all(q['status']=='proved'for q in rows)
 for row in rows:
  code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native'])
  chunks=index['ranges'][str(row['va'])]['chunks']
  expected=sum(q['end']-q['start']for q in chunks)
  assert len(code)==len(raw)==row['size'] and expected<=row['size']
  row.update(name=row['map_symbol'].split('.',1)[1],carrier='api',status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in build.p.decode(code,row['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']])
  row['native_chunks']=chunks;row['indexed_bytes']=sum(q['end']-q['start']for q in chunks);row['outside_index_bytes']=row['size']-row['indexed_bytes']
  assert row['outside_index_bytes']==(14 if row['va']==0x520864 else 0)
  for key,other in index['ranges'].items():
   if int(key)!=row['va']:assert not any(q['start']<row['va']+row['size']and row['va']<q['end']for q in other['chunks'])
  assert core.replay(code,row,c,core.link_proof(row))==raw
 assert sum(x['size']for x in rows)==LIMIT
 return rows

def bounds_negatives(c,rows,names):
 checks=[]
 for row in rows:
  try:
   if row['va']==0x520980:
    hs=tuple(row['constructor_ownership']['runtime_bindings'][s][0]for s in ['System.@ClassCreate','System.@AfterConstruction']);build.ctor12.constructor_body(c,row['compiled_va'],row['compiled_va']+row['size']-1,hs)
   else:bounded_body(c,row['compiled_va'],row['compiled_va']+row['size']-1,profile='recovery',finally_handlers=(names['System.@HandleFinally'],))
  except(AssertionError,ValueError):checks.append({'case':'truncated_%08X'%row['va'],'rejected':True})
  else:raise AssertionError('Accepted truncated complete body')
 return checks

def installed(r,n):
 layers=[x for x in json.loads((D/'recovered/project.json').read_bytes())['pascal_layers']if x.get('module')=='save-replay-37-tail'];assert len(layers)==1
 x=layers[0];assert x['origin']=='recovered_pascal'and x['source_directory']==UNIT and x['unit_directories']==dependency_units()
 assert x['entry_point']=='SaveTailProbe.dpr'and x['output_image']=='SaveTailProbe.dll'
 assert x['sources']==[{'path':p,'sha256':h}for p,h in sorted(r['sources'].items())]
 assert x['functions']==core.layer_functions(r,'api',n)
 return {'layers':1,'functions':COUNT,'status':'Exact25 complete tail bodies; no models, stock identities, empty SetSize or compiler VMTs installed.'}


def current(gate):
 targets=json.loads((EXP/'targets.json').read_bytes());assert len(targets)==len(set(targets.values()))==COUNT
 for name,digest in core.ORIGINAL_CHECKERS.items():assert sha((D/'toolchain/c3'/name).read_bytes())==digest
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=prepare_rows(r,c,n,index,names)
 accepted={q['va']for q in json.loads((EXP/'prior-source-bindings.json').read_bytes())['functions']};assert accepted&{q['va']for q in rows}==REUSED
 assert accepted<={q['va']for q in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']}
 saved=core.EXP
 try:core.EXP=EXP;dependencies=core.dependencies(rows,c,n,names,bindings,entries,targets)
 finally:core.EXP=saved
 dependencies['variant_abi_spans']=contracts.variant_abi(c,n,names,bindings,entries,{p['compiled_target']for q in rows for p in q['patches']})
 adapter=module('_tail_short_validation',EXP/'validate_short.py');adapter.short_repository()
 preimages=contracts.preimages(n,index)
 ctor=next(q for q in rows if q['va']==0x520980)
 carrier={'group':'api','entry_point':cfg['entry_point'],'output_image':cfg['output_image'],'functions':COUNT,'dependencies':dependencies,'negative_checks':core.mutation_checks(rows,c),'metadata':contracts.metadata(c,n,names),'retained_native_contract':preimages,'contract_negative_checks':contracts.negative(c,n,index,names,ctor,build.ctor12),'validation_directory_adapter':{'original_validate_source_sha256':adapter.SOURCE_SHA256,'all_guarded_protocol_AST_unchanged_except_directory_name':True,'directory_name':'v-UUIDhex'},'bounds_negative_checks':bounds_negatives(c,rows,names),'fixture':fixture(out,cfg)}
 result={'schema':1,'module':'save-replay-37','functions':rows,'carriers':[carrier],'binding_names':r['binding_names'],'sources':sources(),'pins':r['pins'],'accepted_count':COUNT,'hard_full_native_byte_limit':LIMIT,'unchanged_original_checkers':core.ORIGINAL_CHECKERS,'preserved_previous_verification':gate,'full_native_bytes':1320,'indexed_bytes':1306,'outside_index_bytes':14,'new_indexed_bytes':1306,'deferred':json.loads((EXP/'remaining-scope.json').read_bytes())}
 return result,n

def dependency_units():return sorted({p.parent.name for p in build.dependency_sources().values()}-{UNIT})

def produce():return current(preserved_stage())
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not a.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce();r['production_installation']=installed(r,n)
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes','new_indexed_bytes']},indent=2))
if __name__=='__main__':main()
