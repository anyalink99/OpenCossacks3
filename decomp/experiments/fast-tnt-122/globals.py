"""Retained Windows-version storage identified through GetVersionEx and source initialization."""
import re
from pathlib import Path
from address_link import image_bytes,decode,relocation_types,sha

def pin(c,n,names,index,s,D):
 source=(D/'recovered/pascal-fast-sysutils-106/SysUtils.pas').read_text(encoding='latin1')
 for field in ['Win32Platform := dwPlatformId;','Win32MajorVersion := dwMajorVersion;','Win32MinorVersion := dwMinorVersion;']:
  assert field in source,field
 tnt=(D/'recovered/pascal-fast-tnt-112/TntSysUtils.pas').read_text(encoding='latin1')
 assert 'Win32PlatformIsUnicode := (Win32Platform = VER_PLATFORM_WIN32_NT);' in tnt
 assert 'Win32PlatformIsVista := (Win32MajorVersion >= 6);' in tnt
 bindings={};reports=[]
 def writable(pe,at,width):
  sec=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase);offset=at-pe.OPTIONAL_HEADER.ImageBase-sec.VirtualAddress
  assert sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000
  assert 0<=offset and offset+width<=sec.Misc_VirtualSize
 def cells(pe,value):
  return [at for at,k in relocation_types(pe).items()if k==3 and not pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000 and int.from_bytes(image_bytes(pe,at,4),'little')==value]
 def version(pe):
  pat=re.compile(rb'\x81\xc4\x6c\xff\xff\xff\xc7\x04\x24\x94\x00\x00\x00\x54\xe8(.{4})\x85\xc0\x74.\x8b\x44\x24\x10\xa3(.{4})\x8b\x44\x24\x04\xa3(.{4})\x8b\x44\x24\x08\xa3(.{4})',re.S)
  found=[];rs=relocation_types(pe)
  for sec in pe.sections:
   if not sec.Characteristics&0x20000000:continue
   for m in pat.finditer(sec.get_data()):
    at=pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress+m.start();call=at+19+int.from_bytes(m[1],'little',signed=True);thunk=image_bytes(pe,call,6)
    if thunk[:2]!=b'\xff\x25':continue
    if s.imports(pe).get(int.from_bytes(thunk[2:],'little'))!=('kernel32.dll','GetVersionExA'):continue
    assert all(rs.get(at+off)==3 for off in (28,37,46))
    found.append((at,[int.from_bytes(m[i],'little')for i in (2,3,4)],m[0].hex(),call))
  assert len(found)==1,found
  return found[0]
 ca,cv,ch,cc=version(c);na,nv,nh,nc=version(n)
 assert ca==names['SysUtils.InitPlatformId'] and na==0x4115e4
 for symbol,x,y in zip(['Win32Platform','Win32MajorVersion','Win32MinorVersion'],cv,nv):
  assert x==names['SysUtils.'+symbol];writable(c,x,4);writable(n,y,4);bindings[x]=y
  cx,nx=cells(c,x),cells(n,y);assert len(cx)==len(nx)==1;bindings[cx[0]]=nx[0]
  reports.append(dict(kind='retained_OSVERSIONINFO_field_store',symbol='SysUtils.'+symbol,width=4,compiled_va=x,native_va=y,compiled_cell=cx[0],native_cell=nx[0],compiled_anchor=ca,native_anchor=na,compiled_anchor_hex=ch,native_anchor_hex=nh,native_GetVersionExA=nc,source_credit=0,source_data_installed=False))
 def flags(pe,platform,major,minor):
  rs=relocation_types(pe);matches=[]
  # Complete 112-byte source assignment chain, including both XP/2003 conditions.
  pat=re.compile(rb'\xa1(.{4})\x83\x38\x02\x0f\x94\x05(.{4})\xa1(.{4})\x83\x38\x05\x75\x0a\xa1(.{4})\x83\x38\x01\x7d\x0e\xa1(.{4})\x83\x38\x05\x7f\x04\x33\xc0\xeb\x02\xb0\x01\xa2(.{4})\xa1(.{4})\x83\x38\x05\x75\x0a\xa1(.{4})\x83\x38\x02\x7d\x0e\xa1(.{4})\x83\x38\x05\x7f\x04\x33\xc0\xeb\x02\xb0\x01\xa2(.{4})\xa1(.{4})\x83\x38\x06\x0f\x9d\x05(.{4})',re.S)
  for sec in pe.sections:
   if not sec.Characteristics&0x20000000:continue
   for m in pat.finditer(sec.get_data()):
    at=pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress+m.start();v=[None]+[int.from_bytes(m[i],'little')for i in range(1,13)]
    assert all(rs.get(at+m.start(i)-m.start())==3 for i in range(1,13))
    if s.ptr(pe,v[1])!=platform or any(s.ptr(pe,v[i])!=major for i in (3,5,7,9,11)) or any(s.ptr(pe,v[i])!=minor for i in (4,8)):continue
    dest=[v[i]for i in (2,6,10,12)];assert dest==list(range(dest[0],dest[0]+4));matches.append((at,dest,m[0].hex()))
  assert len(matches)==1,matches
  return matches[0]
 ca,cv,ch=flags(c,*cv);na,nv,nh=flags(n,*nv)
 owner=0x8e56f4;upper=0x8e59f8
 idr=(Path(__file__).resolve().parent/'native-idr-evidence.map').read_text()
 assert '_Unit455.Initialization_008E56F4' in idr and '_008E59F8' in idr
 raw,graph=s.managed.bounded(n,owner,upper,0x404d1c)
 assert owner<=na and na+len(bytes.fromhex(nh))<=owner+len(raw)
 for symbol,x,y in zip(['Win32PlatformIsUnicode','Win32PlatformIsXP','Win32PlatformIs2003','Win32PlatformIsVista'],cv,nv):
  assert x==names['TntSysUtils.'+symbol];writable(c,x,1);writable(n,y,1);bindings[x]=y
  cx,nx=cells(c,x),cells(n,y)
  if cx:assert len(cx)==len(nx)==1;bindings[cx[0]]=nx[0]
  reports.append(dict(kind='retained_source_initialized_version_flag',symbol='TntSysUtils.'+symbol,width=1,compiled_va=x,native_va=y,compiled_cells=cx,native_cells=nx,compiled_assignment_chain=ca,native_assignment_chain=na,compiled_chain_hex=ch,native_chain_hex=nh,native_initializer=owner,native_initializer_size=len(raw),native_initializer_hex=raw.hex(),native_initializer_graph=graph,native_initializer_sha256=sha(raw),source_credit=0,source_data_installed=False))
 return bindings,reports
