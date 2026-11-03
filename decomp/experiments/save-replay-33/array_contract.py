"""Structural D7 array bindings for the pool's exact native storage types.

No metadata is installed. Original checkers are unchanged. New record widths are
checked against both native descriptors and owned Pascal layout fixtures.
"""
import struct,importlib.util
from pathlib import Path
from address_link import image_bytes,relocation_types,sha
EXP=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('_pool_array_locator20',EXP.parent/'save-replay-20/metadata_contract.py')
old=importlib.util.module_from_spec(spec);spec.loader.exec_module(old)
PINS={'TCells':0x7d6fe0,'TPaths':0x541780,'TBlocks':0x5417d8,'TProfiles':0x7d7094,'TLevels':0x7d704c,'TIntGrid':0x7d702c,'TIntRow':0x7d700c}

def schema(pe,slot,depth=0):
 assert depth<8 and relocation_types(pe).get(slot)==3
 ti=old.u32(pe,slot);kind=image_bytes(pe,ti,1)[0];name,q=old.short(pe,ti+1)
 if kind==17:
  width,managed,variant,element=struct.unpack('<IIII',image_bytes(pe,q,16))
  assert width in [2,4,12] and variant in [3,0xffffffff]
  children=[]
  for at,value in [(q+4,managed),(q+12,element)]:
   if value:assert relocation_types(pe).get(at)==3
   children.append(schema(pe,value,depth+1)[0]if value else None)
  shape={'kind':17,'width':width,'variant':variant,'managed':children[0],'element':children[1]};unit,end=old.short(pe,q+16)
 elif kind==14:
  size,count=struct.unpack('<II',image_bytes(pe,q,8));assert(size,count)==(12,1)
  at=q+8;assert relocation_types(pe).get(at)==3 and old.u32(pe,at+4)==8
  child,_=schema(pe,old.u32(pe,at),depth+1)
  assert child['kind']==17 and child['width']==4
  shape={'kind':14,'size':12,'managed_offset':8,'managed_type':child};end=q+16
 elif kind==7:
  vmt,parent,properties=struct.unpack('<IIH',image_bytes(pe,q,10))
  assert properties==0 and relocation_types(pe).get(q)==relocation_types(pe).get(q+4)==3
  # Class references are non-owning four-byte elements. Only the complete
  # 32-byte cell and its 28-byte native-list prefix are admitted here.
  assert old.u32(pe,vmt-40)==32
  parent_ti=old.u32(pe,parent);_,pq=old.short(pe,parent_ti+1);pvmt=old.u32(pe,pq)
  assert image_bytes(pe,parent_ti,1)==b'\x07' and old.u32(pe,pvmt-40)==28
  shape={'kind':7,'instance_size':32,'parent_instance_size':28,'properties':0};unit,end=old.short(pe,q+10)
 elif kind==1:
  assert image_bytes(pe,q,9)==bytes.fromhex('0400000080ffffff7f')
  shape={'kind':1,'signed_bits':32};end=q+9
 else:raise AssertionError(('unexpected pool metadata kind',kind,name))
 return shape,{'slot':slot,'typeinfo':ti,'name':name,'sha256':sha(image_bytes(pe,ti,end-ti))}

def bind(c,n,names,bindings):
 rows=[]
 for name,native in PINS.items():
  slot=old.locate(c,name);a,ae=schema(c,slot);b,be=schema(n,native);assert a==b,(name,a,b)
  bindings[slot]=native;rows.append({'symbol':name,'compiled':ae,'native':be,'structure':a,'source_credit':False})
 return rows


def factories(c,n,names,bindings):
 spec=importlib.util.spec_from_file_location('_pool_vmt_locator18',EXP.parent/'save-replay-18/metadata_contract.py');prior=importlib.util.module_from_spec(spec);spec.loader.exec_module(prior)
 rows=[]
 for name,slot,width in [('TCell',0x7d6efc,32),('TVectorList',0x4a89ac,40),('TSingleList',0x4a8e2c,40),('TIntegerList',0x4a8d5c,40),('TCollision',0x849a4c,80),('TMask',0x849924,32),('TNodeSet',0x7e42f8,32)]:
  cv,=prior.vmts(c,name);nv=old.u32(n,slot)
  assert old.u32(c,cv-40)==old.u32(n,nv-40)==width
  assert old.u32(c,cv-76)==cv and old.u32(n,nv-76)==nv and nv-76==slot
  assert relocation_types(c).get(cv-76)==relocation_types(n).get(slot)==3
  bindings[cv-76]=slot;symbol='C3PoolCollision.Import_'+name;names[symbol]=cv-76
  rows.append({'symbol':symbol,'compiled_self_slot':cv-76,'native_self_slot':slot,'native_vmt':nv,'full_instance_size':width,'source_credit':False,'contract':'Original native class self-reference/VMT and constructor allocate the full native size; compiled fixture VMT is never installed.'})
 cv,=prior.vmts(c,'TPool');nv,=prior.vmts(n,'TXWorld');assert old.u32(c,cv-40)==old.u32(n,nv-40)==108
 def fields(pe,vmt):
  init=old.u32(pe,vmt-64);assert relocation_types(pe).get(vmt-64)==3 and image_bytes(pe,init,2)==b'\x0e\0'
  assert struct.unpack('<II',image_bytes(pe,init+2,8))==(0,4)
  result=[]
  for i in range(4):
   at=init+10+i*8;assert relocation_types(pe).get(at)==3;result.append({'offset':old.u32(pe,at+4),'type':schema(pe,old.u32(pe,at))[0]})
  return result
 a=fields(c,cv);b=fields(n,nv);assert a==b and[x['offset']for x in a]==[12,16,32,104]
 rows.append({'source_class':'TPool','compiled_vmt':cv,'native_vmt':nv,'full_instance_size':108,'managed_fields':a,'source_credit':False,'contract':'Full native pool allocation size and all managed slots; original native VMT/destructor remain installed.'})
 return rows
