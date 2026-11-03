"""Negative tests exercise the new contracts plus unchanged original checkers."""
import struct,copy
from address_link import load_pe,image_bytes
import frame8_constructor,array_contract

def negative(c,n,names,rows):
 result=[]
 def reject(label,call):
  try:call()
  except(AssertionError,ValueError,struct.error):result.append({'case':label,'rejected':True})
  else:raise AssertionError('Accepted invalid contract '+label)
 def changed(pe,at,value):
  data=bytearray(pe.__data__);offset=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);data[offset:offset+len(value)]=value;return load_pe(bytes(data))
 row=next(x for x in rows if x['va']==0x7d719c);at=row['compiled_va'];upper=row['map_upper_bound'];helpers=(names['System.@ClassCreate'],names['System.@AfterConstruction']);raw=bytes.fromhex(row['code'])
 for label,off,value in [('frame_size',5,b'\xf4'),('allocation_flag_guard',9,b'\xc0'),('parameter_home',22,b'\xfc'),('foreign_fs',0,b'\x64'),('afterconstruction_guard',raw.index(bytes.fromhex('807dff00'))+2,b'\xfe')]:
  bad=changed(c,at+off,value);reject(label,lambda bad=bad:frame8_constructor.bounded(bad,at,upper,helpers))
 reject('wrong_classcreate',lambda:frame8_constructor.bounded(c,at,upper,(helpers[0]+1,helpers[1])))
 reject('wrong_afterconstruction',lambda:frame8_constructor.bounded(c,at,upper,(helpers[0],helpers[1]+1)))
 reject('truncated_constructor',lambda:frame8_constructor.bounded(c,at,at+row['size']-1,helpers))
 slot=0x7d700c;ti=array_contract.old.u32(n,slot);_,q=array_contract.old.short(n,ti+1)
 tests=[('array_width',q,struct.pack('<I',8)),('array_variant',q+8,struct.pack('<I',0))]
 ti=array_contract.old.u32(n,0x7d7074);_,q=array_contract.old.short(n,ti+1);tests.append(('profile_managed_offset',q+12,struct.pack('<I',4)))
 for label,where,value in tests:
  bad=changed(n,where,value);reject(label,lambda bad=bad:array_contract.bind(c,bad,{},{}))
 for label,where,value in [('native_factory_self',0x4a89ac,b'\0'*4),('native_list_width',0x4a89f8-40,struct.pack('<I',36))]:
  bad=changed(n,where,value);reject(label,lambda bad=bad:array_contract.factories(c,bad,{},{}))
 return result
