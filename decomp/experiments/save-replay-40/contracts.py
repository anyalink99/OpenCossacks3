"""Native borrowed views, array RTTI and retained ABI evidence; no source credit."""
import importlib.util,json,struct,subprocess,sys
from pathlib import Path
from address_link import image_bytes,sha,relocation_types
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
# Published source epoch; maintenance d5 changes only verifier routing, not VAs.
BASELINE='4b5a4a90d6080c69a16f4e0d97fcf76a39efe113'
spec=importlib.util.spec_from_file_location('_child40_vmt',EXP.parent/'save-replay-18/metadata_contract.py')
vmt=importlib.util.module_from_spec(spec);spec.loader.exec_module(vmt)
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]

def array_shape(pe,slot):
 rel=relocation_types(pe);result=[]
 for level in range(2):
  assert rel.get(slot)==3
  at=u32(pe,slot);kind,length=image_bytes(pe,at,2);assert kind==17
  data=at+2+length;width,element,vartype,typeinfo=struct.unpack('<IIII',image_bytes(pe,data,16))
  assert width==4 and vartype==0xFFFFFFFF and rel.get(data+12)==3
  assert rel.get(typeinfo)==3 and image_bytes(pe,u32(pe,typeinfo),1)==b'\x07' # PPTypeInfo: borrowed class references
  result.append({'level':level,'slot':slot,'type_info':at,'element_width':width,'element_kind':'borrowed_class_pointer'if level else'dynamic_row','managed_row':bool(element)})
  if level==0:assert element and rel.get(data+4)==3;slot=element
  else:assert element==0
 return result

def metadata(c,n,names):
 slot=names['C3ChildStreams.MemberRowsTypeSlot'];source=array_shape(c,slot);native=array_shape(n,0x7c0358)
 assert [{k:v for k,v in q.items()if k not in ['slot','type_info']}for q in source]==[{k:v for k,v in q.items()if k not in ['slot','type_info']}for q in native]
 catalog=json.loads((D/'reference/delphi_metadata.json').read_bytes());rows=[]
 for cls,prefix,native_name,full,fields in [
  ('TMovement',92,'TXGameObjectsGrid',100,[4]),('TSkyItem',40,'TXStar',40,[]),
  ('TBinaryItem',28,'TXTrigger',28,[8,12]),('TTrackNode',92,'TXTrackNode',104,[8,12]),
  ('TWaterItem',172,'TXWaterField',176,[160]),('TExtraItem',164,'TXArmy',168,[4])]:
  cv,=vmt.vmts(c,cls);q=next(x for x in catalog['classes']if x['name']==native_name);nv=q['vmt']
  assert u32(c,cv-40)==prefix and u32(n,nv-40)==q['size']==full and prefix<=full,(cls,u32(c,cv-40),prefix,u32(n,nv-40),full)
  if cls=='TMovement':
   init=u32(c,cv-64);assert image_bytes(c,init,2)==bytes([14,0]);assert u32(c,init+6)==1 and u32(c,init+14)==4
   assert u32(c,init+10)==slot
   ni=u32(n,nv-64);assert image_bytes(n,ni,2)==bytes([14,0]);assert u32(n,ni+6)==1 and u32(n,ni+14)==4 and u32(n,ni+10)==0x7c0358
   native_fields=[4]
  else:
   assert vmt.managed(c,cv,prefix)==fields
   native_fields=vmt.managed(n,nv,full);assert set(fields)<=set(native_fields)
  rows.append({'source_class':cls,'source_vmt':cv,'prefix_size':prefix,'native_class':native_name,'native_vmt':nv,'native_full_size':full,'source_managed_offsets':fields,'native_managed_offsets':native_fields,'source_VMT_installed':False,'owning_native_type':False})
 for cls,size in [('TBinaryFormation',20),('TFormation',44),('TExtraMember',344),('TExtraMembers',16)]:
  cv,=vmt.vmts(c,cls);assert u32(c,cv-40)==size
  rows.append({'source_class':cls,'source_vmt':cv,'prefix_size':size,'native_extent_claimed':False,'source_VMT_installed':False,'owning_native_type':False})
 return {'views':rows,'member_array':{'source':source,'native':native,'object_ownership':'Rows are managed arrays of borrowed class pointers; resizing does not construct, copy, finalize or free members.'},'source_credit':False}

def runtime_spans(c,n,names,entries,rows,bindings):
 sys.path.insert(0,str(EXP.parent/'save-replay-01'));from runtime_identity import normalized
 used={q['compiled_target']for row in rows for q in row['patches']};result=[]
 for name,at in sorted(names.items()):
  if at not in used or not(name.startswith('System.@')or name.startswith('Classes.TStream.')):continue
  assert at in bindings,name
  va=bindings[at];upper=min(q['address']for q in entries if q['segment']==1 and q['address']>at)
  code=image_bytes(c,at,upper-at);raw=image_bytes(n,va,len(code));assert normalized(c,code,at)==normalized(n,raw,va),name
  result.append({'symbol':name,'compiled_va':at,'native_va':va,'size':len(code),'compiled_sha256':sha(code),'native_sha256':sha(raw),'source_credit':False})
 assert {'System.@HandleFinally','System.@DynArraySetLength','Classes.TStream.ReadBuffer','Classes.TStream.WriteBuffer'}<={q['symbol']for q in result}
 return result

def preimages(n,index,rows,names,bindings,spans):
 accepted=json.loads(subprocess.check_output(['git','cat-file','blob',BASELINE+':recovery/accepted.json'],cwd=ROOT))
 accepted={q['va']for q in accepted['functions']};used={q['compiled_target']for row in rows for q in row['patches']};own={q['va']for q in rows};bytarget={}
 for name,at in sorted(names.items()):
  if at in used and at in bindings:bytarget.setdefault(bindings[at],[]).append(name)
 result=[]
 for va,aliases in sorted(bytarget.items()):
  if va in own:continue
  stock=next((s for s in spans if s['native_va']==va),None)
  if stock:result.append({'va':va,'symbols':aliases,'kind':'complete_verified_stock_runtime_span','width':stock['size'],'sha256':stock['native_sha256'],'source_credit':False});continue
  if va==0x7c0358:
   result.append({'va':va,'symbols':aliases,'kind':'verified_nested_array_type_slot','width':4,'sha256':sha(image_bytes(n,va,4)),'source_credit':False});continue
  chunks=index['ranges'][str(va)]['chunks'];result.append({'va':va,'symbols':aliases,'kind':'previous_accepted_source'if va in accepted else'retained_native_index_inventory','chunks':chunks,'indexed_bytes':sum(q['end']-q['start']for q in chunks),'sha256':sha(b''.join(image_bytes(n,q['start'],q['end']-q['start'])for q in chunks)),'source_credit':False})
 return result
