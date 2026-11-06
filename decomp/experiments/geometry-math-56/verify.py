"""Fresh full native proof, ABI contracts, rejection tests and owned CPU fixtures."""
import argparse,copy,importlib.util,json,struct,subprocess,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Vectors56 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
from address_link import image_bytes,sha,replay_link,load_pe,relocation_types
sp=importlib.util.spec_from_file_location('_vectors56_contracts53',D/'experiments/model-formats-53/contracts.py');old=importlib.util.module_from_spec(sp);sp.loader.exec_module(old)
COUNT=25;NATIVE=1011;INDEXED=1011;UNIT=build.UNIT
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True,default=vars)+'\n').encode()
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]
def link_proof(q):return {k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|dict(schema=1,native_va=q['va'])
def replay(code,q,c,proof=None):return replay_link(code,q['compiled_va'],c,q['va'],link_proof(q)if proof is None else proof)
def prepare(r,c,n,index,names):
 rows=r['functions'];assert len(rows)==COUNT and all(q['status']=='MATCH'for q in rows)
 accepted=json.loads((ROOT/'recovery/accepted.json').read_bytes())
 assert len({q['va']for q in rows})==COUNT
 for q in rows:
  code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);assert len(code)==len(raw)==q['size']
  instructions=build.p.decode(code,q['compiled_va']);q.update(name=q['symbol'].split('.',1)[1],map_symbol=q['symbol'],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in instructions],compiled_finally_handlers=[names['System.@HandleFinally']])
  chunks=index['ranges'][str(q['va'])]['chunks'];assert all(q['va']<=x['start']<x['end']<=q['va']+q['size']for x in chunks)
  q.update(native_chunks=chunks,indexed_bytes=sum(x['end']-x['start']for x in chunks));q['outside_index_bytes']=q['size']-q['indexed_bytes']
  for other in accepted['functions']:
   if other['va']not in build.TARGETS.values():assert not any(a<q['va']+q['size']and q['va']<b for a,b in other['ranges'])
  for key,other in index['ranges'].items():
   if int(key)!=q['va']:assert not any(x['start']<q['va']+q['size']and q['va']<x['end']for x in other['chunks'])
  assert replay(code,q,c)==raw
 assert sum(q['size']for q in rows)==NATIVE and sum(q['indexed_bytes']for q in rows)==INDEXED
 return rows
def metadata(c,n,names,rows,constants):
 md=json.loads((D/'reference/delphi_metadata.json').read_bytes());owned={q['va']:q for q in rows};classes=[];slots=[]
 for source,native in json.loads((EXP/'classes.json').read_bytes()).items():
  cv,=build.meta.vmts(c,source);nv,=build.meta.vmts(n,native);cl=next(x for x in md['classes']if x['name']==native)
  size=u32(c,cv-40);assert size==u32(n,nv-40)==cl['size']
  managed=old.managed(build,c,cv,size);assert managed==old.managed(build,n,nv,size)==[]
  cp=u32(c,cv-36);np=u32(n,nv-36);assert bool(cp)==bool(np)
  parents=(u32(c,u32(c,cp)-40),u32(n,u32(n,np)-40))if cp else(0,0);assert parents[0]==parents[1]
  classes.append(dict(source=source,native=native,size=size,managed_fields=managed,parent_widths=parents))
  for entry in cl['virtual_methods']:
   if entry['address']in owned and owned[entry['address']]['symbol'].startswith('C3VectorLists.'+source+'.'):
    q=owned[entry['address']];assert u32(n,nv+entry['offset'])==q['va']and u32(c,cv+entry['offset'])==q['compiled_va']
    slots.append(dict(source=source,native=native,offset=entry['offset'],symbol=q['symbol'],native_va=q['va']))
 for q in constants:
  a,z=q['compiled_va'],q['native_va'];assert relocation_types(c).get(a)==relocation_types(n).get(z)==3
  assert u32(c,a)==q['compiled_pointee']and u32(n,z)==q['native_pointee']
  assert image_bytes(c,u32(c,a),q['width'])==image_bytes(n,u32(n,z),q['width'])==bytes.fromhex(q['initial_hex'])
 return dict(classes=classes,selected_virtual_slots=slots,source_VMTs_or_CPU_models_installed=False,fields={'count':8,'capacity':12,'growth':16,'scratch':20,'options':24,'base_pointer':28,'item_width':32,'typed_pointer':36},limits='Only enumerated bodies are installed. Source constructors, allocation and inherited methods are CPU fixture models; inherited VMT behavior outside selected slots is not claimed.')
def negatives(c,n,rows,names,constants):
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
 md=metadata(c,n,names,rows,constants)
 for cl in md['classes']:
  for side,pe,key in [('source',c,cl['source']),('native',n,cl['native'])]:
   v,=build.meta.vmts(pe,key);changed=corrupt(pe,v-40,(cl['size']+4).to_bytes(4,'little'))
   reject(side+'_size_'+key,lambda:metadata(changed if side=='source'else c,changed if side=='native'else n,names,rows,constants))
 for q in md['selected_virtual_slots']:
  for side,pe,key in [('source',c,q['source']),('native',n,q['native'])]:
   v,=build.meta.vmts(pe,key);at=v+q['offset'];changed=corrupt(pe,at,(u32(pe,at)+1).to_bytes(4,'little'))
   reject(side+'_vslot_'+key,lambda:metadata(changed if side=='source'else c,changed if side=='native'else n,names,rows,constants))
 for side,pe in [('source',c),('native',n)]:
  for q in constants:
   for kind in ['slot','value']:
    at=q['compiled_va']if side=='source'else q['native_va']
    if kind=='value':at=u32(pe,at)
    changed=corrupt(pe,at,bytes([image_bytes(pe,at,1)[0]^255]));reject(side+'_'+kind+'_'+q['name'],lambda:metadata(changed if side=='source'else c,changed if side=='native'else n,names,rows,constants))
 return result
def sources():
 paths=[D/'recovered/pascal-mesh-geometry'/p for p in ['C3MeshNative.pas','C3MeshSlots.pas','C3MeshGL.pas']]
 paths+=list((D/'recovered'/UNIT).glob('*.pas'))+list((D/'recovered'/UNIT).glob('*.dpr'))
 return{p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(paths)}
def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='VectorChecks.dpr',output_image='VectorChecks.exe');build.carrier_compile.compile_carrier(out,cfg)
 p=subprocess.run([str(out/UNIT/'build/VectorChecks.exe')],capture_output=True,text=True,timeout=60);assert p.returncode==0 and p.stdout.strip().startswith('checks '),p.stdout+p.stderr
 count=int(p.stdout.strip().split()[1]);assert count>1000
 return dict(checks=count,scope='Owned deterministic integer-list operations against an independent array oracle, allocation transitions and reset flags, first-match search, empty stacks, typed affine/homogeneous push/pop/insert/get/put, texpoint and Single access, native widths/offsets. Allocation/constructors/search dependencies are explicit uninstalled CPU models. No engine lifetime, external asset, renderer or natural-frame claim.')
def inputs():
 paths=[p.name for p in EXP.glob('*.py')]+['bindings.json','targets.json','classes.json','constants.json','edit-demo.json','provenance.json']
 paths+=['../model-assets-55/build.py','../model-formats-53/build.py','../model-formats-53/contracts.py','../model-formats-53/rtti.py','../md2-model-52/build.py','../3ds-mesh-51/build.py','../save-replay-13/scalar_result_bounds.py','../glscene-lifecycle-20261025/constructor_bounds.py','../save-replay-18/metadata_contract.py','../save-replay-38/carrier_compile.py']
 paths+=['../../toolchain/c3/'+s for s in ['address_link.py','graph_link.py','recovery_seh.py','fixed_image_3ds_material.py','ghidra_rpc_pilot.py','rtl_catalog.py','library_batch.py']]+['../../reference/'+s for s in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return{p:sha((EXP/p).read_bytes())for p in sorted(paths)}
def produce():
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=prepare(r,c,n,index,names);md=metadata(c,n,names,rows,r['constant_evidence'])
 r.update(schema=1,module='geometry-math-56',accepted_count=COUNT,full_native_bytes=NATIVE,indexed_bytes=INDEXED,outside_index_bytes=NATIVE-INDEXED,sources=sources(),metadata=md,negative_checks=negatives(c,n,rows,names,r['constant_evidence']),fixture=fixture(out,cfg),source_edit_demonstration=json.loads((EXP/'edit-demo.json').read_bytes())if(EXP/'edit-demo.json').exists()else None)
 for name in ['build.py','verify.py','edit_demo.py']:
  p=subprocess.run([sys.executable,'-O',str(EXP/name)],capture_output=True,text=True,timeout=20);assert p.returncode!=0 and 'Vectors56 requires enabled assertions'in p.stderr
 return r,n
def layer_functions(r,n):return[dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['map_symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=link_proof(q))for q in r['functions']]
def installed(r,n):
 m=json.loads((D/'recovered/project.json').read_bytes());layer,=[q for q in m['pascal_layers']if q.get('module')=='geometry-math-56'];assert layer['functions']==layer_functions(r,n)and layer['origin']=='recovered_pascal'
 assert layer['source_directory']==UNIT and layer['entry_point']=='VectorProbe.dpr'and layer['output_image']=='VectorProbe.dll'and layer['compiler_profile']==build.carrier_compile.PROFILE
 for k in ['compiler','compiler_sha256','library_directory','libraries','compiler_support']:assert layer[k]==m['pascal'][k]
 assert layer['sources']==[dict(path=p,sha256=h)for p,h in sorted(r['sources'].items())];return dict(functions=COUNT,source_VMTs_or_models_installed=False)
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce()
 if a.draft:(ROOT/'.local/proof56-draft.json').write_bytes(ENC(r));return
 assert r['source_edit_demonstration']is not None;r['production_installation']=installed(r,n)
 if a.freeze:(EXP/'proof.json').write_bytes(ENC(r));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(ENC(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
