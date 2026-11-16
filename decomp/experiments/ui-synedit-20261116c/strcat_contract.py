"""Retained StrCat ABI: all-instruction symbolic proof, no installed ASM or credit."""
from address_link import decode,sha
from capstone.x86_const import X86_OP_REG,X86_OP_IMM,X86_OP_MEM

def trace(code,at,targets):
 regs=dict(eax='destination',edx='source',ebx='saved_ebx',esi='saved_esi',ecx='scratch_ecx',edi='saved_edi',ebp='saved_ebp',esp=0);mem={};calls=[]
 for ins in decode(code,at):
  ops=ins.operands
  def get(op):
   if op.type==X86_OP_REG:return regs[ins.reg_name(op.reg)]
   if op.type==X86_OP_IMM:return op.imm
   assert op.type==X86_OP_MEM and ins.reg_name(op.mem.base)=='esp' and not op.mem.index and not op.mem.segment and op.size==4
   return mem[regs['esp']+op.mem.disp]
  def put(op,value):
   if op.type==X86_OP_REG:regs[ins.reg_name(op.reg)]=value
   else:
    assert op.type==X86_OP_MEM and ins.reg_name(op.mem.base)=='esp' and not op.mem.index and not op.mem.segment and op.size==4
    mem[regs['esp']+op.mem.disp]=value
  if ins.mnemonic=='push':value=get(ops[0]);regs['esp']-=4;mem[regs['esp']]=value
  elif ins.mnemonic=='pop':put(ops[0],mem[regs['esp']]);regs['esp']+=4
  elif ins.mnemonic=='mov':put(ops[0],get(ops[1]))
  elif ins.mnemonic=='call':
   role=targets[get(ops[0])]
   if role=='StrEnd':assert regs['eax']=='destination';calls.append((role,'destination'));result='destination_end'
   else:assert role=='StrCopy' and regs['eax']=='destination_end' and regs['edx']=='source';calls.append((role,'destination_end','source'));result='destination_end'
   regs.update(eax=result,edx='clobbered_edx',ecx='clobbered_ecx')
  elif ins.mnemonic=='ret':
   assert not ops and ins.address+ins.size==at+len(code) and regs['esp']==0
   assert regs['eax']=='destination' and regs['ebx']=='saved_ebx' and regs['esi']=='saved_esi' and regs['edi']=='saved_edi' and regs['ebp']=='saved_ebp'
  else:raise AssertionError(('unsupported_StrCat_instruction',ins.mnemonic))
 assert code[-1]==0xc3 and calls==[('StrEnd','destination'),('StrCopy','destination_end','source')]
 return dict(calls=calls,result=regs['eax'],stack_delta=regs['esp'],preserved=['ebx','esi','edi','ebp'])

def pin(c,n,names,mapped,starts,index,prior,bindings):
 na=0x40d77c;targets={0x40d6a8:'StrEnd',0x40d6cc:'StrCopy'}
 compiled={ca:role for ca,va in bindings.items() for target,role in targets.items() if va==target}
 raw,ng=prior.managed.bounded(n,na,min(int(k) for k in index['ranges'] if int(k)>na),0x404d1c);native_trace=trace(raw,na,targets);matches=[]
 for ca in mapped['sysutils.strcat']:
  try:
   cc,cg=prior.managed.bounded(c,ca,min(x for x in starts if x>ca),names['System.@HandleFinally']);ct=trace(cc,ca,compiled)
   assert ct==native_trace
   matches.append(dict(kind='complete_retained_StrCat_ABI',symbol='SysUtils.StrCat',compiled_va=ca,native_va=na,code=cc.hex(),native=raw.hex(),compiled_sha256=sha(cc),native_sha256=sha(raw),graph=cg,native_graph=ng,trace=ct,source_credit=0,body_installed=False))
  except (AssertionError,KeyError,ValueError):pass
 row,=matches
 return {row['compiled_va']:na},[row]
