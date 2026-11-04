"""Actual carrier metadata, original class references and retained boundaries."""
import importlib.util,json,struct,sys
from pathlib import Path
from address_link import image_bytes,sha,relocation_types
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
def module(name,path):
 spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
vmt=module('_group_vmt18',EXP.parent/'save-replay-18/metadata_contract.py')
epoch=module('_group_epoch39',EXP/'epoch.py')
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]

def metadata(c,n,names):
 meta=json.loads((D/'reference/delphi_metadata.json').read_bytes())
 cv,=vmt.vmts(c,'TGroup');cls=next(q for q in meta['classes']if q['name']=='TXGroup');nv=cls['vmt']
 assert nv==0x7af634 and u32(c,cv-40)==u32(n,nv-40)==cls['size']==432
 assert vmt.managed(c,cv,432)==vmt.managed(n,nv,432)==[12,224,344]
 member,=vmt.vmts(c,'TMember');slot=names['C3GroupStreams.NativeMemberClassRef'];native=u32(n,0x7c3160)
 assert slot==member-76 and u32(c,slot)==member and relocation_types(c).get(slot)==3
 assert native==0x7c31ac and native-76==0x7c3160 and relocation_types(n).get(0x7c3160)==3
 cls=next(q for q in meta['classes']if q['vmt']==native)
 assert cls['name']=='TXGameObject'and u32(c,member-40)==376 and u32(n,native-40)==cls['size']==440
 assert vmt.managed(n,native,440)==[296,300,304]
 holder=names['C3GroupGlobals.ImportClock'];glob=names['C3GroupGlobals.Clock']
 assert relocation_types(c).get(holder)==3 and u32(c,holder)==glob
 sec=c.get_section_by_rva(glob-c.OPTIONAL_HEADER.ImageBase)
 assert sec.Name.rstrip(bytes([0]))==b'BSS'and sec.SizeOfRawData==0 and sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000
 assert sec.VirtualAddress<=glob-c.OPTIONAL_HEADER.ImageBase and glob-c.OPTIONAL_HEADER.ImageBase+4<=sec.VirtualAddress+sec.Misc_VirtualSize
 assert relocation_types(n).get(0x8fc414)==3
 native_cell=u32(n,0x8fc414);sec=n.get_section_by_rva(native_cell-n.OPTIONAL_HEADER.ImageBase)
 assert sec is not None and sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000
 assert image_bytes(n,native_cell,4)==bytes(4)
 return {'group':{'compiled_vmt':cv,'native_vmt':nv,'size':432,'managed_strings':[12,224,344],'source_VMT_installed':False},'member':{'compiled_vmt':member,'compiled_prefix_size':376,'native_class':cls['name'],'native_full_size':440,'native_managed_strings':[296,300,304],'compiled_class_slot':slot,'native_class_slot':0x7c3160,'native_vmt':native,'contract':'Borrowed prefix only; never allocate, copy or free an engine object as this source class. The is-test binds the original full native class reference.'},'clock':{'compiled_import_holder':holder,'compiled_mutable_cell':glob,'native_import_holder':0x8fc414,'native_mutable_cell':native_cell,'native_initial_cell_hex':image_bytes(n,native_cell,4).hex(),'contract':'Import holder points to a mutable four-byte clock pointer cell, not directly to a clock heap object. CPU clock stand-in is owned by the fixture; native clock lifetime is retained.'},'source_credit':False}

def runtime_spans(c,n,names,entries,rows):
 sys.path.insert(0,str(D/'experiments/save-replay-01'))
 from runtime_identity import normalized
 used={x['compiled_target']for row in rows for x in row['patches']};catalog=json.loads((D/'reference/library_matches.json').read_bytes())
 from rtl_catalog import canonical
 native={canonical(x['symbol']):int(x['address'],16)for x in catalog['matches']+catalog['identities']}
 native[canonical('System.@HandleFinally')]=0x404d1c
 result=[]
 for name,at in sorted(names.items()):
  if at not in used or not name.startswith('System.@'):continue
  va=native[canonical(name)];upper=min(q['address']for q in entries if q['segment']==1 and q['address']>at)
  code=image_bytes(c,at,upper-at);raw=image_bytes(n,va,len(code));assert normalized(c,code,at)==normalized(n,raw,va),name
  result.append({'symbol':name,'compiled_va':at,'native_va':va,'size':len(code),'compiled_sha256':sha(code),'native_sha256':sha(raw),'source_credit':False})
 assert any(q['symbol']=='System.@HandleFinally'for q in result)
 assert any(q['symbol']=='System.@IsClass'for q in result)
 return result

def preimages(n,index,rows,names,bindings,spans):
 used={x['compiled_target']for row in rows for x in row['patches']};accepted={x['va']for x in epoch.historical('recovery/accepted.json')['functions']}
 bytarget={}
 for name,at in sorted(names.items()):
  if at in used and at in bindings:bytarget.setdefault(bindings[at],[]).append(name)
 result=[]
 for va,aliases in sorted(bytarget.items()):
  if va in [0x7b0598,0x7b0e38]:continue
  chunks=index['ranges'].get(str(va),{}).get('chunks')
  if va in {s['native_va']for s in spans}:
   span=next(s for s in spans if s['native_va']==va);result.append({'va':va,'symbols':aliases,'kind':'complete_verified_stock_runtime_span','width':span['size'],'sha256':span['native_sha256'],'source_credit':False})
  elif chunks:
   result.append({'va':va,'symbols':aliases,'kind':'previous_accepted_source'if va in accepted else'retained_native_index_inventory','chunks':chunks,'indexed_bytes':sum(x['end']-x['start']for x in chunks),'sha256':sha(b''.join(image_bytes(n,x['start'],x['end']-x['start'])for x in chunks)),'source_credit':False})
  else:
   assert va in [0x7c3160,0x8fc414],(hex(va),aliases)
   result.append({'va':va,'symbols':aliases,'kind':'original_native_data_slot','width':4,'sha256':sha(image_bytes(n,va,4)),'source_credit':False})
 return result
