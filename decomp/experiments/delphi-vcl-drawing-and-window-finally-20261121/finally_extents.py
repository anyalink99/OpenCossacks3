"""Bound separate and nested Delphi finally frames before strict link proof."""
from itertools import combinations
import struct
import capstone
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_REG_FS
from address_link import LinkFailure, address_fields, closed_cfg, decode, image_bytes, relocation_types
from graph_link import RECOVERY_INTEGER_OPS, RECOVERY_X87_OPS


def bounded(pe,start,top,handler_runtime):
    def require(condition,why):
        if not condition:
            raise LinkFailure('paired_finally_'+why)
    require(start < top <= start+16384, 'map_extent')
    raw = image_bytes(pe,start,top-start)
    require(raw.startswith(bytes.fromhex('558bec')), 'ebp_prologue')
    relocs = relocation_types(pe)
    registrations = []
    terminal_thunks = []
    fs = set()
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    decoder.detail = True
    for offset in range(len(raw)-13):
        if raw[offset]!=0x33 or raw[offset+2:offset+4]!=b'\x55\x68':
            continue
        register = {0xc0:0,0xc9:1,0xd2:2}.get(raw[offset+1])
        if register is None:
            continue
        if raw[offset+8:offset+14]!=bytes([0x64,0xff,0x30+register,0x64,0x89,0x20+register]):
            continue
        require(relocs.get(start+offset+4)==3,'relocated_fs_registration')
        handler = struct.unpack_from('<I',raw,offset+4)[0]
        h = handler-start
        require(offset+14<=h<top-start-7 and raw[h]==0xe9 and raw[h+5]==0xeb and raw[h-1]==0xc3,
                'handler_and_cleanup_encoding')
        require(handler+5+struct.unpack_from('<i',raw,h+1)[0]==handler_runtime,'finally_dispatch')
        continuation = handler+7
        cleanup = continuation+struct.unpack_from('<b',raw,h+6)[0]
        u = cleanup-start-13
        require(offset+14<=u<cleanup-start<h and raw[u:u+9]==bytes.fromhex('33c05a595964891068')
                and relocs.get(start+u+9)==3,
                'typed_unlink_and_continuation')
        normal_resume=relocations_at(raw,u+9)
        require(continuation<=normal_resume<top,'forward_normal_cleanup_resume')
        terminal_thunks.append(continuation)
        fs.update([start+offset+8,start+offset+11,start+u+5])
        registrations.append(dict(register=register,registration=start+offset,unlink=start+u,cleanup=cleanup,
                                  handler=handler,continuation=continuation,normal_resume=normal_resume))
    require(1<=len(registrations)<=12 and len(fs)==3*len(registrations),'independent_fs_sites')
    for a,b in combinations(registrations,2):
        require(b['continuation']<=a['unlink'] or b['registration']>=a['continuation'],'frame_overlap')
    continuation=max(terminal_thunks)
    instructions=[]
    for ins in decoder.disasm(raw[continuation-start:],continuation):
        instructions.append(ins)
        if ins.mnemonic=='ret':
            break
    require(instructions and instructions[-1].mnemonic=='ret','bounded_return')
    end = instructions[-1].address+instructions[-1].size
    code = raw[:end-start]
    instructions = decode(code,start)
    boundaries={q.address for q in instructions}
    require(all(f[k] in boundaries for f in registrations for k in ('registration','unlink','cleanup','handler','continuation','normal_resume')),
            'valid_eh_instruction_edges')
    found = set()
    for item in instructions:
        copy=bytes(item.bytes) in (b'\xa5',b'\xf3\xa5')
        require(item.mnemonic in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS or copy,'opcode_'+item.mnemonic)
        for op in item.operands:
            if op.type==X86_OP_MEM and op.mem.segment and not copy:
                require(op.mem.segment==X86_REG_FS,'other_seg')
                found.add(item.address)
        if item.group(capstone.CS_GRP_JUMP):
            require(len(item.operands)==1 and item.operands[0].type==X86_OP_IMM, 'indirect_jump')
            target=item.operands[0].imm
            require(start<=target<end or (target==handler_runtime and any(item.address==f['handler'] for f in registrations)),
                    'unexpected_external_branch')
    require(fs==found,'complete_fs_ownership')
    fields=address_fields(instructions,start,pe)
    closed_cfg(instructions,start,fields,(handler_runtime,))
    return code,dict(profile='paired_delphi_finally_forward_normal_resume',upper_bound=top,end=end,frames=registrations,
                     fs_sites=sorted(fs),instructions=[[q.address-start,q.size] for q in instructions])


def relocations_at(raw,offset):
    return struct.unpack_from('<I',raw,offset)[0]
