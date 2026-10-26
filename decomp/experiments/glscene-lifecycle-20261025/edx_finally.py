"""One exact D7 EDX-zeroed ReadState finally frame, never a general FS mode."""
import struct
import capstone
from address_link import LinkFailure,address_fields,closed_cfg,decode,image_bytes,relocation_types
from graph_link import RECOVERY_INTEGER_OPS
def readstate_body(pe,address,upper,handlers):
 raw=image_bytes(pe,address,upper-address);relocs=relocation_types(pe)
 if not raw.startswith(bytes.fromhex('558bec83c4f853')):raise LinkFailure('edx_finally_prologue')
 sig=bytes.fromhex('33d25568');positions=[i for i in range(len(raw))if raw.startswith(sig,i)]
 if len(positions)!=1:raise LinkFailure('edx_finally_registration')
 off=positions[0];handler=struct.unpack_from('<I',raw,off+4)[0]
 if relocs.get(address+off+4)!=3 or raw[off+8:off+14]!=bytes.fromhex('64ff32648922'):raise LinkFailure('edx_finally_registration')
 if not address+off+14<handler<upper:raise LinkFailure('edx_finally_handler_bound')
 h=handler-address;tail=raw[h:h+7]
 if len(tail)!=7 or tail[0]!=0xe9 or tail[5]!=0xeb:raise LinkFailure('edx_finally_handler_shape')
 runtime=handler+5+struct.unpack('<i',tail[1:5])[0]
 if runtime not in handlers:raise LinkFailure('edx_finally_runtime_identity')
 cleanup=handler+7+struct.unpack('<b',tail[6:7])[0];continuation=handler+7
 unlink=bytes.fromhex('33c05a595964891068')+struct.pack('<I',continuation)
 places=[i for i in range(h)if raw.startswith(unlink,i)]
 if len(places)!=1:raise LinkFailure('edx_finally_unlink')
 u=places[0]
 if cleanup!=address+u+len(unlink)or relocs.get(address+u+9)!=3:raise LinkFailure('edx_finally_cleanup_identity')
 if raw[h-1:h]!=b'\xc3'or raw[h+7:h+12]!=bytes.fromhex('5b59595dc3'):raise LinkFailure('edx_finally_continuation')
 end=handler+12;code=raw[:end-address];instructions=decode(code,address)
 allowed_fs={address+off+8:bytes.fromhex('64ff32'),address+off+11:bytes.fromhex('648922'),address+u+5:bytes.fromhex('648910')}
 seen={}
 for ins in instructions:
  if ins.mnemonic not in RECOVERY_INTEGER_OPS:raise LinkFailure('edx_finally_instruction')
  if any(o.type==capstone.x86_const.X86_OP_MEM and o.mem.segment for o in ins.operands):seen[ins.address]=bytes(ins.bytes)
  if ins.group(capstone.CS_GRP_JUMP):
   if len(ins.operands)!=1 or ins.operands[0].type!=capstone.x86_const.X86_OP_IMM:raise LinkFailure('edx_finally_indirect_branch')
   dest=ins.operands[0].imm
   if not address<=dest<end and not(ins.address==handler and dest==runtime):raise LinkFailure('edx_finally_external_branch')
 if seen!=allowed_fs:raise LinkFailure('edx_finally_extra_segment_instruction')
 fields=address_fields(instructions,address,pe);closed_cfg(instructions,address,fields,handlers)
 return code,{'kind':'d7_edx_zeroed_readstate_finally','entry':address,'end':end,'handler':handler,'runtime':runtime,'cleanup':cleanup,'continuation':continuation,'registration':address+off,'unlink':address+u,'fs_instructions':sorted(seen)}
