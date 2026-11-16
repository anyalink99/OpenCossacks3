"""Independent native data ownership anchors; no data or startup source credit."""
import re,bisect
from pathlib import Path
from address_link import image_bytes,relocation_types,sha
from graph_link import bounded_body


def pin(c,n,names,index,prior,entries,txt):
 root=Path(__file__).resolve().parents[3];d=root/'decomp';exp=Path(__file__).resolve().parent
 source=(d/'recovered/pascal-fast-sysutils-106/SysUtils.pas').read_text(encoding='latin1')
 controls=(d/'recovered/pascal-vcl-121/Controls.pas').read_text(encoding='latin1')
 comctrls=(d/'recovered/pascal-vcl-121/ComCtrls.pas').read_text(encoding='latin1')
 forms=(d/'recovered/pascal-vcl-121/Forms.pas').read_text(encoding='latin1')
 idr=(exp/'native-idr-evidence.map').read_text();cr,nr=relocation_types(c),relocation_types(n);bindings={};terms=[];spans=[]
 def cells(pe,value):
  return [at for at,k in relocation_types(pe).items()if k==3 and not pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000 and int.from_bytes(image_bytes(pe,at,4),'little')==value]
 def variable(ca,na,width,symbol,evidence):
  assert ca==names[symbol]
  for pe,at in [(c,ca),(n,na)]:
   sec=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase);offset=at-pe.OPTIONAL_HEADER.ImageBase-sec.VirtualAddress
   assert sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000 and 0<=offset and offset+width<=sec.Misc_VirtualSize
   if offset<sec.SizeOfRawData:assert image_bytes(pe,at,width)==bytes(width)
  bindings[ca]=na;cc,nc=cells(c,ca),cells(n,na);assert len(cc)<=1 and len(nc)<=1
  if cc:assert len(nc)==1;bindings[cc[0]]=nc[0]
  terms.append(dict(kind='retained_native_owned_variable',symbol=symbol,width=width,compiled_va=ca,native_va=na,compiled_cells=cc,native_cells=nc,source_credit=0,source_data_installed=False,evidence=evidence))
 # ANSI OSVERSIONINFO148 bytes and exact Win32 GetVersionExA fields independently
 # identify the three initial version stores; no candidate caller operands bind them.
 assert re.search(r'SysUtils\.InitPlatformId_004115E4\b',idr,re.I)
 assert 'OSVersionInfo.dwOSVersionInfoSize := SizeOf(OSVersionInfo);' in source and 'if GetVersionEx(OSVersionInfo) then' in source
 for assignment in ['Win32Platform := dwPlatformId;','Win32MajorVersion := dwMajorVersion;','Win32MinorVersion := dwMinorVersion;']:assert assignment in source
 co,no=names['SysUtils.InitPlatformId'],0x4115e4;starts=sorted({q['address']for q in entries if q['segment']==1});cu=starts[bisect.bisect_right(starts,co)];nu=max(q['end']for q in index['ranges'][str(no)]['chunks'])
 code,cg=prior.managed.bounded(c,co,cu,names['System.@HandleFinally']);raw,ng=prior.managed.bounded(n,no,nu,0x404d1c)
 for pe,at,data,rs in [(c,co,code,cr),(n,no,raw,nr)]:
  assert data[:14]==bytes.fromhex('81c46cffffffc704249400000054') and data[14]==0xe8
  target=at+19+int.from_bytes(data[15:19],'little',signed=True);thunk=image_bytes(pe,target,6);assert thunk[:2]==b'\xff\x25' and rs.get(target+2)==3
  assert prior.imports(pe)[int.from_bytes(thunk[2:],'little')]==('kernel32.dll','GetVersionExA')
  assert data[19:23]==bytes.fromhex('85c07450')
 for at,field,symbol in [(23,16,'SysUtils.Win32Platform'),(32,4,'SysUtils.Win32MajorVersion'),(41,8,'SysUtils.Win32MinorVersion')]:
  for owner,data,rs in [(co,code,cr),(no,raw,nr)]:assert data[at:at+5]==bytes.fromhex('8b4424')+bytes([field,0xa3]) and rs.get(owner+at+5)==3
  ca,na=int.from_bytes(code[at+5:at+9],'little'),int.from_bytes(raw[at+5:at+9],'little')
  variable(ca,na,4,symbol,dict(owner='SysUtils.InitPlatformId',native_owner=no,native_size=len(raw),native_sha256=sha(raw),native_cfg=ng,native_bytes=raw.hex(),compiled_owner=co,GetVersionEx_record_size=148,field_offset=field))
 # Unique original Controls initializer GetVersion/low-byte comparison/store chain.
 assert 'NewStyleControls := Lo(GetVersion) >= 4;' in controls and re.search(r'NewStyleControls:\s*Boolean;',controls)
 assert re.search(r'Controls.Initialization_00497390\b',idr)
 pattern=re.compile(rb'\xe8(.{4})\x25\xff\x00\x00\x00\x66\x83\xf8\x04\x0f\x93\x05(.{4})\xe8(.{4})',re.S)
 def anchor(pe,initcontrols):
  hits=[];rs=relocation_types(pe)
  for sec in pe.sections:
   if not sec.Characteristics&0x20000000:continue
   for m in pattern.finditer(sec.get_data()):
    at=pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress+m.start();target=at+5+int.from_bytes(m[1],'little',signed=True);following=at+26+int.from_bytes(m[3],'little',signed=True)
    if following!=initcontrols:continue
    thunk=image_bytes(pe,target,6);assert thunk[:2]==b'\xff\x25'and rs.get(target+2)==3 and rs.get(at+17)==3
    assert prior.imports(pe)[int.from_bytes(thunk[2:],'little')]==('kernel32.dll','GetVersion')
    hits.append((at,int.from_bytes(m[2],'little'),m[0].hex()))
  assert len(hits)==1;return hits[0]
 ca,cv,ch=anchor(c,names['Controls.InitControls']);na,nv,nh=anchor(n,0x497140);assert 0x497390<=na<0x497416
 variable(cv,nv,1,'Controls.NewStyleControls',dict(native_initializer=0x497390,native_store_sequence=na,native_bytes=nh,compiled_sequence=ca,compiled_bytes=ch,API='kernel32.dll.GetVersion',expression='Lo(GetVersion)>=4'))
 # Complete typed constant; native uniqueness proves the complete value, not a slice.
 assert re.search(r'TToolButtonStyle\s*=\s*\(tbsButton, tbsCheck, tbsDropDown, tbsSeparator, tbsDivider\);',comctrls)
 assert re.search(r'ButtonStyles:\s*array\[TToolButtonStyle\] of Word\s*=\s*\(TBSTYLE_BUTTON, TBSTYLE_CHECK,\s*TBSTYLE_DROPDOWN, TBSTYLE_SEP, TBSTYLE_SEP\);',comctrls)
 expected=b''.join(x.to_bytes(2,'little')for x in [0,2,8,1,1]);candidates=[q['address']for q in entries if q['symbol']=='ComCtrls.ButtonStyles'and image_bytes(c,q['address'],10)==expected];assert len(candidates)==1;ca=candidates[0];hits=[]
 for sec in n.sections:
  data=sec.get_data();pos=data.find(expected)
  while pos>=0:hits.append(n.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress+pos);pos=data.find(expected,pos+1)
 assert len(hits)==1;na=hits[0]
 for pe,at in [(c,ca),(n,na)]:
  assert not pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000
  assert not any(at<=a<at+10 for a in relocation_types(pe))
 spans.append(dict(rebuilt=ca,native=na,size=10));terms.append(dict(kind='unique_complete_typed_constant',symbol='ComCtrls.ButtonStyles',type='array[TToolButtonStyle] of Word',size=10,compiled_va=ca,native_va=na,bytes=expected.hex(),source_credit=0,source_data_installed=False))
 # Named record RTTI is compiler-generated from the full original THintInfo type.
 # All64 record bytes and sole managed string at offset56 retain native ownership.
 assert re.search(r'THintInfo\s*=\s*record[\s\S]*?HintStr: string;\s*HintData: Pointer;\s*end;',forms)
 signature=b'\x0e\x09THintInfo'+(64).to_bytes(4,'little')+(1).to_bytes(4,'little')
 def descriptor(pe):
  rs=relocation_types(pe);hits=[]
  for sec in pe.sections:
   data=sec.get_data();pos=data.find(signature)
   while pos>=0:
    body=pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress+pos;cell=body-4
    if rs.get(cell)==3 and prior.ptr(pe,cell)==body:
     assert rs.get(cell+23)==3 and prior.ptr(pe,cell+27)==56
     field=prior.ptr(pe,cell+23);assert rs.get(field)==3;typ=prior.ptr(pe,field)
     assert image_bytes(pe,typ,8)==b'\x0a\x06String'
     hits.append((cell,body,field,typ))
    pos=data.find(signature,pos+1)
  assert len(hits)==1;return hits[0]
 cc,ct,cf,cfinfo=descriptor(c);nc,nt,nf,nfinfo=descriptor(n);bindings[cc]=nc;bindings[ct]=nt
 terms.append(dict(kind='complete_named_record_RTTI',name='THintInfo',kind_ordinal=14,record_size=64,managed_fields=[dict(offset=56,type='String (Delphi7 AnsiString)',kind_ordinal=10,compiled_type_cell=cf,native_type_cell=nf)],compiled_cell=cc,native_cell=nc,descriptor_size=31,compiled_bytes=image_bytes(c,cc,31).hex(),native_bytes=image_bytes(n,nc,31).hex(),source_credit=0,source_data_installed=False))
 return bindings,terms,spans
