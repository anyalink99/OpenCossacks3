"""Fresh complete source bodies, ABI/managed layouts, negatives and CPU fixtures."""
import argparse,copy,importlib.util,json,struct,subprocess,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Assets55 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
from address_link import image_bytes,sha,replay_link,load_pe,relocation_types
sp=importlib.util.spec_from_file_location('_assets55_metadata53',D/'experiments/model-formats-53/contracts.py');old=importlib.util.module_from_spec(sp);sp.loader.exec_module(old)
COUNT=55;NATIVE=9062;INDEXED=7943;CPU=1948;UNIT=build.UNIT
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True,default=vars)+'\n').encode()
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]

def link_proof(q):return {k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|dict(schema=1,native_va=q['va'])
def replay(code,q,c,proof=None,changes=False):return replay_link(code,q['compiled_va'],c,q['va'],link_proof(q)if proof is None else proof,changes)

def prepare(r,c,n,index,names):
 rows=r['functions'];assert len(rows)==COUNT and all(q['status']=='MATCH'for q in rows)
 accepted=json.loads((ROOT/'recovery/accepted.json').read_bytes());metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes())
 virtual={v['address']for cl in metadata['classes']for v in cl['virtual_methods']};ownership=[]
 for q in rows:
  code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);assert len(code)==len(raw)==q['size']
  instructions=build.p.decode(code,q['compiled_va']);q.update(name=q['symbol'].split('.',1)[1],map_symbol=q['symbol'],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in instructions],compiled_finally_handlers=[names['System.@HandleFinally']])
  chunks=index['ranges'].get(str(q['va']),{}).get('chunks',[]);assert all(q['va']<=x['start']<x['end']<=q['va']+q['size']for x in chunks)
  q.update(native_chunks=chunks,indexed_bytes=sum(x['end']-x['start']for x in chunks));q['outside_index_bytes']=q['size']-q['indexed_bytes']
  if not chunks:assert q['va']in virtual;ownership.append(dict(va=q['va'],kind='Original native VMT entry, independently of incomplete index'))
  for other in accepted['functions']:
   if other['va']not in build.TARGETS.values():assert not any(a<q['va']+q['size']and q['va']<b for a,b in other['ranges'])
  for key,other in index['ranges'].items():
   if int(key)!=q['va']:assert not any(x['start']<q['va']+q['size']and q['va']<x['end']for x in other['chunks'])
  assert replay(code,q,c)==raw
 assert sum(q['size']for q in rows)==NATIVE and sum(q['indexed_bytes']for q in rows)==INDEXED
 r['unindexed_entry_ownership']=ownership
 return rows

def metadata(c,n,names,rows,constants):
 md=json.loads((D/'reference/delphi_metadata.json').read_bytes());owned={q['va']:q for q in rows};classes=[];slots=[]
 for source,native in json.loads((EXP/'classes.json').read_bytes()).items():
  cv,=build.meta.vmts(c,source);nv,=build.meta.vmts(n,native);cl=next(x for x in md['classes']if x['name']==native)
  size=u32(c,cv-40);assert size==u32(n,nv-40)==cl['size'],(source,size,cl['size'])
  managed=old.managed(build,c,cv,size);assert managed==old.managed(build,n,nv,size),(source,managed)
  cp=u32(c,cv-36);np=u32(n,nv-36);assert bool(cp)==bool(np)
  parents=(u32(c,u32(c,cp)-40),u32(n,u32(n,np)-40))if cp else(0,0)
  if source=='TActorBaseMesh':assert parents==(48,168),'Explicit flattened native scene ancestor prefix; source VMT never installed'
  else:assert parents[0]==parents[1],(source,parents)
  classes.append(dict(source=source,native=native,size=size,managed_fields=managed,parent_widths=parents,flattened_native_prefix=source=='TActorBaseMesh'))
  for entry in cl['virtual_methods']+[dict(offset=-4,address=u32(n,nv-4))]:
   assert u32(n,nv+entry['offset'])==entry['address']
   if entry['address']in owned:
    q=owned[entry['address']];assert u32(c,cv+entry['offset'])==q['compiled_va'],(source,entry,q['symbol'])
    slots.append(dict(source=source,native=native,offset=entry['offset'],symbol=q['symbol'],native_va=q['va']))
 for q in constants:
  a,z=q['compiled_va'],q['native_va']
  if 'compiled_pointee'in q:
   assert relocation_types(c).get(a)==relocation_types(n).get(z)==3
   assert u32(c,a)==q['compiled_pointee']and u32(n,z)==q['native_pointee']
   assert build.initial(c,u32(c,a),q['width'])==build.initial(n,u32(n,z),q['width'])==bytes.fromhex(q['initial_hex'])
  else:assert image_bytes(c,a,len(bytes.fromhex(q['hex'])))==image_bytes(n,z,len(bytes.fromhex(q['hex'])))==bytes.fromhex(q['hex'])
 return dict(classes=classes,selected_virtual_slots=slots,source_VMTs_or_CPU_models_installed=False,borrowed_boundaries=['TActorMaterial: native prefix through library pointer at56; no source construction/copy/destruction in engine','TActorLibrary: native prefix through materials pointer at52; no source construction/copy/destruction in engine'],fields={'OBJ':{'stream':20,'buffer':24,'line':28,'line_number':32,'eof':36,'buffer_position':40},'OBJ_group':{'mode':44,'name':48,'polygon_counts':52,'current_count':56,'show_normals':60},'actor':{'current_frame':240,'delta':244,'mode':260,'animations':288,'blend_frame':292,'skeleton_frame':324,'frame_step':332}})

def negatives(c,n,rows,names,constants,md):
 result=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,StopIteration,KeyError):result.append(dict(case=label,rejected=True))
  else:raise AssertionError('Corrupt evidence accepted: '+label)
 def corrupt(pe,at,data):
  raw=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);raw[off:off+len(data)]=data;return load_pe(bytes(raw))
 for q in rows:
  code=bytes.fromhex(q['code']);at=q['compiled_va'];reject('truncated_%08X'%q['va'],lambda:replay(code[:-1],q,c))
  changed=corrupt(c,at,bytes([code[0]^255]));reject('opcode_%08X'%q['va'],lambda:replay(image_bytes(changed,at,len(code)),q,changed))
  bad=copy.deepcopy(link_proof(q))
  if not bad['patches']:bad['patches']=[copy.deepcopy(next(p for row in rows for p in row['patches']))]
  bad['patches'][0]['native_field_hex']=bytes(x^255 for x in bytes.fromhex(bad['patches'][0]['native_field_hex'])).hex()
  reject('binding_%08X'%q['va'],lambda:replay(code,q,c,bad))
  g=q['graph']
  if isinstance(g,dict)and g.get('kind')=='d7_conditional_constructor_cleanup':
   for label,address in [('allocation_guard',g['allocation_guard']),('unlink',g['fs_unlink'])]:
    changed=corrupt(c,address,b'\x90');reject('constructor_%08X_'%q['va']+label,lambda:build.bound(changed,at,at+len(code),names,q['symbol']))
  if isinstance(g,dict)and g.get('profile')==build.scalar.PROFILE:
   for k,frame in enumerate(g['frames']):
    for label,address in [('registration',frame['registration']+8),('handler',frame['handler']),('unlink',frame['unlink']+5),('cleanup_ret',frame['handler']-1)]:
     changed=corrupt(c,address,b'\x90');reject('frame_%08X_%d_'%(q['va'],k)+label,lambda:build.bound(changed,at,at+len(code),names,q['symbol']))
 for cl in md['classes']:
  for side,pe,key in [('source',c,cl['source']),('native',n,cl['native'])]:
   v,=build.meta.vmts(pe,key);changed=corrupt(pe,v-40,(cl['size']+4).to_bytes(4,'little'))
   reject(side+'_size_'+key,lambda:metadata(changed if side=='source'else c,changed if side=='native'else n,names,rows,constants))
 for side,pe in [('source',c),('native',n)]:
  for q in constants:
   at=q['compiled_va']if side=='source'else q['native_va'];changed=corrupt(pe,at,bytes([image_bytes(pe,at,1)[0]^255]));reject(side+'_constant_'+q['name'],lambda:metadata(changed if side=='source'else c,changed if side=='native'else n,names,rows,constants))
  key='TOBJGroup'if side=='source'else'TOBJFGVertexNormalTexIndexList';v,=build.meta.vmts(pe,key);init=u32(pe,v-64);assert init;changed=corrupt(pe,init+14,(u32(pe,init+14)+4).to_bytes(4,'little'));reject(side+'_managed_name_offset',lambda:metadata(changed if side=='source'else c,changed if side=='native'else n,names,rows,constants))
 return result

def sources():
 paths=[]
 for directory in build.DIRS:paths+=list((D/'recovered'/directory).glob('*.pas'))
 paths+=list((D/'recovered'/UNIT).glob('*.dpr'))
 return{p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(paths)}
def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='AssetChecks.dpr',output_image='AssetChecks.exe');build.carrier_compile.compile_carrier(out,cfg)
 p=subprocess.run([str(out/UNIT/'build/AssetChecks.exe')],capture_output=True,text=True,timeout=60);assert p.returncode==0 and p.stdout.strip()=='checks '+str(CPU),p.stdout+p.stderr
 return dict(checks=CPU,scope='Owned synthetic OBJ polygons, negative-relative indices, generated planar normals, triangulation, export/roundtrip, GL recorder and decimal separator restoration; actor frame clamp/modes/events, blend steps, collection lookup, synchronization and bone transforms. Scene/material/skeleton services are explicit CPU models; frame stepping uses an explicit injected native-service callback. No natural asset, GPU rendering, engine lifetime, material import or arbitrary malformed input claim.')
def inputs():
 paths=[p.name for p in EXP.glob('*.py')]+['bindings.json','targets.json','classes.json','edit-demo.json','provenance.json']
 paths+=['../model-formats-53/build.py','../model-formats-53/contracts.py','../model-formats-53/rtti.py','../model-formats-53/bindings.json','../model-formats-53/targets.json','../md2-model-52/build.py','../3ds-mesh-51/build.py','../save-replay-13/scalar_result_bounds.py','../glscene-lifecycle-20261025/constructor_bounds.py','../save-replay-18/metadata_contract.py','../save-replay-38/carrier_compile.py']
 paths+=['../../toolchain/c3/'+s for s in ['address_link.py','graph_link.py','recovery_seh.py','fixed_image_3ds_material.py','ghidra_rpc_pilot.py','rtl_catalog.py','library_batch.py']]+['../../reference/'+s for s in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return{p:sha((EXP/p).read_bytes())for p in sorted(paths)}
def produce():
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=prepare(r,c,n,index,names);md=metadata(c,n,names,rows,r['constant_evidence'])
 r.update(schema=1,module='model-assets-55',accepted_count=COUNT,full_native_bytes=NATIVE,indexed_bytes=INDEXED,outside_index_bytes=NATIVE-INDEXED,sources=sources(),metadata=md,retained_boundaries=old.boundaries(build,n,index,rows),negative_checks=negatives(c,n,rows,names,r['constant_evidence'],md),fixture=fixture(out,cfg),source_edit_demonstration=json.loads((EXP/'edit-demo.json').read_bytes())if(EXP/'edit-demo.json').exists()else None)
 for name in ['build.py','verify.py','edit_demo.py']:
  p=subprocess.run([sys.executable,'-O',str(EXP/name)],capture_output=True,text=True,timeout=20);assert p.returncode!=0 and 'Assets55 requires enabled assertions'in p.stderr
 return r,n
def layer_functions(r,n):return[dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['map_symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=link_proof(q))for q in r['functions']]
def installed(r,n):
 m=json.loads((D/'recovered/project.json').read_bytes());layer,=[q for q in m['pascal_layers']if q.get('module')=='model-assets-55'];assert layer['functions']==layer_functions(r,n)and layer['origin']=='recovered_pascal'
 assert layer['source_directory']==UNIT and layer['entry_point']=='AssetProbe.dpr'and layer['output_image']=='AssetProbe.dll'and layer['compiler_profile']==build.carrier_compile.PROFILE
 for k in ['compiler','compiler_sha256','library_directory','libraries','compiler_support']:assert layer[k]==m['pascal'][k]
 assert layer['sources']==[dict(path=p,sha256=h)for p,h in sorted(r['sources'].items())];return dict(functions=COUNT,source_VMTs_or_models_installed=False)
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce()
 if a.draft:(ROOT/'.local/proof55-draft.json').write_bytes(ENC(r));return
 assert r['source_edit_demonstration']is not None;r['production_installation']=installed(r,n)
 if a.freeze:(EXP/'proof.json').write_bytes(ENC(r));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(ENC(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
