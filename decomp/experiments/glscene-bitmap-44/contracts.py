"""Borrowed bitmap prefix, named imported color storage and retained ABI spans."""
import importlib.util,json,struct,sys
from pathlib import Path
from address_link import image_bytes,sha,relocation_types
from graph_link import bounded_body
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
spec=importlib.util.spec_from_file_location('_bitmap44_vmt',EXP.parent/'save-replay-18/metadata_contract.py');vmt=importlib.util.module_from_spec(spec);spec.loader.exec_module(vmt)
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]
def metadata(c,n,names):
 cv,=vmt.vmts(c,'TBitmapCpu');nv,=vmt.vmts(n,'TOSWBitmap32');assert nv==0x4c1ff8
 assert u32(c,cv-40)==20 and u32(n,nv-40)==24
 assert vmt.managed(c,cv,20)==vmt.managed(n,nv,24)==[]
 parent=u32(c,u32(c,cv-36));cp,=vmt.vmts(c,'TPersistent');assert parent==cp
 # The source prefix stops before native offset20. No source VMT/allocation is installed.
 result={'source_prefix_size':20,'native_full_size':24,'native_vmt':nv,'native_class':'TOSWBitmap32','source_managed_fields':[],'fields':{'Data':[4,4],'Width':[8,4],'Height':[12,4],'DataSize':[16,4]},'native_offset20':'unmodeled; not owned by this borrowed view','source_VMT_installed':False,'native_allocation_copy_or_free_allowed':False}
 slots=json.loads((EXP/'color-preimages.json').read_bytes());assert len(slots)==25
 cr=relocation_types(c);nr=relocation_types(n);seen=[]
 for q in slots:
  key='C3WinColors.Import_'+q['name'];cs=names[key];assert cr.get(cs)==nr.get(q['slot'])==3
  assert u32(c,cs)==names['C3ColorSlots.'+q['name']]
  assert u32(n,q['slot'])==q['target'] and sha(image_bytes(n,q['slot'],4))==q['slot_sha256'] and sha(image_bytes(n,q['target'],16))==q['vector_sha256']
  section=next(s for s in n.sections if s.VirtualAddress<=q['target']-n.OPTIONAL_HEADER.ImageBase<s.VirtualAddress+max(s.Misc_VirtualSize,s.SizeOfRawData));assert section.Characteristics&0x80000000
  assert all(not(q['target']<at+16 and at<q['target']+16)for at in seen);seen.append(q['target'])
 return result|{'color_vectors':slots,'color_vector_width':16,'color_component_width':4,'native_vector_storage_borrowed':True}
def runtime_spans(c,n,names,entries,rows,bindings):
 sys.path.insert(0,str(EXP.parent/'save-replay-01'));from runtime_identity import normalized
 used={x['compiled_target']for row in rows for x in row['patches']};result=[]
 for name,at in sorted(names.items()):
  if at not in used or not name.startswith('System.@'):continue
  assert at in bindings,name
  va=bindings[at];upper=min(q['address']for q in entries if q['segment']==1 and q['address']>at)
  code=image_bytes(c,at,upper-at);raw=image_bytes(n,va,len(code));assert normalized(c,code,at)==normalized(n,raw,va),name
  result.append({'symbol':name,'native_va':va,'size':len(code),'compiled_sha256':sha(code),'native_sha256':sha(raw),'source_credit':False})
 assert {q['symbol']for q in result}=={'System.@ReallocMem'}
 return result
def retained(n,index):
 bs=json.loads((EXP/'bindings.json').read_bytes());result=[]
 for key,va,size,ret in [('C3BitmapCpu.Power',0x4a6410,121,'c20800'),('C3BitmapCpu.Round',0x4a6a5c,16,'c20400'),('C3WinColors.ConvertWinColor',0x4f20c4,104,'c20400'),('C3BitmapCpu.GetSqrt255Array',0x89a6b8,72,'c3')]:
  assert bs[key]==va;upper=min(int(k)for k in index['ranges']if int(k)>va);raw,g=bounded_body(n,va,upper,profile='recovery');assert len(raw)==size and raw.endswith(bytes.fromhex(ret))
  result.append({'symbol':key,'native_va':va,'full_native_bytes':size,'native_sha256':sha(raw),'cfg':g,'source_credit':False,'scope':'Retained native entry; caller argument/return layout is proved by the full byte-exact caller. Local CPU helper is a model, not installed replacement.'})
 assert image_bytes(n,0x4a6a5c,16)==bytes.fromhex('558becd94508db5d088b45085dc20400')
 return result
