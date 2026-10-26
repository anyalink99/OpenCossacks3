"""Narrow semantic identities for unmanaged matrix RTTI and a named GL loader."""
import struct
from address_link import LinkFailure,decode,image_bytes,sha

def ptr(pe,at):return struct.unpack('<I',image_bytes(pe,at,4))[0]
def short(pe,at):
 n=image_bytes(pe,at,1)[0];return image_bytes(pe,at+1,n).decode('ascii'),at+1+n
def matrix_array_type(pe,cell):
 at=ptr(pe,cell)
 if image_bytes(pe,at,1)!=b'\x11':return None
 name,cursor=short(pe,at+1)
 import re
 if not re.fullmatch(r'\.\d+',name):return None
 fields=struct.unpack('<IIiI',image_bytes(pe,cursor,16));unit,end=short(pe,cursor+16)
 if fields!=(64,0,-1,0):return None
 return {'cell':cell,'typeinfo':at,'anonymous_name':name,'unit':unit,'element_size':64,'element_type':0,'variant_type':-1,'element_type2':0,'full_descriptor_sha256':sha(image_bytes(pe,at,end-at))}
def matrix_array_boundary(compiled,cell,native,target):
 try:a=matrix_array_type(compiled,cell);b=matrix_array_type(native,target)
 except (ValueError,UnicodeError,struct.error):return None
 if not a or not b or a['unit']!='GLScene'or b['unit']!='OSWScene':return None
 return {'kind':'unmanaged_matrix_dynamic_array_type_cell','compiled':a,'native':b,'ownership':'Native dynamic array RTTI retained; all four behavior fields checked. Anonymous ordinal and GLScene/OSWScene are names only. Element is a 64-byte unmanaged matrix, not an owning object.'}

def imported_name(pe,target):
 imports={entry.address:(block.dll.decode('ascii').lower(),entry.name.decode('ascii')if entry.name else None)for block in pe.DIRECTORY_ENTRY_IMPORT for entry in block.imports}
 if target in imports:return imports[target]
 try:
  raw=image_bytes(pe,target,6)
  if raw[:2]==b'\xff\x25':return imports.get(struct.unpack('<I',raw[2:])[0])
 except ValueError:pass
 return None
def getproc_wrapper(pe,at):
 try:
  raw=image_bytes(pe,at,7)
  # GLGetProcAddress(PChar) forwards its register argument to Win32 stdcall.
  if raw[0]!=0x50 or raw[1]!=0xe8 or raw[6]!=0xc3:return None
  dest=at+6+struct.unpack('<i',raw[2:6])[0]
  if imported_name(pe,dest)!=('opengl32.dll','wglGetProcAddress'):return None
  return {'address':at,'sha256':sha(raw),'import_thunk':dest,'dll':'opengl32.dll','symbol':'wglGetProcAddress'}
 except (ValueError,struct.error):return None
def gl_loader(pe,slot):
 names=[];base=pe.OPTIONAL_HEADER.ImageBase;needle=b'glActiveTextureARB\0'
 for section in pe.sections:
  raw=section.get_data();off=raw.find(needle)
  while off>=0:names.append(base+section.VirtualAddress+off);off=raw.find(needle,off+1)
 found=[]
 for section in pe.sections:
  if not section.Characteristics&0x20:continue
  raw=section.get_data();start=base+section.VirtualAddress
  for name in names:
   pattern=b'\xb8'+struct.pack('<I',name);off=raw.find(pattern)
   while off>=0:
    data=raw[off:off+15]
    if len(data)==15 and data[5]==0xe8 and data[10:]==b'\xa3'+struct.pack('<I',slot):
     at=start+off;wrapper=at+10+struct.unpack('<i',data[6:10])[0];identity=getproc_wrapper(pe,wrapper)
     if identity:found.append({'assignment':at,'name_literal':name,'slot':slot,'bytes_sha256':sha(data),'wrapper':identity})
    off=raw.find(pattern,off+1)
 return found[0]if len(found)==1 else None
def gl_pointer_boundary(compiled,cell,native,target):
 try:a=gl_loader(compiled,ptr(compiled,cell));b=gl_loader(native,ptr(native,target))
 except (ValueError,struct.error):return None
 if not a or not b:return None
 return {'kind':'named_opengl_procedure_slot','name':'glActiveTextureARB','compiled_cell':cell,'native_cell':target,'abi':'procedure(target: GLenum); stdcall; 32-bit unsigned enum','compiled_loader':a,'native_loader':b,'ownership':'Engine procedure slot populated by its original wglGetProcAddress("glActiveTextureARB") assignment. No slot content or OpenGL context is replaced.'}
