"""Complete owning pool layout and native destructor slot, without VMT installation."""
import importlib.util,struct
from pathlib import Path
from address_link import image_bytes,relocation_types,load_pe
EXP=Path(__file__).resolve().parent

def module(name,path):
 spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
arrays=module('_lifetime_pool_arrays33',EXP.parent/'save-replay-33/array_contract.py')
metadata=module('_lifetime_vmt18',EXP.parent/'save-replay-18/metadata_contract.py')
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]

def check(c,n,names):
 cv,=metadata.vmts(c,'TPool');nv,=metadata.vmts(n,'TXWorld')
 assert u32(c,cv-40)==u32(n,nv-40)==108
 assert relocation_types(c).get(cv-4)==relocation_types(n).get(nv-4)==3
 assert u32(c,cv-4)==names['C3PoolLifetime.TPool.Destroy']
 assert u32(n,nv-4)==0x7d73c0
 def managed(pe,v):
  init=u32(pe,v-64);assert relocation_types(pe).get(v-64)==3
  assert image_bytes(pe,init,10)==bytes.fromhex('0e000000000004000000')
  rows=[]
  for i in range(4):
   at=init+10+8*i;assert relocation_types(pe).get(at)==3
   rows.append({'offset':u32(pe,at+4),'structure':arrays.schema(pe,u32(pe,at))[0]})
  return rows
 a=managed(c,cv);b=managed(n,nv);assert a==b
 assert [x['offset']for x in a]==[12,16,32,104]
 return {'compiled_vmt':cv,'native_vmt':nv,'full_instance_size':108,'native_destructor':0x7d73c0,'managed_fields':a,'contract':'The full owning pool storage and every managed slot are checked. Original engine VMT and finalization metadata remain installed. Worker is only a borrowed prefix view; fixture subclasses do not authorize native construction or destruction through that view.'}

def negative(c,n,names):
 rows=[];cv,=metadata.vmts(c,'TPool');nv,=metadata.vmts(n,'TXWorld')
 for label,which,at in [('compiled_pool_size','c',cv-40),('native_pool_size','n',nv-40),('native_destructor_slot','n',nv-4),('compiled_destructor_slot','c',cv-4),('managed_field_offset','c',u32(c,cv-64)+14)]:
  pe=c if which=='c'else n;raw=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);raw[off]^=1;bad=load_pe(bytes(raw))
  try:check(bad if which=='c'else c,bad if which=='n'else n,names)
  except(AssertionError,ValueError):rows.append({'case':label,'rejected':True})
  else:raise AssertionError('Accepted changed pool lifetime contract '+label)
 return rows
