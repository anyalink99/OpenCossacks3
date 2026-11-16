"""Retained TSysLocale record identified by its unique locale initialization chain."""
import re,dataclasses
from address_link import image_bytes,relocation_types,sha
from graph_link import bounded_body

def pin(c,n,names,index,prior,source,idr):
 assert re.search(r'sysutils\.InitSysLocale_00411F14\b',idr,re.I)
 assert re.search(r'TSysLocale\s*=\s*packed record\s+DefaultLCID: Integer;\s+PriLangID: Integer;\s+SubLangID: Integer;\s+FarEast: Boolean;\s+MiddleEast: Boolean;\s+end;',source)
 assert 'SysLocale.DefaultLCID := $0409;'in source and 'SysLocale.PriLangID := LANG_ENGLISH;'in source and 'SysLocale.SubLangID := SUBLANG_ENGLISH_US;'in source
 pattern=re.compile(rb'\xc7\x05(.{4})\x09\x04\x00\x00\xc7\x05(.{4})\x09\x00\x00\x00\xc7\x05(.{4})\x01\x00\x00\x00\xe8(.{4})',re.S)
 def anchor(pe):
  matches=[];rs=relocation_types(pe)
  for sec in pe.sections:
   if not sec.Characteristics&0x20000000:continue
   for m in pattern.finditer(sec.get_data()):
    at=pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress+m.start();base=int.from_bytes(m[1],'little')
    if [int.from_bytes(m[i],'little')for i in (1,2,3)]!=[base,base+4,base+8]:continue
    assert all(rs.get(at+k)==3 for k in (2,12,22))
    target=at+35+int.from_bytes(m[4],'little',signed=True);thunk=image_bytes(pe,target,6)
    assert thunk[:2]==b'\xff\x25'and rs.get(target+2)==3
    identity=prior.imports(pe)[int.from_bytes(thunk[2:],'little')]
    assert identity==('kernel32.dll','GetThreadLocale')
    matches.append((at,base,target))
  assert len(matches)==1;return matches[0]
 ca,cv,cc=anchor(c);na,nv,nc=anchor(n);assert cv==names['SysUtils.SysLocale']
 no=0x411f14;co=names['SysUtils.InitSysLocale']
 nu=max(q['end']for q in index['ranges'][str(no)]['chunks'])
 native,ng=bounded_body(n,no,nu,profile='recovery')
 # The compiled named initializer also owns the unique three-field write chain.
 assert co<=ca<co+512 and no<=na<no+len(native)
 for pe,at in[(c,cv),(n,nv)]:
  sec=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase);rel=at-pe.OPTIONAL_HEADER.ImageBase-sec.VirtualAddress
  assert sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000 and 0<=rel and rel+14<=sec.Misc_VirtualSize
  if rel<sec.SizeOfRawData:assert image_bytes(pe,at,14)==bytes(14)
 def cells(pe,value):
  return [at for at,k in relocation_types(pe).items()if k==3 and not pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000 and int.from_bytes(image_bytes(pe,at,4),'little')==value]
 ci,ni=cells(c,cv),cells(n,nv);assert len(ci)==len(ni)==1
 return {cv:nv,ci[0]:ni[0]},[dict(kind='retained_native_initialized_TSysLocale',symbol='SysUtils.SysLocale',type='packed TSysLocale',size=14,field_offsets=dict(DefaultLCID=0,PriLangID=4,SubLangID=8,FarEast=12,MiddleEast=13),compiled_va=cv,native_va=nv,compiled_cell=ci[0],native_cell=ni[0],native_initializer=no,native_initializer_size=len(native),native_initializer_sha256=sha(native),native_initializer_address_fields=[dataclasses.asdict(q)for q in ng],native_initializer_bytes=native.hex(),default_values=[0x409,9,1],native_initialization_store=na,native_GetThreadLocale=nc,source_credit=0,source_data_installed=False)]
