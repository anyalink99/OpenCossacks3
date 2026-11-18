"""Bound a D7 stream reader with one sequential and two nested finally frames."""
import struct

from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_REG_FS
from address_link import LinkFailure, address_fields, closed_cfg, decode, image_bytes, relocation_types

PROFILE = 'd7-map-imagelist-d3-sequential-and-nested-finally-v1'
REGISTER = bytes.fromhex('33c05568')
PUSH_FS = bytes.fromhex('64ff30648920')
UNLINK = bytes.fromhex('33c05a595964891068')
EPILOGUE = bytes.fromhex('5e5b8be55dc3')


def bounded(pe, start, upper, runtime):
    if not start < upper <= start + 4096:
        raise LinkFailure('imagelist_d3_upper_invalid')
    raw = image_bytes(pe, start, upper - start)
    if not raw.startswith(bytes.fromhex('558bec')):
        raise LinkFailure('imagelist_d3_prologue_missing')
    epilogue = raw.find(EPILOGUE)
    if epilogue < 0 or raw.find(EPILOGUE, epilogue + 1) >= 0:
        raise LinkFailure('imagelist_d3_epilogue_not_unique')
    code = raw[:epilogue + len(EPILOGUE)]
    end = start + len(code)
    instructions = decode(code, start)
    by_address = {ins.address: ins for ins in instructions}
    relocs = relocation_types(pe)
    frames = []
    fs_addresses = set()

    for ins in instructions:
        registration = ins.address
        offset = registration - start
        if not code.startswith(REGISTER, offset):
            continue
        if not code.startswith(PUSH_FS, offset + 8) or relocs.get(registration + 4) != 3:
            raise LinkFailure('imagelist_d3_registration_encoding')
        handler, = struct.unpack_from('<I', code, offset + 4)
        jump = by_address.get(handler)
        back = by_address.get(handler + 5)
        if (not jump or not back or jump.mnemonic != 'jmp' or jump.size != 5
                or jump.operands[0].type != X86_OP_IMM or jump.operands[0].imm != runtime
                or back.mnemonic != 'jmp' or back.size != 2 or back.operands[0].type != X86_OP_IMM):
            raise LinkFailure('imagelist_d3_handler_encoding')
        continuation = handler + 7
        unregister = UNLINK + struct.pack('<I', continuation)
        unlink_offset = code.find(unregister)
        unlink = start + unlink_offset
        cleanup = unlink + len(unregister)
        if (unlink_offset < 0 or code.find(unregister, unlink_offset + 1) >= 0
                or unlink not in by_address or relocs.get(unlink + 9) != 3
                or not registration < unlink < cleanup < handler < continuation < end):
            raise LinkFailure('imagelist_d3_unlink_encoding')
        if (back.operands[0].imm != cleanup or handler - 1 not in by_address
                or bytes(by_address[handler - 1].bytes) != b'\xc3'):
            raise LinkFailure('imagelist_d3_cleanup_return')
        fs_addresses.update((registration + 8, registration + 11, unlink + 5))
        frames.append(dict(registration=registration, unlink=unlink, cleanup=cleanup,
                           handler=handler, continuation=continuation))

    if len(frames) != 3:
        raise LinkFailure('imagelist_d3_frame_count')
    initial, outer, inner = frames
    if not initial['continuation'] < outer['registration'] < inner['registration'] < inner['continuation'] <= outer['unlink']:
        raise LinkFailure('imagelist_d3_frame_topology')
    if outer['continuation'] >= start + epilogue:
        raise LinkFailure('imagelist_d3_missing_error_path')
    segments = {(ins.address, op.mem.segment) for ins in instructions for op in ins.operands
                if op.type == X86_OP_MEM and op.mem.segment}
    if segments != {(address, X86_REG_FS) for address in fs_addresses}:
        raise LinkFailure('imagelist_d3_unowned_segment_access')
    if instructions[-1].mnemonic != 'ret' or start + epilogue not in by_address:
        raise LinkFailure('imagelist_d3_epilogue_encoding')

    closed_cfg(instructions, start, address_fields(instructions, start, pe), [runtime])
    return code, dict(profile=PROFILE, frames=frames, end=end, upper_bound=upper,
                      fs_instructions=sorted(fs_addresses))
