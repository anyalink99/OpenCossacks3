"""Retained WStrCat ABI: symbolic all-path argument/ownership trace, no source credit."""
from address_link import decode,image_bytes,sha
from capstone.x86_const import X86_OP_REG,X86_OP_IMM,X86_OP_MEM

def add(a,b):
 if a==0:return b
 if b==0:return a
 if isinstance(a,int) and isinstance(b,int):return a+b
 return ('add',)+tuple(sorted((a,b),key=repr))
def mul(a,b):
 if b==1:return a
 if isinstance(a,int):return a*b
 return ('mul',a,b)

def trace(code,at,targets,source_empty,dest_empty):
 insns={i.address:i for i in decode(code,at)};regs={k:'saved_'+k for k in ('ebx','esi','edi','ebp','ecx')};regs.update(eax='dest',edx='source',esp=0)
 memory={'dest':'old'};calls=[];pc=at;seen=set();test=None
 def addr(op):
  assert not op.mem.segment
  value=op.mem.disp
  if op.mem.base:value=add(value,regs[i.reg_name(op.mem.base)])
  if op.mem.index:value=add(value,mul(regs[i.reg_name(op.mem.index)],op.mem.scale))
  return value
 def get(op):
  if op.type==X86_OP_REG:return regs[i.reg_name(op.reg)]
  if op.type==X86_OP_IMM:return op.imm
  assert op.type==X86_OP_MEM and op.size==4
  return memory[addr(op)]
 def put(op,value):
  if op.type==X86_OP_REG:regs[i.reg_name(op.reg)]=value
  else:assert op.type==X86_OP_MEM and op.size==4;memory[addr(op)]=value
 for step in range(100):
  assert pc in insns and pc not in seen
  seen.add(pc);i=insns[pc];ops=i.operands;nextpc=pc+i.size;mn=i.mnemonic
  if mn=='push':value=get(ops[0]);regs['esp']-=4;memory[regs['esp']]=value
  elif mn=='pop':put(ops[0],memory[regs['esp']]);regs['esp']+=4
  elif mn=='mov':put(ops[0],get(ops[1]))
  elif mn=='lea':put(ops[0],addr(ops[1]))
  elif mn=='add':put(ops[0],add(get(ops[0]),get(ops[1])))
  elif mn=='test':test=get(ops[0]);assert test==get(ops[1])
  elif mn in ('je','jle'):
   assert test in (('len','source'),('len','old'))
   empty=source_empty if test==('len','source') else dest_empty
   if empty:nextpc=get(ops[0])
  elif mn=='call':
   name=targets[get(ops[0])];a,d,x=regs.get('eax'),regs.get('edx'),regs.get('ecx')
   if name=='len':assert a in ('source','old');calls.append((name,a));value=('len',a)
   elif name=='new':calls.append((name,a));value='new'
   elif name=='move':calls.append((name,a,d,x));value='clobbered_eax'
   else:assert name=='set';calls.append((name,a,d));value='clobbered_eax'
   regs.update(eax=value,edx='clobbered_edx',ecx='clobbered_ecx')
  elif mn=='ret':
   assert not ops and regs['esp']==0
   assert all(regs[k]=='saved_'+k for k in ('ebx','esi','edi','ebp'))
   break
  else:raise AssertionError(('unmodelled_instruction',mn))
  pc=nextpc
 else:raise AssertionError('unbounded_trace')
 ls,ld=('len','source'),('len','old');expected=[('len','source')]
 if not source_empty:
  expected += [('len','old'),('new',add(ls,ld))]
  if not dest_empty:expected += [('move','old','new',add(ld,ld))]
  expected += [('move','source',add('new',mul(ld,2)),add(ls,ls)),('set','dest','new')]
 assert calls==expected,(calls,expected)
 return dict(source_empty=source_empty,destination_empty=dest_empty,calls=calls,visited=sorted(x-at for x in seen))

def pin(c,n,names,index,prior,bindings):
 ca=names['System.@WStrCat'];na=0x405d90
 symbols={'len':'System.@WStrLen','new':'System.@NewWideString','move':'System.Move','set':'System.WStrSet'}
 ct={names[s]:k for k,s in symbols.items()};nt={bindings[names[s]]:k for k,s in symbols.items()}
 assert nt=={0x405d84:'len',0x405b20:'new',0x403104:'move',0x405b38:'set'}
 evidence=[]
 for pe,at in ((c,ca),(n,na)):
  raw,graph=prior.managed.bounded(pe,at,at+96,names['System.@HandleFinally'] if pe is c else 0x404d1c)
  assert len(raw)==95
  paths=[trace(raw,at,ct if pe is c else nt,se,de) for se,de in ((True,True),(True,False),(False,True),(False,False))]
  assert set.union(*(set(p['visited']) for p in paths))=={i.address-at for i in decode(raw,at)}
  evidence.append(dict(va=at,bytes=raw.hex(),sha256=sha(raw),graph=graph,paths=paths))
 assert all(na<=q['start']<q['end']<=na+95 for q in index['ranges'][str(na)]['chunks'])
 return {ca:na},[dict(kind='retained_WStrCat_all_path_ABI',symbol='System.@WStrCat',source_credit=0,body_installed=False,contract='EAX=var destination BSTR, EDX=borrowed source BSTR; append through NewWideString, Move and WStrSet; preserve EBX ESI EDI EBP and stack',proofs=evidence)]
