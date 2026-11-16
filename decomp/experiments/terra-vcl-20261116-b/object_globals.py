"""Specific native Controls.InitControls allocation-store ownership anchors; no source credit."""
import hashlib,json
from address_link import image_bytes,decode,relocation_types,sha

def pin(c,n,names,index,prior):
 controls=(prior.D/'recovered/pascal-vcl-107/Controls.pas').read_text()
 for assignment in ['Screen := TScreen.Create(nil);','Application := TApplication.Create(nil);','Mouse := TMouse.Create;','CanvasList := TThreadList.Create;']:assert assignment in controls
 native_owner=0x497140;compiled_owner=names['Controls.InitControls'];nr,cr=relocation_types(n),relocation_types(c)
 nu=prior.native_bounds.upper(n,native_owner,index,0x404d1c)
 raw,graph=prior.managed.bounded(n,native_owner,nu,0x404d1c)
 # Exact complete native owner is independently bounded, retained and never installed.
 ni=list(decode(raw,native_owner));ci=list(decode(image_bytes(c,compiled_owner,len(raw)),compiled_owner))
 pairs=[('Forms.Screen','TScreen',0x479fa4,0x900038),('Forms.Application','TApplication',0x47b1e4,0x900034),('Controls.Mouse','TMouse',0x496b6c,0x900070),('Controls.CanvasList','TThreadList',0x4252f0,0x9000c0)]
 bindings={};report=[]
 for symbol,cls,nctor,variable in pairs:
  cv,nv=prior.class_identity(c,n,cls)
  def uses(pe,rs,cell):
   return [at-1 for at,kind in rs.items()if kind==3 and pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000 and image_bytes(pe,at,4)==cell.to_bytes(4,'little')and image_bytes(pe,at-1,1)==b'\xa1']
  native_uses=uses(n,nr,nv-76);compiled_uses=uses(c,cr,cv-76)
  ns=[i for i,x in enumerate(ni)if x.address in native_uses];cs=[i for i,x in enumerate(ci)if x.address in compiled_uses]
  assert len(ns)==len(cs)==1,(symbol,ns,cs);i,j=ns[0],cs[0]
  if cls in ('TScreen','TApplication'):assert native_uses==[ni[i].address]
  native_ins=ni[i:i+4];compiled_ins=ci[j:j+4]
  for seq,pos in [(ni,i),(ci,j)]:
   assert seq[pos-1].bytes==b'\xb2\x01'
   if cls in ('TScreen','TApplication'):assert seq[pos-2].bytes==b'\x33\xc9'
   assert seq[pos+1].mnemonic=='call'and seq[pos+1].bytes[0]==0xe8
  assert ni[i+1].operands[0].imm==nctor and ci[j+1].operands[0].imm==names['Classes.TThreadList.Create'if cls=='TThreadList'else('Controls.'if cls=='TMouse'else'Forms.')+cls+'.Create']
  # Allocation flag enters the standard Delphi constructor guard, which calls ClassCreate.
  for pe,entry,intrinsic in[(n,nctor,0x4048ec),(c,ci[j+1].operands[0].imm,names['System.@ClassCreate'])]:
   start=image_bytes(pe,entry,32);assert b'\x84\xd2' in start or b'\x85\xd2'in start
   assert any(start[k]==0xe8 and entry+k+5+int.from_bytes(start[k+1:k+5],'little',signed=True)==intrinsic for k in range(len(start)-4))
  if cls in ('TScreen','TApplication'):
   for seq,pos in[(ni,i),(ci,j)]:assert seq[pos+2].bytes[:2]==b'\x8b\x15'and seq[pos+3].bytes==b'\x89\x02'
   nc=int.from_bytes(ni[i+2].bytes[2:],'little');cc=int.from_bytes(ci[j+2].bytes[2:],'little')
   assert nr.get(ni[i+2].address+2)==cr.get(ci[j+2].address+2)==3 and nr.get(nc)==cr.get(cc)==3
   assert prior.ptr(n,nc)==variable and prior.ptr(c,cc)==names[symbol];bindings[cc]=nc
  else:
   assert ni[i+2].bytes[:1]==ci[j+2].bytes[:1]==b'\xa3'
   assert int.from_bytes(ni[i+2].bytes[1:],'little')==variable and int.from_bytes(ci[j+2].bytes[1:],'little')==names[symbol]
   assert nr.get(ni[i+2].address+1)==cr.get(ci[j+2].address+1)==3
  for pe,at in[(c,names[symbol]),(n,variable)]:
   sec=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase);assert sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000
   assert at+4<=pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress+sec.Misc_VirtualSize
   relative=at-pe.OPTIONAL_HEADER.ImageBase-sec.VirtualAddress
   if relative<sec.SizeOfRawData:assert image_bytes(pe,at,4)==b'\0'*4
   else:assert relative>=sec.SizeOfRawData and relative+4<=sec.Misc_VirtualSize
  bindings[names[symbol]]=variable
  def cells(pe,rs,value):return [at for at,kind in rs.items()if kind==3 and not pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000 and int.from_bytes(image_bytes(pe,at,4),'little')==value]
  ccells,ncells=cells(c,cr,names[symbol]),cells(n,nr,variable)
  if ccells:
   assert len(ccells)==len(ncells)==1;bindings[ccells[0]]=ncells[0]
  report.append(dict(symbol=symbol,width=4,kind='retained_native_initialized_object_reference',class_name=cls,native_va=variable,compiled_va=names[symbol],native_vmt=nv,compiled_vmt=cv,native_constructor=nctor,native_initializer=native_owner,native_initializer_size=len(raw),native_initializer_sha256=sha(raw),native_initializer_hex=raw.hex(),native_initializer_graph=graph,native_allocation_store_va=ni[i-1].address,native_allocation_store_hex=image_bytes(n,ni[i-1].address,ni[i+3].address+ni[i+3].size-ni[i-1].address).hex(),compiled_cells=ccells,native_cells=ncells,source_data_installed=False,source_credit=0))
 return bindings,report
