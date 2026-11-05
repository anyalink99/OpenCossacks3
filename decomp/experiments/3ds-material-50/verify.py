"""Fresh complete material helper/packet/state proofs, negatives and fixtures."""
import argparse,copy,json,subprocess,sys,importlib.util
if sys.flags.optimize:raise RuntimeError('3DS50 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
def module(name):
 spec=importlib.util.spec_from_file_location('_material50_'+name,EXP/(name+'.py'));m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
contracts=module('contracts');compatibility=module('compatibility')
from address_link import image_bytes,sha,load_pe,replay_link
UNIT='pascal-3ds-material';COUNT=45;NATIVE=6040;INDEXED=5619;CHECKS=7374
encoded=lambda x:(json.dumps(x,indent=2,sort_keys=True,default=vars)+'\n').encode()
def checker(q):
 return build.typed if q['va']==0x54efe4 else build.case if q['va']==0x548a18 else build.plain_case if q['va']==0x54855c else None
def link_proof(q):
 r={k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':q['va']}
 tool=checker(q)
 if tool:
  r.update(cfg_profile=tool.PROFILE)
  if tool is build.typed:r.update(compiled_typed_shape=q['graph'],native_typed_shape=q['native_graph'],checker_sha256={Path(tool.__file__).name:sha(Path(tool.__file__).read_bytes())})
  else:
   r.update(compiled_case_shape=q['graph'],native_case_shape=q['native_graph'])
   if tool is build.case:r['checker_sha256']={p.name:sha(p.read_bytes())for p in [Path(tool.__file__),Path(tool.__file__).with_name('case_finally_envelope.py')]}
 return r
def replay(code,q,c,proof=None,changes=False):
 return (checker(q).replay if checker(q)else replay_link)(code,q['compiled_va'],c,q['va'],link_proof(q)if proof is None else proof,changes)
def prepare(r,c,n,index,names):
 rows=r['functions'];assert len(rows)==COUNT and all(q['status']=='MATCH'for q in rows)
 for q in rows:
  code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);assert len(code)==len(raw)==q['size']
  instructions=q['graph']['instructions']if checker(q)else[[i.address-q['compiled_va'],i.size]for i in build.p.decode(code,q['compiled_va'])]
  runtimes=[at for key,at in names.items()if key in ['System.@HandleFinally','System.@HandleOnException','System.@RaiseAgain','System.@DoneExcept','System.@LStrClr']]
  q.update(map_symbol=q['symbol'],name=q['symbol'].split('.',1)[1],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i[1]for i in instructions],compiled_finally_handlers=runtimes if checker(q)is build.typed else[names['System.@HandleFinally']])
  chunks=index['ranges'][str(q['va'])]['chunks'];assert all(q['va']<=x['start']<x['end']<=q['va']+q['size']for x in chunks)
  q.update(native_chunks=chunks,indexed_bytes=sum(x['end']-x['start']for x in chunks));q['outside_index_bytes']=q['size']-q['indexed_bytes']
  for key,other in index['ranges'].items():
   if int(key)!=q['va']:assert not any(x['start']<q['va']+q['size']and q['va']<x['end']for x in other['chunks'])
  assert replay(code,q,c)==raw
 assert sum(q['size']for q in rows)==NATIVE and sum(q['indexed_bytes']for q in rows)==INDEXED
 return rows
def negatives(c,n,rows,names,bindings):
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
  changed=corrupt(c,at,b'\x90');reject('opcode_%08X'%q['va'],lambda:replay(image_bytes(changed,at,len(code)),q,changed))
  bad=copy.deepcopy(link_proof(q))
  if not bad['patches']:bad['patches']=[copy.deepcopy(next(p for row in rows for p in row['patches']))]
  bad['patches'][0]['native_field_hex']='00'*bad['patches'][0]['width'];reject('binding_%08X'%q['va'],lambda:replay(code,q,c,bad))
  tool=checker(q)
  if tool:
   for table in q['graph']['tables']:
    off=table['offset'];changed=corrupt(c,at+off,b'\xff'*4)
    reject('table_%08X_%d'%(q['va'],off),lambda:replay(image_bytes(changed,at,len(code)),q,changed,changes=True))
 q=next(q for q in rows if q['va']==0x54efe4);at=q['compiled_va'];code=bytes.fromhex(q['code'])
 for off in [0,5,13,17,19,27,30,44,348,356,359,404,409,414,419,423,427,433,441,451,456,461,481,486,490,494,496,497,502,503,508,510,515,516,396]:
  changed=corrupt(c,at+off,bytes([code[off]^0x80]));reject('typed_edit_offset_'+str(off),lambda:replay(image_bytes(changed,at,len(code)),q,changed,changes=True))
 for off in [23,352,423,427,490]:
  entry,=[e for block in c.DIRECTORY_ENTRY_BASERELOC for e in block.entries if e.rva==at+off-c.OPTIONAL_HEADER.ImageBase]
  raw=bytearray(c.__data__);p=entry.struct.get_file_offset();raw[p:p+2]=(int.from_bytes(raw[p:p+2],'little')&0xfff).to_bytes(2,'little');changed=load_pe(bytes(raw))
  reject('typed_missing_HIGHLOW_'+str(off),lambda:replay(image_bytes(changed,at,len(code)),q,changed,changes=True))
 bad=copy.deepcopy(link_proof(q));bad['checker_sha256'][Path(build.typed.__file__).name]='0'*64;reject('typed_checker_pin_during_edit',lambda:replay(code,q,c,bad,True))
 changed=corrupt(c,at+396,b'\x04');reject('typed_historical_tmAdd_not_in_native_enum',lambda:replay(image_bytes(changed,at,len(code)),q,changed,changes=True))
 # A valid fixed-slot enum edit is positively admitted; captures, tables,
 # cleanup and all other non-address bytes remain immutable.
 changed=corrupt(c,at+396,b'\x02');edited=replay(image_bytes(changed,at,len(code)),q,changed,changes=True);assert edited[396]==2
 for cls,(nv,size,managed)in contracts.NATIVE.items():
  cv,=build.meta.vmts(c,cls)
  for side,pe,v in [('source',c,cv),('native',n,nv)]:
   changed=corrupt(pe,v-40,(size+4).to_bytes(4,'little'));reject(side+'_size_'+cls,lambda:contracts.metadata(build,changed if pe is c else c,n if pe is c else changed,names,bindings,rows))
   if managed:
    init=contracts.u32(pe,v-64);changed=corrupt(pe,init+14,(managed[0]+4).to_bytes(4,'little'));reject(side+'_managed_'+cls,lambda:contracts.metadata(build,changed if pe is c else c,n if pe is c else changed,names,bindings,rows))
 slot=names['C3MaterialPacket.Import_InvalidChunk'];changed=corrupt(c,slot,b'\0'*4);reject('resource_import_pointer',lambda:contracts.metadata(build,changed,n,names,bindings,rows))
 info=contracts.u32(n,0x4e7c9c);length=image_bytes(n,info+1,1)[0];changed=corrupt(n,info+2+length+5,(4).to_bytes(4,'little'));reject('native_texture_mode_upper_bound',lambda:contracts.metadata(build,c,changed,names,bindings,rows))
 return checks
def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='MaterialChecks.dpr',output_image='MaterialChecks.exe');build.carrier_compile.compile_carrier(out,cfg)
 run=subprocess.run([str(out/UNIT/'build/MaterialChecks.exe')],capture_output=True,text=True,timeout=60)
 assert run.returncode==0 and run.stdout.strip()=='checks '+str(CHECKS),run.stdout+run.stderr
 return {'checks':CHECKS,'scope':'Owned real-source CPU helper/state/packet assertions; all16 bitmap destinations,15 procedural buffer ownership transfers,256 tiling flag combinations, percentages/color precedence/defaults/errors, typed ETexture suppression/rethrow and foreign exception propagation. Reader/find/free, factories, naming, vector and notification services are explicit uninstalled models. No natural files, image codecs, allocation-failure, native lifetime or GPU proof.'}
def sources():
 paths=[]
 for unit in [UNIT,'pascal-3ds-import','pascal-3ds-support','pascal-mesh-geometry']:
  paths+=list((D/'recovered'/unit).glob('*.pas'))
 paths+=list((D/'recovered'/UNIT).glob('*.dpr'))
 return{p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(paths)}
def inputs():
 paths=[p.name for p in EXP.glob('*.py')]+['bindings.json','edit-demo.json','retained-native.json','provenance.json']
 paths+=['../3ds-import-49/build.py','../3ds-payload-48/build.py','../3ds-support-47/build.py','../3ds-import-49/proof.json','../3ds-support-47/proof.json','../mesh-geometry-46/proof.json','../save-replay-38/carrier_compile.py','../save-replay-18/metadata_contract.py','../save-replay-19/case_finally.py','../save-replay-19/case_finally_envelope.py']
 paths+=['../../toolchain/c3/'+s for s in ['address_link.py','graph_link.py','recovery_seh.py','fixed_image.py','fixed_image_save_closure.py','fixed_image_3ds_payload.py','fixed_image_3ds_material.py','d7_material_typed_link.py','ghidra_rpc_pilot.py','rtl_catalog.py','library_batch.py','d7_case_link.py']]
 paths+=['../../reference/'+s for s in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return{p:sha((EXP/p).read_bytes())for p in sorted(paths)}
def produce():
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=prepare(r,c,n,index,names)
 assert json.loads((EXP/'bindings.json').read_bytes())==r['binding_names']
 r.update(schema=1,module='3ds-material-50',accepted_count=COUNT,full_native_bytes=NATIVE,indexed_bytes=INDEXED,outside_index_bytes=NATIVE-INDEXED,sources=sources(),metadata=contracts.metadata(build,c,n,names,bindings,rows),retained_boundaries=contracts.boundaries(build,n,rows),deferred=json.loads((EXP/'retained-native.json').read_bytes()),negative_checks=negatives(c,n,rows,names,bindings),fixture=fixture(out,cfg),compatibility=compatibility.verify(),source_edit_demonstration=json.loads((EXP/'edit-demo.json').read_bytes())if(EXP/'edit-demo.json').exists()else None)
 guards=[]
 for name in ['build.py','verify.py','edit_demo.py','archive.py']:
  run=subprocess.run([sys.executable,'-O',str(EXP/name)],capture_output=True,text=True,timeout=20);assert run.returncode!=0 and '3DS50 requires enabled assertions'in run.stderr;guards.append(name)
 r['optimized_execution_rejected']=guards
 return r,n
def layer_functions(r,n):return[{'name':q['name'],'map_symbol':q['map_symbol'],'unit':q['map_symbol'].split('.')[0],'va':q['va'],'size':q['size'],'indexed_bytes':q['indexed_bytes'],'file_offset':n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase),'baseline_sha256':q['native_sha256'],'instructions':len(q['instruction_sizes']),'link_proof':link_proof(q)}for q in r['functions']]
def installed(r,n):
 m=json.loads((D/'recovered/project.json').read_bytes());layer,=[q for q in m['pascal_layers']if q.get('module')=='3ds-material-50']
 assert layer['functions']==layer_functions(r,n)and layer['origin']=='recovered_pascal'
 assert layer['source_directory']==UNIT and layer['entry_point']=='MaterialProbe.dpr'and layer['output_image']=='MaterialProbe.dll'and layer['compiler_profile']==build.carrier_compile.PROFILE
 for key in ['compiler','compiler_sha256','library_directory','libraries','compiler_support']:assert layer[key]==m['pascal'][key]
 assert layer['sources']==[{'path':p,'sha256':h}for p,h in sorted(r['sources'].items())]
 return {'functions':COUNT,'source_VMTs_or_models_installed':False}
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce()
 if a.draft:(ROOT/'.local/proof50-draft.json').write_bytes(encoded(r));return
 assert r['source_edit_demonstration']is not None;r['production_installation']=installed(r,n)
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
