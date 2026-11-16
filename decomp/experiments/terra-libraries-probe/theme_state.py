"""Named original UxTheme loader-owned globals and complete typed theme table.
Data identities only: function proof/CFG/ABI/replay checkers remain unchanged.
"""
from pathlib import Path
import re,bisect
from address_link import image_bytes,relocation_types,sha,decode


def pin(c,n,names,index,prior,entries,source,theme_source,idr):
 records=re.findall(r"(\w+) := GetProcAddress\(ThemeLibrary, '([^']+)'\);",source)
 assert len(records)==47 and len({x for x,y in records})==47
 assert 'ThemeLibrary: THandle;'in source and 'ReferenceCount: Integer;'in source and 'Lock: TCriticalSection;'in source
 assert re.search(r'InitThemeLibrary_0043C90C\b',idr)and re.search(r'FreeThemeLibrary_0043C74C\b',idr)
 starts=sorted({q['address']for q in entries if q['segment']==1});nst=sorted(map(int,index['ranges']));bindings={};terms=[];spans=[]
 def u32(raw,k):return int.from_bytes(raw[k:k+4],'little')
 def reltarget(raw,at,k):return at+k+5+int.from_bytes(raw[k+1:k+5],'little',signed=True)
 def zero_cell(pe,at):
  sec=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase);off=at-pe.OPTIONAL_HEADER.ImageBase-sec.VirtualAddress
  assert at%4==0 and sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000 and 0<=off and off+4<=sec.Misc_VirtualSize
  if off<sec.SizeOfRawData:assert image_bytes(pe,at,4)==bytes(4)
 def winapi(pe,at,name):
  raw=image_bytes(pe,at,6);assert raw[:2]==b'\xff\x25'and relocation_types(pe).get(at+2)==3
  assert prior.imports(pe)[u32(raw,2)]==('kernel32.dll',name)
 def literal(pe,at,text):
  raw=text.encode('ascii')+b'\0';assert image_bytes(pe,at,len(raw))==raw
  assert not pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x80000000
  return raw
 owners=[]
 for pe,at,handler,is_compiled in [(c,names['UxTheme.InitThemeLibrary'],names['System.@HandleFinally'],True),(n,0x43c90c,0x404d1c,False)]:
  upper=starts[bisect.bisect_right(starts,at)]if is_compiled else nst[bisect.bisect_right(nst,at)]
  raw,graph=prior.managed.bounded(pe,at,upper,handler);rs=relocation_types(pe)
  assert len(raw)==961 and raw[:6]==bytes.fromhex('558bec5153bb')and raw[10]==0xa1 and raw[15]==0xe8
  lib,lock,ref=u32(raw,6),u32(raw,11),u32(raw,36)
  assert raw[34:36]==b'\xff\x05'and raw[40:49]==bytes.fromhex('833b000f8563030000')and raw[49]==0x68
  assert raw[54]==0xe8 and raw[59:70]==bytes.fromhex('8903833b000f864e030000')
  assert all(rs.get(at+k)==3 for k in [6,11,36,50])
  assert len({lib,lock,ref})==3
  for cell in [lib,lock,ref]:zero_cell(pe,cell)
  dll=u32(raw,50);literal(pe,dll,'uxtheme.dll');winapi(pe,reltarget(raw,at,54),'LoadLibraryA')
  slots=[];literals=[];lookup=None
  for i,(symbol,export)in enumerate(records):
   k=70+18*i;block=raw[k:k+18]
   assert block[0]==0x68 and block[5:9]==bytes.fromhex('8b0350e8')and block[13]==0xa3
   string=u32(block,1);cell=u32(block,14);assert rs.get(at+k+1)==rs.get(at+k+14)==3
   literal(pe,string,export);zero_cell(pe,cell);target=reltarget(raw,at,k+8);winapi(pe,target,'GetProcAddress')
   if lookup is not None:assert lookup==target
   lookup=target;slots.append(cell);literals.append(string)
  assert len(set(slots+[lib,lock,ref]))==50
  assert raw[916:923]==bytes.fromhex('833b000f9745ff')and raw[936]==0xa1 and u32(raw,937)==lock
  free_at=names['UxTheme.FreeThemeLibrary']if is_compiled else 0x43c74c
  free_up=starts[bisect.bisect_right(starts,free_at)]if is_compiled else nst[bisect.bisect_right(nst,free_at)]
  free,fg=prior.managed.bounded(pe,free_at,free_up,handler);assert len(free)==448 and free[3]==0xa1 and u32(free,4)==lock
  assert free[27:29]==b'\x83\x3d'and u32(free,29)==ref and free[36:38]==b'\xff\x0d'and u32(free,38)==ref
  assert free[74]==0xe8;winapi(pe,reltarget(free,free_at,74),'FreeLibrary')
  assert free[79:82]==b'\x33\xc0\xa3'and u32(free,82)==lib
  for i,(symbol,export)in enumerate(records):
   assert re.search(r'\b'+symbol+r' := nil;',source)
   k=86+7*i;assert free[k:k+3]==b'\x33\xc0\xa3'and u32(free,k+3)==slots[i]and rs.get(free_at+k+3)==3
  values={"UxTheme.ThemeLibrary":lib,"UxTheme.ReferenceCount":ref,"UxTheme.Lock":lock}
  values.update({'UxTheme.'+symbol:cell for(symbol,export),cell in zip(records,slots)})
  if is_compiled:assert all(names[symbol]==cell for symbol,cell in values.items())
  owners.append(dict(values=values,literals=[dll]+literals,at=at,raw=raw,graph=graph,free_at=free_at,free=free,free_graph=fg))
 left,right=owners
 # The separately named unit initializer creates the lock's exact class and stores it.
 assert re.search(r'initialization\s+Lock := TCriticalSection.Create;',source)
 assert re.search(r'UxTheme.Initialization_0043D0EC\b',idr)
 cv,nv=prior.class_identity(c,n,'TCriticalSection')
 for pe,at,vmt,lock,create in [(c,names['UxTheme.UxTheme'],cv,left['values']['UxTheme.Lock'],names['SyncObjs.TCriticalSection.Create']),(n,0x43d0ec,nv,right['values']['UxTheme.Lock'],0x43c67c)]:
  raw=image_bytes(pe,at,27);rs=relocation_types(pe)
  assert raw[:2]==bytes.fromhex('832d')and raw[6:12]==bytes.fromhex('017311b201a1')and raw[16]==0xe8 and raw[21]==0xa3 and raw[26]==0xc3
  assert all(rs.get(at+k)==3 for k in [2,12,22])
  cell=u32(raw,12);assert rs.get(cell)==3 and int.from_bytes(image_bytes(pe,cell,4),'little')==vmt
  assert reltarget(raw,at,16)==create and u32(raw,22)==lock
  terms.append(dict(kind='named_uxtheme_lock_initialization',owner=at,complete_bytes=raw.hex(),class_name='TCriticalSection',class_vmt=vmt,constructor=create,lock_cell=lock,source_credit=0))
 for symbol,ca in left['values'].items():
  na=right['values'][symbol];bindings[ca]=na
  terms.append(dict(kind='named_uxtheme_loader_owned_global',symbol=symbol,type='TCriticalSection reference'if symbol.endswith('.Lock')else'4-byte original declared variable',compiled_va=ca,native_va=na,size=4,source_credit=0,storage_retained=True))
 for ca,na,text in zip(left['literals'],right['literals'],['uxtheme.dll']+[export for symbol,export in records]):
  assert literal(c,ca,text)==literal(n,na,text);bindings[ca]=na
 terms.append(dict(kind='independently_named_complete_uxtheme_loader_owner',native_va=right['at'],native_sha256=sha(right['raw']),native_bytes=right['raw'].hex(),native_cfg=right['graph'],compiled_va=left['at'],compiled_cfg=left['graph'],native_free_va=right['free_at'],native_free_sha256=sha(right['free']),native_free_bytes=right['free'].hex(),native_free_cfg=right['free_graph'],lookup_records=[dict(symbol=s,export=x)for s,x in records],source_credit=0))
 # Complete original array of 24 PWideChar entries, each string and relocation checked.
 table=re.search(r'ThemeDataNames:\s*array\[TThemedElement\] of PWideChar\s*=\s*\((.*?)\);',theme_source,re.S)
 assert table;words=re.findall(r"'([^']+)'",table[1]);assert len(words)==24 and len(set(words))==24
 def table_matches(pe,at):
  rs=relocation_types(pe)
  try:
   sec=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase)
   if sec.Characteristics&0x20000000 or at+96>pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress+sec.Misc_VirtualSize:return False
   for i,text in enumerate(words):
    cell=at+4*i
    if rs.get(cell)!=3:return False
    ptr=int.from_bytes(image_bytes(pe,cell,4),'little');expected=(text+'\0').encode('utf-16le')
    if image_bytes(pe,ptr,len(expected))!=expected:return False
   return True
  except (ValueError,AttributeError):return False
 ca=names['Themes.ThemeDataNames'];assert table_matches(c,ca)
 matches=[at for at,k in relocation_types(n).items()if k==3 and table_matches(n,at)];assert len(matches)==1;na=matches[0]
 spans.append(dict(rebuilt=ca,native=na,size=96));terms.append(dict(kind='unique_complete_named_PWideChar_array',symbol='Themes.ThemeDataNames',compiled_va=ca,native_va=na,size=96,strings=words,all_pointer_cells_highlow=True,source_credit=0,storage_retained=True))
 # Unique variable import cells preserve the compiler/native pointer indirection.
 def cells(pe,value):
  return [at for at,k in relocation_types(pe).items()if k==3 and not pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000 and int.from_bytes(image_bytes(pe,at,4),'little')==value]
 for symbol,ca in left['values'].items():
  na=right['values'][symbol];cc,nc=cells(c,ca),cells(n,na)
  if len(cc)==len(nc)==1:
   bindings[cc[0]]=nc[0];terms.append(dict(kind='named_global_unique_import_cell',symbol=symbol,compiled_va=cc[0],native_va=nc[0],compiled_target=ca,native_target=na,source_credit=0))
 return bindings,terms,spans
