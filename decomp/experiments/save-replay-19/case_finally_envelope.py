"""One exact D7 finally envelope, independent of the guarded case's data bytes.

The caller must additionally decode the complete reachable CFG and validate every
case cell/guard/relocation. This module never linear-decodes or masks table data.
It accepts no constructors, extra frames, except tables or noncanonical cleanup.
"""
import struct
import capstone
from capstone.x86_const import X86_OP_IMM,X86_OP_MEM
from address_link import LinkFailure,relocation_types


def fail(reason):raise LinkFailure('case_finally_'+reason)
def layout(pe,raw,start,upper,handlers):
 if raw[:3]!=bytes.fromhex('558bec')or len(handlers)!=1:fail('header_or_runtime')
 md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);md.detail=True
 reloc=relocation_types(pe);signature=bytes.fromhex('33c05568');found=[]
 for off in range(min(len(raw)-13,80)):
  if raw[off:off+4]!=signature:continue
  handler=struct.unpack_from('<I',raw,off+4)[0]
  if raw[off+8:off+14]!=bytes.fromhex('64ff30648920'):continue
  if reloc.get(start+off+4)!=3 or not start+off+14<handler<upper:fail('registration_relocation_or_target')
  found.append((off,handler))
 if len(found)!=1:fail('registration_count')
 off,handler=found[0];prefix=list(md.disasm(raw[:off+14],start))
 if sum(i.size for i in prefix)!=off+14:fail('registration_prefix_decode')
 boundaries={i.address for i in prefix}
 if start+off not in boundaries:fail('registration_boundary')
 saved=[i.op_str for i in prefix if i.mnemonic=='push' and i.op_str in ('ebx','esi','edi')]
 if len(saved)!=len(set(saved))or not saved:fail('saved_registers')
 expected_fs={start+off+8,start+off+11}
 actual_fs={i.address for i in prefix if any(o.type==X86_OP_MEM and o.mem.segment for o in i.operands)}
 if actual_fs!=expected_fs:fail('prefix_fs')
 tail=list(md.disasm(raw[handler-start:handler-start+80],handler))
 if len(tail)<4:fail('thunk_decode')
 first,back=tail[:2]
 if first.mnemonic!='jmp'or first.size!=5 or back.mnemonic!='jmp'or back.size!=2:fail('thunk_shape')
 if any(len(i.operands)!=1 or i.operands[0].type!=X86_OP_IMM for i in (first,back)):fail('thunk_operands')
 if first.operands[0].imm!=handlers[0]:fail('runtime_identity')
 continuation=handler+7;cleanup=back.operands[0].imm
 unlink=bytes.fromhex('33c05a595964891068')+struct.pack('<I',continuation)
 positions=[q for q in range(handler-start)if raw.startswith(unlink,q)]
 if len(positions)!=1:fail('unlink_count')
 unlink_off=positions[0]
 if reloc.get(start+unlink_off+9)!=3 or cleanup!=start+unlink_off+len(unlink)or not start+off+14<start+unlink_off<cleanup<handler:fail('unlink_or_cleanup_target')
 # Cleanup has no case table: admit only one contiguous direct-call/fallthrough
 # sequence ending in RET immediately before the registered handler.
 clean=list(md.disasm(raw[cleanup-start:handler-start],cleanup))
 if not clean or sum(i.size for i in clean)!=handler-cleanup or clean[-1].mnemonic!='ret'or clean[-1].size!=1:fail('cleanup_decode_or_end')
 for i in clean[:-1]:
  if i.group(capstone.CS_GRP_JUMP)or i.group(capstone.CS_GRP_RET)or i.group(capstone.CS_GRP_INT):fail('cleanup_control_flow')
  if i.group(capstone.CS_GRP_CALL)and(len(i.operands)!=1 or i.operands[0].type!=X86_OP_IMM):fail('cleanup_call')
  if any(o.type==X86_OP_MEM and o.mem.segment for o in i.operands):fail('cleanup_segment')
 # The normal continuation restores precisely the registers saved in the
 # prologue, resets the established EBP frame, then returns with explicit ABI.
 ep=tail[2:];wanted=list(reversed(saved));used=[]
 if ep and len(ep[0].bytes)==3 and ep[0].bytes[:2]==b'\x8b\x45' and ep[0].bytes[2]>=0x80:used.append(ep.pop(0))
 for register in wanted:
  if not ep or ep[0].mnemonic!='pop'or ep[0].op_str!=register:fail('restore_registers')
  used.append(ep.pop(0))
 if ep and ep[0].bytes==bytes.fromhex('8be5'):used.append(ep.pop(0))
 if len(ep)<2 or ep[0].bytes!=b'\x5d'or ep[1].mnemonic!='ret'or ep[1].size not in (1,3):fail('epilogue')
 used+=ep[:2];end=used[-1].address+used[-1].size
 if end>upper:fail('map_bound')
 return {'start':start,'old_end':handler,'end':end,'handler':handler,'runtime':handlers[0],'cleanup':cleanup,'continuation':continuation,'epilogue_kind':'ordinary','registration':start+off,'unlink':start+unlink_off,'fs_instructions':[start+off+8,start+off+11,start+unlink_off+5],'saved_registers':saved,'envelope_instructions':[[i.address,i.size]for i in prefix+clean+tail[:2]+used]}
