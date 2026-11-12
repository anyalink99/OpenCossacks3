"""Fixed sector/class and44/80/16-byte array ABI; unique module namespace."""
import struct
def bind(b,c,n,names,bindings):
 u=lambda pe,a:int.from_bytes(b.image_bytes(pe,a,4),'little')
 refs=[dict(class_name=cl,native_cell=cell,native_class=nc,native_owning_extent=size,source_borrowed_prefix=prefix)for cl,cell,nc,size,prefix in [('TNativeList94',0x89d1dc,'TPersistentObjectList',28,28),('TNativeDisplayList94',0x4bf33c,'TOSWListHandle',12,12),('TFaceGroup94',0x812478,'TXHeightFieldFaceGroup',16,16),('TSector94',0x8124dc,'TXHeightFieldSector',48,48)]]
 evidence=[b.prior.class_reference(c,n,ref,bindings)for ref in refs]
 cv,=b.base.meta.vmts(c,'TBuildContext94');init=u(c,cv-64);count=u(c,init+6);slots={u(c,init+14+i*8):u(c,init+10+i*8)for i in range(count)};assert set(slots)=={0x1b8,0x1c0},slots
 def shape(pe,slot,seen=None):
  if seen is None:seen=set()
  assert slot not in seen;seen=seen|{slot};rel=b.prior.relocation_types(pe);assert rel.get(slot)==3
  at=u(pe,slot);kind,length=b.image_bytes(pe,at,2);data=at+2+length
  if kind==14:
   size,num=struct.unpack('<II',b.image_bytes(pe,data,8));assert size in (16,44,80)and num<=1
   fields=[]
   for i in range(num):
    cell=data+8+i*8;assert rel.get(cell)==3;fields.append(dict(offset=u(pe,cell+4),type=shape(pe,u(pe,cell),seen)))
   return dict(kind='record',size=size,fields=fields)
  assert kind==17,kind
  width,managed,variant,element=struct.unpack('<IIII',b.image_bytes(pe,data,16));assert width in (16,44,80)and variant==0xffffffff
  if not element:
   assert width in (44,80)and managed==0 and rel.get(data+12)is None
   return dict(kind='array',width=width,managed=False,element=None)
  assert width==16 and rel.get(data+12)==3;leaf=shape(pe,element,seen);assert leaf['kind']=='record'and leaf['size']==width
  if managed:assert rel.get(data+4)==3;assert shape(pe,managed,seen)==leaf
  assert bool(managed)==bool(leaf['fields'])
  return dict(kind='array',width=width,managed=bool(managed),element=leaf)
 def bind_pair(source,native):
  assert shape(c,source)==shape(n,native),(hex(source),hex(native));bindings[source]=native
  for pe,slot in [(c,source),(n,native)]:
   at=u(pe,slot);data=at+2+b.image_bytes(pe,at+1,1)[0]
   if pe is c:sr=u(pe,data+12)
   else:nr=u(pe,data+12)
  if not sr:assert not nr;return
  ra=u(c,sr);rd=ra+2+b.image_bytes(c,ra+1,1)[0];na=u(n,nr);nd=na+2+b.image_bytes(n,na+1,1)[0]
  for i in range(u(c,rd+4)):bind_pair(u(c,rd+8+i*8),u(n,nd+8+i*8))
 bind_pair(slots[0x1b8],0x8122a8);bind_pair(slots[0x1c0],0x812354)
 return evidence
