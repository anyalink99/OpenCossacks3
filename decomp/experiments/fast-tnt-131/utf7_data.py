"""Typed UTF7 storage anchored by original constants and the complete table initializer."""
import re,struct
from address_link import image_bytes,relocation_types,ansi_literal,sha,prove_body

def pin(c,n,names,index,s,D,bindings):
 src=(D/'recovered/pascal-fast-tnt-112/TntSystem.pas').read_text(encoding='latin1')
 values=[('base64',b'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'),('direct',b"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789'(),-./:?"),('optional',b'!"#$%&*;<=>@[]^_`{|}'),('spaces',bytes([9,13,10,32]))]
 for symbol,value in values:
  if symbol!='spaces':assert "'"+value.decode().replace("'","''")+"'" in src
  else:assert '_spaces: AnsiString = #9#13#10#32;'in src
  assert symbol+': PAnsiChar;' in src and symbol+' := PAnsiChar(_'+symbol+');'in src
 report=[];added={};cr,nr=relocation_types(c),relocation_types(n)
 declarations=(D/'recovered/pascal-fast-tnt-112/TntSysUtils.pas').read_text(encoding='latin1')
 cp,np=s.class_identity(c,n,'Exception')
 for cls in ['ETntInternalError','ETntGeneralError']:
  assert cls+' = class(Exception);'in declarations
  cv,nv=s.class_identity(c,n,cls)
  assert s.ptr(c,cv-40)==s.ptr(n,nv-40)==12
  assert s.ptr(c,s.ptr(c,cv-36))==cp and s.ptr(n,s.ptr(n,nv-36))==np
  added[cv-76]=nv-76;added[cv]=nv
  report.append(dict(kind='named_source_exception_class',class_name=cls,parent='Exception',instance_size=12,compiled_va=cv,native_va=nv,source_credit=0))
 def writable(pe,at,width,zero=False):
  sec=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase);off=at-pe.OPTIONAL_HEADER.ImageBase-sec.VirtualAddress
  assert sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000 and 0<=off and off+width<=sec.Misc_VirtualSize
  if zero and off<sec.SizeOfRawData:assert image_bytes(pe,at,width)==bytes(width)
 def owner(pe,at,width):
  chunks=index['ranges'][str(at)]['chunks'] if pe is n else None
  if chunks:assert chunks==[dict(start=at,end=at+width)]
 initc,initn=names['TntSystem.Initialize_UTF7_Data'],0x8e4718
 owner(n,initn,61);ci,ni=image_bytes(c,initc,61),image_bytes(n,initn,61)
 assert ci[-1:]==ni[-1:]==b'\xc3'
 for k,(symbol,value)in enumerate(values):
  a,z=ci[k*15:k*15+15],ni[k*15:k*15+15]
  assert a[0]==z[0]==0xa1 and a[5]==z[5]==0xe8 and a[10]==z[10]==0xa3
  ca,na=int.from_bytes(a[1:5],'little'),int.from_bytes(z[1:5],'little');cv,nv=int.from_bytes(a[11:15],'little'),int.from_bytes(z[11:15],'little')
  assert ca==names['TntSystem._'+symbol] and cv==names['TntSystem.'+symbol]
  assert all(rs.get(at+k*15+off)==3 for rs,at in[(cr,initc),(nr,initn)]for off in(1,11))
  assert cr.get(ca)==nr.get(na)==3
  literal=struct.pack('<iI',-1,len(value))+value+b'\0'
  assert ansi_literal(c,s.ptr(c,ca))==ansi_literal(n,s.ptr(n,na))==literal
  cc=initc+k*15+10+int.from_bytes(a[6:10],'little',signed=True);nc=initn+k*15+10+int.from_bytes(z[6:10],'little',signed=True)
  assert cc==names['System.@LStrToPChar'] and bindings[cc]==nc
  writable(c,cv,4,True);writable(n,nv,4,True)
  added.update({ca:na,cv:nv});report.append(dict(kind='retained_UTF7_source_constant_and_pointer_store',symbol='TntSystem.'+symbol,source_value_hex=value.hex(),compiled_constant=ca,native_constant=na,compiled_va=cv,native_va=nv,width=4,compiled_initializer=initc,native_initializer=initn,source_credit=0,source_data_installed=False))
 bindings.update(added);proof=prove_body(ci,initc,c,ni,initn,n,bindings);added[initc]=initn;bindings[initc]=initn
 report.append(dict(kind='complete_source_UTF7_pointer_initializer',compiled_va=initc,native_va=initn,size=61,compiled_hex=ci.hex(),native_hex=ni.hex(),patches=proof,source_credit=0))
 tc,tn=names['TntSystem.tabinit'],0x8e4758;owner(n,tn,212);ct,nt=image_bytes(c,tc,212),image_bytes(n,tn,212)
 assert ct[:3]==nt[:3]==bytes.fromhex('565755')
 assert ct[18:43]==nt[18:43]==bytes.fromhex('33c0c6040701c64405000166c70446ffff403d800000007ce9')
 for symbol,width,offset,opcode,decl in [('mustshiftopt',128,4,0xbf,'mustshiftopt: array[0..127] of AnsiChar;'),('mustshiftsafe',128,9,0xbd,'mustshiftsafe: array[0..127] of AnsiChar;'),('invbase64',256,14,0xbe,'invbase64: array[0..127] of SmallInt;')]:
  assert decl in src and ct[offset-1]==nt[offset-1]==opcode
  cv,nv=int.from_bytes(ct[offset:offset+4],'little'),int.from_bytes(nt[offset:offset+4],'little')
  assert cv==names['TntSystem.'+symbol] and cr.get(tc+offset)==nr.get(tn+offset)==3
  writable(c,cv,width,True);writable(n,nv,width,True);added[cv]=nv
  report.append(dict(kind='retained_UTF7_typed_table_initializer',symbol='TntSystem.'+symbol,width=width,compiled_va=cv,native_va=nv,source_credit=0,source_data_installed=False))
 assert 'needtables: Boolean = True;'in src
 assert ct[201:203]==nt[201:203]==b'\xc6\x05'and ct[207:]==nt[207:]==bytes.fromhex('005d5f5ec3')
 cv,nv=int.from_bytes(ct[203:207],'little'),int.from_bytes(nt[203:207],'little');assert cv==names['TntSystem.needtables']and cr.get(tc+203)==nr.get(tn+203)==3
 writable(c,cv,1);writable(n,nv,1);assert image_bytes(c,cv,1)==image_bytes(n,nv,1)==b'\1';added[cv]=nv;bindings.update(added)
 proof=prove_body(ct,tc,c,nt,tn,n,bindings);added[tc]=tn;bindings[tc]=tn
 report.append(dict(kind='complete_source_UTF7_table_initializer',symbol='TntSystem.needtables',width=1,compiled_va=cv,native_va=nv,native_initializer=tn,compiled_initializer=tc,size=212,compiled_hex=ct.hex(),native_hex=nt.hex(),patches=proof,source_credit=0,source_data_installed=False))
 return added,report
