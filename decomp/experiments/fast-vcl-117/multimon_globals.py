"""Typed retained MultiMon function variables, anchored by named initializer and API stubs."""
import re
from address_link import image_bytes,decode,relocation_types,sha

def pin(c,n,names,index,prior,source,idr):
 pairs=[('GetSystemMetrics','_GetSystemMetrics'),('MonitorFromWindow','xMonitorFromWindow'),('MonitorFromRect','xMonitorFromRect'),('MonitorFromPoint','xMonitorFromPoint'),('GetMonitorInfo','xGetMonitorInfo'),('GetMonitorInfoA','xGetMonitorInfoA'),('GetMonitorInfoW','xGetMonitorInfoW'),('EnumDisplayMonitors','xEnumDisplayMonitors')]
 def address(name):
  hits=re.findall(r'^ 0001:[0-9A-Fa-f]{8} MultiMon\.'+re.escape(name)+r'_([0-9A-Fa-f]{8})$',idr,re.M);assert len(hits)==1,name;return int(hits[0],16)
 def native_upper(va):
  if str(va)not in index['ranges']:
   starts=sorted(int(x,16)for x in re.findall(r'^ 0001:[0-9A-Fa-f]{8} MultiMon\..*_([0-9A-Fa-f]{8})$',idr,re.M));assert va in starts;return next(x for x in starts if x>va)
  try:return prior.native_bounds.upper(n,va,index,0x404d1c)
  except ValueError:return max(q['end']for q in index['ranges'][str(va)]['chunks'])
 nr,cr=relocation_types(n),relocation_types(c);entry=address('InitMultiMonStubs');ce=names['MultiMon.InitMultiMonStubs'];nu=native_upper(entry);raw,ng=prior.managed.bounded(n,entry,nu,0x404d1c);code,cg=prior.managed.bounded(c,ce,ce+len(raw),names['System.@HandleFinally']);ni,ci=list(decode(raw,entry)),list(decode(code,ce));assert len(ni)==len(ci)==12 and len(raw)==len(code)==96
 bindings={};report=[]
 def storage(symbol,na,width,kind):
  ca=names['MultiMon.'+symbol]
  for pe,at in[(c,ca),(n,na)]:
   sec=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase);assert sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000
   off=at-pe.OPTIONAL_HEADER.ImageBase-sec.VirtualAddress;assert off+width<=sec.Misc_VirtualSize
   if off<sec.SizeOfRawData:assert image_bytes(pe,at,width)==b'\0'*width
  bindings[ca]=na
  def cells(pe,rs,va):return [a for a,k in rs.items()if k==3 and not pe.get_section_by_rva(a-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000 and int.from_bytes(image_bytes(pe,a,4),'little')==va]
  cc,nc=cells(c,cr,ca),cells(n,nr,na)
  if cc:assert len(cc)==len(nc)==1;bindings[cc[0]]=nc[0]
  report.append(dict(symbol='MultiMon.'+symbol,kind=kind,width=width,compiled_va=ca,native_va=na,compiled_cells=cc,native_cells=nc,source_data_installed=False,source_credit=0))
 # Independently imported GetModuleHandleA of the complete literal USER32.DLL owns User32Dll.
 imports_c,imports_n=prior.imports(c),prior.imports(n)
 for pe,seq,imports,rs in[(c,ci,imports_c,cr),(n,ni,imports_n,nr)]:
  assert seq[0].bytes[0]==0x68 and seq[1].bytes[0]==0xe8 and seq[2].bytes[0]==0xa3 and seq[-1].bytes==b'\xc3'
  lit=seq[0].operands[0].imm;assert image_bytes(pe,lit,11)==b'USER32.DLL\0'and rs.get(seq[0].address+1)==3
  target=seq[1].operands[0].imm;thunk=image_bytes(pe,target,6);assert thunk[:2]==b'\xff\x25'and rs.get(target+2)==3
  assert imports[int.from_bytes(thunk[2:],'little')][1]=='GetModuleHandleA'
  assert rs.get(seq[2].address+1)==3
 for pe,seq in[(c,ci),(n,ni)]:assert not pe.get_section_by_rva(seq[0].operands[0].imm-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x80000000
 bindings[ci[0].operands[0].imm]=ni[0].operands[0].imm
 report.append(dict(kind='complete_readonly_PAnsiChar',compiled_va=ci[0].operands[0].imm,native_va=ni[0].operands[0].imm,width=11,hex=b'USER32.DLL\0'.hex(),source_credit=0))
 assert int.from_bytes(ci[2].bytes[1:],'little')==names['MultiMon.User32Dll'];storage('User32Dll',int.from_bytes(ni[2].bytes[1:],'little'),4,'retained_module_handle')
 flags=[];loaders=[];anchors=[]
 for ordinal,(symbol,stub)in enumerate(pairs):
  assert '@'+symbol+' := @'+stub+';'in source
  nx,cx=ni[ordinal+3],ci[ordinal+3];na=address(stub);ca=names['MultiMon.'+stub]
  for x,rs,value in[(nx,nr,na),(cx,cr,ca)]:assert x.bytes[:2]==b'\xc7\x05'and int.from_bytes(x.bytes[6:],'little')==value and rs.get(x.address+2)==rs.get(x.address+6)==3
  assert int.from_bytes(cx.bytes[2:6],'little')==names['MultiMon.'+symbol];variable=int.from_bytes(nx.bytes[2:6],'little');storage(symbol,variable,4,'retained_stdcall_function_variable')
  bindings[ca]=na;anchors.append(dict(symbol='MultiMon.'+stub,native_va=na,compiled_va=ca,source_credit=0))
 report.append(dict(kind='named_initializer_function_pointer_ownership',native_initializer=entry,native_initializer_size=len(raw),native_initializer_hex=raw.hex(),native_initializer_graph=ng,independently_named_stubs=anchors,source_credit=0))
 return bindings,report
