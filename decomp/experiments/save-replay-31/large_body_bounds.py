"""Bound one large ordinary D7 routine without changing the original CFG checker.

No SEH, data tables or external tail branches are admitted. MAP/index supplies
an independent upper bound; every byte through RET must belong to reachable,
nonoverlapping decoded instructions. Address identity remains prove_body's job.
"""
from collections import deque
import capstone
from capstone.x86_const import X86_OP_IMM,X86_OP_MEM,X86_OP_REG
from address_link import LinkFailure,image_bytes,address_fields,closed_cfg,image_contains
from graph_link import RECOVERY_INTEGER_OPS,RECOVERY_X87_OPS
PROFILE='d7-large-ordinary-map-bounds-v1'
MAX_BYTES=50000
MAX_INSTRUCTIONS=16384

def bounded(pe,start,upper):
 if not start<upper<=start+MAX_BYTES:raise LinkFailure('large_map_bound_invalid')
 raw=image_bytes(pe,start,upper-start)
 if raw[:3]!=bytes.fromhex('558bec'):raise LinkFailure('large_frame_header')
 md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);md.detail=True
 pending=deque([start]);seen={};edges=[]
 while pending:
  at=pending.popleft()
  if at in seen:continue
  if not start<=at<upper or len(seen)>=MAX_INSTRUCTIONS:raise LinkFailure('large_cfg_bound')
  i=next(md.disasm(raw[at-start:],at,count=1),None)
  if i is None or at+i.size>upper:raise LinkFailure('large_decode')
  if any(q.address<at+i.size and at<q.address+q.size for q in seen.values()):raise LinkFailure('large_instruction_overlap')
  copy=(i.mnemonic,bytes(i.bytes))in[('movsd',b'\xa5'),('rep movsd',b'\xf3\xa5')]
  if i.mnemonic not in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS and not copy:raise LinkFailure('large_opcode',i.mnemonic)
  if any(o.type==X86_OP_MEM and o.mem.segment for o in i.operands)and not copy:raise LinkFailure('large_segment_or_seh_forbidden')
  seen[at]=i
  if i.group(capstone.CS_GRP_RET):continue
  jump=i.group(capstone.CS_GRP_JUMP);call=i.group(capstone.CS_GRP_CALL)
  if jump or call:
   if len(i.operands)!=1:raise LinkFailure('large_control_operand')
   op=i.operands[0]
   if op.type==X86_OP_IMM:
    target=op.imm&0xffffffff
    if start<=target<upper:pending.append(target);edges.append([at,target])
    elif jump:raise LinkFailure('large_external_tail_or_condition')
    if i.mnemonic=='jmp':continue
   elif not call or op.size!=4 or not(op.type==X86_OP_REG or(op.type==X86_OP_MEM and(op.mem.base or op.mem.index))):
    raise LinkFailure('large_indirect_jump_or_call_encoding')
  pending.append(at+i.size)
 instructions=[q for at,q in sorted(seen.items())];end=max(q.address+q.size for q in instructions)
 cursor=start
 for i in instructions:
  if i.address!=cursor:raise LinkFailure('large_unowned_gap')
  cursor+=i.size
 if not instructions[-1].group(capstone.CS_GRP_RET):raise LinkFailure('large_terminal_return')
 fields=address_fields(instructions,start,pe)
 for i in instructions:
  if not(i.group(capstone.CS_GRP_CALL)or i.group(capstone.CS_GRP_JUMP)):
   relocated=any(not f.relative and f.offset==i.address-start+i.imm_offset and f.kind=='image_immediate'for f in fields)
   if not relocated and any(o.type==X86_OP_IMM and image_contains(pe,o.imm&0xffffffff)for o in i.operands):raise LinkFailure('large_unrelocated_image_immediate')
 closed_cfg(instructions,start,fields)
 return raw[:end-start],{'profile':PROFILE,'upper_bound':upper,'end':end,'instructions':[[q.address-start,q.size]for q in instructions],'edges':[[a-start,b-start]for a,b in edges],'address_fields':[vars(f)for f in fields]}
