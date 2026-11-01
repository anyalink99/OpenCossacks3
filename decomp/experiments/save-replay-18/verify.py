"""Fresh full-body proofs for schema array creation and post-callback lifecycle."""
import argparse,copy,json,subprocess,sys
from pathlib import Path
import build
from metadata_contract import factory_contracts,array_flags,negative_checks
from address_link import sha,image_bytes,replay_link
from fixed_image import compile_pascal
sys.path.insert(0,str(build.D/'experiments/save-replay-01'))
from runtime_identity import normalized
EXP=build.EXP;D=build.D;ROOT=D.parent;COUNT=15;LIMIT=30000
GROUPS=['post','schema']
UNIT='pascal-schema-state'
ORIGINAL_CHECKERS={'address_link.py':'b403f64cc13eb3e5304a6797694cb50235a7c20ad7f0bcaa6f64cb9d5fdced65','graph_link.py':'5aee238220fdbe7cf3da4d47a806a207079fa0b067f192e928c63f5eb3572666','recovery_seh.py':'7b086aee1324f9ba46634ff3ef4341fb8c22cd0dea2829544391ecc706291aa4','seh_supplement.py':'c4e61452a1966523c83586aebddb215190d389c92258e62e32fc48bd8c7acdb4'}
def encoded(v):return(json.dumps(v,indent=2,sort_keys=True,default=vars)+'\n').encode()
def sources():return{UNIT+'/'+p.name:sha(p.read_bytes())for p in sorted((D/'recovered'/UNIT).iterdir())if p.suffix in ['.pas','.dpr','.inc']}
def input_hashes():
 paths=[p.name for p in EXP.iterdir()if p.suffix=='.py']+['targets.json','native-bindings.json','retained-native.json','prior-source-bindings.json']
 paths+=['../save-replay-'+x+'/proof.json'for x in ['04','05','06','07','08','09','10','11','12','13','14','15','16','17']]
 paths+=['../save-replay-17/verify.py','../save-replay-17/inputs-sha256.json']
 paths+=['../glscene-lifecycle-20261025/constructor_bounds.py','../save-replay-13/scalar_result_bounds.py']
 paths+=['../save-replay-01/runtime_identity.py']+['../../toolchain/c3/'+x for x in ['address_link.py','graph_link.py','recovery_seh.py','seh_supplement.py','fixed_image.py','ghidra_rpc_pilot.py']]
 paths+=['../../reference/'+x for x in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 paths+=['../../recovered/'+folder+'/'+p.name for folder in ['pascal-typed-lifecycle','pascal-typed-state','pascal-save-extensions','pascal-scene-state']for p in (D/'recovered'/folder).iterdir()if p.suffix in ['.pas','.inc','.dpr']]
 return{p:sha((EXP/p).read_bytes())for p in sorted(paths)}
def link_proof(row):
 return{k:row[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':row['va']}
def dependencies(rows,c,n,names,bindings,entries,targets):
 used={x['compiled_target']for row in rows for x in row['patches']};stock=[];native=[];prior=[]
 accepted={x['va']for x in json.loads((EXP/'prior-source-bindings.json').read_bytes())['functions']}
  # Classification is frozen provenance; current ledger must still prove these VAs.
 assert accepted<={x['va']for x in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']}
 for name,at in sorted(names.items()):
  if at not in used or at not in bindings or name in targets:continue
  target=bindings[at]
  if name in ['C3PostState.PostClass','C3PostState.ListClass','C3PostState.CallbackClass','C3PostState.CallbackListClass','C3SchemaState.ArrayFlags']:continue
  if name=='SysUtils.IntToStr':continue
  if name.startswith('C3'):
   row={'symbol':name,'native_va':target,'source_credit':False}
   if target in accepted or target in set(targets.values()):prior.append(row|{'contract':'Target proved by this increment or prior accepted ledger; this helper receives no duplicate credit'})
   else:native.append(row|{'native_prefix_size':32,'native_prefix_sha256':sha(image_bytes(n,target,32))})
  elif name.startswith(('System.','Classes.','SysUtils.')):
   upper=min(x['address']for x in entries if x['segment']==1 and x['address']>at)
   code=image_bytes(c,at,upper-at);raw=image_bytes(n,target,len(code))
   if name=='SysUtils.FreeAndNil':
    code,cg=build.bounded_body(c,at,upper,profile='recovery',finally_handlers=(names['System.@HandleFinally'],))
    raw,ng=build.bounded_body(n,target,target+len(code),profile='recovery',finally_handlers=(0x404d1c,))
   try:a,al=normalized(c,code,at);b,bl=normalized(n,raw,target)
   except ValueError as error:raise ValueError((name,hex(at),hex(target),upper-at,str(error)))
   assert a==b and al==bl,('Runtime ABI mismatch',name,hex(target))
   stock.append({'symbol':name,'native_va':target,'map_span':len(code),'compiled_sha256':sha(code),'native_sha256':sha(raw),'normalized_sha256':sha(a),'source_credit':False})
 return{'stock_abi_spans':stock,'native_facades':native,'reused_source':prior}
def mutation_checks(rows,c):
 checks=[]
 def reject(name,call):
  try:call()
  except(ValueError,AssertionError)as e:checks.append({'case':name,'rejected':True,'reason':str(e)})
  else:raise AssertionError('Accepted invalid proof '+name)
 for row in rows:
  code=bytes.fromhex(row['code']);proof=link_proof(row);at=row['compiled_va']
  reject('truncated_%08X'%row['va'],lambda:replay_link(code[:-1],at,c,row['va'],proof))
  bad=bytearray(code);bad[0]^=1
  reject('changed_opcode_%08X'%row['va'],lambda:replay_link(bytes(bad),at,c,row['va'],proof))
  if row['patches']:
   altered=copy.deepcopy(proof);altered['patches'][0]['native_field_hex']='00'*altered['patches'][0]['width']
   reject('corrupt_binding_%08X'%row['va'],lambda:replay_link(code,at,c,row['va'],altered))
 return checks
def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='SchemaChecks.dpr',output_image='SchemaChecks.exe');compile_pascal(out,cfg)
 r=subprocess.run([str(out/'src/build/SchemaChecks.exe')],capture_output=True,text=True,timeout=45)
 assert r.returncode==0,r.stdout+r.stderr
 line=next(x for x in r.stdout.splitlines()if x.startswith('checks '));words=line.split();checks=int(words[1]);models=int(words[3]);assert checks==2420 and models==1645,r.stdout
 return{'checks':checks,'model_calls':models,'scope':'Owned CPU fixture: array names/normalization, nested array factory and cache, range flags/sizes, missing type and failed allocation diagnostics, argument bounds, post queue managed names/data/owner arguments, arity/code/nil guards, cleanup and list lifetime. Native schema parser, factory, lookup and post invocation have explicit opt-in models. No natural save/replay or game EXE execution.'}
def layer_functions(proof,group,n):
 return[{'name':r['name'],'map_symbol':r['map_symbol'],'unit':r['map_symbol'].split('.')[0],'va':r['va'],'size':r['size'],'indexed_bytes':r['indexed_bytes'],'file_offset':n.get_offset_from_rva(r['va']-n.OPTIONAL_HEADER.ImageBase),'baseline_sha256':r['native_sha256'],'instructions':len(r['instruction_sizes']),'link_proof':link_proof(r)}for r in proof['functions']if r['carrier']==group]
def installed(proof,n):
 m=json.loads((D/'recovered/project.json').read_bytes());layers=[x for x in m['pascal_layers']if x.get('module','').startswith('save-replay-18-')];assert len(layers)==len(GROUPS)
 expected_sources=[{'path':p,'sha256':h}for p,h in sorted(proof['sources'].items())]
 for carrier in proof['carriers']:
  layer=next(x for x in layers if x['module']=='save-replay-18-'+carrier['group']);assert layer['origin']=='recovered_pascal'and layer['source_directory']==UNIT
  assert layer['entry_point']==carrier['entry_point']and layer['output_image']==carrier['output_image']and layer['sources']==expected_sources
  assert layer['functions']==layer_functions(proof,carrier['group'],n),'Production whitelist differs'
 return{'layers':len(layers),'functions':COUNT,'status':'Exact full-body source whitelist; native/model helpers excluded'}
def produce():
 targets=json.loads((EXP/'targets.json').read_bytes());assert len(targets)==len(set(targets.values()))==COUNT
 for name,digest in ORIGINAL_CHECKERS.items():assert sha((D/'toolchain/c3'/name).read_bytes())==digest
 result={'schema':1,'module':'save-replay-18','functions':[],'carriers':[],'binding_names':{},'sources':sources(),'accepted_count':COUNT,'hard_full_native_byte_limit':LIMIT,'unchanged_original_checkers':ORIGINAL_CHECKERS}
 for group in GROUPS:
  r,c,n,index,names,bindings,out,cfg,entries=build.run(group);rows=r['functions'];assert rows and all(x['status']=='proved'for x in rows),[(x['map_symbol'],x['status'])for x in rows]
  for row in rows:
   code=bytes.fromhex(row['code']);original=bytes.fromhex(row['native']);assert len(code)==len(original)==row['size']
   row.update(name=row['map_symbol'].split('.',1)[1],carrier=group,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(original),instruction_sizes=[i.size for i in build.p.decode(code,row['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']])
   row['native_chunks']=[{'start':max(x['start'],row['va']),'end':min(x['end'],row['va']+row['size'])}for x in index['ranges'][str(row['va'])]['chunks']if x['start']<row['va']+row['size']and row['va']<x['end']]
   row['indexed_bytes']=sum(x['end']-x['start']for x in row['native_chunks']);row['outside_index_bytes']=row['size']-row['indexed_bytes'];assert row['outside_index_bytes']>=0
   for key,other in index['ranges'].items():
    if int(key)!=row['va']:assert not any(x['start']<row['va']+row['size']and row['va']<x['end']for x in other['chunks'])
   assert replay_link(code,row['compiled_va'],c,row['va'],link_proof(row))==original
  result['functions']+=rows;result['binding_names'].update(r['binding_names']);result['pins']=r['pins']
  carrier={'group':group,'entry_point':cfg['entry_point'],'output_image':cfg['output_image'],'functions':len(rows),'dependencies':dependencies(rows,c,n,names,bindings,entries,targets),'negative_checks':mutation_checks(rows,c),'factory_contracts':factory_contracts(c,n,names)if group=='post'else array_flags(c,n,names)}
  if group=='post':carrier['metadata_negative_checks']=negative_checks(c,n,names)
  if group=='schema':result['fixture']=fixture(out,cfg)
  result['carriers'].append(carrier)
 result['full_native_bytes']=sum(x['size']for x in result['functions']);result['indexed_bytes']=sum(x['indexed_bytes']for x in result['functions']);result['outside_index_bytes']=sum(x['outside_index_bytes']for x in result['functions']);assert result['full_native_bytes']<=LIMIT
 result['deferred']=json.loads((EXP/'retained-native.json').read_bytes());return result
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args()
 if not args.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==input_hashes()
 r=produce();n,*_=build.p.inputs();r['production_installation']=installed(r,n)
 if args.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(input_hashes()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r)),'Fresh proof differs'
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes','fixture']},indent=2))
if __name__=='__main__':main()
