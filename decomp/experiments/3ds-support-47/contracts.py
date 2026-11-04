"""Native/compiler class, managed-record and imported-default contracts."""
import struct
from address_link import image_bytes,relocation_types,sha
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]
NATIVE_VMTS={'TMaterialList':0x54a914,'TObjectList':0x54a974,'TKeyFramer':0x54a9d0,'TFile3DS':0x54aa2c,'TList':0x4223a0}

def record_schema(pe,slot,depth=0):
 assert depth<8 and relocation_types(pe).get(slot)==3
 ti=u32(pe,slot);kind,length=image_bytes(pe,ti,2);q=ti+2+length
 name=image_bytes(pe,ti+2,length).decode('ascii')
 if kind==10:return {'kind':'AnsiString','width':4}
 assert kind in (13,14),(kind,name,hex(slot))
 size,count=struct.unpack('<II',image_bytes(pe,q,8));assert 0<size<=8192 and 0<count<=128
 if kind==13:
  element_slot=u32(pe,q+8);assert relocation_types(pe).get(q+8)==3
  child=record_schema(pe,element_slot,depth+1);assert size==4*count and child['kind']=='AnsiString'
  return {'kind':'static_array','size':size,'count':count,'element':child}
 fields=[]
 for i in range(count):
  at=q+8+i*8;assert relocation_types(pe).get(at)==3
  child=record_schema(pe,u32(pe,at),depth+1);offset=u32(pe,at+4)
  width=child.get('size',child.get('width'));assert 0<=offset and offset+width<=size
  fields.append({'offset':offset,'type':child})
 assert [f['offset']for f in fields]==sorted(set(f['offset']for f in fields))
 return {'kind':'record','name':name,'size':size,'managed_fields':fields}

def metadata(build,c,n,names,bindings,rows):
 classes=[];slots=[];owned={q['va']:q for q in rows}
 for cls,size in [('TMaterialList',12),('TObjectList',24),('TKeyFramer',28),('TFile3DS',64),('TList',16)]:
  cv,=build.meta.vmts(c,cls);nv=NATIVE_VMTS[cls];assert nv in build.meta.vmts(n,cls)
  assert u32(c,cv-40)==u32(n,nv-40)==size
  assert build.meta.managed(c,cv,size)==build.meta.managed(n,nv,size)==([48]if cls=='TFile3DS'else [])
  cp=u32(c,u32(c,cv-36));np=u32(n,u32(n,nv-36))
  ct,=build.meta.vmts(c,'TObject');nt,=build.meta.vmts(n,'TObject');assert (cp,np)==(ct,nt)
  classes.append({'name':cls,'instance_size':size,'managed_offsets':[48]if cls=='TFile3DS'else [],'native_vmt':nv})
  for offset in ([0,4]if cls=='TFile3DS'else [0]if cls!='TList'else []):
   target=u32(n,nv+offset);assert target in owned
   assert u32(c,cv+offset)==owned[target]['compiled_va']
   slots.append({'class':cls,'offset':offset,'native_va':target,'symbol':owned[target]['symbol']})
 assert len(slots)==5
 records=[]
 for label,size in [('MaterialRecord',2020),('MeshRecord',240),('NodeRecord',20)]:
  key='C3File3DS.TypeInfo_'+label;cs=names[key];ns=build._binding_names[key]
  a=record_schema(c,cs);b=record_schema(n,ns);assert a==b and a['size']==size
  records.append({'symbol':label,'native_slot':ns,'schema':a,'source_credit':False})
 defaults=[]
 for label,width in [('DefPoint3DS',12),('DefTrackHeader3DS',16),('DefKeyHeader3DS',28),('NodeTags',12)]:
  key='C3File3DS.Import_'+label;cs=names[key];ns=build._binding_names[key]
  assert relocation_types(c).get(cs)==relocation_types(n).get(ns)==3
  ct=u32(c,cs);nt=u32(n,ns);assert ct==names['C3Const3DS.'+label]
  a=image_bytes(c,ct,width);b=image_bytes(n,nt,width);assert a==b
  defaults.append({'symbol':label,'native_slot':ns,'native_data':nt,'width':width,'hex':a.hex(),'sha256':sha(a)})
 return {'classes':classes,'installed_virtual_slots':slots,'managed_records':records,'imported_defaults':defaults,'native_fields':{'reader':{'node_list':4,'database':8,'stream':28,'owns_stream':32,'materials':36,'objects':40,'keyframer':44,'filename':48,'progress_code':56,'progress_self':60},'chunk':{'tag':0,'size':4,'position':8,'data':12,'sibling':16,'children':20},'node':{'id':0,'tag':2,'name':4,'instance':8,'parent_id':12,'next':16}},'source_vmts_installed':False,'scope':'Exact source/native class widths, parents, owned managed field offsets, five installed virtual slots, recursive managed record layouts and full constant values. Source VMTs/RTTI, boundary models and fixture allocation never replace native metadata.'}

def boundaries(build,c,n,names,bindings,rows,index):
 owned={q['va']for q in rows};results=[]
 for key,va in sorted(build._binding_names.items()):
  if key not in names or va in owned:continue
  spec=index['ranges'].get(str(va))
  if spec:
   results.append({'symbol':key,'native_va':va,'kind':'retained_indexed_code','spans':[{'start':s['start'],'end':s['end'],'sha256':sha(image_bytes(n,s['start'],s['end']-s['start']))}for s in spec['chunks']],'source_credit':False})
  else:results.append({'symbol':key,'native_va':va,'kind':'retained_address_preimage','size':4,'sha256':sha(image_bytes(n,va,4)),'source_credit':False})
 # Original destructors remain installed, including the original material-list
 # destructor that does not clear its payload cache. These source methods serve
 # owned CPU fixtures only and earn no source credit in this increment.
 for cls,va,size in [('TMaterialList',0x54aa90,45),('TObjectList',0x54acd4,76),('TKeyFramer',0x54af3c,76),('TFile3DS',0x54b108,75)]:
  cv,=build.meta.vmts(c,cls);nv=NATIVE_VMTS[cls];assert nv in build.meta.vmts(n,cls)
  assert u32(n,nv-4)==va
  body,graph=build.bounded_body(n,va,min(int(k)for k in index['ranges']if int(k)>va),profile='recovery');assert len(body)==size
  results.append({'symbol':cls+'.Destroy','native_va':va,'kind':'retained_full_native_destructor','size':size,'sha256':sha(body),'source_credit':False})
 return {'bindings':results,'scope':'Native utilities, lazy payload decoder, virtual metadata, destructors and file factory remain native. No source credit or natural-file behavior is inferred for these boundaries.'}
