"""D7 array-of-class metadata. Class references are borrowed; VMTs stay native."""
import struct
from address_link import image_bytes,sha

def u32(pe,at):return struct.unpack('<I',image_bytes(pe,at,4))[0]
def short(pe,at):
 n=image_bytes(pe,at,1)[0];return image_bytes(pe,at+1,n),at+1+n

def zone_array(c,n,names,bindings,entries):
 # Locate the sole EDX typeinfo load before SetLength in the complete source body.
 import capstone
 at=names['C3TopologyRestore.TTopology.Rebuild']
 ins=list(capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(image_bytes(c,at,419),at))
 loads=[i for i in ins if i.mnemonic=='mov' and i.op_str.startswith('edx, dword ptr [0x')]
 assert len(loads)==1
 slot=int(loads[0].op_str.split('[0x')[1].split(']')[0],16)
 evidence=[]
 for pe,addr,expected_array,expected_class,unit,expected_size in [(c,slot,b'TZoneArray',b'TZone',b'C3TopologyRestore',88),(n,0x7d9ed4,b'.9',b'TXTopZone',b'XTopology',100)]:
  reloc={pe.OPTIONAL_HEADER.ImageBase+x.rva for block in pe.DIRECTORY_ENTRY_BASERELOC for x in block.entries if x.type==3}
  assert addr in reloc and u32(pe,addr)==addr+4
  ti=addr+4;assert image_bytes(pe,ti,1)==b'\x11'
  name,q=short(pe,ti+1);assert name==expected_array
  width,managed,variant,element=struct.unpack('<IIII',image_bytes(pe,q,16));assert (width,managed,variant)==(4,0,0xffffffff)
  unit_name,end=short(pe,q+16);assert unit_name==unit
  assert q+12 in reloc and element in reloc and u32(pe,element)==element+4
  child=element+4;assert image_bytes(pe,child,1)==b'\x07'
  class_name,r=short(pe,child+1);assert class_name==expected_class
  vmt,parent,properties=struct.unpack('<IIH',image_bytes(pe,r,10));assert properties==0 and r in reloc and r+4 in reloc
  assert u32(pe,vmt-40)==expected_size
  parent_ti=u32(pe,parent);assert image_bytes(pe,parent_ti,1)==b'\x07'
  parent_name,_=short(pe,parent_ti+1);assert parent_name==b'TObject'
  class_unit,class_end=short(pe,r+10);assert class_unit==unit and image_bytes(pe,class_end,2)==b'\0\0'
  evidence.append({'array_slot':addr,'array_type_name':name.decode(),'array_schema_sha256':sha(image_bytes(pe,ti,end-ti)),'element_kind':'class reference','element_width':4,'managed_elements':False,'class_name':class_name.decode(),'class_rtti_sha256':sha(image_bytes(pe,child,class_end+2-child)),'class_vmt':vmt,'instance_size':expected_size,'borrowed_prefix_size':88,'unit':unit.decode()})
 divisors=[int(i.op_str.split('[0x')[1].split(']')[0],16)for i in ins if i.mnemonic=='fdiv' and i.op_str.startswith('dword ptr [0x')]
 assert len(divisors)==4 and len(set(divisors))==1
 constant=divisors[0];assert image_bytes(c,constant,4)==image_bytes(n,0x7dcd64,4)==struct.pack('<f',4.0)
 # This is an immutable real literal, never a source body or owning allocation.
 bindings[constant]=0x7dcd64
 from graph_link import bounded_body
 owner='C3TopologyRestore.TTopology.Classify'
 start=names[owner];upper=min(x['address']for x in entries if x['segment']==1 and x['address']>start)
 body,graph=bounded_body(c,start,upper,profile='recovery')
 decoded=list(capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(body,start))
 literals={int(i.op_str.split('[0x')[1].split(']')[0],16)for i in decoded if i.mnemonic in ('fld','fdiv')and i.op_str.startswith('dword ptr [0x')}
 assert len(literals)==1
 two=literals.pop();assert image_bytes(c,two,4)==image_bytes(n,0x7dd190,4)==struct.pack('<f',2.0)
 bindings[two]=0x7dd190
 bindings[slot]=0x7d9ed4
 return {'owner':'C3TopologyRestore.TTopology.Rebuild','kind':'D7 array of unmanaged borrowed class references','compiled':evidence[0],'native':evidence[1],'source_credit':False}
