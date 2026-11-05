"""Fresh complete MD2/morph proof, metadata, negatives and owned CPU behavior."""
import argparse,copy,json,sys,subprocess,importlib.util
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('MD252 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
spec=importlib.util.spec_from_file_location('_contracts52',EXP/'contracts.py');contracts=importlib.util.module_from_spec(spec);spec.loader.exec_module(contracts)
from address_link import image_bytes,sha,load_pe,replay_link,relocation_types
UNIT='pascal-md2-model';COUNT=23;NATIVE=2299;INDEXED=1439;CHECKS=5771
encoded=lambda x:(json.dumps(x,indent=2,sort_keys=True,default=vars)+'\n').encode()

def link_proof(q):return {k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|dict(schema=1,native_va=q['va'])
def replay(code,q,c,proof=None,changes=False):return replay_link(code,q['compiled_va'],c,q['va'],link_proof(q)if proof is None else proof,changes)

def prepare(r,c,n,index,names):
 rows=r['functions'];assert len(rows)==COUNT and all(q['status']=='MATCH'for q in rows)
 for q in rows:
  code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);assert len(code)==len(raw)==q['size']
  ins=build.p.decode(code,q['compiled_va']);q.update(map_symbol=q['symbol'],name=q['symbol'].split('.',1)[1],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in ins],compiled_finally_handlers=[names['System.@HandleFinally']])
  chunks=index['ranges'].get(str(q['va']),{}).get('chunks',[]);assert all(q['va']<=x['start']<x['end']<=q['va']+q['size']for x in chunks)
  q.update(native_chunks=chunks,indexed_bytes=sum(x['end']-x['start']for x in chunks));q['outside_index_bytes']=q['size']-q['indexed_bytes']
  for key,other in index['ranges'].items():
   if int(key)!=q['va']:assert not any(x['start']<q['va']+q['size']and q['va']<x['end']for x in other['chunks'])
  assert replay(code,q,c)==raw
 assert sum(q['size']for q in rows)==NATIVE and sum(q['indexed_bytes']for q in rows)==INDEXED
 return rows

def negatives(c,n,index,rows,names,bindings,constants,metadata):
 checks=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,StopIteration,KeyError):checks.append(dict(case=label,rejected=True))
  else:raise AssertionError('Corrupt evidence accepted: '+label)
 def corrupt(pe,at,data):
  raw=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);raw[off:off+len(data)]=data;return load_pe(bytes(raw))
 def meta(pe,side):return contracts.metadata(build,pe if side=='source'else c,n if side=='source'else pe,names,bindings,rows,constants)
 for q in rows:
  code=bytes.fromhex(q['code']);at=q['compiled_va'];reject('truncated_%08X'%q['va'],lambda:replay(code[:-1],q,c))
  changed=corrupt(c,at,b'\x90');reject('opcode_%08X'%q['va'],lambda:replay(image_bytes(changed,at,len(code)),q,changed))
  bad=copy.deepcopy(link_proof(q))
  if not bad['patches']:bad['patches']=[copy.deepcopy(next(p for row in rows for p in row['patches']))]
  bad['patches'][0]['native_field_hex']='00'*bad['patches'][0]['width'];reject('binding_%08X'%q['va'],lambda:replay(code,q,c,bad))
  g=q['graph']
  if isinstance(g,dict)and g.get('kind')=='d7_conditional_constructor_cleanup':
   for label,address in [('allocation_guard',g['allocation_guard']),('unlink',g['fs_unlink'])]:
    changed=corrupt(c,address,b'\x90');reject('constructor_%08X_'%q['va']+label,lambda:build.bound(changed,at,at+len(code),names,q['symbol']))
  if isinstance(g,dict)and g.get('profile')==build.scalar.PROFILE:
   for k,frame in enumerate(g['frames']):
    for label,address in [('registration',frame['registration']+8),('handler',frame['handler']),('unlink',frame['unlink']+5),('cleanup_ret',frame['handler']-1)]:
     changed=corrupt(c,address,b'\x90');reject('frame_%08X_%d_'%(q['va'],k)+label,lambda:build.bound(changed,at,at+len(code),names,q['symbol']))
    for address in [frame['registration']+4,frame['unlink']+9]:
     entry,=[e for block in c.DIRECTORY_ENTRY_BASERELOC for e in block.entries if e.rva==address-c.OPTIONAL_HEADER.ImageBase];data=bytearray(c.__data__);p=entry.struct.get_file_offset();data[p:p+2]=(int.from_bytes(data[p:p+2],'little')&0xfff).to_bytes(2,'little');changed=load_pe(bytes(data))
     reject('frame_%08X_HIGHLOW_%08X'%(q['va'],address),lambda:build.bound(changed,at,at+len(code),names,q['symbol']))
 for cls in metadata['classes']:
  for side,pe,key in [('source',c,cls['source']),('native',n,cls['native'])]:
   v,=build.meta.vmts(pe,key);changed=corrupt(pe,v-40,(cls['size']+4).to_bytes(4,'little'));reject(side+'_class_size_'+key,lambda:meta(changed,side))
 for side,pe in [('source',c),('native',n)]:
  for key in ['TMD2BaseMesh'if side=='source'else'TBaseMeshObject','TImportDataFile'if side=='source'else'TDataFile','TFaceGroup']:
   v,=build.meta.vmts(pe,key);init=contracts.u32(pe,v-64);assert init
   offset=contracts.u32(pe,init+14);changed=corrupt(pe,init+14,(offset+4).to_bytes(4,'little'));reject(side+'_GC_'+key,lambda:meta(changed,side))
  for q in constants:
   changed=corrupt(pe,q['compiled_va']if side=='source'else q['native_va'],b'\0');reject(side+'_constant_'+q['name'],lambda:meta(changed,side))
 bad=copy.deepcopy(index);bad['ranges'][str(0x547a95)]={'chunks':[{'start':0x547a95,'end':0x547a96}]};reject('3ds_unknown_entry',lambda:contracts.frontier(build,n,bad))
 for address in [0x548555,0x548558]:
  changed=corrupt(n,address,b'\xff');reject('3ds_gap_%08X'%address,lambda:contracts.frontier(build,changed,index))
 return checks

def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='MD2Checks.dpr',output_image='MD2Checks.exe');build.carrier_compile.compile_carrier(out,cfg)
 p=subprocess.run([str(out/UNIT/'build/MD2Checks.exe')],capture_output=True,text=True,timeout=60);assert p.returncode==0 and p.stdout.strip()=='checks '+str(CHECKS),p.stdout+p.stderr
 return dict(checks=CHECKS,scope='Owned synthetic sequential MD2 streams:24-frame reader data, reversed triangles, signed UV, contiguous allocation/alias offsets, reload/free and injected read failure;12-frame import with independent planar normal direction, all poses, owner membership/removal, managed-name free, primitive parent/source roundtrip and list owner repair/clear. Native allocation/vector/face-group and child codec services are explicit CPU models; source VMTs/static parent adapters are not installed. Native Lerp retained. No natural asset, renderer, malformed-file safety or allocation-failure proof.')

def sources():
 paths=[]
 for directory in build.DIRS:paths+=list((D/'recovered'/directory).glob('*.pas'))
 paths+=list((D/'recovered'/UNIT).glob('*.dpr'))
 return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(paths)}
def inputs():
 paths=[p.name for p in EXP.glob('*.py')]+['bindings.json','edit-demo.json','provenance.json','native-frontier.json','3ds-frontier.json']
 paths+=['../3ds-mesh-51/build.py','../3ds-mesh-51/proof.json','../mesh-geometry-46/proof.json','../3ds-import-49/proof.json','../save-replay-13/scalar_result_bounds.py','../glscene-lifecycle-20261025/constructor_bounds.py','../save-replay-18/metadata_contract.py','../save-replay-38/carrier_compile.py']
 paths+=['../../toolchain/c3/'+s for s in ['address_link.py','graph_link.py','recovery_seh.py','fixed_image_3ds_material.py','ghidra_rpc_pilot.py','rtl_catalog.py','library_batch.py']]+['../../reference/'+s for s in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return {p:sha((EXP/p).read_bytes())for p in sorted(paths)}
def produce():
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=prepare(r,c,n,index,names)
 assert json.loads((EXP/'bindings.json').read_bytes())==r['binding_names'];frontier=contracts.frontier(build,n,index);assert json.loads((EXP/'3ds-frontier.json').read_bytes())==frontier
 metadata=contracts.metadata(build,c,n,names,bindings,rows,r['constant_evidence'])
 r.update(schema=1,module='md2-model-52',accepted_count=COUNT,full_native_bytes=NATIVE,indexed_bytes=INDEXED,outside_index_bytes=NATIVE-INDEXED,sources=sources(),metadata=metadata,retained_boundaries=contracts.boundaries(build,n,index,rows),frontier_3ds=frontier,negative_checks=negatives(c,n,index,rows,names,bindings,r['constant_evidence'],metadata),fixture=fixture(out,cfg),source_edit_demonstration=json.loads((EXP/'edit-demo.json').read_bytes())if(EXP/'edit-demo.json').exists()else None)
 guards=[]
 for name in ['build.py','verify.py','edit_demo.py']:
  p=subprocess.run([sys.executable,'-O',str(EXP/name)],capture_output=True,text=True,timeout=20);assert p.returncode!=0 and 'MD252 requires enabled assertions'in p.stderr;guards.append(name)
 r['optimized_execution_rejected']=guards;return r,n
def layer_functions(r,n):return[dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['map_symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=link_proof(q))for q in r['functions']]
def installed(r,n):
 m=json.loads((D/'recovered/project.json').read_bytes());layer,=[q for q in m['pascal_layers']if q.get('module')=='md2-model-52'];assert layer['functions']==layer_functions(r,n)and layer['origin']=='recovered_pascal'
 assert layer['source_directory']==UNIT and layer['entry_point']=='MD2Probe.dpr'and layer['output_image']=='MD2Probe.dll'and layer['compiler_profile']==build.carrier_compile.PROFILE
 for key in ['compiler','compiler_sha256','library_directory','libraries','compiler_support']:assert layer[key]==m['pascal'][key]
 assert layer['sources']==[dict(path=p,sha256=h)for p,h in sorted(r['sources'].items())];return dict(functions=COUNT,source_VMTs_or_models_installed=False)
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce()
 if a.draft:(ROOT/'.local/proof52-draft.json').write_bytes(encoded(r));return
 assert r['source_edit_demonstration']is not None;r['production_installation']=installed(r,n)
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
