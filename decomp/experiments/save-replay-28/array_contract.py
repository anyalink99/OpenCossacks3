"""Additional zone-pointer array binding through the unchanged batch20 parser."""
import importlib.util,struct
from pathlib import Path
from address_link import image_bytes,load_pe
path=Path(__file__).resolve().parents[1]/'save-replay-20/metadata_contract.py'
spec=importlib.util.spec_from_file_location('_geometry_original_metadata20',path);old=importlib.util.module_from_spec(spec);spec.loader.exec_module(old)
def bind(c,n,bindings):
 slot=old.locate(c,'TZoneArray');native=0x7d9ed4
 a,ae=old.schema(c,slot);b,be=old.schema(n,native);assert a==b
 assert a['kind']==17 and a['width']==4 and a['managed_type']is None
 assert a['element_type']=={'kind':7,'instance_size':100,'parent':'TObject','properties':0}
 bindings[slot]=native
 return {'symbol':'TZoneArray','compiled':ae,'native':be,'structure':a,'source_credit':False,'contract':'Complete unchanged pointer-array and100-byte TZone class schema, including relocations and parent. Original VMT and owning metadata remain native; pointer array resizing neither constructs nor owns zones.'}
def negative_checks(c,n):
 rows=[];slot=0x7d9ed4;ti=old.u32(n,slot);_,q=old.short(n,ti+1)
 for name,at,value in [('zone_pointer_width',q,8),('missing_element_descriptor',q+12,0),('native_zone_width',0x7d9de8-40,96)]:
  data=bytearray(n.__data__);off=n.get_offset_from_rva(at-n.OPTIONAL_HEADER.ImageBase);data[off:off+4]=struct.pack('<I',value);bad=load_pe(bytes(data))
  try:bind(c,bad,{})
  except(AssertionError,ValueError):rows.append({'case':name,'rejected':True})
  else:raise AssertionError('Accepted modified topology array '+name)
 return rows
