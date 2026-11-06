"""Fresh full native proof, ABI contracts, rejection tests and owned CPU fixtures."""
import argparse,copy,importlib.util,json,struct,subprocess,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('GL57 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
from address_link import image_bytes,sha,replay_link,load_pe,relocation_types
sp=importlib.util.spec_from_file_location('_gl57_contracts53',D/'experiments/model-formats-53/contracts.py');old=importlib.util.module_from_spec(sp);sp.loader.exec_module(old)
COUNT=117;NATIVE=30091;INDEXED=28891;UNIT=build.UNIT
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True,default=vars)+'\n').encode()
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]
def link_proof(q):return {k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|dict(schema=1,native_va=q['va'])
def replay(code,q,c,proof=None):return replay_link(code,q['compiled_va'],c,q['va'],link_proof(q)if proof is None else proof)
def prepare(r,c,n,index,names):
 rows=r['functions'];assert len(rows)==COUNT and all(q['status']=='MATCH'for q in rows)
 accepted=json.loads((ROOT/'recovery/accepted.json').read_bytes())
 assert len({q['va']for q in rows})==COUNT
 ownership=[]
 virtual={x['address']for cl in json.loads((D/'reference/delphi_metadata.json').read_bytes())['classes']for x in cl['virtual_methods']}
 callback_stores={}
 for key,item in index['ranges'].items():
  if not 0x4bde00<=int(key)<0x4bf000:continue
  for chunk in item['chunks']:
   for ins in build.p.decode(image_bytes(n,chunk['start'],chunk['end']-chunk['start']),chunk['start']):
    if bytes(ins.bytes[:2])!=b'\xc7\x05' or ins.size!=10:continue
    if int.from_bytes(ins.bytes[6:10],'little')not in build.TARGETS.values():continue
    assert relocation_types(n).get(ins.address+2)==relocation_types(n).get(ins.address+6)==3
    target=int.from_bytes(ins.bytes[6:10],'little');slot=int.from_bytes(ins.bytes[2:6],'little')
    callback_stores.setdefault(target,[]).append(dict(owner_va=int(key),store_va=ins.address,native_slot=slot,encoded=bytes(ins.bytes).hex()))
 for q in rows:
  code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);assert len(code)==len(raw)==q['size']
  instructions=build.p.decode(code,q['compiled_va']);q.update(name=q['symbol'].split('.',1)[1],map_symbol=q['symbol'],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in instructions],compiled_finally_handlers=[names['System.@HandleFinally']])
  chunks=index['ranges'].get(str(q['va']),{}).get('chunks',[]);assert all(q['va']<=x['start']<x['end']<=q['va']+q['size']for x in chunks)
  q.update(native_chunks=chunks,indexed_bytes=sum(x['end']-x['start']for x in chunks));q['outside_index_bytes']=q['size']-q['indexed_bytes']
  if not chunks:
   owners=callback_stores.get(q['va'],[])
   assert q['va']in virtual or owners,('Unowned entry',q['symbol'])
   ownership.append(dict(va=q['va'],kind='original_VMT_slot'if q['va']in virtual else'original_indexed_callback_store',owners=owners))
  for other in accepted['functions']:
   if other['va']not in build.TARGETS.values():assert not any(a<q['va']+q['size']and q['va']<b for a,b in other['ranges'])
  for key,other in index['ranges'].items():
   if int(key)!=q['va']:assert not any(x['start']<q['va']+q['size']and q['va']<x['end']for x in other['chunks'])
  assert replay(code,q,c)==raw
 assert sum(q['size']for q in rows)==NATIVE and sum(q['indexed_bytes']for q in rows)==INDEXED
 r['outside_entry_ownership']=ownership
 return rows
def managed(pe,vmt,size):
 result=[];seen=set()
 while vmt:
  assert vmt not in seen and len(seen)<20;seen.add(vmt);init=u32(pe,vmt-64)
  if init:
   assert relocation_types(pe).get(vmt-64)==3 and image_bytes(pe,init,2)==b'\x0e\0'
   width=u32(pe,init+2);count=u32(pe,init+6);assert width==0 and count<=16
   for i in range(count):
    at=init+10+8*i;assert relocation_types(pe).get(at)==3;slot=u32(pe,at);offset=u32(pe,at+4);assert 4<=offset and offset+4<=size
    ti=u32(pe,slot)
    structure=build.array_schema(pe,slot)if image_bytes(pe,ti,1)==b'\x11'else build.rtti53.schema(pe,slot)
    result.append(dict(offset=offset,structure=structure))
  parent=u32(pe,vmt-36);vmt=u32(pe,parent)if parent else 0
 assert len({x['offset']for x in result})==len(result)
 return sorted(result,key=lambda x:x['offset'])

def metadata(c,n,names,rows,constants):
 md=json.loads((D/'reference/delphi_metadata.json').read_bytes());owned={q['va']:q for q in rows};classes=[];slots=[]
 for source,native in json.loads((EXP/'classes.json').read_bytes()).items():
  cv,=build.meta.vmts(c,source);nv,=build.meta.vmts(n,native);cl=next(x for x in md['classes']if x['name']==native)
  size=u32(c,cv-40);assert size==u32(n,nv-40)==cl['size']
  cm=managed(c,cv,size);assert cm==managed(n,nv,size)
  cp=u32(c,cv-36);np=u32(n,nv-36);assert bool(cp)==bool(np)
  parents=(u32(c,u32(c,cp)-40),u32(n,u32(n,np)-40))if cp else(0,0);assert parents[0]==parents[1]
  classes.append(dict(source=source,native=native,size=size,managed_fields=cm,parent_widths=parents))
  for entry in cl['virtual_methods']:
   if entry['address']in owned and owned[entry['address']]['symbol'].startswith('C3GLContext.'+source+'.'):
    q=owned[entry['address']];assert u32(n,nv+entry['offset'])==q['va']and u32(c,cv+entry['offset'])==q['compiled_va']
    slots.append(dict(source=source,native=native,offset=entry['offset'],symbol=q['symbol'],native_va=q['va']))
 for q in constants:
  a,z=q['compiled_va'],q['native_va'];assert relocation_types(c).get(a)==relocation_types(n).get(z)==3
  assert u32(c,a)==q['compiled_pointee']and u32(n,z)==q['native_pointee']
  assert image_bytes(c,u32(c,a),q['width'])==image_bytes(n,u32(n,z),q['width'])==bytes.fromhex(q['initial_hex'])
 return dict(classes=classes,selected_virtual_slots=slots,source_VMTs_or_CPU_models_installed=False,fields={'context_color_bits':4,'context_options':29,'activation_count':44,'owned_handles':48,'capabilities':52,'shared_contexts':60,'manager_notification_width':16,'virtual_handle_allocate_event':16,'virtual_handle_destroy_event':24,'virtual_handle_tag':32},limits='Only enumerated complete bodies are installed. Original globals, VMTs, import tables, unproved lifecycle/activation and switch-based mapping remain native. Borrowed engine views cannot be used as owning allocations; CPU objects belong to this fixture.')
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
 for q in [row for row in rows if row['va']in [0x4b03d0,0x4ba4a4]]:
  registry=json.loads((EXP/'procedures.json').read_bytes());records=[z for z in registry['lookups']if z['loader']==q['symbol'].split('.')[-1]]
  fallback=dict(registry['fallback'],after=982)if q['va']==0x4b03d0 else None
  tail=[names[x]for x in ['C3GLProcedures.ReadWGLExtensions','C3GLInfo.GetGLVendor','C3GLInfo.GetGLVersionDigits','C3GLInfo.GetRendererDigits']]if fallback else[]
  slots={z['symbol']:names['C3GLProcedures.'+z['symbol']]for z in registry['exports']};at=q['compiled_va'];code=bytes.fromhex(q['code'])
  def grammar(pe=c,upper=None,rs=records,ss=slots,service=None,ts=tail,fb=fallback):return build.loader.bounded(pe,at,at+len(code)if upper is None else upper,rs,ss,names['C3GLNative.GLGetProcAddress']if service is None else service,ts,fb)
  reject('loader_missing_ret_'+q['symbol'],lambda:grammar(upper=at+len(code)-1))
  reject('loader_wrong_lookup_'+q['symbol'],lambda:grammar(service=names['C3GLNative.GLGetProcAddress']+1))
  badrecords=copy.deepcopy(records);badrecords[0]['export']+='X';reject('loader_export_name_'+q['symbol'],lambda:grammar(rs=badrecords))
  badslots=dict(slots);badslots[records[0]['symbol']]+=4;reject('loader_store_slot_'+q['symbol'],lambda:grammar(ss=badslots))
  literal=q['graph']['registry'][0]['literal'];terminator=literal+len(records[0]['export'])
  reject('loader_export_NUL_'+q['symbol'],lambda:grammar(pe=corrupt(c,terminator,b'X')))
  reject('loader_opcode_'+q['symbol'],lambda:grammar(pe=corrupt(c,at,b'\x90')))
  reject('loader_final_opcode_'+q['symbol'],lambda:grammar(pe=corrupt(c,at+len(code)-1,b'\xcc')))
  relocation=next(x for block in c.DIRECTORY_ENTRY_BASERELOC for x in block.entries if x.rva==at+1-c.OPTIONAL_HEADER.ImageBase)
  raw=bytearray(c.__data__);off=relocation.struct.get_file_offset();raw[off:off+2]=bytes(2)
  reject('loader_missing_relocation_'+q['symbol'],lambda:grammar(pe=load_pe(bytes(raw))))
  if fallback:
   base=at+982*15
   for delta,label in [(0,'guard'),(7,'branch'),(9,'source'),(14,'store')]:
    reject('loader_fallback_'+label,lambda delta=delta:grammar(pe=corrupt(c,base+delta,b'\x90')))
   reject('loader_tail_order',lambda:grammar(ts=list(reversed(tail))))
 return result
def sources():
 paths=[]
 paths+=list((D/'recovered'/UNIT).glob('*.pas'))+list((D/'recovered'/UNIT).glob('*.dpr'))
 return{p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(paths)}
def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='GLChecks.dpr',output_image='GLChecks.exe');build.carrier_compile.compile_carrier(out,cfg)
 p=subprocess.run([str(out/UNIT/'build/GLChecks.exe')],capture_output=True,text=True,timeout=60);assert p.returncode==0 and p.stdout.strip().startswith('checks '),p.stdout+p.stderr
 count=int(p.stdout.strip().split()[1]);assert count>1000
 return dict(checks=count,scope='Owned CPU callback driver: exact1142 export requests and1140 final slots twice, restart fallback, vendor/version/renderer caching,249 flags at four versions with/without extensions, anisotropy and WGL absence, main/second/dual/arbitrary texture routes, active-context guards, registration/unregistration, shader source/status/log and program link/validate/uniform. GPU, game, external assets, natural frames and retained native parser/lifecycle are not executed.')
def inputs():
 paths=[p.name for p in EXP.glob('*.py')]+['bindings.json','targets.json','classes.json','procedures.json','capabilities.json','array-roles.json','edit-demo.json','provenance.json']
 paths+=['../model-assets-55/build.py','../model-formats-53/build.py','../model-formats-53/contracts.py','../model-formats-53/rtti.py','../md2-model-52/build.py','../3ds-mesh-51/build.py','../save-replay-13/scalar_result_bounds.py','../glscene-lifecycle-20261025/constructor_bounds.py','../save-replay-18/metadata_contract.py','../save-replay-38/carrier_compile.py']
 paths+=['../../toolchain/c3/'+s for s in ['address_link.py','graph_link.py','recovery_seh.py','fixed_image_3ds_material.py','ghidra_rpc_pilot.py','rtl_catalog.py','library_batch.py']]+['../../reference/'+s for s in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return{p:sha((EXP/p).read_bytes())for p in sorted(paths)}
def produce():
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=prepare(r,c,n,index,names);md=metadata(c,n,names,rows,[])
 r.update(schema=1,module='opengl-loader-57',accepted_count=COUNT,full_native_bytes=NATIVE,indexed_bytes=INDEXED,outside_index_bytes=NATIVE-INDEXED,sources=sources(),metadata=md,negative_checks=negatives(c,n,rows,names,[]),fixture=fixture(out,cfg),source_edit_demonstration=json.loads((EXP/'edit-demo.json').read_bytes())if(EXP/'edit-demo.json').exists()else None)
 for name in ['build.py','verify.py','edit_demo.py']:
  p=subprocess.run([sys.executable,'-O',str(EXP/name)],capture_output=True,text=True,timeout=20);assert p.returncode!=0 and 'GL57 requires enabled assertions'in p.stderr
 return r,n
def layer_functions(r,n):return json.loads(ENC([dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['map_symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=link_proof(q))for q in r['functions']]))
def installed(r,n):
 m=json.loads((D/'recovered/project.json').read_bytes());layer,=[q for q in m['pascal_layers']if q.get('module')=='opengl-loader-57'];assert layer['functions']==layer_functions(r,n)and layer['origin']=='recovered_pascal'
 assert layer['source_directory']==UNIT and layer['entry_point']=='GLProbe.dpr'and layer['output_image']=='GLProbe.dll'and layer['compiler_profile']==build.carrier_compile.PROFILE
 for k in ['compiler','compiler_sha256','library_directory','libraries','compiler_support']:assert layer[k]==m['pascal'][k]
 assert layer['sources']==[dict(path=p,sha256=h)for p,h in sorted(r['sources'].items())];return dict(functions=COUNT,source_VMTs_or_models_installed=False)
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--install',action='store_true');ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce()
 if a.install:
  assert a.freeze and not(EXP/'proof.json').exists(),'Only initial new-layer integration is permitted'
  path=D/'recovered/project.json';manifest=json.loads(path.read_bytes());layer,=[x for x in manifest['pascal_layers']if x.get('module')=='opengl-loader-57']
  layer['functions']=layer_functions(r,n);layer['sources']=[dict(path=p,sha256=h)for p,h in sorted(r['sources'].items())]
  path.write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
 if a.draft:(ROOT/'.local/proof57-draft.json').write_bytes(ENC(r));return
 assert r['source_edit_demonstration']is not None;r['production_installation']=installed(r,n)
 if a.freeze:(EXP/'proof.json').write_bytes(ENC(r));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(ENC(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
