"""Strict single D7 catch-all frame with verified handler+5 runtime resume.

No legacy checker is modified. This profile admits no nested frame, typed-except
table, arbitrary handler payload, external jump or unaccounted instruction.
"""
import struct
import capstone
from capstone.x86_const import X86_OP_IMM,X86_OP_MEM,X86_REG_FS
from address_link import (Field,LinkFailure,address_fields,closed_cfg,decode,
 image_bytes,relocation_types,sha)
from graph_link import RECOVERY_INTEGER_OPS

PROFILE='d7-single-empty-except-save-tail-v1'

def target(ins):
 if len(ins.operands)!=1 or ins.operands[0].type!=X86_OP_IMM:
  raise LinkFailure('tail_except_direct_target_required')
 return ins.operands[0].imm&0xffffffff

def discover(pe,start,upper,runtimes):
 if set(runtimes)!={'any_except','done_except'}:
  raise LinkFailure('tail_except_runtime_contract_missing')
 if not start<upper<=start+4096:raise LinkFailure('tail_except_upper_invalid')
 raw=image_bytes(pe,start,upper-start)
 if not raw.startswith(bytes.fromhex('558bec')):
  raise LinkFailure('tail_except_frame_pointer_required')
 relocs=relocation_types(pe);registrations=[]
 for off in range(len(raw)-13):
  # Only the two register-zero encodings emitted by the pinned compiler.
  if raw[off:off+4]not in [bytes.fromhex('33c05568'),bytes.fromhex('33d25568')]:continue
  reg=0 if raw[off+1]==0xc0 else 2
  if raw[off+8:off+14]!=bytes([0x64,0xff,0x30+reg,0x64,0x89,0x20+reg]):
   raise LinkFailure('tail_except_registration_encoding')
  if relocs.get(start+off+4)!=3:raise LinkFailure('tail_except_handler_relocation')
  handler=struct.unpack_from('<I',raw,off+4)[0]
  if not start+off+14<=handler<upper:raise LinkFailure('tail_except_handler_bound')
  registrations.append((start+off,handler))
 if len(registrations)!=1:raise LinkFailure('tail_except_exactly_one_frame')
 registration,handler=registrations[0];h=handler-start
 md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);md.detail=True
 def ins(at):
  q=next(md.disasm(raw[at-start:],at,count=1),None)
  if q is None:raise LinkFailure('tail_except_decode')
  return q
 jump=ins(handler)
 if jump.mnemonic!='jmp'or jump.size!=5 or target(jump)!=runtimes['any_except']:
  raise LinkFailure('tail_except_dispatch_identity')
 done_at=handler+5;cleanup=b''
 if raw[done_at-start:done_at-start+2]==bytes.fromhex('33db'):
  cleanup=bytes.fromhex('33db');done_at+=2
 done=ins(done_at)
 if done.mnemonic!='call'or done.size!=5 or target(done)!=runtimes['done_except']:
  raise LinkFailure('tail_except_done_identity')
 continuation=done_at+5
 unlink=handler-10
 if raw[unlink-start:unlink-start+8]!=bytes.fromhex('33c05a5959648910'):
  raise LinkFailure('tail_except_normal_unlink')
 skip=ins(unlink+8)
 if skip.mnemonic!='jmp'or skip.size!=2 or target(skip)!=continuation:
  raise LinkFailure('tail_except_normal_skip')
 if not registration+14<=unlink<handler:raise LinkFailure('tail_except_frame_order')
 cursor=continuation;epilogue=[]
 while cursor<upper:
  q=ins(cursor);epilogue.append(q);cursor+=q.size
  if bytes(q.bytes)==b'\xc3':break
  if q.mnemonic not in ['mov','movzx','pop','leave']:
   raise LinkFailure('tail_except_epilogue_shape')
 else:raise LinkFailure('tail_except_ret_missing')
 code=raw[:cursor-start];instructions=decode(code,start)
 if any(q.mnemonic not in RECOVERY_INTEGER_OPS for q in instructions):
  raise LinkFailure('tail_except_integer_opcode_required')
 rows={q.address:q for q in instructions}
 if any(at not in rows for at in [registration,handler,handler+5,done_at,continuation,unlink,unlink+8]):
  raise LinkFailure('tail_except_label_not_instruction')
 expected_fs={registration+8,registration+11,unlink+5};actual_fs=set()
 for q in instructions:
  for op in q.operands:
   if op.type==X86_OP_MEM and op.mem.segment:
    if op.mem.segment!=X86_REG_FS:raise LinkFailure('tail_except_other_segment')
    actual_fs.add(q.address)
  if q.group(capstone.CS_GRP_JUMP):
   t=target(q)
   if not start<=t<cursor and not(q.address==handler and t==runtimes['any_except']):
    raise LinkFailure('tail_except_external_jump')
  if q.group(capstone.CS_GRP_RET)and q.address!=cursor-1:
   raise LinkFailure('tail_except_extra_return')
 if expected_fs!=actual_fs:raise LinkFailure('tail_except_unregistered_fs')
 fields=address_fields(instructions,start,pe)
 # The stock dispatcher consumes its relocated handler address and resumes at
 # handler+5. runtime_identity.verify independently proves this exact ABI.
 resume=Field(0,0,'verified_any_except_resume',handler+5,False)
 closed_cfg(instructions,start,fields+[resume])
 return code,{'profile':PROFILE,'registration':registration,'handler':handler,
  'implicit_resume':handler+5,'normal_unlink':unlink,'normal_skip':skip.address,
  'done_except':done_at,'continuation':continuation,'fs_instructions':sorted(actual_fs),
  'exception_result_cleanup':cleanup.hex(),'size':len(code),'end':cursor}

def shape(pe,code,start,runtimes):
 found,contract=discover(pe,start,start+len(code),runtimes)
 if found!=code:raise LinkFailure('tail_except_trailing_bytes')
 return contract

def prove(code,at,compiled,raw,va,native,bindings,cr,nr):
 left_shape=shape(compiled,code,at,cr);right_shape=shape(native,raw,va,nr)
 if len(code)!=len(raw):raise LinkFailure('body_size_differs')
 old=decode(code,at);new=decode(raw,va)
 if [q.size for q in old]!=[q.size for q in new]:raise LinkFailure('instruction_boundaries_differ')
 a=address_fields(old,at,compiled);b=address_fields(new,va,native)
 layout=lambda fs:[(f.offset,f.width,f.kind,f.relative,f.read_width,f.literal_read)for f in fs]
 if layout(a)!=layout(b):raise LinkFailure('address_operand_layout_differs')
 boundaries={q.address-at for q in old};linked=bytearray(code);patches=[]
 for l,r in zip(a,b):
  if at<=l.target<at+len(code):
   if l.target-at not in boundaries or r.target!=va+l.target-at:
    raise LinkFailure('tail_except_internal_label_changed')
   evidence='same_internal_instruction'
  elif l.relative and l.kind=='relative_branch'and bindings.get(l.target)==r.target:
   evidence='pinned_symbol_binding'
  else:raise LinkFailure('tail_except_unapproved_reference')
  q=next(q for q in old if q.address-at<=l.offset<q.address-at+q.size)
  value=r.target-(va+q.address-at+q.size)if l.relative else r.target
  if l.relative and not -(1<<(l.width*8-1))<=value<(1<<(l.width*8-1)):
   raise LinkFailure('branch_out_of_range')
  data=(value&((1<<(l.width*8))-1)).to_bytes(l.width,'little');linked[l.offset:l.offset+l.width]=data
  patches.append({'offset':l.offset,'width':l.width,'kind':l.kind,'compiled_target':l.target,
   'native_target':r.target,'relative':l.relative,'evidence':evidence,'access_width':l.read_width,
   'literal_read':l.literal_read,'native_field_hex':data.hex(),'dependency':None})
 if bytes(linked)!=raw:raise LinkFailure('non_address_bytes_differ')
 return patches,left_shape,right_shape

def replay(code,at,compiled,va,proof,native,allow_changes=False):
 if proof.get('cfg_profile')!=PROFILE:raise LinkFailure('tail_except_profile_version')
 spans=proof['runtime_native_spans']
 if len(spans)!=2 or {s['role']for s in spans}!=set(proof['native_runtimes']):
  raise LinkFailure('tail_except_runtime_pins_missing')
 for s in spans:
  if s['va']!=proof['native_runtimes'][s['role']]or sha(image_bytes(native,s['va'],s['size']))!=s['sha256']:
   raise LinkFailure('tail_except_runtime_changed')
 if at!=proof['compiled_va']or va!=proof['native_va']or len(code)!=proof['size']:
  raise LinkFailure('tail_except_placement_changed')
 if not allow_changes and sha(code)!=proof['compiled_sha256']:raise LinkFailure('compiled_body_changed')
 shape(compiled,code,at,proof['compiled_runtimes']);instructions=decode(code,at)
 if [q.size for q in instructions]!=proof['instruction_sizes']:raise LinkFailure('edited_instruction_boundaries_changed')
 actual=[(f.offset,f.width,f.kind,f.target,f.relative,f.read_width,f.literal_read)for f in address_fields(instructions,at,compiled)]
 expected=[(p['offset'],p['width'],p['kind'],p['compiled_target'],p['relative'],p['access_width'],p['literal_read'])for p in proof['patches']]
 if actual!=expected:raise LinkFailure('edited_address_operands_changed')
 linked=bytearray(code)
 for p in proof['patches']:
  if p.get('dependency'):raise LinkFailure('tail_except_data_dependency_forbidden')
  linked[p['offset']:p['offset']+p['width']]=bytes.fromhex(p['native_field_hex'])
 linked=bytes(linked);shape(native,linked,va,proof['native_runtimes'])
 if not allow_changes and sha(linked)!=proof['native_sha256']:raise LinkFailure('linked_body_differs_from_proof')
 return linked
