"""Fresh 3DS source/whole-body/CFG/case/ABI proof with independent fixture checks."""
import argparse,copy,json,subprocess,sys
if sys.flags.optimize:raise RuntimeError('3DS47 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
sys.path.insert(0,str(EXP));import contracts
from address_link import image_bytes,sha,load_pe,replay_link
UNIT='pascal-3ds-support';COUNT=45;NATIVE=8853;INDEXED=8451;CHECKS=67294
encoded=lambda x:(json.dumps(x,indent=2,sort_keys=True,default=vars)+'\n').encode()

def link_proof(q):
 r={k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':q['va']}
 if isinstance(q['graph'],dict)and q['graph'].get('profile')==build.d7_case_link.PROFILE:r.update(cfg_profile=build.d7_case_link.PROFILE,compiled_case_shape=q['graph'],native_case_shape=q['native_graph'])
 return r
def replay(code,q,c,proof=None,changes=False):
 proof=link_proof(q)if proof is None else proof
 if proof.get('cfg_profile')==build.d7_case_link.PROFILE:return build.d7_case_link.replay(code,q['compiled_va'],c,q['va'],proof,changes)
 return replay_link(code,q['compiled_va'],c,q['va'],proof,changes)
def prepare(r,c,n,index,names):
 rows=r['functions'];assert len(rows)==COUNT and all(q['status']=='MATCH'for q in rows)
 for q in rows:
  code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);assert len(code)==len(raw)==q['size']
  case=isinstance(q['graph'],dict)and q['graph'].get('profile')==build.d7_case_link.PROFILE
  q.update(map_symbol=q['symbol'],name=q['symbol'].split('.',1)[1],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=([i[1]for i in q['graph']['instructions']]if case else[i.size for i in build.p.decode(code,q['compiled_va'])]),compiled_finally_handlers=[names['System.@HandleFinally']])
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
  code=bytes.fromhex(q['code']);at=q['compiled_va'];raw=bytes.fromhex(q['native']);proof=link_proof(q)
  reject('truncated_%08X'%q['va'],lambda:replay(code[:-1],q,c))
  changed=corrupt(c,at,b'\x90');badcode=image_bytes(changed,at,len(code))
  reject('opcode_%08X'%q['va'],lambda:replay(badcode,q,changed))
  checker=build.d7_case_link.prove if proof.get('cfg_profile')else build.p.prove_body
  reject('exact_opcode_%08X'%q['va'],lambda:checker(badcode,at,changed,raw,q['va'],n,bindings,spans=[],finally_handlers=(0x404d1c,)))
  bad=copy.deepcopy(proof)
  if not bad['patches']:bad['patches']=[copy.deepcopy(next(p for row in rows for p in row['patches']))]
  bad['patches'][0]['native_field_hex']='00'*bad['patches'][0]['width']
  reject('binding_%08X'%q['va'],lambda:replay(code,q,c,bad))
  if proof.get('cfg_profile'):
   handlers=[names['System.@HandleFinally']]
   # Positive control includes the real finally frame before case mutations.
   build.d7_case_link.bounded(c,at,at+len(code),handlers)
   mid=at+next(offset+1 for offset,size in q['graph']['instructions']if size>1)
   for table in q['graph']['tables']:
    address=at+table['offset'];badpe=corrupt(c,address,mid.to_bytes(4,'little'))
    reject('case_mid_instruction_%08X_%d'%(q['va'],table['offset']),lambda:build.d7_case_link.bounded(badpe,at,at+len(code),handlers))
    changed=corrupt(c,address,at.to_bytes(4,'little'))
    reject('case_changed_boundary_target_%08X_%d'%(q['va'],table['offset']),lambda:build.d7_case_link.prove(image_bytes(changed,at,len(code)),at,changed,raw,q['va'],n,bindings,finally_handlers=(0x404d1c,)))
    guard=at+table['guard'];before=image_bytes(c,guard,2)
    assert before[:1]==b'\x77' or before==b'\x0f\x87'
    replacement=b'\x76'if before[:1]==b'\x77'else b'\x0f\x86'
    badpe=corrupt(c,guard,replacement)
    reject('case_guard_%08X_%d'%(q['va'],table['offset']),lambda:build.d7_case_link.bounded(badpe,at,at+len(code),handlers))
 for cls in contracts.NATIVE_VMTS:
  cv,=build.meta.vmts(c,cls);nv=contracts.NATIVE_VMTS[cls]
  reject('source_size_'+cls,lambda:contracts.metadata(build,corrupt(c,cv-40,(999).to_bytes(4,'little')),n,names,bindings,rows))
  reject('native_size_'+cls,lambda:contracts.metadata(build,c,corrupt(n,nv-40,(999).to_bytes(4,'little')),names,bindings,rows))
 for label in ['MaterialRecord','MeshRecord','NodeRecord']:
  key='C3File3DS.TypeInfo_'+label
  for pe,slot,side in [(c,names[key],'source'),(n,build._binding_names[key],'native')]:
   ti=contracts.u32(pe,slot);length=image_bytes(pe,ti+1,1)[0];field=ti+2+length+12
   changed=corrupt(pe,field,(contracts.u32(pe,field)+4).to_bytes(4,'little'))
   reject(side+'_managed_offset_'+label,lambda:contracts.metadata(build,changed if side=='source'else c,n if side=='source'else changed,names,bindings,rows))
 for label in ['DefPoint3DS','DefTrackHeader3DS','DefKeyHeader3DS','NodeTags']:
  key='C3File3DS.Import_'+label
  for pe,slot,side in [(c,names[key],'source'),(n,build._binding_names[key],'native')]:
   data=contracts.u32(pe,slot);changed=corrupt(pe,data,bytes([image_bytes(pe,data,1)[0]^1]))
   reject(side+'_default_'+label,lambda:contracts.metadata(build,changed if side=='source'else c,n if side=='source'else changed,names,bindings,rows))
 for cls in ['TMaterialList','TObjectList','TKeyFramer','TFile3DS']:
  nv=contracts.NATIVE_VMTS[cls]
  reject('retained_destructor_slot_'+cls,lambda:contracts.boundaries(build,c,corrupt(n,nv-4,(contracts.u32(n,nv-4)+1).to_bytes(4,'little')),names,bindings,rows,index))
 assert len(checks)==220
 return checks

def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='ThreeDSChecks.dpr',output_image='ThreeDSChecks.exe');build.carrier_compile.compile_carrier(out,cfg)
 run=subprocess.run([str(out/'src/build/ThreeDSChecks.exe')],capture_output=True,text=True,timeout=90)
 assert run.returncode==0 and run.stdout.strip()=='checks '+str(CHECKS),run.stdout+run.stderr
 return {'checks':CHECKS,'scope':'Owned real-source CPU fixtures: all65536 node tags; primitive/short stream reads, bounded strings, headers, points, all32 key flag combinations, known/unknown/dataless allocation, child offsets, managed material/mesh caches, all release groups, modeled node graph and parent names, synthetic nested/XDATA streams, progress callback ABI, borrowed/owned/file-factory stream lifetime and actual editable database dirty flag. Utility/payload/file-factory/destructor implementations are explicit uninstalled models. No game, natural asset, rendered geometry, complete3DS payload codec, malicious stream or allocation/callback-failure claim.'}

def sources():return{p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted((D/'recovered'/UNIT).iterdir())if p.suffix in ['.pas','.dpr','.inc']}
def inputs():
 paths=[p.name for p in EXP.glob('*.py')]+['bindings.json','edit-demo.json','retained-native.json','provenance.json']
 paths+=['../save-replay-38/carrier_compile.py','../save-replay-13/scalar_result_bounds.py','../save-replay-18/metadata_contract.py','../glscene-lifecycle-20261025/constructor_bounds.py']
 paths+=['../../toolchain/c3/'+s for s in ['address_link.py','graph_link.py','recovery_seh.py','seh_supplement.py','fixed_image.py','fixed_image_save_closure.py','ghidra_rpc_pilot.py','rtl_catalog.py','library_batch.py','d7_case_link.py']]
 paths+=['../../reference/'+s for s in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return{p:sha((EXP/p).read_bytes())for p in sorted(paths)}
def execution_guards():
 result=[]
 for name in ['build.py','verify.py','edit_demo.py']:
  run=subprocess.run([sys.executable,'-O',str(EXP/name)],capture_output=True,text=True,timeout=20)
  assert run.returncode!=0 and '3DS47 requires enabled assertions'in run.stderr
  result.append({'script':name,'Python_optimized_execution_rejected':True})
 return result
def produce():
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=prepare(r,c,n,index,names);build._binding_names=r['binding_names']
 assert json.loads((EXP/'bindings.json').read_bytes())==r['binding_names']
 r.update(schema=1,module='3ds-support-47',accepted_count=COUNT,full_native_bytes=NATIVE,indexed_bytes=INDEXED,outside_index_bytes=NATIVE-INDEXED,sources=sources(),metadata=contracts.metadata(build,c,n,names,bindings,rows),retained_boundaries=contracts.boundaries(build,c,n,names,bindings,rows,index),deferred=json.loads((EXP/'retained-native.json').read_bytes()),negative_checks=negatives(c,n,rows,names,bindings,index),fixture=fixture(out,cfg),execution_guards=execution_guards(),source_edit_demonstration=json.loads((EXP/'edit-demo.json').read_bytes())if(EXP/'edit-demo.json').exists()else None)
 return r,n
def layer_functions(r,n):return[{'name':q['name'],'map_symbol':q['map_symbol'],'unit':q['map_symbol'].split('.')[0],'va':q['va'],'size':q['size'],'indexed_bytes':q['indexed_bytes'],'file_offset':n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase),'baseline_sha256':q['native_sha256'],'instructions':len(q['instruction_sizes']),'link_proof':link_proof(q)}for q in r['functions']]
def installed(r,n):
 manifest=json.loads((D/'recovered/project.json').read_bytes());layer,=[q for q in manifest['pascal_layers']if q.get('module')=='3ds-support-47']
 assert layer['functions']==layer_functions(r,n)and layer['origin']=='recovered_pascal'
 assert layer['source_directory']==UNIT and layer['entry_point']=='ThreeDSProbe.dpr'and layer['output_image']=='ThreeDSProbe.dll'
 assert layer['compiler_profile']==build.carrier_compile.PROFILE
 for key in ['compiler','compiler_sha256','library_directory','libraries','compiler_support']:assert layer[key]==manifest['pascal'][key]
 assert layer['sources']==[{'path':p,'sha256':h}for p,h in sorted(r['sources'].items())]
 return {'layers':1,'functions':COUNT,'scope':'Only45 complete bodies installed. Native VMTs, descriptors, imported data, destructors, utilities, payload codec, file factory, carrier startup and fixtures earn no source credit.'}
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce()
 if a.draft:(ROOT/'.local/proof47-draft.json').write_bytes(encoded(r));return
 assert r['source_edit_demonstration']is not None;r['production_installation']=installed(r,n)
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
