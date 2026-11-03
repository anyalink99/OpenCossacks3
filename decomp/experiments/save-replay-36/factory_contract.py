"""Full native topology factory and unchanged structural array contracts."""
import importlib.util,struct
from pathlib import Path
from address_link import image_bytes,relocation_types,load_pe
EXP=Path(__file__).resolve().parent
def module(name,path):
 s=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
old=module('_api_array20',EXP.parent/'save-replay-20/metadata_contract.py')
vmt=module('_api_vmt18',EXP.parent/'save-replay-18/metadata_contract.py')
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]
def bind(c,n,names,bindings):
 rows=old.bind_arrays(c,n,names,bindings)
 cv,=vmt.vmts(c,'TApiTopology');base,=vmt.vmts(c,'TTopology');nv=0x7d9f8c
 assert u32(c,cv-40)==u32(c,base-40)==u32(n,nv-40)==84
 assert u32(c,u32(c,cv-36))==base
 assert u32(c,cv-64)==0
 assert u32(c,cv-76)==cv and u32(n,nv-76)==nv and nv-76==0x7d9f40
 assert relocation_types(c).get(cv-76)==relocation_types(n).get(nv-76)==3
 # The subclass introduces no fields; all four managed slots are inherited
 # from the already-proved84-byte storage class. No compiler VMT is installed.
 layouts=old.class_layouts(c,n)
 bindings[cv-76]=nv-76;symbol='C3TopologyAPI.Import_TopologyClass';names[symbol]=cv-76
 rows.append({'symbol':symbol,'compiled_self_slot':cv-76,'native_self_slot':nv-76,'full_instance_size':84,'inherited_storage_vmt':base,'layouts':layouts,'source_credit':False})
 return rows

def check(c,n,names):return bind(c,n,names.copy(),{})[-1]

def negative(c,n,names):
 checks=[];cv,=vmt.vmts(c,'TApiTopology');base,=vmt.vmts(c,'TTopology')
 ti=u32(n,0x7d9d00);_,point_data=old.short(n,ti+1)
 cases=[('compiled_factory_width','c',cv-40,80),('native_factory_width','n',0x7d9f8c-40,80),
        ('unexpected_subclass_managed_fields','c',cv-64,u32(c,base-64)),
        ('native_topology_managed_offset','n',u32(n,0x7d9f8c-64)+14,64),
        ('native_track_width','n',point_data,12),('native_zone_width','n',0x7d9de8-40,96)]
 for label,which,at,value in cases:
  pe=c if which=='c'else n;raw=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);raw[off:off+4]=struct.pack('<I',value);bad=load_pe(bytes(raw))
  try:check(bad if which=='c'else c,bad if which=='n'else n,names)
  except(AssertionError,ValueError):checks.append({'case':label,'rejected':True})
  else:raise AssertionError('Accepted changed API factory/layout '+label)
 return checks
