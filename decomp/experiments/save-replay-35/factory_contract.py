"""Complete52-byte native queued request factory and its sole managed string."""
import importlib.util,struct
from pathlib import Path
from address_link import image_bytes,relocation_types,load_pe
EXP=Path(__file__).resolve().parent
s=importlib.util.spec_from_file_location('_request_vmt18',EXP.parent/'save-replay-18/metadata_contract.py');old=importlib.util.module_from_spec(s);s.loader.exec_module(old)
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]
def check(c,n,names):
 cv,=old.vmts(c,'TRequest');nv,=old.vmts(n,'TPathData')
 assert u32(c,cv-40)==u32(n,nv-40)==52
 assert u32(c,cv-76)==cv and u32(n,nv-76)==nv and nv-76==0x849d5c
 assert relocation_types(c).get(cv-76)==relocation_types(n).get(nv-76)==3
 assert u32(c,cv-4)==names['System.TObject.Destroy'] and u32(n,nv-4)==0x404564
 def fields(pe,v):
  init=u32(pe,v-64);assert relocation_types(pe).get(v-64)==3
  assert image_bytes(pe,init,10)==bytes.fromhex('0e000000000001000000')
  assert relocation_types(pe).get(init+10)==3 and u32(pe,init+14)==32
  slot=u32(pe,init+10);assert relocation_types(pe).get(slot)==3
  assert image_bytes(pe,u32(pe,slot),8)==b'\x0a\x06String'
  return {'offset':32,'kind':10,'width':4}
 assert fields(c,cv)==fields(n,nv)
 return {'symbol':'C3PoolWorker.Import_RequestClass','compiled_self_slot':cv-76,'native_self_slot':nv-76,'full_instance_size':52,'managed_field':fields(c,cv),'source_credit':False,'contract':'Original TPathData VMT and full-size allocation/finalization remain in use; only the source Submit caller is installed. Worker/list/actor prefix views are never native factories.'}
def bind(c,n,names,bindings):
 row=check(c,n,names);bindings[row['compiled_self_slot']]=row['native_self_slot'];names[row['symbol']]=row['compiled_self_slot'];return [row]
def negative(c,n,names):
 checks=[];cv,=old.vmts(c,'TRequest');nv,=old.vmts(n,'TPathData')
 for label,which,at in [('compiled_request_size','c',cv-40),('native_request_size','n',nv-40),('compiled_name_offset','c',u32(c,cv-64)+14),('native_name_offset','n',u32(n,nv-64)+14),('native_request_destructor','n',nv-4)]:
  pe=c if which=='c'else n;raw=bytearray(pe.__data__);raw[pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase)]^=1;bad=load_pe(bytes(raw))
  try:check(bad if which=='c'else c,bad if which=='n'else n,names)
  except(AssertionError,ValueError):checks.append({'case':label,'rejected':True})
  else:raise AssertionError('Accepted changed request factory '+label)
 return checks
