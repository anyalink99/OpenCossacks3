"""Independent Delphi class factory/managed-field contracts; no metadata source credit."""
import json,struct
from address_link import image_bytes,relocation_types

def pointer(pe,at):return struct.unpack('<I',image_bytes(pe,at,4))[0]
def vmts(pe,name):
 raw=pe.__data__;needle=bytes([len(name)])+name.encode();found=[];start=0
 while True:
  pos=raw.find(needle,start)
  if pos<0:break
  start=pos+1;nameva=pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(pos);where=0
  while True:
   where=raw.find(struct.pack('<I',nameva),where)
   if where<0:break
   at=pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(where)+44
   try:
    if pointer(pe,at-76)==at:found.append(at)
   except(ValueError,struct.error):pass
   where+=1
 return sorted(set(found))
def managed(pe,vmt,size):
 relocations=relocation_types(pe)
 def ref(at):
  assert relocations.get(at)==3,('Missing descriptor relocation',hex(at))
  return pointer(pe,at)
 init=pointer(pe,vmt-64)
 if not init:return []
 assert ref(vmt-64)==init
 kind,length=image_bytes(pe,init,2);assert kind==14 and length==0
 record_size,count=struct.unpack('<II',image_bytes(pe,init+2,8));assert record_size==0 and count<=16
 fields=[]
 for i in range(count):
  at=init+10+i*8;info=ref(ref(at));assert image_bytes(pe,info,1)==b'\x0a'
  offset=pointer(pe,at+4);assert 4<=offset and offset+4<=size
  fields.append(offset)
 return fields
FACTORIES=[('PostClass','TPostInfo','TXSerialPostInfo',0x705670,16,[8]),('ListClass','TListView','TPersistentObjectList',0x89d1dc,28,[]),('CallbackClass','TCallback','TXSerialProcInfo',0x7056e0,60,[8,16,20,24,28,32]),('CallbackListClass','TCallbackList','TXSerialProcList',0x705778,28,[])]
def factory_contracts(c,n,names):
 import build
 meta=json.loads((build.D/'reference/delphi_metadata.json').read_bytes());rows=[]
 for symbol,source,native,slot,size,fields in FACTORIES:
  candidates=vmts(c,source);assert len(candidates)==1,(source,candidates)
  cv=candidates[0];nv=pointer(n,slot);cls=next(x for x in meta['classes']if x['name']==native)
  assert cls['vmt']==nv and nv-76==slot and pointer(n,nv-76)==nv
  assert pointer(c,cv-40)==pointer(n,nv-40)==cls['size']==size
  assert managed(c,cv,size)==managed(n,nv,size)==fields
  address=names['C3PostState.'+symbol];rva=address-c.OPTIONAL_HEADER.ImageBase
  section=next(s for s in c.sections if s.VirtualAddress<=rva and rva+4<=s.VirtualAddress+s.Misc_VirtualSize)
  assert section.Name.rstrip(bytes([0]))==b'BSS' and section.SizeOfRawData==0 and section.Characteristics&0x80000000 and not section.Characteristics&0x20000000,'Factory must be zero-initialized BSS, assigned only by explicit fixture setup'
  rows.append({'symbol':'C3PostState.'+symbol,'compiled_vmt':cv,'native_class':native,'native_class_ref_slot':slot,'native_vmt':nv,'instance_size':size,'managed_ansi_string_offsets':fields,'contract':'Calls bind the original engine class reference slot. Fixture VMTs, modeled destructors and managed descriptors are not installed or credited.'})
 return rows

def array_flags(c,n,names):
 assert image_bytes(c,names['C3SchemaState.ArrayFlags'],4)==image_bytes(n,0x70b1c8,4)==b'\0'*4
 return [{'symbol':'C3SchemaState.ArrayFlags','native_va':0x70b1c8,'width':4,'hex':'00000000','contract':'Read-only empty set[0..31], not a pointer or owned object'}]

def negative_checks(c,n,names):
 from address_link import load_pe
 checks=[]
 def reject(label,call):
  try:call()
  except (AssertionError,ValueError,StopIteration):checks.append({'case':label,'rejected':True})
  else:raise AssertionError('Accepted broken metadata contract '+label)
 def corrupt(pe,at,value):
  raw=bytearray(pe.__data__);offset=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase)
  raw[offset:offset+4]=struct.pack('<I',value);return load_pe(bytes(raw))
 nv=pointer(n,0x705670);cv=vmts(c,'TPostInfo')[0];init=pointer(c,cv-64)
 reject('factory_slot_points_to_other_class',lambda:factory_contracts(c,corrupt(n,0x705670,pointer(n,0x7056e0)),names))
 reject('native_post_instance_width_changed',lambda:factory_contracts(c,corrupt(n,nv-40,20),names))
 reject('compiled_managed_name_offset_changed',lambda:factory_contracts(corrupt(c,init+14,12),n,names))
 wrong=dict(names);wrong['C3PostState.PostClass']=cv
 reject('fixture_factory_is_not_zero_initialized_bss',lambda:factory_contracts(c,n,wrong))
 return checks
