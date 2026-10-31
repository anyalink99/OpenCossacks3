"""Independent bounds profile for D7 packed 13-byte record copies.
The existing bounds/checker modules are unchanged. Only exact implicit A4/A5
string instructions are added; complete MAP ownership, reachable contiguous CFG,
relocations, segment checks and the unchanged final prove_body remain mandatory.
"""
from collections import deque
import capstone
from capstone.x86_const import X86_OP_IMM,X86_OP_MEM,X86_OP_REG
from address_link import LinkFailure,image_bytes,image_contains,decode,address_fields,closed_cfg
from graph_link import INTEGER_OPS,RECOVERY_INTEGER_OPS,RECOVERY_X87_OPS
def bounded_body(pe, address, upper, profile='graph', finally_handlers=()):
    """Walk reachable CFG up to MAP bounds; require contiguous complete bytes."""
    if profile not in ('graph','recovery'):
        raise ValueError('Unknown bounds profile')
    supported = INTEGER_OPS if profile=='graph' else RECOVERY_INTEGER_OPS | RECOVERY_X87_OPS | {'movsb','movsd','rep movsd'}
    if not address < upper or upper-address>65536:
        raise LinkFailure('compiled_map_bound_invalid')
    md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    md.detail=True
    raw=image_bytes(pe,address,upper-address)
    seh=None
    if profile=='recovery':
        from recovery_seh import finally_layout
        seh=finally_layout(pe,raw,address,upper,finally_handlers)
    pending=deque([address])
    if seh:
        pending.extend([seh['handler'],seh['continuation']])
    visited={}
    while pending:
        at=pending.popleft()
        if at in visited:
            continue
        if not address<=at<upper or len(visited)>=2048:
            raise LinkFailure('compiled_cfg_exceeds_map_bound',hex(at))
        ins=next(md.disasm(raw[at-address:],at,count=1),None)
        if ins is None or ins.address+ins.size>upper:
            raise LinkFailure('compiled_cfg_decode_failed',hex(at))
        if any(lo<at+ins.size and at<lo+previous.size for lo,previous in visited.items()):
            raise LinkFailure('compiled_cfg_gap_or_overlapping_instructions',hex(at))
        if ins.mnemonic not in supported:
            raise LinkFailure('graph_instruction_not_supported',ins.mnemonic)
        # Exact recovery may contain D7's unrolled or counted record copies.
        # Admit only the implicit 32-bit string encodings, never SSE MOVSD,
        # segment/address/operand overrides or a generic REP instruction class.
        string_copy=(profile=='recovery' and
                     (ins.mnemonic,bytes(ins.bytes)) in (('movsb',b'\xa4'),('movsd',b'\xa5'),('rep movsd',b'\xf3\xa5')))
        if ins.mnemonic in ('movsb','movsd','rep movsd') and not string_copy:
            raise LinkFailure('recovery_movsd_encoding_not_supported')
        if ins.prefix[1] and not string_copy and (not seh or at not in seh['fs_instructions']):
            raise LinkFailure('packed_record_unowned_segment_prefix')
        if any(op.type==X86_OP_MEM and op.mem.segment for op in ins.operands):
            if not string_copy and (not seh or at not in seh['fs_instructions']):
                raise LinkFailure('graph_segment_or_seh_reference')
        visited[at]=ins
        if ins.group(capstone.CS_GRP_RET):
            continue
        jump=ins.group(capstone.CS_GRP_JUMP)
        call=ins.group(capstone.CS_GRP_CALL)
        if jump or call:
            if len(ins.operands)!=1 or ins.operands[0].type!=X86_OP_IMM:
                # An indirect CALL returns to fallthrough; an indirect JMP has
                # unknown intra-body edges and still needs a table proof.
                op=ins.operands[0] if len(ins.operands)==1 else None
                dynamic=(op is not None and op.size==4 and (op.type==X86_OP_REG or
                         (op.type==X86_OP_MEM and (op.mem.base or op.mem.index))))
                if profile!='recovery' or not call or not dynamic:
                    raise LinkFailure('graph_indirect_control_flow')
            else:
                target=ins.operands[0].imm & 0xffffffff
                if address<=target<upper:
                    pending.append(target)
                elif jump and ins.mnemonic!='jmp':
                    raise LinkFailure('graph_conditional_edge_leaves_function')
                if ins.mnemonic=='jmp':
                    if seh and at==seh['handler'] and target==seh['runtime']:
                        pending.append(at+ins.size)
                    continue
        pending.append(at+ins.size)
    end=max(i.address+i.size for i in visited.values())
    cursor=address
    for at,ins in sorted(visited.items()):
        if at!=cursor:
            raise LinkFailure('compiled_cfg_gap_or_overlapping_instructions',hex(at))
        cursor+=ins.size
    code=raw[:end-address]
    if seh and (end!=seh['end'] or not set(seh['fs_instructions']).issubset(visited)):
        raise LinkFailure('recovery_seh_incomplete_owned_frame')
    instructions=decode(code,address)
    fields=address_fields(instructions,address,pe)
    if profile=='graph' and any(not f.relative for f in fields):
        raise LinkFailure('graph_image_data_requires_relocation_backend')
    # An image-looking immediate without a relocation is not guessed scalar.
    for ins in instructions:
        if not (ins.group(capstone.CS_GRP_CALL) or ins.group(capstone.CS_GRP_JUMP)):
            relocated_immediate=any(not f.relative and f.offset==ins.address-address+ins.imm_offset
                                    and f.kind=='image_immediate' for f in fields)
            if not relocated_immediate and any(op.type==X86_OP_IMM and image_contains(pe,op.imm & 0xffffffff) for op in ins.operands):
                raise LinkFailure('graph_unrelocated_image_immediate')
    closed_cfg(instructions,address,fields,finally_handlers if seh else ())
    return code,fields
