"""Strict bounds for one D7 eight-byte constructor frame; original checkers unchanged.

The only admitted envelope is the pool constructor's saved DL flag / ECX height,
one ClassCreate, one AfterConstruction, one guarded FS unlink, and RET 4. Every
decoded byte still passes the original address_fields/closed_cfg/prove_body.
"""
import capstone,struct
from address_link import LinkFailure,image_bytes,address_fields,closed_cfg,image_contains
from capstone.x86_const import X86_OP_IMM,X86_OP_MEM,X86_OP_REG
from graph_link import RECOVERY_INTEGER_OPS,RECOVERY_X87_OPS
PROFILE='d7-pool-eight-byte-constructor-v1'

def bounded(pe,start,upper,helpers):
 if len(helpers)!=2 or not start<upper<=start+4096:raise LinkFailure('pool_ctor_bound')
 raw=image_bytes(pe,start,upper-start)
 head=bytes.fromhex('558bec83c4f8535684d2740883c4f0e8')
 if not raw.startswith(head):raise LinkFailure('pool_ctor_exact_prologue')
 if start+len(head)+4+struct.unpack_from('<i',raw,len(head))[0]!=helpers[0]:raise LinkFailure('pool_ctor_classcreate')
 if raw[len(head)+4:len(head)+12]!=bytes.fromhex('894df88855ff8bd8'):raise LinkFailure('pool_ctor_parameter_homes')
 md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);md.detail=True;rows=[]
 for ins in md.disasm(raw,start):
  rows.append(ins)
  if ins.group(capstone.CS_GRP_RET):break
 if not rows or bytes(rows[-1].bytes)!=bytes.fromhex('c20400'):raise LinkFailure('pool_ctor_ret4')
 end=rows[-1].address+rows[-1].size;code=raw[:end-start]
 suffix=bytes.fromhex('8bc3807dff00740fe8')
 ends=[i for i in range(len(code))if code.startswith(suffix,i)]
 if len(ends)!=1:raise LinkFailure('pool_ctor_after_guard')
 off=ends[0];after=off+len(suffix)
 if start+after+4+struct.unpack_from('<i',code,after)[0]!=helpers[1]:raise LinkFailure('pool_ctor_after_identity')
 if code[after+4:]!=bytes.fromhex('648f050000000083c40c8bc35e5b59595dc20400'):raise LinkFailure('pool_ctor_unlink_restore')
 fs=[i for i in rows if any(o.type==X86_OP_MEM and o.mem.segment for o in i.operands)]
 if len(fs)!=1 or bytes(fs[0].bytes)!=bytes.fromhex('648f0500000000'):raise LinkFailure('pool_ctor_foreign_segment')
 if sum(i.size for i in rows)!=len(code):raise LinkFailure('pool_ctor_decode_gap')
 for target in helpers:
  calls=[i for i in rows if i.mnemonic=='call'and len(i.operands)==1 and i.operands[0].type==X86_OP_IMM and i.operands[0].imm==target]
  if len(calls)!=1:raise LinkFailure('pool_ctor_runtime_count')
 for ins in rows:
  if ins.mnemonic not in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS:raise LinkFailure('pool_ctor_opcode')
  if ins.group(capstone.CS_GRP_JUMP):
   if len(ins.operands)!=1 or ins.operands[0].type!=X86_OP_IMM or not start<=ins.operands[0].imm<end:raise LinkFailure('pool_ctor_external_jump')
  if ins.group(capstone.CS_GRP_CALL)and ins.operands[0].type!=X86_OP_IMM:
   op=ins.operands[0]
   if op.size!=4 or not(op.type==X86_OP_REG or op.type==X86_OP_MEM and(op.mem.base or op.mem.index)):raise LinkFailure('pool_ctor_indirect_call')
 fields=address_fields(rows,start,pe)
 for ins in rows:
  if ins.group(capstone.CS_GRP_CALL)or ins.group(capstone.CS_GRP_JUMP):continue
  relocated=any(not f.relative and f.kind=='image_immediate'and f.offset==ins.address-start+ins.imm_offset for f in fields)
  if not relocated and any(o.type==X86_OP_IMM and image_contains(pe,o.imm&0xffffffff)for o in ins.operands):raise LinkFailure('pool_ctor_unrelocated_image')
 closed_cfg(rows,start,fields)
 return code,{'profile':PROFILE,'upper_bound':upper,'end':end,'frame_bytes':8,'classcreate':helpers[0],'afterconstruction':helpers[1],'fs_unlink':fs[0].address,'instructions':len(rows)}
