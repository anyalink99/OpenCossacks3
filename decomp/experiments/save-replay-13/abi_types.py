"""Compare managed runtime descriptors structurally, without type-name guesses."""
import struct
from address_link import image_bytes,sha

def u32(pe,at):return struct.unpack('<I',image_bytes(pe,at,4))[0]
def descriptor(pe,slot,depth=0):
 if depth>8:raise ValueError('Recursive type descriptor limit')
 at=u32(pe,slot);kind,length=image_bytes(pe,at,2);data=at+2+length
 if kind==7:
  name=image_bytes(pe,at+2,length).decode('ascii');assert name in ['TXCliffProxy','TXWaterProxy']
  return {'kind':'borrowed_class_reference','name':name,'pointer_width':4,'owning_allocation':False}
 if kind==10:return {'kind':'AnsiString'}
 if kind==1:return {'kind':'ordinal','layout':image_bytes(pe,data,9).hex()}
 if kind==4:return {'kind':'float','format':image_bytes(pe,data,1).hex()}
 if kind==14:
  size=u32(pe,data);count=u32(pe,data+4);assert 0<size<=256 and count<=8
  return {'kind':'record','size':size,'managed_fields':[{'offset':u32(pe,data+12+8*i),'type':descriptor(pe,u32(pe,data+8+8*i),depth+1)}for i in range(count)]}
 if kind==17:
  size,managed,vtype,element=struct.unpack('<IIII',image_bytes(pe,data,16));assert size in [4,12,13,24,32]
  return {'kind':'array','element_size':size,'variant_type':vtype,'managed_element':descriptor(pe,managed,depth+1)if managed else None,'element':descriptor(pe,element,depth+1)if element else None}
 raise ValueError('Unsupported type descriptor kind '+str(kind))

def validate(c,n,names,bindings):
 result=[]
 keys=['C3PakFiles.Import_EntryRecordInfo','C3PakFiles.Import_EntryArrayInfo','C3MachineIO.Import_BreakpointsInfo']
 keys+=['C3TerrainState.Import_'+key+'Info'for key in ['Tiles','Cells','Heights','Blocks','ExtraA','ExtraB']]
 for key in keys:
  a=descriptor(c,names[key]);b=descriptor(n,bindings[names[key]]);assert a==b,(key,a,b)
  result.append({'symbol':key,'native_slot':bindings[names[key]],'canonical_layout':a,'source_credit':False})
 assert result[0]['canonical_layout']=={'kind':'record','size':32,'managed_fields':[{'offset':0,'type':{'kind':'AnsiString'}}]}
 return result
