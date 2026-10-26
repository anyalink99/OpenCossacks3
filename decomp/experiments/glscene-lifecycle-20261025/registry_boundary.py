"""Identify the texture-class registry via independent named-class writers."""
import collections,json,re,struct
from address_link import LinkFailure,address_fields,decode,image_bytes,prove_body,sha
from graph_link import bounded_body,code_symbols
from library_batch import map_entries
from constructor_bounds import constructor_body,runtime_pairs

def named_bss(text,pe,name):
 rows=[r for r in map_entries(text,pe)if r['symbol']==name and r['segment']==2]
 if len(rows)!=1:return None
 at=rows[0]['address'];s=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase)
 if not s or s.Name.rstrip(b'\0')!=b'BSS'or s.SizeOfRawData!=0 or at+4>pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress+s.Misc_VirtualSize:return None
 return at

def registry_boundary(compiled,cell,native,target,text,index,root,class_cell):
 if cell!=named_bss(text,compiled,'GLTexture.vGLTextureImageClasses'):return None
 section=native.get_section_by_rva(target-native.OPTIONAL_HEADER.ImageBase)
 if not section or section.Name.rstrip(b'\0')!=b'BSS'or section.SizeOfRawData!=0 or target+4>native.OPTIONAL_HEADER.ImageBase+section.VirtualAddress+section.Misc_VirtualSize:return None
 meta=json.loads((root/'reference/delphi_metadata.json').read_bytes())
 if meta['input_sha256']!=sha(native.__data__):raise LinkFailure('registry_metadata_target_changed')
 calls=collections.defaultdict(list)
 for c in meta['classes']:
  if c.get('unit')!='OSWTexture'or not c['name'].endswith('Image')or c['name']=='TOSWTextureImage':continue
  pattern=b'\xa1'+struct.pack('<I',c['vmt']-76)
  for s in native.sections:
   if not s.Characteristics&0x20:continue
   raw=s.get_data();off=raw.find(pattern)
   while off>=0:
    if raw[off+5:off+6]==b'\xe8':
     at=native.OPTIONAL_HEADER.ImageBase+s.VirtualAddress+off;dest=at+10+struct.unpack('<i',raw[off+6:off+10])[0]
     calls[dest].append({'class':c['name'],'vmt':c['vmt'],'call_site':at+5})
    off=raw.find(pattern,off+1)
 syms=code_symbols(text,compiled,'GLTexture',allow_methods=True);at=next(at for at,s in syms.items()if s['name']=='RegisterGLTextureImageClass');code,_=bounded_body(compiled,at,syms[at]['upper_bound'],profile='recovery')
 source_fields=address_fields(decode(code,at),at,compiled);mapped={r['address']:r['symbol']for r in map_entries(text,compiled)if r['segment']==1};pairs=runtime_pairs(text,compiled,native,root);found=[]
 for dest,callers in calls.items():
  if len({c['class']for c in callers})<2:continue
  try:
   upper=min(int(x)for x in index['ranges']if int(x)>dest);original,_=bounded_body(native,dest,upper,profile='recovery');native_fields=address_fields(decode(original,dest),dest,native)
   if len(source_fields)!=len(native_fields):continue
   bindings={at:dest,cell:target};dependencies=[]
   for left,right in zip(source_fields,native_fields):
    is_call=any(ins.mnemonic=='call'and ins.address-at+ins.imm_offset==left.offset for ins in decode(code,at))
    if left.relative and is_call:
     symbol=mapped.get(left.target)
     if symbol not in ('System.TObject.Create','Classes.TList.Add'):raise LinkFailure('registry_unexpected_writer_callee')
     unit=symbol.split('.')[0];owners=code_symbols(text,compiled,unit,allow_methods=True);u=min(int(x)for x in index['ranges']if int(x)>right.target)
     if symbol=='System.TObject.Create':
      a,_=constructor_body(compiled,left.target,owners[left.target]['upper_bound'],tuple(pairs[n][0]for n in ('System.@ClassCreate','System.@AfterConstruction')))
      b,_=constructor_body(native,right.target,u,tuple(pairs[n][1]for n in ('System.@ClassCreate','System.@AfterConstruction')))
      sub={x:y for x,y in pairs.values()}
     else:
      a,_=bounded_body(compiled,left.target,owners[left.target]['upper_bound'],profile='recovery');b,_=bounded_body(native,right.target,u,profile='recovery');sub={}
     sub[left.target]=right.target;patches=prove_body(a,left.target,compiled,b,right.target,native,sub)
     dependencies.append({'symbol':symbol,'compiled_va':left.target,'native_va':right.target,'size':len(a),'compiled_sha256':sha(a),'native_sha256':sha(b),'patches':patches,'source_credit':False});bindings[left.target]=right.target
    elif left.kind in('image_immediate','image_memory')and left.target!=cell:
     identity=class_cell(compiled,left.target,native,right.target)
     if not identity or identity['compiled_class']['name']!='TList':raise LinkFailure('registry_writer_list_class_identity')
     dependencies.append(identity);bindings[left.target]=right.target
   patches=prove_body(code,at,compiled,original,dest,native,bindings)
   found.append({'kind':'native_texture_class_registry','symbol':'GLTexture.vGLTextureImageClasses','type':'TList reference, Win32 pointer, 4 bytes','compiled_storage':cell,'native_storage':target,'native_zero_fill_section':'BSS','registration_writer':{'compiled_va':at,'native_va':dest,'size':len(code),'compiled_sha256':sha(code),'native_sha256':sha(original),'patches':patches,'source_credit':False},'independent_named_image_registrations':callers,'writer_dependencies':dependencies,'ownership':'Original engine registry storage and original Register function retained. Named native texture classes independently anchor writer identity. No helper source credit.'})
  except (ValueError,KeyError,StopIteration):continue
 return found[0]if len(found)==1 else None
