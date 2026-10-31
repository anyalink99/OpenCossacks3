"""Independent exact ordinary-finally envelope for the named D7 PAK constructor.
The ordinary linker and CFG checker remain unchanged; no bytes are normalized here.
"""
import struct
from address_link import LinkFailure,decode,address_fields,closed_cfg,image_bytes,relocation_types
from capstone.x86_const import X86_OP_IMM,X86_OP_MEM,X86_REG_FS
from graph_link import RECOVERY_INTEGER_OPS
PROFILE='d7-pak-managed-constructor-bounds-v1'
def bounded(pe,at,upper,create,after,finally_runtime):
 raw=image_bytes(pe,at,upper-at)
 prefix=bytes.fromhex('558bec6a006a006a006a0053565784d2740883c4f0')
 if not raw.startswith(prefix):raise LinkFailure('pak_ctor_prologue')
 if raw[len(prefix)]!=0xe8 or at+len(prefix)+5+struct.unpack_from('<i',raw,len(prefix)+1)[0]!=create:raise LinkFailure('pak_ctor_allocate')
 # Self is EBX, allocation flag is homed at EBP-1, and the owner is EDI.
 if raw[len(prefix)+5:len(prefix)+13]!=bytes.fromhex('8bf98855ff8bd833'):raise LinkFailure('pak_ctor_homes')
 marker=bytes.fromhex('33c05568');reg=raw.find(marker,len(prefix),80)
 if reg<0 or raw[reg+8:reg+14]!=bytes.fromhex('64ff30648920'):raise LinkFailure('pak_ctor_registration')
 handler=struct.unpack_from('<I',raw,reg+4)[0];cont=handler+7
 if not at<handler<cont<upper:raise LinkFailure('pak_ctor_handler_bound')
 suffix=raw[cont-at:cont-at+34]
 expected=bytes.fromhex('8bc3807dff00740fe8')
 if not suffix.startswith(expected):raise LinkFailure('pak_ctor_after_guard')
 if cont+13+struct.unpack_from('<i',suffix,9)[0]!=after:raise LinkFailure('pak_ctor_after_identity')
 tail=bytes.fromhex('648f050000000083c40c8bc35f5e5b8be55dc20400')
 if suffix[13:]!=tail:raise LinkFailure('pak_ctor_return_unlink')
 end=cont+13+len(tail);code=raw[:end-at];ins=decode(code,at);rows={x.address:x for x in ins};relocs=relocation_types(pe)
 if relocs.get(at+reg+4)!=3:raise LinkFailure('pak_ctor_handler_relocation')
 j=rows[handler];back=rows[handler+5]
 if j.mnemonic!='jmp' or j.size!=5 or j.operands[0].type!=X86_OP_IMM or j.operands[0].imm!=finally_runtime:raise LinkFailure('pak_ctor_finally_identity')
 unlink=bytes.fromhex('33c05a595964891068')+struct.pack('<I',cont);points=[i for i in range(len(code))if code.startswith(unlink,i)]
 if len(points)!=1:raise LinkFailure('pak_ctor_unique_unlink')
 un=at+points[0];cleanup=un+len(unlink)
 if back.mnemonic!='jmp' or back.size!=2 or back.operands[0].imm!=cleanup or rows[handler-1].bytes!=b'\xc3':raise LinkFailure('pak_ctor_cleanup_backjump')
 if not at+reg<un<cleanup<handler<cont<end or relocs.get(un+9)!=3:raise LinkFailure('pak_ctor_frame_order')
 expected_fs={at+reg+8,at+reg+11,un+5,cont+13};actual_fs=set()
 for i in ins:
  if i.mnemonic not in RECOVERY_INTEGER_OPS:raise LinkFailure('pak_ctor_opcode')
  for o in i.operands:
   if o.type==X86_OP_MEM and o.mem.segment:
    if o.mem.segment!=X86_REG_FS:raise LinkFailure('pak_ctor_foreign_segment')
    actual_fs.add(i.address)
 if actual_fs!=expected_fs:raise LinkFailure('pak_ctor_unowned_fs')
 closed_cfg(ins,at,address_fields(ins,at,pe),[finally_runtime])
 return code,{'profile':PROFILE,'entry':at,'upper_bound':upper,'end':end,'registration':at+reg,'handler':handler,'continuation':cont,'cleanup':cleanup,'fs_instructions':sorted(actual_fs)}
