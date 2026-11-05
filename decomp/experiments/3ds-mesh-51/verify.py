"""Fresh complete mesh/packet ownership proofs, negatives and CPU fixtures."""
import argparse,copy,json,subprocess,sys,importlib.util
if sys.flags.optimize:raise RuntimeError('3DS51 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
def module(name):
 spec=importlib.util.spec_from_file_location('_mesh51_'+name,EXP/(name+'.py'));m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
contracts=module('contracts')
from address_link import image_bytes,sha,load_pe,replay_link
UNIT='pascal-3ds-mesh';COUNT=32;NATIVE=6522;INDEXED=6410;CHECKS=67936
encoded=lambda x:(json.dumps(x,indent=2,sort_keys=True,default=vars)+'\n').encode()
def checker(q):return build.parent.plain_case if q['va']==0x549534 else None
def link_proof(q):
 r={k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':q['va']}
 if checker(q):r.update(cfg_profile=checker(q).PROFILE,compiled_case_shape=q['graph'],native_case_shape=q['native_graph'])
 return r
def replay(code,q,c,proof=None,changes=False):
 return (checker(q).replay if checker(q)else replay_link)(code,q['compiled_va'],c,q['va'],link_proof(q)if proof is None else proof,changes)
def prepare(r,c,n,index,names):
 rows=r['functions'];assert len(rows)==COUNT and all(q['status']=='MATCH'for q in rows)
 for q in rows:
  code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);assert len(code)==len(raw)==q['size']
  instructions=q['graph']['instructions']if checker(q)else[[i.address-q['compiled_va'],i.size]for i in build.p.decode(code,q['compiled_va'])]
  runtimes=[at for key,at in names.items()if key in ['System.@HandleFinally','System.@HandleOnException','System.@RaiseAgain','System.@DoneExcept','System.@LStrClr']]
  q.update(map_symbol=q['symbol'],name=q['symbol'].split('.',1)[1],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i[1]for i in instructions],compiled_finally_handlers=[names['System.@HandleFinally']])
  chunks=index['ranges'][str(q['va'])]['chunks'];assert all(q['va']<=x['start']<x['end']<=q['va']+q['size']for x in chunks)
  q.update(native_chunks=chunks,indexed_bytes=sum(x['end']-x['start']for x in chunks));q['outside_index_bytes']=q['size']-q['indexed_bytes']
  for key,other in index['ranges'].items():
   if int(key)!=q['va']:assert not any(x['start']<q['va']+q['size']and q['va']<x['end']for x in other['chunks'])
  assert replay(code,q,c)==raw
 assert sum(q['size']for q in rows)==NATIVE and sum(q['indexed_bytes']for q in rows)==INDEXED
 return rows
def negatives(c,n,rows,names,bindings,evidence):
 checks=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,StopIteration):checks.append({'case':label,'rejected':True})
  else:raise AssertionError('Corrupt evidence accepted: '+label)
 def corrupt(pe,at,data):
  raw=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);raw[off:off+len(data)]=data;return load_pe(bytes(raw))
 for q in rows:
  code=bytes.fromhex(q['code']);at=q['compiled_va']
  reject('truncated_%08X'%q['va'],lambda:replay(code[:-1],q,c))
  changed=corrupt(c,at,b'\x90');badcode=image_bytes(changed,at,len(code));reject('opcode_%08X'%q['va'],lambda:replay(badcode,q,changed))
  bad=copy.deepcopy(link_proof(q))
  if not bad['patches']:bad['patches']=[copy.deepcopy(next(p for row in rows for p in row['patches']))]
  bad['patches'][0]['native_field_hex']='00'*bad['patches'][0]['width'];reject('binding_%08X'%q['va'],lambda:replay(code,q,c,bad))
  if isinstance(q['graph'],dict)and q['graph'].get('profile')==build.scalar.PROFILE:
   for k,frame in enumerate(q['graph']['frames']):
    for label,address in [('registration',frame['registration']+8),('runtime',frame['handler']),('unlink',frame['unlink']+5),('cleanup_ret',frame['handler']-1)]:
     changed=corrupt(c,address,b'\x90');reject('frame_%08X_'%q['va']+label,lambda:build.bound(changed,at,at+len(code),names['System.@HandleFinally'],q['name']))
    for address in [frame['registration']+4,frame['unlink']+9]:
     entry,=[e for block in c.DIRECTORY_ENTRY_BASERELOC for e in block.entries if e.rva==address-c.OPTIONAL_HEADER.ImageBase]
     data=bytearray(c.__data__);p=entry.struct.get_file_offset();data[p:p+2]=(int.from_bytes(data[p:p+2],'little')&0xfff).to_bytes(2,'little');changed=load_pe(bytes(data))
     reject('frame_%08X_HIGHLOW_%08X'%(q['va'],address),lambda:build.bound(changed,at,at+len(code),names['System.@HandleFinally'],q['name']))
  if checker(q):
   for t in q['graph']['tables']:
    changed=corrupt(c,at+t['offset'],b'\xff'*4);reject('table_%d'%t['offset'],lambda:replay(image_bytes(changed,at,len(code)),q,changed,changes=True))
 for label,row in sorted(evidence.items()):
  for side,pe,slot in [('source',c,row['compiled_slot']),('native',n,row['native_slot'])]:
   changed=corrupt(pe,slot,b'\0'*4);reject(side+'_slot_'+label,lambda:contracts.metadata(build,changed if pe is c else c,n if pe is c else changed,names,bindings,rows,evidence))
   if row['kind']=='managed_record':
    ti=contracts.u32(pe,slot);length=image_bytes(pe,ti+1,1)[0];size=ti+2+length;changed=corrupt(pe,size,(row['schema']['size']+4).to_bytes(4,'little'))
    reject(side+'_record_width_'+label,lambda:contracts.metadata(build,changed if pe is c else c,n if pe is c else changed,names,bindings,rows,evidence))
   if row['kind']=='imported_default':
    address=contracts.u32(pe,slot);changed=corrupt(pe,address,bytes([image_bytes(pe,address,1)[0]^1]));reject(side+'_default_'+label,lambda:contracts.metadata(build,changed if pe is c else c,n if pe is c else changed,names,bindings,rows,evidence))
 for side,pe in [('source',c),('native',n)]:
  v,=build.meta.vmts(pe,'E3DSError');changed=corrupt(pe,v-40,(16).to_bytes(4,'little'));reject(side+'_exception_size',lambda:contracts.metadata(build,changed if pe is c else c,n if pe is c else changed,names,bindings,rows,evidence))
 return checks
def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='MeshPacketChecks.dpr',output_image='MeshPacketChecks.exe');build.carrier_compile.compile_carrier(out,cfg)
 run=subprocess.run([str(out/UNIT/'build/MeshPacketChecks.exe')],capture_output=True,text=True,timeout=60)
 assert run.returncode==0 and run.stdout.strip()=='checks '+str(CHECKS),run.stdout+run.stderr
 return {'checks':CHECKS,'scope':'67936 owned CPU assertions: all65536 chunk tags, linked ordering/search/list ownership, real synthetic3DS stream through existing reader/decoder into new mesh/material extraction, vertices/faces/UV/flags/smoothing/two material groups/boxmap/mapping matrix/procedural data, allocation/resize/zero release and observed memory-manager frees for mesh/material/light/camera/motion records. Old reader structural callbacks are explicit uninstalled models; original stranded managed references are explicitly adopted outside proved bodies. No natural assets, hostile-input, allocation-failure or GPU proof.'}
def sources():
 paths=[]
 for unit in [UNIT,'pascal-3ds-material','pascal-3ds-payload','pascal-3ds-support']:
  paths+=list((D/'recovered'/unit).glob('*.pas'))
 paths+=list((D/'recovered'/UNIT).glob('*.dpr'))
 return{p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(paths)}
def inputs():
 paths=[p.name for p in EXP.glob('*.py')]+['bindings.json','edit-demo.json','provenance.json']
 paths+=['../3ds-material-50/build.py','../3ds-material-50/proof.json','../3ds-support-47/contracts.py','../save-replay-13/scalar_result_bounds.py','../save-replay-38/carrier_compile.py']
 paths+=['../../toolchain/c3/'+s for s in ['address_link.py','graph_link.py','recovery_seh.py','fixed_image_3ds_material.py','ghidra_rpc_pilot.py','rtl_catalog.py','library_batch.py','d7_case_link.py']]
 paths+=['../../reference/'+s for s in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return{p:sha((EXP/p).read_bytes())for p in sorted(paths)}
def produce():
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=prepare(r,c,n,index,names)
 assert json.loads((EXP/'bindings.json').read_bytes())==r['binding_names']
 r.update(schema=1,module='3ds-mesh-51',accepted_count=COUNT,full_native_bytes=NATIVE,indexed_bytes=INDEXED,outside_index_bytes=NATIVE-INDEXED,sources=sources(),metadata=contracts.metadata(build,c,n,names,bindings,rows,r['slot_evidence']),retained_boundaries=contracts.boundaries(build,n,index,rows),negative_checks=negatives(c,n,rows,names,bindings,r['slot_evidence']),fixture=fixture(out,cfg),source_edit_demonstration=json.loads((EXP/'edit-demo.json').read_bytes())if(EXP/'edit-demo.json').exists()else None)
 guards=[]
 for name in ['build.py','verify.py','edit_demo.py']:
  run=subprocess.run([sys.executable,'-O',str(EXP/name)],capture_output=True,text=True,timeout=20);assert run.returncode!=0 and '3DS51 requires enabled assertions'in run.stderr;guards.append(name)
 r['optimized_execution_rejected']=guards
 return r,n
def layer_functions(r,n):return[{'name':q['name'],'map_symbol':q['map_symbol'],'unit':q['map_symbol'].split('.')[0],'va':q['va'],'size':q['size'],'indexed_bytes':q['indexed_bytes'],'file_offset':n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase),'baseline_sha256':q['native_sha256'],'instructions':len(q['instruction_sizes']),'link_proof':link_proof(q)}for q in r['functions']]
def installed(r,n):
 m=json.loads((D/'recovered/project.json').read_bytes());layer,=[q for q in m['pascal_layers']if q.get('module')=='3ds-mesh-51']
 assert layer['functions']==layer_functions(r,n)and layer['origin']=='recovered_pascal'
 assert layer['source_directory']==UNIT and layer['entry_point']=='MeshPacketProbe.dpr'and layer['output_image']=='MeshPacketProbe.dll'and layer['compiler_profile']==build.carrier_compile.PROFILE
 for key in ['compiler','compiler_sha256','library_directory','libraries','compiler_support']:assert layer[key]==m['pascal'][key]
 assert layer['sources']==[{'path':p,'sha256':h}for p,h in sorted(r['sources'].items())]
 return {'functions':COUNT,'source_VMTs_or_models_installed':False}
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce()
 if a.draft:(ROOT/'.local/proof51-draft.json').write_bytes(encoded(r));return
 assert r['source_edit_demonstration']is not None;r['production_installation']=installed(r,n)
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
