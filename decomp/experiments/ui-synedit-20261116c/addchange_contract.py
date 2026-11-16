"""Retained SynEdit AddChange catch/free/reraise ABI; never installed or credited."""
import struct
from capstone.x86_const import X86_OP_MEM,X86_REG_FS
from address_link import *

def shape(pe,at,upper,runtimes):
 raw=image_bytes(pe,at,upper-at)
 assert raw.startswith(bytes.fromhex('558bec83c4f8535657'))
 sig=bytes.fromhex('33d25568');assert raw.count(sig)==1
 off=raw.index(sig);handler=int.from_bytes(raw[off+4:off+8],'little')
 assert relocation_types(pe).get(at+off+4)==3
 assert raw[off+8:off+14]==bytes.fromhex('64ff32648922')
 h=handler-at;assert off+14<h<=len(raw)-32
 seq=decode(raw[h:h+23],handler)
 assert [(i.mnemonic,i.size) for i in seq]==[('jmp',5),('mov',3),('call',5),('call',5),('call',5)]
 assert bytes(seq[1].bytes)==bytes.fromhex('8b45f8')
 assert [seq[i].operands[0].imm for i in (0,2,3,4)]==[runtimes[k] for k in ('any_except','free','raise_again','done_except')]
 continuation=handler+23
 assert raw[h-10:h-2]==bytes.fromhex('33c05a5959648910')
 assert raw[h-2:h]==bytes.fromhex('eb17')
 epilogue=bytes.fromhex('5f5e5b59595dc20c00')
 assert raw[h+23:h+32]==epilogue
 code=raw[:h+32];ins=decode(code,at)
 fs={i.address for i in ins if any(o.type==X86_OP_MEM and o.mem.segment for o in i.operands)}
 assert fs=={at+off+8,at+off+11,handler-5}
 assert all(i.mnemonic!='ret' or i.address==at+len(code)-3 for i in ins)
 fields=address_fields(ins,at,pe)
 closed_cfg(ins,at,fields+[Field(0,0,'verified_any_except_resume',handler+5,False)])
 return code,dict(registration=at+off,handler=handler,implicit_resume=handler+5,continuation=continuation,end=at+len(code),fs_instructions=sorted(fs))

def pin(c,n,names,entries,index,prior,bindings,load,D,source):
 rt=load('_syn_except_runtime',D/'experiments/save-replay-01/runtime_identity.py')
 cr,nr,evidence=rt.verify(c,n,entries)
 cr.update(free=names['System.TObject.Free'],raise_again=names['System.@RaiseAgain'])
 nr.update(free=0x404574,raise_again=0x404d7c)
 for key in ('any_except','done_except','free','raise_again'):
  assert bindings.get(cr[key])==nr[key]
 at=names['SynEditTextBuffer.TSynEditUndoList.AddChange'];va=0x8a6a38
 starts=sorted({e['address'] for e in entries if e['segment']==1})
 code,cg=shape(c,at,min(x for x in starts if x>at),cr)
 raw,ng=shape(n,va,min(int(x) for x in index['ranges'] if int(x)>va),nr)
 assert len(code)==len(raw)
 cv,nv=prior.class_identity(c,n,'TSynEditUndoItem');ca,na=cv-76,nv-76
 assert prior.ptr(c,ca)==cv and prior.ptr(n,na)==nv
 binds=dict(bindings);binds[ca]=na
 left,right=decode(code,at),decode(raw,va)
 assert [i.size for i in left]==[i.size for i in right]
 cf,nf=address_fields(left,at,c),address_fields(right,va,n)
 fmt=lambda fields:[(f.offset,f.width,f.kind,f.relative,f.read_width,f.literal_read) for f in fields]
 assert fmt(cf)==fmt(nf)
 patched=bytearray(code);patches=[];boundaries={i.address-at for i in left}
 for f,g in zip(cf,nf):
  if at<=f.target<at+len(code):assert f.target-at in boundaries and g.target==va+f.target-at
  else:assert binds.get(f.target)==g.target,('unresolved',hex(f.target),hex(g.target))
  ins=next(i for i in left if i.address-at<=f.offset<i.address-at+i.size)
  value=g.target-(va+ins.address-at+ins.size) if f.relative else g.target
  patched[f.offset:f.offset+f.width]=(value&((1<<(f.width*8))-1)).to_bytes(f.width,'little')
  patches.append(dict(offset=f.offset,width=f.width,compiled_target=f.target,native_target=g.target,relative=f.relative))
 assert bytes(patched)==raw
 text=(source/'SynEditTextBuffer.pas').read_text(encoding='latin1')
 assert 'NewItem.Free;\n      raise;' in text
 return {at:va},[dict(kind='complete_retained_addchange_exception_ABI',symbol='SynEditTextBuffer.TSynEditUndoList.AddChange',compiled_va=at,native_va=va,size=len(raw),code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,runtime_evidence=evidence,source_credit=0,installed=False)]
