"""Structural Delphi dynamic-array/managed-record binding; no metadata is installed."""
import struct
from address_link import image_bytes,relocation_types,sha

def u32(pe,at):return struct.unpack('<I',image_bytes(pe,at,4))[0]
def short(pe,at):
 n=image_bytes(pe,at,1)[0];return image_bytes(pe,at+1,n).decode('ascii'),at+1+n

def schema(pe,slot,depth=0):
 assert depth<8 and relocation_types(pe).get(slot)==3
 ti=u32(pe,slot);kind=image_bytes(pe,ti,1)[0];name,q=short(pe,ti+1)
 if kind==17:
  width,managed,variant,element=struct.unpack('<IIII',image_bytes(pe,q,16));assert width in [1,2,4,8,16,28]and variant in [3,0xffffffff]
  unit,end=short(pe,q+16)
  child=None;managed_child=None
  if element:
   assert relocation_types(pe).get(q+12)==3;child,ce=schema(pe,element,depth+1)
  if managed:
   assert relocation_types(pe).get(q+4)==3;managed_child,me=schema(pe,managed,depth+1)
  shape={'kind':kind,'width':width,'variant_type':variant,'managed_type':managed_child,'element_type':child}
 elif kind==14:
  size,count=struct.unpack('<II',image_bytes(pe,q,8));assert size in [8,16,28]and count<=1;fields=[];end=q+8+count*8
  for i in range(count):
   at=q+8+i*8;assert relocation_types(pe).get(at)==3;child,e=schema(pe,u32(pe,at),depth+1);offset=u32(pe,at+4);assert offset+4<=size;fields.append({'offset':offset,'type':child})
  shape={'kind':kind,'size':size,'managed_fields':fields};unit=None
 elif kind==1:
  # Signed 32-bit Integer row elements.
  ordinal=image_bytes(pe,q,1)[0];lo,hi=struct.unpack('<ii',image_bytes(pe,q+1,8));assert (ordinal,lo,hi)==(4,-2147483648,2147483647);end=q+9;unit=None;shape={'kind':kind,'ordinal':ordinal,'low':lo,'high':hi}
 elif kind==7:
  vmt,parent,properties=struct.unpack('<IIH',image_bytes(pe,q,10));assert properties==0 and relocation_types(pe).get(q)==3 and relocation_types(pe).get(q+4)==3
  parent_ti=u32(pe,parent);parent_name,px=short(pe,parent_ti+1);assert image_bytes(pe,parent_ti,1)==b'\x07'and parent_name=='TObject'
  unit,end=short(pe,q+10);assert image_bytes(pe,end,2)==b'\0\0';end+=2
  shape={'kind':kind,'instance_size':u32(pe,vmt-40),'parent':parent_name,'properties':properties}
 else:raise AssertionError(('Unsupported array element kind',kind,name,hex(slot)))
 return shape,{'slot':slot,'typeinfo':ti,'name':name,'unit':unit,'schema_sha256':sha(image_bytes(pe,ti,end-ti))}

def locate(pe,name):
 raw=pe.__data__;needle=b'\x11'+bytes([len(name)])+name.encode();rows=[];off=0
 while True:
  pos=raw.find(needle,off)
  if pos<0:break
  off=pos+1;ti=pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(pos);slot=ti-4
  if u32(pe,slot)==ti and relocation_types(pe).get(slot)==3:rows.append(slot)
 assert len(rows)==1,(name,rows)
 return rows[0]

def bind_arrays(c,n,names,bindings):
 rows=[]
 for name,native in [('TTrackPoints',0x7d9d00),('TNeighbours',0x7d9d54),('THops',0x7d9d78),('TZoneMatrix',0x7d9e68),('TPathMatrix',0x7d9eb0),('TCells',0x7d9f1c)]:
  slot=locate(c,name);a,ae=schema(c,slot);b,be=schema(n,native);assert a==b,(name,a,b);bindings[slot]=native;rows.append({'symbol':name,'compiled':ae,'native':be,'structure':a,'source_credit':False})
 return rows


def class_layouts(c,n):
 import importlib.util
 from pathlib import Path
 path=Path(__file__).resolve().parents[1]/'save-replay-18/metadata_contract.py'
 spec=importlib.util.spec_from_file_location('_topology_metadata18',path);prior=importlib.util.module_from_spec(spec);spec.loader.exec_module(prior)
 def managed(pe,vmt):
  init=u32(pe,vmt-64);assert image_bytes(pe,init,2)==b'\x0e\0';size,count=struct.unpack('<II',image_bytes(pe,init+2,8));assert size==0 and count==4
  return [{'offset':u32(pe,init+14+i*8),'type':schema(pe,u32(pe,init+10+i*8))[0]}for i in range(count)]
 rows=[]
 for name,nv,width,offsets in [('TZone',0x7d9de8,100,[84,88,92,96]),('TTopology',0x7d9f8c,84,[68,72,76,80])]:
  values=prior.vmts(c,name);assert len(values)==1;cv=values[0];assert u32(c,cv-40)==u32(n,nv-40)==width
  a=managed(c,cv);b=managed(n,nv);assert a==b and [x['offset']for x in a]==offsets,(name,a,b)
  rows.append({'source_class':name,'compiled_vmt':cv,'native_vmt':nv,'instance_size':width,'managed_fields':a,'source_credit':False,'contract':'Complete width and managed-array schema; native VMT/RTTI are retained. TTopology native construction/destruction stays native; source allocations are owned CPU fixtures.'})
 return rows


def negative_checks(c,n,names,index):
 from address_link import load_pe
 from runtime_contract import allocator
 checks=[]
 def mutate(pe,at,value):
  raw=bytearray(pe.__data__);offset=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);raw[offset:offset+len(value)]=value;return load_pe(bytes(raw))
 def reject(label,call):
  try:call()
  except(AssertionError,ValueError,StopIteration,KeyError):checks.append({'case':label,'rejected':True})
  else:raise AssertionError('Accepted invalid topology metadata '+label)
 ti=u32(n,0x7d9d00);_,q=short(n,ti+1)
 reject('point_width_mismatch',lambda:bind_arrays(c,mutate(n,q,struct.pack('<I',12)),names,{}))
 ti=u32(n,0x7d9d54);_,q=short(n,ti+1);record_slot=u32(n,q+4);rt=u32(n,record_slot);_,rq=short(n,rt+1)
 reject('nested_path_managed_offset_changed',lambda:bind_arrays(c,mutate(n,rq+12,struct.pack('<I',20)),names,{}))
 reject('zone_native_instance_width_changed',lambda:class_layouts(c,mutate(n,0x7d9de8-40,struct.pack('<I',96))))
 init=u32(n,0x7d9de8-64)
 reject('missing_owned_managed_array',lambda:class_layouts(c,mutate(n,init+6,struct.pack('<I',3))))
 init=u32(n,0x7d9f8c-64)
 reject('topology_managed_offset_changed',lambda:class_layouts(c,mutate(n,init+14,struct.pack('<I',64))))
 def missing_relocation():
  copy=load_pe(n.__data__);changed=0
  for block in copy.DIRECTORY_ENTRY_BASERELOC:
   for e in block.entries:
    if copy.OPTIONAL_HEADER.ImageBase+e.rva==0x7d9d54 and e.type==3:e.type=0;changed+=1
  assert changed==1;return bind_arrays(c,copy,names,{})
 reject('missing_array_type_slot_relocation',missing_relocation)
 reject('allocator_guard_changed',lambda:allocator(mutate(n,0x402e82,b'\x76'),index))
 reject('allocator_return_abi_changed',lambda:allocator(mutate(n,0x402ea8,b'\x90'),index))
 return checks
