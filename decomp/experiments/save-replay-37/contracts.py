"""Full retained preimages, descriptor allocation/GC and narrow constructor ABI."""
import importlib.util,json,struct
from pathlib import Path
from address_link import image_bytes,sha,relocation_types,load_pe
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
def module(name,path):
 s=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
vmt=module('_tail_vmt18',EXP.parent/'save-replay-18/metadata_contract.py')
oldmeta=module('_tail_meta19',EXP.parent/'save-replay-19/metadata_contract.py')
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]
def metadata(c,n,names):
 meta=json.loads((D/'reference/delphi_metadata.json').read_bytes());result=[]
 def fields(pe,v):
  init=u32(pe,v-64)
  if not init:return []
  assert image_bytes(pe,init,2)==b'\x0e\0' and relocation_types(pe).get(v-64)==3
  size,count=struct.unpack('<II',image_bytes(pe,init+2,8));assert size==0 and count<16
  out=[]
  for i in range(count):
   at=init+10+8*i;slot=u32(pe,at);ti=u32(pe,slot);kind=image_bytes(pe,ti,1)[0]
   assert kind in [10,12] and relocation_types(pe).get(at)==relocation_types(pe).get(slot)==3
   out.append([u32(pe,at+4),kind])
  return out
 for src,native,size in [('TBase','TDSBaseObject',24),('TValue','TDSBaseDataObject',28),('TVariable','TDSVariable',40),('TConstant','TDSConstant',64)]:
  cv,=vmt.vmts(c,src);cls=next(q for q in meta['classes']if q['name']==native);nv=cls['vmt']
  assert u32(c,cv-40)==u32(n,nv-40)==cls['size']==size
  assert fields(c,cv)==fields(n,nv)
  result.append({'source':src,'native':native,'compiled_vmt':cv,'native_vmt':nv,'size':size,'own_managed_fields':fields(c,cv)})
 for child,parent,size in [('TVariableTail','TVariable',40),('TConstantTail','TConstant',64)]:
  cv,=vmt.vmts(c,child);pv,=vmt.vmts(c,parent)
  assert u32(c,cv-40)==size and fields(c,cv)==[] and u32(c,u32(c,cv-36))==pv
 slot=names['C3SaveTail.TailDefaultTile'];oldmeta.bss(c,slot);ptr=u32(n,0x8fc33c)
 tile={'symbol':'C3SaveTail.TailDefaultTile','slot':0x8fc33c,'pointer':ptr,'width':24,'sha256':sha(image_bytes(n,ptr,24))}
 slot=names['C3SaveTail.TailDocumentClass'];oldmeta.bss(c,slot);nv=u32(n,0x894e68);cls=next(q for q in meta['classes']if q['vmt']==nv)
 assert nv-76==0x894e68 and u32(n,nv-76)==nv and u32(n,nv-40)==cls['size'] and relocation_types(n).get(nv-76)==3
 doc={'symbol':'C3SaveTail.TailDocumentClass','slot':0x894e68,'native_vmt':nv,'class':cls['name'],'instance_size':cls['size'],'managed_fields':cls['managed_fields'],'header_sha256':sha(image_bytes(n,nv-76,76)),'contract':'Original native constructor allocates the original full class. TParserDocument is only a borrowed source call view; its fixture VMT is never installed.'}
 return {'descriptors':result,'default_tile':tile,'document_factory':doc}
def preimages(n,index):
 data=json.loads((EXP/'retained-native.json').read_bytes())
 for q in data['services']:
  assert index['ranges'][str(q['va'])]['chunks']==q['chunks']
  assert sha(b''.join(image_bytes(n,x['start'],x['end']-x['start'])for x in q['chunks']))==q['sha256']
 for q in data['data']:assert sha(image_bytes(n,q['va'],q['width']))==q['sha256']
 return data

def negative(c,n,index,names,row,bounds):
 tests=[]
 def reject(name,call):
  try:call()
  except(AssertionError,ValueError,StopIteration):tests.append({'case':name,'rejected':True})
  else:raise AssertionError('Accepted broken contract '+name)
 def corrupt(pe,at,value):
  raw=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);raw[off:off+len(value)]=value;return load_pe(bytes(raw))
 for q in preimages(n,index)['services']+preimages(n,index)['data']:
  reject('native_preimage_%08X'%q['va'],lambda q=q:preimages(corrupt(n,q['va'],bytes([image_bytes(n,q['va'],1)[0]^1])),index))
 cv,=vmt.vmts(c,'TVariableTail');reject('owning_variable_width',lambda:metadata(corrupt(c,cv-40,struct.pack('<I',36)),n,names))
 nv=next(q for q in json.loads((D/'reference/delphi_metadata.json').read_bytes())['classes']if q['name']=='TDSConstant')['vmt']
 reject('constant_variant_slot',lambda:metadata(c,corrupt(n,u32(n,nv-64)+14,struct.pack('<I',32)),names))
 at=row['compiled_va'];code=bytes.fromhex(row['code']);upper=row['map_upper_bound'];helpers=tuple(row['constructor_ownership']['runtime_bindings'][s][0]for s in ['System.@ClassCreate','System.@AfterConstruction'])
 def bounded(pe=c,up=upper,hs=helpers):return bounds.constructor_body(pe,at,up,hs)
 reject('constructor_truncated',lambda:bounded(up=at+len(code)-1))
 for label,off in [('constructor_prologue',0),('point_copy_width',code.index(b'\xa5')),('allocation_flag',code.index(bytes.fromhex('8855ff'))),('FS_unlink',code.index(bytes.fromhex('648f0500000000')))]:
  reject(label,lambda off=off:bounded(corrupt(c,at+off,b'\x90')))
 reject('constructor_stack_argument_width',lambda:bounded(corrupt(c,at+len(code)-2,b'\x10')))
 reject('constructor_runtime_identity',lambda:bounded(hs=(helpers[0]+1,helpers[1])))
 return tests

def variant_abi(c,n,names,bindings,entries,used):
 from runtime_identity import normalized
 index=json.loads((D/'reference/native_ranges.json').read_bytes());rows=[]
 for symbol,at in sorted(names.items()):
  if not symbol.startswith('Variants.')or at not in used or at not in bindings:continue
  va=bindings[at];chunks=index['ranges'][str(va)]['chunks'];parts=[]
  if symbol=='Variants.@VarToLStr':
   # The native RTL has a different local-frame implementation. Do not claim
   # code identity. Pin its whole owned inventory and the observed entry ABI.
   assert image_bytes(n,va,39)==bytes.fromhex('558becb90e0000006a006a004975f95153568bda8bf033c0556899d6410064ff30648920668b03')
   rows.append({'symbol':symbol,'native_va':va,'status':'retained_native_different_RTL','argument_contract':'EAX points to managed AnsiString destination; EDX points to16-byte Variant source. Entry saves EDX in EBX, EAX in ESI and reads the Variant type word through EBX. Caller also has exact unchanged machine bytes.','indexed_chunks':chunks,'native_sha256':sha(b''.join(image_bytes(n,q['start'],q['end']-q['start'])for q in chunks)),'source_credit':False})
   continue
  for q in chunks:
   pos=at+q['start']-va;size=q['end']-q['start'];code=image_bytes(c,pos,size);raw=image_bytes(n,q['start'],size)
   a,af=normalized(c,code,pos);b,bf=normalized(n,raw,q['start']);assert a==b and af==bf,('Variant indexed ABI span',symbol,hex(q['start']))
   parts.append({'native_start':q['start'],'size':size,'compiled_sha256':sha(code),'native_sha256':sha(raw),'normalized_sha256':sha(a)})
  rows.append({'symbol':symbol,'native_va':va,'status':'all_owned_indexed_spans_match','spans':parts,'source_credit':False})
 return rows
