import struct
from address_link import image_bytes,relocation_types
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]
def short(pe,at):
 l=image_bytes(pe,at,1)[0];return image_bytes(pe,at+1,l).decode('ascii'),at+1+l
def schema(pe,slot,depth=0):
 assert depth<8 and relocation_types(pe).get(slot)==3
 ti=u32(pe,slot);kind=image_bytes(pe,ti,1)[0];name,q=short(pe,ti+1)
 if kind==10:return dict(kind=kind,width=4)
 if kind==15:
  parent=u32(pe,q);flags=image_bytes(pe,q+4,1)[0];guid=image_bytes(pe,q+5,16).hex();unit,end=short(pe,q+21)
  assert name in ['IStringsAdapter','IInterface','IUnknown']and flags==1
  expected='342f9c73ec52d0119ea60020af3d82da'if name=='IStringsAdapter'else '0000000000000000c000000000000046'
  assert guid==expected and unit in ['Classes','System']
  if parent:assert relocation_types(pe).get(q)==3
  return dict(kind=kind,name=name,width=4,guid=guid,parent=schema(pe,parent,depth+1)if parent else None)
 if kind==17:
  width,managed,variant,element=struct.unpack('<IIII',image_bytes(pe,q,16));assert width in [2,4,8,12,20]and variant in [4,0xffffffff]
  fields=[]
  for at,value in [(q+4,managed),(q+12,element)]:
   if value:assert relocation_types(pe).get(at)==3
   fields.append(schema(pe,value,depth+1)if value else None)
  return dict(kind=kind,name=name,width=width,variant=variant,managed=fields[0],element=fields[1])
 if kind==14:
  width,count=struct.unpack('<II',image_bytes(pe,q,8));assert width in [8,20]and count==1
  ref=u32(pe,q+8);offset=u32(pe,q+12);assert relocation_types(pe).get(q+8)==3 and offset in [4,12]and offset+4<=width
  return dict(kind=kind,name=name,width=width,managed_offset=offset,managed_type=schema(pe,ref,depth+1))
 if kind==1:
  raw=image_bytes(pe,q,9);assert raw==bytes.fromhex('0300000000ffff0000'),raw.hex();return dict(kind=kind,name=name,width=2,unsigned=True)
 if kind==4:
  assert image_bytes(pe,q,1)==b'\0';return dict(kind=kind,name=name,width=4)
 raise AssertionError((kind,name,hex(slot)))
def locate(pe,name):
 raw=pe.__data__;needle=b'\x11'+bytes([len(name)])+name.encode();found=[];off=0
 while True:
  off=raw.find(needle,off)
  if off<0:break
  ti=pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(off);slot=ti-4
  if u32(pe,slot)==ti and relocation_types(pe).get(slot)==3:found.append(slot)
  off+=1
 assert len(found)==1,(name,found);return found[0]
