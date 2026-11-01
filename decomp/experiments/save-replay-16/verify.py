"""Fresh complete typed script-state source proofs, strict case tables and CPU fixtures."""
import argparse,copy,json,subprocess,sys
from pathlib import Path
import build
from address_link import sha,image_bytes,replay_link
from fixed_image import compile_pascal
import case_negatives,backend_compatibility
sys.path.insert(0,str(build.D/'experiments/save-replay-01'))
from runtime_identity import normalized
EXP=build.EXP;D=build.D;ROOT=D.parent;COUNT=32;LIMIT=30000
GROUPS=['core','nodes','values','callbacks','lookup']
ORIGINAL_CHECKERS={'address_link.py': 'b403f64cc13eb3e5304a6797694cb50235a7c20ad7f0bcaa6f64cb9d5fdced65', 'graph_link.py': '5aee238220fdbe7cf3da4d47a806a207079fa0b067f192e928c63f5eb3572666', 'recovery_seh.py': '7b086aee1324f9ba46634ff3ef4341fb8c22cd0dea2829544391ecc706291aa4', 'seh_supplement.py': 'c4e61452a1966523c83586aebddb215190d389c92258e62e32fc48bd8c7acdb4'}

def encoded(v):return(json.dumps(v,indent=2,sort_keys=True,default=vars)+'\n').encode()
def sources():return{'pascal-typed-state/'+p.name:sha(p.read_bytes())for p in sorted((D/'recovered/pascal-typed-state').iterdir())if p.suffix in ['.pas','.dpr','.inc']}
def input_hashes():
 paths=[p.name for p in EXP.iterdir()if p.suffix=='.py']+['targets.json','native-bindings.json','retained-native.json']
 paths+=['../save-replay-'+x+'/proof.json'for x in ['04','05','06','07','08','09','10','11','12','13','14','15']]
 paths+=['../save-replay-01/runtime_identity.py','../../toolchain/c3/d7_case_link.py','../../toolchain/c3/fixed_image_cases.py','../../decomp.py','../../toolchain/c3/address_link.py','../../toolchain/c3/graph_link.py','../../toolchain/c3/recovery_seh.py','../../toolchain/c3/seh_supplement.py','../../toolchain/c3/fixed_image.py','../../toolchain/c3/ghidra_rpc_pilot.py','../../reference/native_ranges.json','../../reference/library_matches.json','../../reference/delphi_metadata.json']
 paths+=['../../recovered/'+folder+'/'+p.name for folder in ['pascal-save-extensions','pascal-scene-state']for p in (D/'recovered'/folder).iterdir()if p.suffix in ['.pas','.inc','.dpr']]
 return{p:sha((EXP/p).read_bytes())for p in sorted(paths)}
def link_proof(row):
 v={k:row[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']};v.update(schema=1,native_va=row['va'])
 if 'compiled_case_shape'in row:v.update(cfg_profile=build.cases.PROFILE,compiled_case_shape=row['compiled_case_shape'],native_case_shape=row['native_case_shape'])
 return v

def dependencies(rows,c,n,names,bindings,entries,all_accepted):
 used={p['compiled_target']for r in rows for p in r['patches']};stock=[];facades=[];globals=[]
 for name,at in sorted(names.items()):
  if at not in used or at not in bindings:continue
  target=bindings[at]
  if name.startswith('C3'):
   if name in all_accepted:continue
   if any(x['address']==at and x['segment']>1 for x in entries):
    width={'C3TypedState.ClassFlags':4,'C3TypedState.DirectReadFlag':1,'C3TypedState.ConvertedReadFlag':1,'C3TypedState.DocumentClass':4}.get(name)
    assert width is not None,('unclassified data import',name)
    raw=image_bytes(n,target,width)
    if name!='C3TypedState.DocumentClass':assert image_bytes(c,at,width)==raw,('constant differs',name)
    globals.append({'symbol':name,'native_va':target,'width':width,'native_sha256':sha(raw),'source_credit':False,'contract':'Read-only native import; the carrier placeholder is not installed.'})
   else:facades.append({'symbol':name,'native_va':target,'native_prefix_size':32,'native_prefix_sha256':sha(image_bytes(n,target,32)),'source_credit':False})
   continue
  if name.startswith(('System.','Classes.','SysUtils.')):
   upper=min(x['address']for x in entries if x['segment']==1 and x['address']>at)
   code=image_bytes(c,at,upper-at);raw=image_bytes(n,target,len(code));a,al=normalized(c,code,at);b,bl=normalized(n,raw,target)
   assert a==b and al==bl,('stock ABI mismatch',name,hex(target))
   stock.append({'symbol':name,'native_va':target,'map_span':len(code),'compiled_sha256':sha(code),'native_sha256':sha(raw),'normalized_sha256':sha(a),'source_credit':False})
 expected={name for name,at in names.items()if at in used and at in bindings and name.startswith(('System.','Classes.','SysUtils.'))}
 assert {x['symbol']for x in stock}==expected
 return{'stock_abi_spans':stock,'native_facades':facades,'native_globals':globals}

def mutation_checks(rows,c):
 checks=[]
 def reject(name,call):
  try:call()
  except(ValueError,AssertionError)as e:checks.append({'case':name,'rejected':True,'reason':str(e)})
  else:raise AssertionError('Accepted invalid proof '+name)
 for row in rows:
  code=bytes.fromhex(row['code']);proof=link_proof(row);at=row['compiled_va']
  replay=build.cases.replay if 'cfg_profile'in proof else replay_link
  reject('truncated_%08X'%row['va'],lambda:replay(code[:-1],at,c,row['va'],proof))
  bad=bytearray(code);bad[0]^=1
  reject('changed_opcode_%08X'%row['va'],lambda:replay(bytes(bad),at,c,row['va'],proof))
  if 'cfg_profile'in proof:
   badproof=copy.deepcopy(proof);badproof['cfg_profile']='unknown-case-profile'
   reject('wrong_profile_%08X'%row['va'],lambda:replay(code,at,c,row['va'],badproof))
 return checks

def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='TypedStateChecks.dpr',output_image='TypedStateChecks.exe');compile_pascal(out,cfg)
 result=subprocess.run([str(out/'src/build/TypedStateChecks.exe')],capture_output=True,text=True,timeout=45)
 assert result.returncode==0,result.stdout+result.stderr
 v=result.stdout.split();assert v[0]=='checks'and v[2]=='models';checks=int(v[1]);models=int(v[3]);assert checks>=14800 and models>3000
 return{'checks':checks,'model_calls':models,'scope':'Owned CPU fixtures only: primitive bits and managed strings, fixed and nested arrays, changed class/range/element schemas, skipped fields, binary/tree symmetry, callback and nested callback modes, table/name resolution, binary document iteration, parent fallback and registration diagnostics. Native parser, runtime/interpreter and storage use explicit opt-in models. No natural game load, replay frame or engine process is claimed.'}

def installed(proof,n):
 manifest=json.loads((D/'recovered/project.json').read_bytes());layers=[x for x in manifest['pascal_layers']if x.get('module','').startswith('save-replay-16-')]
 assert len(layers)==len(GROUPS)
 expected_sources=[{'path':p,'sha256':h}for p,h in sorted(proof['sources'].items())]
 for carrier in proof['carriers']:
  layer=next(x for x in layers if x['module']=='save-replay-16-'+carrier['group']);assert layer['origin']=='recovered_pascal'and layer['source_directory']=='pascal-typed-state'
  assert layer['entry_point']==carrier['entry_point']and layer['output_image']==carrier['output_image']and layer['sources']==expected_sources
  expected=[]
  for r in proof['functions']:
   if r['carrier']==carrier['group']:expected.append({'name':r['name'],'map_symbol':r['map_symbol'],'unit':'C3TypedState','va':r['va'],'size':r['size'],'indexed_bytes':r['indexed_bytes'],'file_offset':n.get_offset_from_rva(r['va']-n.OPTIONAL_HEADER.ImageBase),'baseline_sha256':r['native_sha256'],'instructions':len(r['instruction_sizes']),'link_proof':link_proof(r)})
  assert layer['functions']==expected,'Production whitelist differs'
 return{'layers':len(layers),'functions':sum(len(x['functions'])for x in layers),'status':'exact production whitelist; native/model facades excluded'}

def produce():
 targets=json.loads((EXP/'targets.json').read_bytes());assert len(targets)==COUNT and len(set(targets.values()))==COUNT
 for name,digest in ORIGINAL_CHECKERS.items():assert sha((D/'toolchain/c3'/name).read_bytes())==digest,'Original checker changed'
 result={'schema':1,'module':'save-replay-16','functions':[],'carriers':[],'binding_names':{},'sources':sources(),'accepted_count':COUNT,'hard_full_native_byte_limit':LIMIT,'unchanged_original_checkers':ORIGINAL_CHECKERS}
 for group in GROUPS:
  r,c,n,index,names,bindings,out,cfg,entries=build.run(group);rows=r['functions'];assert rows and all(x['status']=='proved'for x in rows),[(x['map_symbol'],x['status'])for x in rows]
  for row in rows:
   code=bytes.fromhex(row['code']);original=bytes.fromhex(row['native']);assert len(code)==len(original)==row['size']
   instructions=row['graph']['instructions']if isinstance(row['graph'],dict)and row['graph'].get('profile')==build.cases.PROFILE else None
   row.update(name=row['map_symbol'].split('.',1)[1],carrier=group,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(original),instruction_sizes=[x[1]for x in instructions]if instructions else[i.size for i in build.p.decode(code,row['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']])
   row['native_chunks']=[{'start':max(x['start'],row['va']),'end':min(x['end'],row['va']+row['size'])}for x in index['ranges'][str(row['va'])]['chunks']if x['start']<row['va']+row['size']and row['va']<x['end']]
   row['indexed_bytes']=sum(x['end']-x['start']for x in row['native_chunks']);row['outside_index_bytes']=row['size']-row['indexed_bytes'];assert row['outside_index_bytes']>=0
   for key,other in index['ranges'].items():
    if int(key)!=row['va']:assert not any(x['start']<row['va']+row['size']and row['va']<x['end']for x in other['chunks'])
   proof=link_proof(row);linked=build.cases.replay(code,row['compiled_va'],c,row['va'],proof)if 'cfg_profile'in proof else replay_link(code,row['compiled_va'],c,row['va'],proof);assert linked==original
  result['functions']+=rows;result['binding_names'].update(r['binding_names']);result['pins']=r['pins']
  carrier={'group':group,'entry_point':cfg['entry_point'],'output_image':cfg['output_image'],'functions':len(rows),'dependencies':dependencies(rows,c,n,names,bindings,entries,set(targets)),'negative_checks':mutation_checks(rows,c)}
  if group=='core':result['fixture']=fixture(out,cfg)
  result['carriers'].append(carrier)
 assert len(result['functions'])==COUNT
 assert sum(len(x['dependencies']['stock_abi_spans'])for x in result['carriers'])>=6
 result['full_native_bytes']=sum(x['size']for x in result['functions']);result['indexed_bytes']=sum(x['indexed_bytes']for x in result['functions']);result['outside_index_bytes']=sum(x['outside_index_bytes']for x in result['functions']);assert result['full_native_bytes']<=LIMIT
 result['case_negative_checks']=case_negatives.run(n,index);assert len(result['case_negative_checks'])==79
 metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes());classes=[]
 for name,size in [('TXDMScript',256),('TXSerialProcInfo',60),('TXSerialProcList',28)]:
  cls=next(x for x in metadata['classes']if x['name']==name);assert cls['size']==size
  classes.append({'name':name,'native_header':cls['vmt_header'],'native_vmt':cls['vmt'],'native_size':size,'managed_fields':cls['managed_fields'],'ownership':'Borrowed native views. Native VMTs, factories, storage and finalization stay original. Source fixture subclasses own only their isolated allocations; equal widths do not grant native copy/free/allocation rights.'})
 assert image_bytes(n,0x70b054,4)==bytes.fromhex('80010000')and image_bytes(n,0x8fa4f8,1)==b'\x01'and image_bytes(n,0x8fa4fc,1)==b'\x00'
 result['production_installation']=installed(result,n)
 result['backend_compatibility']=backend_compatibility.verify()
 result['native_class_contracts']=classes;result['deferred']=json.loads((EXP/'retained-native.json').read_bytes());return result

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not a.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==input_hashes()
 r=produce()
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(input_hashes()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r)),'Fresh complete proof differs'
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes','fixture']},indent=2))
if __name__=='__main__':main()
