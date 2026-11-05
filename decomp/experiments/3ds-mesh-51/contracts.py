"""Exact native record/resource/default slots and incoming-result ABI."""
from pathlib import Path
import json,struct
from address_link import image_bytes,relocation_types,resource_string_identity,sha
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]
def metadata(build,c,n,names,bindings,rows,evidence):
 cv,=build.meta.vmts(c,'E3DSError');nv=0x547a88;ce,=build.meta.vmts(c,'Exception');ne,=build.meta.vmts(n,'Exception')
 assert u32(c,cv-40)==u32(n,nv-40)==12
 assert u32(c,u32(c,cv-36))==ce and u32(n,u32(n,nv-36))==ne
 assert build.meta.managed(c,cv,12)==build.meta.managed(n,nv,12)==[]
 slots=[]
 for label,q in sorted(evidence.items()):
  cs,ns=q['compiled_slot'],q['native_slot'];assert relocation_types(c).get(cs)==relocation_types(n).get(ns)==3
  a,b=u32(c,cs),u32(n,ns)
  if q['kind']=='resource':
   ca=resource_string_identity(c,a);nb=resource_string_identity(n,b)
   assert ca and nb and ca[1]==nb[1]=={int(k):v for k,v in q['texts'].items()} and bindings[ca[0]]==nb[0]
   detail={'texts':nb[1],'languages':sorted(nb[1])}
  elif q['kind']=='managed_record':
   ca=build.record_contract.record_schema(c,cs);nb=build.record_contract.record_schema(n,ns);assert ca==nb==q['schema'];detail={'schema':ca}
  else:
   assert q['kind']=='imported_default' and a==names[q['symbol']]
   assert image_bytes(c,a,q['width'])==image_bytes(n,b,q['width'])==bytes.fromhex(q['hex']);detail={k:q[k]for k in ['symbol','width','hex']}
  slots.append({'name':label,'native_slot':ns,'kind':q['kind'],**detail})
 field=next(q for q in rows if q['va']==0x549a14);caller=next(q for q in rows if q['va']==0x549ec0)
 for q in [field,caller]:
  assert q['size']==q['native_size']
 for key in ['code','native']:
  raw=bytes.fromhex(field[key]);assert raw.startswith(bytes.fromhex('558becb9070000006a006a004975f9515356578bda8bf0'))
  raw=bytes.fromhex(caller[key]);assert raw.startswith(bytes.fromhex('558bec515356578bf1668955fe8bf88b5d08'))
  assert bytes.fromhex('8bd3b805000000e8')in raw
 return {'exception':{'source':'E3DSError','native_vmt':nv,'size':12,'parent':'Exception'},'slots':slots,'incoming_mesh_result_ABI':{'helper':0x549a14,'flags_register':'EAX','existing_result_register':'EDX','size':240,'caller':0x549ec0,'caller_result_stack_offset':8,'standalone_assignment_to_new_temporary_is_not_an_input_API':True},'source_VMTs_and_fixture_adapters_installed':False}
def boundaries(build,n,index,rows):
 owned={q['va']for q in rows};targets={p['native_target']for q in rows for p in q['patches']if p['relative']and p['native_target']not in owned and not q['va']<=p['native_target']<q['va']+q['size']}
 return [{'callee':at,'spans':[{'start':x['start'],'end':x['end'],'sha256':sha(image_bytes(n,x['start'],x['end']-x['start']))}for x in index['ranges'][str(at)]['chunks']],'source_credit':False}for at in sorted(targets)if str(at)in index['ranges']]
