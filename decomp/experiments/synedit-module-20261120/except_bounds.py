"""Two exact SynEdit D7 catch-all shapes with independently verified stock resume ABI."""
import struct

from capstone.x86_const import X86_OP_MEM, X86_REG_FS

from address_link import Field, LinkFailure, address_fields, closed_cfg, decode, image_bytes, relocation_types, sha
from finally_bounds import direct_target
from graph_link import RECOVERY_INTEGER_OPS

PROFILE = 'synedit-d7-two-except-shapes-v1'
SHAPES = {
    # Registration, unlink, handler, DoneExcept call, normal target, body extent.
    'TSynEditUndoList.AddChange': (0x29, 0xaa, 0xb4, 0xc6, 0xcb, 0xd4),
    'ReadDelphiSetting': (0x2f, 0x6a, 0x74, 0x7b, 0x80, 0xab),
}


def require(condition, reason):
    if not condition:
        raise LinkFailure('synedit_except_' + reason)


def graph_for(pe, start, upper, label, runtimes):
    reg, unlink, handle, done, tail, size = SHAPES[label]
    require(start+size <= upper, 'independent_bound')
    code = image_bytes(pe, start, size)
    rows = decode(code, start)
    by_offset = {i.address-start:i for i in rows}
    relocs = relocation_types(pe)

    def registration(offset, handler, register):
        signature = bytes([0x33, 0xc0+register*9, 0x55, 0x68])
        trailer = bytes([0x64, 0xff, 0x30+register, 0x64, 0x89, 0x20+register])
        require(code.startswith(signature + struct.pack('<I', start+handler) + trailer, offset) and
                relocs.get(start+offset+4)==3 and offset in by_offset, 'registered_relocation')

    registration(reg, handle, 2)
    normal_unlink = bytes.fromhex('33c05a5959648910')
    require(code.startswith(normal_unlink, unlink) and code[unlink+8]==0xeb and
            direct_target(by_offset[unlink+8])==start+tail, 'normal_unlink_and_continue')
    require(by_offset[handle].mnemonic=='jmp' and by_offset[handle].size==5 and
            direct_target(by_offset[handle])==runtimes['any_except'], 'catch_all_runtime')
    require(by_offset[done].mnemonic=='call' and by_offset[done].size==5 and
            direct_target(by_offset[done])==runtimes['done_except'] and done+5==tail, 'done_except_return')
    fs = {reg+8, reg+11, unlink+5}
    if label == 'ReadDelphiSetting':
        require(code[handle+5:done]==b'\x33\xdb', 'failed_read_returns_false')
        outer_reg, outer_handle, continuation = 0x21, 0x9b, 0xa2
        registration(outer_reg, outer_handle, 0)
        expected = normal_unlink + b'\x68' + struct.pack('<I', start+continuation)
        require(code.startswith(expected, tail) and relocs.get(start+tail+9)==3 and
                code[outer_handle-1]==0xc3 and by_offset[outer_handle].mnemonic=='jmp' and
                direct_target(by_offset[outer_handle])==runtimes['finally'] and
                by_offset[outer_handle+5].mnemonic=='jmp' and
                direct_target(by_offset[outer_handle+5])==start+tail+len(expected), 'outer_finally')
        fs.update((outer_reg+8, outer_reg+11, tail+5))
        require(code.endswith(bytes.fromhex('8bc35f5e5b59595dc3')), 'read_epilogue')
    else:
        require(code[handle+5:handle+9]==bytes.fromhex('8b45f8e8')
                and by_offset[0xc1].mnemonic=='call' and direct_target(by_offset[0xc1])==runtimes['raise_again'],
                'undo_cleanup_and_reraise')
        require(code[tail:]==bytes.fromhex('5f5e5b59595dc20c00'), 'undo_epilogue')
    actual_fs = set()
    for i in rows:
        require(i.mnemonic in RECOVERY_INTEGER_OPS, 'unexpected_opcode_'+i.mnemonic)
        for op in i.operands:
            if op.type==X86_OP_MEM and op.mem.segment:
                require(op.mem.segment==X86_REG_FS, 'unexpected_segment')
                actual_fs.add(i.address-start)
    require(actual_fs==fs, 'complete_fs_ownership')
    fields = address_fields(rows, start, pe)
    resume = Field(0, 0, 'verified_any_except_resume', start+handle+5, False)
    closed_cfg(rows, start, fields+[resume], (runtimes['finally'],))
    graph = dict(profile=PROFILE, instructions=[[i.address-start,i.size] for i in rows],
                 fs_sites=sorted(fs), catch_handler=handle, catch_resume=handle+5,
                 catch_done=done, catch_normal_skip=tail)
    return code, rows, fields, graph


def prove(compiled, native, ca, va, cu, nu, label, bindings, runtimes):
    rc, rn, _ = runtimes
    code, ins, fields, cg = graph_for(compiled, ca, cu, label, rc)
    raw, _, n_fields, ng = graph_for(native, va, nu, label, rn)
    require(cg==ng, 'complete_cfg_differs')
    layout = lambda fs: [(f.offset,f.width,f.kind,f.relative,f.read_width,f.literal_read) for f in fs]
    require(layout(fields)==layout(n_fields), 'address_operand_layout')
    linked = bytearray(code)
    patches = []
    for a, b in zip(fields, n_fields):
        if ca <= a.target < ca+len(code):
            require(b.target-va == a.target-ca and any(i.address == a.target for i in ins),
                    'paired_internal_instruction')
            evidence = 'same internal instruction'
        else:
            require(bindings.get(a.target) == b.target, 'unproved_dependency_%08x_%08x'%(a.target,b.target))
            evidence = 'pinned_symbol_binding'
        target = b.target
        if a.relative:
            owner, = [i for i in ins if i.address <= ca+a.offset < i.address+i.size]
            target -= va+owner.address-ca+owner.size
            require(-(1<<(8*a.width-1)) <= target < (1<<(8*a.width-1)), 'relative_width')
        encoded = (target % (1<<(8*a.width))).to_bytes(a.width, 'little')
        linked[a.offset:a.offset+a.width] = encoded
        patches.append(dict(offset=a.offset, width=a.width, kind=a.kind, compiled_target=a.target,
                            native_target=b.target, native_field_hex=encoded.hex(), evidence=evidence))
    require(linked == raw, 'non_address_bytes')
    return dict(va=va, compiled_va=ca, size=len(code), code=code.hex(), native=raw.hex(),
                compiled_sha256=sha(code), native_sha256=sha(raw), graph=cg, native_graph=ng,
                patches=patches)
