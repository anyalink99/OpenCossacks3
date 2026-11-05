"""Fresh importer whole-body/CFG/captured-frame/ABI proof and owned fixtures."""
import argparse,copy,json,subprocess,sys,importlib.util
if sys.flags.optimize:raise RuntimeError('3DS49 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
spec=importlib.util.spec_from_file_location('_3ds49_contracts',EXP/'contracts.py');contracts=importlib.util.module_from_spec(spec);spec.loader.exec_module(contracts)
from address_link import image_bytes,sha,load_pe,replay_link
UNIT='pascal-3ds-import';COUNT=3;NATIVE=2044;INDEXED=1998;CHECKS=133945
encoded=lambda x:(json.dumps(x,indent=2,sort_keys=True,default=vars)+'\n').encode()

def link_proof(q):return{k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':q['va']}

def replay(code,q,c,proof=None,changes=False):return replay_link(code,q['compiled_va'],c,q['va'],link_proof(q)if proof is None else proof,changes)

def prepare(r,c,n,index,names):
 rows=r['functions'];assert len(rows)==COUNT and all(q['status']=='MATCH'for q in rows)
 for q in rows:
  code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);assert len(code)==len(raw)==q['size']
  q.update(map_symbol=q['symbol'],name=q['symbol'].split('.',1)[1],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in build.p.decode(code,q['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']])
  chunks=index['ranges'][str(q['va'])]['chunks'];assert all(q['va']<=x['start']<x['end']<=q['va']+q['size']for x in chunks)
  q.update(native_chunks=chunks,indexed_bytes=sum(x['end']-x['start']for x in chunks));q['outside_index_bytes']=q['size']-q['indexed_bytes']
  for key,other in index['ranges'].items():
   if int(key)!=q['va']:assert not any(x['start']<q['va']+q['size']and q['va']<x['end']for x in other['chunks'])
  assert replay(code,q,c)==raw
 assert sum(q['size']for q in rows)==NATIVE and sum(q['indexed_bytes']for q in rows)==INDEXED
 return rows
def negatives(c,n,rows,names,bindings,index):
 checks=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,StopIteration):checks.append({'case':label,'rejected':True})
  else:raise AssertionError('Invalid evidence accepted: '+label)
 def corrupt(pe,at,data):
  raw=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);raw[off:off+len(data)]=data;return load_pe(bytes(raw))
 for q in rows:
  code=bytes.fromhex(q['code']);at=q['compiled_va']
  reject('truncated_%08X'%q['va'],lambda:replay(code[:-1],q,c))
  changed=corrupt(c,at,b'\x90');badcode=image_bytes(changed,at,len(code))
  reject('opcode_%08X'%q['va'],lambda:replay(badcode,q,changed))
  reject('exact_opcode_%08X'%q['va'],lambda:build.p.prove_body(badcode,at,changed,bytes.fromhex(q['native']),q['va'],n,bindings,finally_handlers=(0x404d1c,)))
  bad=copy.deepcopy(link_proof(q))
  if not bad['patches']:bad['patches']=[copy.deepcopy(next(p for row in rows for p in row['patches']))]
  bad['patches'][0]['native_field_hex']='00'*bad['patches'][0]['width'];reject('binding_%08X'%q['va'],lambda:replay(code,q,c,bad))
  if q['va']==0x54f314:
   build.import_bounds.bounded(c,at,at+len(code),names['System.@HandleFinally'])
   for k,frame in enumerate(q['graph']['frames']):
    for label,address,value in [('registration',frame['registration']+8,b'\x90'),('runtime_thunk',frame['handler'],b'\x90'),('cleanup_ret',frame['handler']-1,b'\x90'),('unlink',frame['unlink']+5,b'\x90')]:
     changed=corrupt(c,address,value);reject('frame_%d_'%k+label,lambda:build.import_bounds.bounded(changed,at,at+len(code),names['System.@HandleFinally']))
    entry,=[e for block in c.DIRECTORY_ENTRY_BASERELOC for e in block.entries if e.rva==frame['registration']+4-c.OPTIONAL_HEADER.ImageBase]
    rawpe=bytearray(c.__data__);offset=entry.struct.get_file_offset();rawpe[offset:offset+2]=(int.from_bytes(rawpe[offset:offset+2],'little')&0xfff).to_bytes(2,'little');changed=load_pe(bytes(rawpe))
    reject('frame_%d_missing_HIGHLOW'%k,lambda:build.import_bounds.bounded(changed,at,at+len(code),names['System.@HandleFinally']))
 for cls,(nv,size,managed)in contracts.NATIVE.items():
  cv,=build.meta.vmts(c,cls)
  for side,pe,address in [('source',c,cv-40),('native',n,nv-40)]:
   changed=corrupt(pe,address,(size+4).to_bytes(4,'little'));reject(side+'_size_'+cls,lambda:contracts.metadata(build,changed if pe is c else c,n if pe is c else changed,names,bindings,rows))
 cv,=build.meta.vmts(c,'TImportOwner');changed=corrupt(c,cv-40,(204).to_bytes(4,'little'))
 reject('borrowed_owner_extent',lambda:contracts.metadata(build,changed,n,names,bindings,rows))
 cv,=build.meta.vmts(c,'TImportDataFile')
 for side,pe,v in [('source',c,cv),('native',n,0x4c3060)]:
  init=contracts.u32(pe,v-64);assert init and contracts.u32(pe,init+14)==8
  changed=corrupt(pe,init+14,(4).to_bytes(4,'little'));reject(side+'_managed_resource_name_offset',lambda:contracts.metadata(build,changed if pe is c else c,n if pe is c else changed,names,bindings,rows))
 cv,=build.meta.vmts(c,'TOSW3DSVectorFile')
 for side,pe,v in [('source',c,cv),('native',n,0x54ef64)]:
  for slot in [0x10,0x20]:
   changed=corrupt(pe,v+slot,(contracts.u32(pe,v+slot)+1).to_bytes(4,'little'));reject(side+'_virtual_slot_'+str(slot),lambda:contracts.metadata(build,changed if pe is c else c,n if pe is c else changed,names,bindings,rows))
 for key,va in [('C3MeshSlots.NullVector',0x8f4a98),('C3ImportSlots.vGLVectorFileObjectsAllocateMaterials',0x8f5c68)]:
  for side,pe,at in [('source',c,names[key]),('native',n,va)]:
   if side=='source'and key=='C3MeshSlots.NullVector':at=names['C3Import3DS.Import_NullVector']
   changed=corrupt(pe,at,bytes([image_bytes(pe,at,1)[0]^1]));reject(side+'_import_'+key,lambda:contracts.metadata(build,changed if pe is c else c,n if pe is c else changed,names,bindings,rows))
 for k,q in enumerate(json.loads((EXP/'retained-native.json').read_bytes())['spans']):
  changed=corrupt(n,q['start'],bytes([image_bytes(n,q['start'],1)[0]^1]));reject('retained_native_span_'+str(k),lambda:contracts.boundaries(build,c,changed,names,bindings,rows,index))
 assert len(checks)==84
 return checks

def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='ImportChecks.dpr',output_image='ImportChecks.exe');build.carrier_compile.compile_carrier(out,cfg)
 run=subprocess.run([str(out/'pascal-3ds-import/build/ImportChecks.exe')],capture_output=True,text=True,timeout=90)
 assert run.returncode==0 and run.stdout.strip()=='checks '+str(CHECKS),run.stdout+run.stderr
 return {'checks':CHECKS,'scope':'133945 owned real-source CPU assertions: actual importer/captured duplicate frames; flat faces, all32 smoothing bits, mixed/no groups, UV copies, remapped material indices, default/inverted normals, hidden/short meshes, borrowed stream, short-header and material-callback errors. Mesh packet extraction, factories, vector/bit/material services are explicit uninstalled models. No natural assets, native lifetime, texture loading, rendering, hostile input or allocation-failure proof.'}

def sources():
 paths=list((D/'recovered'/UNIT).glob('*.pas'))+list((D/'recovered'/UNIT).glob('*.dpr'))
 for name in ['pascal-3ds-support','pascal-mesh-geometry']:paths+=list((D/'recovered'/name).glob('*.pas'))
 return{p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(paths)}

def inputs():
 paths=[p.name for p in EXP.glob('*.py')]+['bindings.json','edit-demo.json','retained-native.json','provenance.json']
 paths+=['../3ds-payload-48/build.py','../3ds-support-47/build.py','../3ds-payload-48/proof.json','../3ds-support-47/proof.json','../mesh-geometry-46/proof.json','../save-replay-38/carrier_compile.py','../save-replay-13/scalar_result_bounds.py','../save-replay-18/metadata_contract.py','../glscene-lifecycle-20261025/constructor_bounds.py','../save-replay-19/case_finally_envelope.py']
 paths+=['../../toolchain/c3/'+s for s in ['address_link.py','graph_link.py','recovery_seh.py','seh_supplement.py','fixed_image.py','fixed_image_save_closure.py','fixed_image_3ds_payload.py','ghidra_rpc_pilot.py','rtl_catalog.py','library_batch.py','d7_case_link.py','d7_case_copy_link.py']]
 paths+=['../../reference/'+s for s in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return{p:sha((EXP/p).read_bytes())for p in sorted(paths)}

def execution_guards():
 result=[]
 for name in ['build.py','verify.py','edit_demo.py']:
  run=subprocess.run([sys.executable,'-O',str(EXP/name)],capture_output=True,text=True,timeout=20)
  assert run.returncode!=0 and '3DS49 requires enabled assertions'in run.stderr
  result.append({'script':name,'Python_optimized_execution_rejected':True})
 return result
def produce():
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=prepare(r,c,n,index,names);build._binding_names=r['binding_names']
 assert json.loads((EXP/'bindings.json').read_bytes())==r['binding_names']
 r.update(schema=1,module='3ds-import-49',accepted_count=COUNT,full_native_bytes=NATIVE,indexed_bytes=INDEXED,outside_index_bytes=NATIVE-INDEXED,sources=sources(),metadata=contracts.metadata(build,c,n,names,bindings,rows),retained_boundaries=contracts.boundaries(build,c,n,names,bindings,rows,index),deferred=json.loads((EXP/'retained-native.json').read_bytes()),negative_checks=negatives(c,n,rows,names,bindings,index),fixture=fixture(out,cfg),execution_guards=execution_guards(),source_edit_demonstration=json.loads((EXP/'edit-demo.json').read_bytes())if(EXP/'edit-demo.json').exists()else None)
 return r,n
def layer_functions(r,n):return[{'name':q['name'],'map_symbol':q['map_symbol'],'unit':q['map_symbol'].split('.')[0],'va':q['va'],'size':q['size'],'indexed_bytes':q['indexed_bytes'],'file_offset':n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase),'baseline_sha256':q['native_sha256'],'instructions':len(q['instruction_sizes']),'link_proof':link_proof(q)}for q in r['functions']]
def installed(r,n):
 manifest=json.loads((D/'recovered/project.json').read_bytes());layer,=[q for q in manifest['pascal_layers']if q.get('module')=='3ds-import-49']
 assert layer['functions']==layer_functions(r,n)and layer['origin']=='recovered_pascal'
 assert layer['source_directory']==UNIT and layer['entry_point']=='ImportProbe.dpr'and layer['output_image']=='ImportProbe.dll'
 assert layer['compiler_profile']==build.carrier_compile.PROFILE
 for key in ['compiler','compiler_sha256','library_directory','libraries','compiler_support']:assert layer[key]==manifest['pascal'][key]
 assert layer['sources']==[{'path':p,'sha256':h}for p,h in sorted(r['sources'].items())]
 return {'layers':1,'functions':COUNT,'scope':'Only three complete import bodies installed. Native VMTs, material typed-except, bit helpers, factories, extraction and fixture models earn no new source credit.'}
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce()
 if a.draft:(ROOT/'.local/proof49-draft.json').write_bytes(encoded(r));return
 assert r['source_edit_demonstration']is not None;r['production_installation']=installed(r,n)
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
