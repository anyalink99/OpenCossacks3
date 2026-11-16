"""Original named MultiMon initializer identifies retained dynamic API variables."""
import re,bisect
from address_link import image_bytes,relocation_types,sha


def pin(c,n,names,index,prior,entries,source,idr):
 body=source.split('procedure InitMultiMonStubs;')[1].split('initialization')[0]
 records=re.findall(r'@(\w+)\s*:=\s*@(\w+)\s*;',body)
 assert len(records)==8 and 'User32Dll := GetModuleHandle(sUser32);'in body
 assert re.search(r'MultiMon.InitMultiMonStubs_00439E74\b',idr)
 assert re.search(r'MultiMon.Finalization_00439EE0\b',idr)
 native_callbacks={}
 for variable,callback in records:
  hits={int(x,16)for x in re.findall(r'MultiMon\.'+re.escape(callback)+r'_([0-9A-Fa-f]{8})\b',idr)}
  assert len(hits)==1;native_callbacks[callback]=hits.pop()
  # These are retained callback identities, not installed code intervals. Seven
  # named indirect-only entries are absent from the fixed direct-call index.
  sec=n.get_section_by_rva(native_callbacks[callback]-n.OPTIONAL_HEADER.ImageBase)
  assert sec is not None and sec.Characteristics&0x20000000
 starts=sorted({q['address']for q in entries if q['segment']==1});nst=sorted(map(int,index['ranges']));owners=[]
 def word(raw,k):return int.from_bytes(raw[k:k+4],'little')
 def zero(pe,at):
  sec=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase);off=at-pe.OPTIONAL_HEADER.ImageBase-sec.VirtualAddress
  assert at%4==0 and sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000 and 0<=off and off+4<=sec.Misc_VirtualSize
  if off<sec.SizeOfRawData:assert image_bytes(pe,at,4)==bytes(4)
 for pe,at,handler,compiled in [(c,names['MultiMon.InitMultiMonStubs'],names['System.@HandleFinally'],True),(n,0x439e74,0x404d1c,False)]:
  up=starts[bisect.bisect_right(starts,at)]if compiled else 0x439ee0
  raw,graph=prior.managed.bounded(pe,at,up,handler);rs=relocation_types(pe)
  assert len(raw)==96 and raw[0]==0x68 and raw[5]==0xe8 and raw[10]==0xa3 and raw[-1]==0xc3
  assert rs.get(at+1)==rs.get(at+11)==3
  literal=word(raw,1);assert image_bytes(pe,literal,11)==b'USER32.DLL\0'
  api=at+10+int.from_bytes(raw[6:10],'little',signed=True);thunk=image_bytes(pe,api,6)
  assert thunk[:2]==b'\xff\x25'and rs.get(api+2)==3
  assert prior.imports(pe)[word(thunk,2)]==('kernel32.dll','GetModuleHandleA')
  slots={'MultiMon.User32Dll':word(raw,11)};callbacks=[]
  for i,(variable,callback)in enumerate(records):
   k=15+10*i;assert raw[k:k+2]==b'\xc7\x05'and rs.get(at+k+2)==rs.get(at+k+6)==3
   target=word(raw,k+6);assert target==(names['MultiMon.'+callback]if compiled else native_callbacks[callback])
   slots['MultiMon.'+variable]=word(raw,k+2);callbacks.append(dict(variable=variable,callback=callback,target=target,native_indexed=str(native_callbacks[callback])in index['ranges'],code_binding_added=False))
  assert len(set(slots.values()))==9
  for symbol,cell in slots.items():
   zero(pe,cell)
   if compiled:assert names[symbol]==cell
  owners.append(dict(at=at,raw=raw,graph=graph,slots=slots,literal=literal,callbacks=callbacks))
 left,right=owners;bindings={left['literal']:right['literal']};terms=[]
 def cells(pe,value):
  return [at for at,k in relocation_types(pe).items()if k==3 and not pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000 and word(image_bytes(pe,at,4),0)==value]
 for symbol,ca in left['slots'].items():
  na=right['slots'][symbol];bindings[ca]=na;cc,nc=cells(c,ca),cells(n,na)
  if cc:assert len(cc)==len(nc)==1;bindings[cc[0]]=nc[0]
  terms.append(dict(kind='named_MultiMon_initializer_owned_API_variable',symbol=symbol,compiled_va=ca,native_va=na,width=4,compiled_import_cells=cc,native_import_cells=nc,storage_retained=True,source_credit=0))
 terms.append(dict(kind='independently_named_complete_MultiMon_initializer',compiled_va=left['at'],native_va=right['at'],size=96,native_bytes=right['raw'].hex(),native_sha256=sha(right['raw']),compiled_cfg=left['graph'],native_cfg=right['graph'],native_callback_identities=right['callbacks'],source_assignment_order=records,source_credit=0))
 return bindings,terms
