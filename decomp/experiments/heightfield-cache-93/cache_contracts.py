"""Fixed three-array native cache ABI; no CFG or SEH profile changes."""
from pathlib import Path
import struct
def bind(b,c,n,names,bindings):
 classes=b.load('_cache93_class_arrays40',b.D/'experiments/save-replay-40/contracts.py');ordinal=b.load('_cache93_ordinals13',b.D/'experiments/save-replay-13/abi_types.py')
 u=lambda pe,a:int.from_bytes(b.image_bytes(pe,a,4),'little')
 cv,=b.base.meta.vmts(c,'THeightFieldCache93');init=u(c,cv-64)
 assert b.image_bytes(c,init,2)==b'\x0e\x00'and u(c,init+6)==3
 slots={u(c,init+14+i*8):u(c,init+10+i*8)for i in range(3)};assert set(slots)=={0x130,0x140,0x144}
 a=classes.array_shape(c,slots[0x130]);z=classes.array_shape(n,0x812598)
 shape=lambda rows:[{k:v for k,v in q.items()if k not in ('slot','type_info')}for q in rows]
 assert shape(a)==shape(z);bindings[slots[0x130]]=0x812598;rows=[dict(kind='sector_pointer_rows',source=a,native=z,installed=False)]
 for offset,target,width,variant,layout in [(0x140,0x8125e8,2,2,'020080ffffff7f0000'),(0x144,0x812638,1,0xffffffff,'0080ffffff7f000000')]:
  sides=[]
  for pe,slot in [(c,slots[offset]),(n,target)]:
   levels=[];rel=b.prior.relocation_types(pe)
   for level in range(2):
    assert rel.get(slot)==3;at=u(pe,slot);kind,length=b.image_bytes(pe,at,2);assert kind==17;data=at+2+length;w,child,vt,element=struct.unpack('<IIII',b.image_bytes(pe,data,16))
    assert w==(4 if level==0 else width)and vt==variant and rel.get(data+12)==3 and rel.get(element)==3
    actual=ordinal.descriptor(pe,element);assert actual==dict(kind='ordinal',layout=layout)
    assert bool(child)==(level==0)
    if child:assert rel.get(data+4)==3
    levels.append(dict(width=w,variant=vt,managed_row=bool(child),element=actual));slot=child
   sides.append(levels)
  assert sides[0]==sides[1];bindings[slots[offset]]=target;rows.append(dict(kind='primitive_rows',offset=offset,native_slot=target,source=sides[0],native=sides[1],installed=False))
 ref=dict(class_name='TSectorView93',native_cell=0x8124dc,native_class='TXHeightFieldSector',native_owning_extent=48,source_borrowed_prefix=40)
 rows.append(b.prior.class_reference(c,n,ref,bindings))
 for pe,slot,expected in [(c,slots[0x130],next(iter(b.base.meta.vmts(c,'TSectorView93')))),(n,0x812598,u(n,0x8124dc))]:
  root=u(pe,slot);data=root+2+b.image_bytes(pe,root+1,1)[0];row=u(pe,u(pe,data+4));data=row+2+b.image_bytes(pe,row+1,1)[0]
  ti=u(pe,u(pe,data+12));data=ti+2+b.image_bytes(pe,ti+1,1)[0]
  assert u(pe,data)==expected and b.prior.relocation_types(pe).get(data)==3
 return rows
