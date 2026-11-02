"""Strict source, CFG/SEH, metadata and CPU proofs for serialization kernels and restore dependencies."""
import argparse,copy,json,subprocess,sys
from pathlib import Path
import build
import case_finally,case_negatives,backend_compatibility,static_links
from metadata_contract import native_slots,descriptor_layouts
from address_link import sha,image_bytes,replay_link
from fixed_image import compile_pascal
sys.path.insert(0,str(build.D/'experiments/save-replay-01'))
from runtime_identity import normalized
EXP=build.EXP;D=build.D;ROOT=D.parent;COUNT=59;LIMIT=16000
GROUPS=['kernels','core','map','topology','players','mode','render','tags']
UNIT='pascal-serialization-kernels'
ORIGINAL_CHECKERS={'address_link.py':'b403f64cc13eb3e5304a6797694cb50235a7c20ad7f0bcaa6f64cb9d5fdced65','graph_link.py':'5aee238220fdbe7cf3da4d47a806a207079fa0b067f192e928c63f5eb3572666','recovery_seh.py':'7b086aee1324f9ba46634ff3ef4341fb8c22cd0dea2829544391ecc706291aa4','seh_supplement.py':'c4e61452a1966523c83586aebddb215190d389c92258e62e32fc48bd8c7acdb4'}
def encoded(v):return(json.dumps(v,indent=2,sort_keys=True,default=vars)+'\n').encode()
def sources():return{UNIT+'/'+p.name:sha(p.read_bytes())for p in sorted((D/'recovered'/UNIT).iterdir())if p.suffix in ['.pas','.dpr','.inc']}
def input_hashes():
 paths=[p.name for p in EXP.iterdir()if p.suffix=='.py']+['targets.json','native-bindings.json','retained-native.json','prior-source-bindings.json']
 paths+=['../save-replay-'+x+'/proof.json'for x in ['04','05','06','07','08','09','10','11','12','13','14','15','16','17','18']]
 paths+=['../save-replay-18/metadata_contract.py','../save-replay-16/verify.py','../save-replay-16/inputs-sha256.json']
 paths+=['../glscene-lifecycle-20261025/constructor_bounds.py','../save-replay-13/scalar_result_bounds.py','../save-replay-01/runtime_identity.py']
 paths+=['../../toolchain/c3/'+x for x in ['address_link.py','graph_link.py','recovery_seh.py','seh_supplement.py','fixed_image.py','fixed_image_cases.py','fixed_image_case_finally.py','d7_case_link.py','ghidra_rpc_pilot.py']]
 paths+=['../../decomp.py']+['../../reference/'+x for x in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 paths+=['../../recovered/'+folder+'/'+p.name for folder in ['pascal-schema-state','pascal-typed-lifecycle','pascal-typed-state','pascal-save-extensions','pascal-scene-state']for p in (D/'recovered'/folder).iterdir()if p.suffix in ['.pas','.inc','.dpr']]
 return{p:sha((EXP/p).read_bytes())for p in sorted(paths)}

def checker_pins():return{p.name:sha(p.read_bytes())for p in [EXP/'case_finally.py',EXP/'case_finally_envelope.py']}
def link_proof(row):
 proof={k:row[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':row['va']}
 if row.get('cfg_profile')==case_finally.PROFILE:proof.update(cfg_profile=case_finally.PROFILE,compiled_case_shape=row['graph'],native_case_shape=row['native_graph'],checker_sha256=checker_pins())
 return proof

def replay(code,row,c,proof):
 if row.get('cfg_profile')==case_finally.PROFILE:return case_finally.replay(code,row['compiled_va'],c,row['va'],proof)
 return replay_link(code,row['compiled_va'],c,row['va'],proof)

def dependencies(rows,c,n,names,bindings,entries,targets):
 used={x['compiled_target']for row in rows for x in row['patches']};stock=[];native=[];prior=[]
 accepted={x['va']for x in json.loads((EXP/'prior-source-bindings.json').read_bytes())['functions']}
  # Classification is frozen provenance; current ledger must still prove these VAs.
 assert accepted<={x['va']for x in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']}
 for name,at in sorted(names.items()):
  if at not in used or at not in bindings or name in targets:continue
  target=bindings[at]
  if name in ['C3KnownLoad.KnownReadFlag','C3DescriptorCore.ListClass','C3MapRestore.ZeroVector','C3MapRestore.DefaultWorkerFlag','C3MapRestore.BufferClass','C3MapRestore.ListClass','C3TagBegin.GameClass','C3TagBegin.TaggedClass','C3TagBegin.PlayerClass','C3SchemaLoad.MemberFlags','C3PostState.PostClass','C3PostState.ListClass','C3PostState.CallbackClass','C3PostState.CallbackListClass','C3SchemaState.ArrayFlags']:continue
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
  reject('truncated_%08X'%row['va'],lambda:replay(code[:-1],row,c,proof))
  bad=bytearray(code);bad[0]^=1
  reject('changed_opcode_%08X'%row['va'],lambda:replay(bytes(bad),row,c,proof))
  if row['patches']:
   altered=copy.deepcopy(proof);altered['patches'][0]['native_field_hex']='00'*altered['patches'][0]['width']
   reject('corrupt_binding_%08X'%row['va'],lambda:replay(code,row,c,altered))
 return checks
def fixture(out,cfg,group):
 programs={'kernels':('KernelChecks',18265,47),'core':('DescriptorChecks',1731,2710),'topology':('TopologyChecks',26199,770221)}
 if group not in programs:return None
 program,expected,models=programs[group];cfg=copy.deepcopy(cfg);cfg.update(entry_point=program+'.dpr',output_image=program+'.exe');compile_pascal(out,cfg)
 r=subprocess.run([str(out/('src/build/'+program+'.exe'))],capture_output=True,text=True,timeout=45);assert r.returncode==0,r.stdout+r.stderr
 line=next(x for x in r.stdout.splitlines()if x.startswith('checks '));words=line.split();checks=int(words[1]);calls=int(words[3]);assert(checks,calls)==(expected,models),r.stdout
 return {'program':program,'checks':checks,'model_calls':calls,'scope':'Owned CPU fixtures execute real recovered Pascal with explicit opt-in native service models; no game EXE, natural save/replay or rendered behavior.'}

def layer_functions(proof,group,n):
 return[{'name':r['name'],'map_symbol':r['map_symbol'],'unit':r['map_symbol'].split('.')[0],'va':r['va'],'size':r['size'],'indexed_bytes':r['indexed_bytes'],'file_offset':n.get_offset_from_rva(r['va']-n.OPTIONAL_HEADER.ImageBase),'baseline_sha256':r['native_sha256'],'instructions':len(r['instruction_sizes']),'link_proof':link_proof(r)}for r in proof['functions']if r['carrier']==group]
def installed(proof,n):
 m=json.loads((D/'recovered/project.json').read_bytes());layers=[x for x in m['pascal_layers']if x.get('module','').startswith('save-replay-19-')];assert len(layers)==len(GROUPS)
 expected_sources=[{'path':p,'sha256':h}for p,h in sorted(proof['sources'].items())]
 for carrier in proof['carriers']:
  layer=next(x for x in layers if x['module']=='save-replay-19-'+carrier['group']);assert layer['origin']=='recovered_pascal'and layer['source_directory']==UNIT
  assert layer['entry_point']==carrier['entry_point']and layer['output_image']==carrier['output_image']and layer['sources']==expected_sources
  assert layer['functions']==layer_functions(proof,carrier['group'],n),'Production whitelist differs'
 return{'layers':len(layers),'functions':COUNT,'status':'Exact full-body source whitelist; native/model helpers excluded'}
def produce():
 assert sha((D/'toolchain/c3/d7_case_link.py').read_bytes())==case_finally.FROZEN_BASE_SHA256
 targets=json.loads((EXP/'targets.json').read_bytes());assert len(targets)==len(set(targets.values()))==COUNT
 for name,digest in ORIGINAL_CHECKERS.items():assert sha((D/'toolchain/c3'/name).read_bytes())==digest
 result={'schema':1,'module':'save-replay-19','functions':[],'carriers':[],'binding_names':{},'sources':sources(),'accepted_count':COUNT,'hard_full_native_byte_limit':LIMIT,'unchanged_original_checkers':ORIGINAL_CHECKERS}
 for group in GROUPS:
  r,c,n,index,names,bindings,out,cfg,entries=build.run(group);rows=r['functions'];assert rows and all(x['status']=='proved'for x in rows),[(x['map_symbol'],x['status'])for x in rows]
  for row in rows:
   code=bytes.fromhex(row['code']);original=bytes.fromhex(row['native']);assert len(code)==len(original)==row['size']
   row.update(name=row['map_symbol'].split('.',1)[1],carrier=group,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(original),instruction_sizes=([q[1]for q in row['graph']['instructions']]if row.get('cfg_profile')==case_finally.PROFILE else [i.size for i in build.p.decode(code,row['compiled_va'])]),compiled_finally_handlers=[names['System.@HandleFinally']])
   row['native_chunks']=[{'start':max(x['start'],row['va']),'end':min(x['end'],row['va']+row['size'])}for x in index['ranges'][str(row['va'])]['chunks']if x['start']<row['va']+row['size']and row['va']<x['end']]
   row['indexed_bytes']=sum(x['end']-x['start']for x in row['native_chunks']);row['outside_index_bytes']=row['size']-row['indexed_bytes'];assert row['outside_index_bytes']>=0
   for key,other in index['ranges'].items():
    if int(key)!=row['va']:assert not any(x['start']<row['va']+row['size']and row['va']<x['end']for x in other['chunks'])
   assert replay(code,row,c,link_proof(row))==original
  result['functions']+=rows;result['binding_names'].update(r['binding_names']);result['pins']=r['pins']
  carrier={'group':group,'entry_point':cfg['entry_point'],'output_image':cfg['output_image'],'functions':len(rows),'dependencies':dependencies(rows,c,n,names,bindings,entries,targets),'negative_checks':mutation_checks(rows,c),'metadata':r['typeinfo_bindings']+native_slots(c,n,names,group)+(descriptor_layouts(c,n)if group=='core'else [])}
  if group=='topology':carrier['retained_parent_static_link']=static_links.verify(c,n,names,entries)
  test=fixture(out,cfg,group)
  if test:carrier['fixture']=test
  result['carriers'].append(carrier)
 result['full_native_bytes']=sum(x['size']for x in result['functions']);result['indexed_bytes']=sum(x['indexed_bytes']for x in result['functions']);result['outside_index_bytes']=sum(x['outside_index_bytes']for x in result['functions']);assert result['full_native_bytes']<=LIMIT
 result['deferred']=json.loads((EXP/'retained-native.json').read_bytes());result['case_finally_negatives']=case_negatives.run(n,index);result['backend_compatibility']=backend_compatibility.verify();return result
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args()
 if not args.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==input_hashes()
 r=produce();n,*_=build.p.inputs();r['production_installation']=installed(r,n)
 if args.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(input_hashes()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r)),'Fresh proof differs'
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
