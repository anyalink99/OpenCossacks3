"""Strict complete MAP/index bounds for acyclic, non-SEH script adapters."""
import capstone
from capstone.x86_const import X86_OP_IMM,X86_OP_MEM
from address_link import LinkFailure,image_bytes,decode,closed_cfg,address_fields
from graph_link import RECOVERY_INTEGER_OPS,RECOVERY_X87_OPS
PROFILE='d7-script-acyclic-adapter-bounds-v1'

def bounded(pe,start,upper,cleanup,registration=False):
 if not start<upper:raise LinkFailure('adapter_MAP_upper')
 limit=8192 if registration else 1024
 upper=min(upper,start+limit);raw=image_bytes(pe,start,upper-start)
 md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);md.detail=True
 pending=[start];seen={};returns=[];end=start
 while pending:
  at=pending.pop()
  if at in seen:continue
  if not start<=at<upper:raise LinkFailure('adapter_branch_outside_MAP')
  ins=next(md.disasm(raw[at-start:],at,count=1),None)
  if ins is None or ins.address!=at:raise LinkFailure('adapter_decode')
  if ins.mnemonic not in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS:raise LinkFailure('adapter_opcode',ins.mnemonic)
  if any(op.type==X86_OP_MEM and op.mem.segment for op in ins.operands):raise LinkFailure('adapter_foreign_segment_or_SEH')
  seen[at]=ins;end=max(end,at+ins.size)
  if ins.mnemonic=='ret':
   actual=ins.operands[0].imm if ins.operands else 0
   if actual!=cleanup:raise LinkFailure('adapter_stack_cleanup')
   returns.append(at);continue
  if ins.mnemonic.startswith('j'):
   if len(ins.operands)!=1 or ins.operands[0].type!=X86_OP_IMM:raise LinkFailure('adapter_indirect_branch')
   target=ins.operands[0].imm
   if not at<target<upper:raise LinkFailure('adapter_nonforward_branch')
   pending.append(target)
   if ins.mnemonic=='jmp':continue
  pending.append(at+ins.size)
 if not returns:raise LinkFailure('adapter_return_missing')
 code=raw[:end-start];instructions=decode(code,start)
 if set(seen)!={q.address for q in instructions}:raise LinkFailure('adapter_unowned_or_overlapping_bytes')
 fields=address_fields(instructions,start,pe);cfg=closed_cfg(instructions,start,fields)
 edges={}
 for ins in instructions:
  successor=[] if ins.mnemonic=='ret'else[ins.address+ins.size]
  if ins.mnemonic.startswith('j'):
   successor=[ins.operands[0].imm]+([]if ins.mnemonic=='jmp'else successor)
  edges[str(ins.address)]=successor
 return code,dict(profile=PROFILE+('-registration'if registration else''),size=len(code),MAP_upper=upper,stack_cleanup=cleanup,returns=returns,fields=[vars(q)for q in fields],CFG=dict(entry=start,successors=edges))
