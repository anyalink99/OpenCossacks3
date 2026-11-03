"""Exact12-byte-local D7 descriptor constructor cleanup, scoped to explicitly named compiler runtimes.

Versioned adapter for one12-byte local frame: Boolean allocation flag and an8-byte by-value Point copy. This adds no permissive FS mode to the graph checker. Normal modification and
recovery profiles remain unchanged. The complete original bytes reach prove_body.
"""
import json,re,struct
import capstone
from capstone.x86_const import X86_OP_IMM,X86_OP_MEM,X86_OP_REG
from address_link import LinkFailure,address_fields,closed_cfg,decode,image_bytes,image_contains,sha
from graph_link import RECOVERY_INTEGER_OPS,RECOVERY_X87_OPS
from library_batch import map_entries

def runtime_pairs(text,compiled,native,root):
 catalog=json.loads((root/'reference/library_matches.json').read_bytes())
 if sha(native.__data__)!=catalog['input_sha256']:raise LinkFailure('constructor_runtime_target_changed')
 result={}
 for name in ('System.@ClassCreate','System.@AfterConstruction'):
  old={int(r['address'],16)for r in catalog['identities']+catalog['matches']if r['symbol'].lower()==name.lower()}
  new={r['address']for r in map_entries(text,compiled)if r['symbol'].lower()==name.lower()}
  if len(old)!=1 or len(new)!=1:raise LinkFailure('constructor_runtime_identity_ambiguous',name)
  result[name]=(next(iter(new)),next(iter(old)))
 return result

def framed_constructor_body(pe,address,upper,helpers):
 if not helpers or len(helpers)!=2 or not address<upper or upper-address>65536:raise LinkFailure('constructor_map_bound_invalid')
 raw=image_bytes(pe,address,upper-address)
 md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);md.detail=True
 rows=[]
 for ins in md.disasm(raw,address):
  rows.append(ins)
  if ins.group(capstone.CS_GRP_RET):break
 if not rows or not rows[-1].group(capstone.CS_GRP_RET):raise LinkFailure('constructor_no_bounded_return')
 end=rows[-1].address+rows[-1].size;code=raw[:end-address]
 if sum(i.size for i in rows)!=len(code):raise LinkFailure('constructor_decode_gap')
 # One canonical conditional allocation envelope and one canonical unlink.
 opening=bytes.fromhex('84d2740883c4f0')
 opens=[i for i in rows if code.startswith(opening,i.address-address)]
 if len(opens)!=1:raise LinkFailure('constructor_allocation_guard')
 op=opens[0].address-address;prefix=code[:op]
 if not re.fullmatch(rb'\x55\x8b\xec\x83\xc4\xf4\x53\x56\x57',prefix):raise LinkFailure('constructor_prologue')
 saved=prefix[6:]
 frame=True
 byva={i.address:i for i in rows}
 alloc=byva.get(address+op+7)
 if alloc is None or alloc.mnemonic!='call'or len(alloc.operands)!=1 or alloc.operands[0].type!=X86_OP_IMM or alloc.operands[0].imm!=helpers[0]:raise LinkFailure('constructor_classcreate_identity')
 copies=[i for i in rows if bytes(i.bytes)==b'\xa5']
 if len(copies)!=2 or copies[1].address!=copies[0].address+1 or code[copies[0].address-address-6:copies[0].address-address]!=bytes.fromhex('8b75088d7df7') or code[copies[1].address-address+1:copies[1].address-address+4]!=bytes.fromhex('8855ff'):raise LinkFailure('constructor_point_copy_abi')
 fs=[i for i in rows if bytes(i.bytes)!=b'\xa5'and any(o.type==X86_OP_MEM and o.mem.segment for o in i.operands)]
 if len(fs)!=1 or bytes(fs[0].bytes)!=bytes.fromhex('648f0500000000'):raise LinkFailure('constructor_fs_unlink')
 unlink=fs[0].address;offset=unlink-address
 after=byva.get(unlink-5);branch=byva.get(unlink-7)
 if after is None or after.mnemonic!='call'or len(after.operands)!=1 or after.operands[0].type!=X86_OP_IMM or after.operands[0].imm!=helpers[1]:raise LinkFailure('constructor_afterconstruction_identity')
 if branch is None or bytes(branch.bytes)!=b'\x74\x0f'or branch.operands[0].imm!=unlink+10:raise LinkFailure('constructor_unlink_guard')
 test=next((i for i in rows if i.address+i.size==unlink-7),None)
 if test is None:raise LinkFailure('constructor_flag_guard')
 flag=bytes(test.bytes)
 if flag!=bytes.fromhex('807dff00')or bytes.fromhex('8855ff')not in code[op+12:offset]:raise LinkFailure('constructor_stack_flag_missing')
 if code[offset+7:offset+10]!=bytes.fromhex('83c40c'):raise LinkFailure('constructor_frame_stack_restore')
 tail=code[offset+10:]
 if tail[:2]in(bytes.fromhex('8bc3'),bytes.fromhex('8bc6'),bytes.fromhex('8bc7')):tail=tail[2:]
 restore=bytes(x+8 for x in reversed(saved))+bytes.fromhex('8be55d')
 if not tail.startswith(restore):raise LinkFailure('constructor_register_restore')
 ret=tail[len(restore):]
 if ret!=bytes.fromhex('c21400'):raise LinkFailure('constructor_return_shape')
 for target in helpers:
  calls=[i for i in rows if i.mnemonic=='call'and len(i.operands)==1 and i.operands[0].type==X86_OP_IMM and i.operands[0].imm==target]
  if len(calls)!=1:raise LinkFailure('constructor_duplicate_runtime_call')
 allowed=RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS|{'movsd'}
 for ins in rows:
  if ins.mnemonic=='movsd'and bytes(ins.bytes)!=b'\xa5':raise LinkFailure('constructor_non_integer_copy')
  if ins.mnemonic not in allowed:raise LinkFailure('constructor_instruction_not_supported',ins.mnemonic)
  if ins.group(capstone.CS_GRP_JUMP):
   if len(ins.operands)!=1 or ins.operands[0].type!=X86_OP_IMM or not address<=ins.operands[0].imm<end:raise LinkFailure('constructor_external_or_indirect_branch')
  if ins.group(capstone.CS_GRP_CALL)and ins.operands[0].type!=X86_OP_IMM:
   o=ins.operands[0]
   if o.size!=4 or not(o.type==X86_OP_REG or o.type==X86_OP_MEM and(o.mem.base or o.mem.index)):raise LinkFailure('constructor_indirect_call_shape')
 fields=address_fields(rows,address,pe)
 for ins in rows:
  if not(ins.group(capstone.CS_GRP_CALL)or ins.group(capstone.CS_GRP_JUMP)):
   relocated=any(not f.relative and f.kind=='image_immediate'and f.offset==ins.address-address+ins.imm_offset for f in fields)
   if not relocated and any(o.type==X86_OP_IMM and image_contains(pe,o.imm&0xffffffff)for o in ins.operands):raise LinkFailure('constructor_unrelocated_image_immediate')
 closed_cfg(rows,address,fields)
 return code,{'kind':'d7_descriptor_point_constructor12_v1','entry':address,'end':end,'classcreate':helpers[0],'afterconstruction':helpers[1],'fs_unlink':unlink,'allocation_guard':address+op,'saved_flag':flag.hex(),'prologue':prefix.hex()}

def constructor_body(pe,address,upper,helpers):
 from constructor_bounds import constructor_body as legacy
 try:return legacy(pe,address,upper,helpers)
 except LinkFailure as error:
  if str(error)!='constructor_prologue':raise
  return framed_constructor_body(pe,address,upper,helpers)
