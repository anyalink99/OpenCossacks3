"""Additional managed-neighbor record binding using the unchanged batch20 parser."""
import importlib.util,struct
from pathlib import Path
from address_link import load_pe,image_bytes,sha
path=Path(__file__).resolve().parents[1]/'save-replay-20/metadata_contract.py'
spec=importlib.util.spec_from_file_location('_region_unchanged_metadata20',path);old=importlib.util.module_from_spec(spec);spec.loader.exec_module(old)
def bind_record(c,n,bindings):
 array=old.locate(c,'TNeighbours');ti=old.u32(c,array);_,q=old.short(c,ti+1);slot=old.u32(c,q+4)
 native=0x7d9d30;a,ae=old.schema(c,slot);b,be=old.schema(n,native)
 assert a==b and a['kind']==14 and a['size']==28
 assert len(a['managed_fields'])==1 and a['managed_fields'][0]['offset']==24
 assert a['managed_fields'][0]['type']['kind']==17 and a['managed_fields'][0]['type']['width']==16
 bindings[slot]=native
 return {'symbol':'TNeighbour managed record','compiled':ae,'native':be,'structure':a,'source_credit':False,'contract':'Same unchanged complete28-byte managed-neighbor schema as the owning array. CopyRecord receives the original record descriptor; native metadata remains installed.'}
def negative_checks(c,n):
 checks=[];slot=0x7d9d30;ti=old.u32(n,slot);_,q=old.short(n,ti+1)
 for title,at,value in [('record_width',q,24),('managed_field_count',q+4,0),('managed_path_offset',q+12,20)]:
  data=bytearray(n.__data__);off=n.get_offset_from_rva(at-n.OPTIONAL_HEADER.ImageBase);data[off:off+4]=struct.pack('<I',value);bad=load_pe(bytes(data))
  try:bind_record(c,bad,{})
  except(AssertionError,ValueError):checks.append({'case':title,'rejected':True})
  else:raise AssertionError('Accepted modified managed record '+title)
 return checks
def native_services(n,index):
 va=0x4a6e54;raw=bytes.fromhex('3bd07e038bc2c33bc87d028bc1c3')
 assert index['ranges'][str(va)]['chunks']==[{'start':va,'end':va+len(raw)}]
 assert image_bytes(n,va,len(raw))==raw
 return {'native_va':va,'size':len(raw),'native_sha256':sha(raw),'source_credit':False,'abi':'Signed D7 register clamp: Value EAX, Low EDX, High ECX; result EAX; no stack parameters. Lower-bound check precedes upper-bound check, including inverted bounds. Original native body remains installed.'}
