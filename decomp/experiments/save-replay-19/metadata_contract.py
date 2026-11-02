"""Native factory slots, borrowed storage and owning descriptor layouts."""
import json,struct
from address_link import image_bytes,sha,relocation_types
from pathlib import Path
D=Path(__file__).resolve().parents[2]
def u32(pe,at):return struct.unpack('<I',image_bytes(pe,at,4))[0]
def bss(c,at):
 rva=at-c.OPTIONAL_HEADER.ImageBase;s=next(s for s in c.sections if s.VirtualAddress<=rva and rva+4<=s.VirtualAddress+s.Misc_VirtualSize)
 assert s.Name.rstrip(b'\0')==b'BSS' and s.SizeOfRawData==0 and s.Characteristics&0x80000000 and not s.Characteristics&0x20000000

def native_slots(c,n,names,group):
 metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes());rows=[]
 slots={'core':[('C3DescriptorCore.ListClass',0x51eb0c,'TDSBaseObjectList',36)],'map':[('C3MapRestore.BufferClass',0x79135c,'TXStretchGroupCollection',68),('C3MapRestore.ListClass',0x89d1dc,'TPersistentObjectList',28)],'tags':[('C3TagBegin.GameClass',0x7c3160,'TXGameObject',440),('C3TagBegin.TaggedClass',0x7af5e8,'TXGroup',432),('C3TagBegin.PlayerClass',0x789980,'TXPlayer',128)]}
 for symbol,slot,name,size in slots.get(group,[]):
  bss(c,names[symbol]);vmt=u32(n,slot);cls=next(x for x in metadata['classes']if x['vmt']==vmt);assert cls['name']==name and cls['size']==size and vmt-76==slot and u32(n,vmt-76)==vmt and u32(n,vmt-40)==size
  assert relocation_types(n).get(slot)==3
  rows.append({'symbol':symbol,'native_class':name,'native_slot':slot,'native_vmt':vmt,'native_size':size,'managed_fields':cls['managed_fields'],'header_sha256':sha(image_bytes(n,vmt-76,76)),'contract':'Native class reference/VMT and managed metadata stay in the engine. Zero-initialized source factory variable is assigned only in an explicit owned CPU fixture; fixture VMTs are never installed.','source_credit':False})
 if group=='map':
  symbol='C3MapRestore.ZeroVector';bss(c,names[symbol]);at=0x8fc308;value=u32(n,at);assert image_bytes(n,value,12)==b'\0'*12;rows.append({'symbol':symbol,'native_slot':at,'pointee_va':value,'size':12,'hex':'00'*12,'ownership':'Borrowed native vector; no allocation, replacement or free','source_credit':False})
  assert image_bytes(c,names['C3MapRestore.DefaultWorkerFlag'],1)==image_bytes(n,0x73da94,1)==b'\0'
  rows.append({'symbol':'C3MapRestore.DefaultWorkerFlag','native_va':0x73da94,'width':1,'value':0,'source_credit':False})
 return rows

def descriptor_layouts(c,n):
 import importlib.util
 spec=importlib.util.spec_from_file_location('_immutable_metadata18',D/'experiments/save-replay-18/metadata_contract.py');prior=importlib.util.module_from_spec(spec);spec.loader.exec_module(prior)
 metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes());rows=[]
 def fields(pe,vmt,size):
  init=u32(pe,vmt-64)
  if not init:return []
  assert relocation_types(pe).get(vmt-64)==3 and image_bytes(pe,init,2)==b'\x0e\0'
  record_size,count=struct.unpack('<II',image_bytes(pe,init+2,8));assert record_size==0 and count<=16
  result=[]
  for i in range(count):
   at=init+10+i*8;slot=u32(pe,at);ti=u32(pe,slot);kind=image_bytes(pe,ti,1)[0];width={10:4,12:16}[kind];offset=u32(pe,at+4);assert 4<=offset and offset+width<=size and relocation_types(pe).get(at)==relocation_types(pe).get(slot)==3;result.append({'offset':offset,'kind':kind,'width':width})
  return result
 for source,native,size in [('TBase','TDSBaseObject',24),('TListBase','TDSList',28),('TList','TDSBaseObjectList',36),('TType','TDSTypeBase',52),('TUnitType','TDSUnit',56),('TValue','TDSBaseDataObject',28),('TVariable','TDSVariable',40),('TConstant','TDSConstant',64),('TLabelType','TDSLabel',56),('TFunction','TDSFunction',68),('TCompileType','TDSTypeCompileBase',96)]:
  values=[v for v in prior.vmts(c,source)if u32(c,v-40)==size];assert len(values)==1,(source,values);cv=values[0];cls=next(x for x in metadata['classes']if x['name']==native);nv=cls['vmt'];assert cls['size']==u32(c,cv-40)==u32(n,nv-40)==size
  a=fields(c,cv,size);b=fields(n,nv,size);assert a==b,(source,a,b)
  rows.append({'source_class':source,'native_class':native,'instance_size':size,'compiled_vmt':cv,'native_vmt':nv,'own_managed_fields':a,'ownership':'Exact full descriptor width and own managed fields; inherited managed state follows the independently matched parent. VMT/RTTI stay native.','source_credit':False})
 return rows
