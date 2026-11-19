"""Check the complete named WMF writer and both nested Delphi cleanup frames."""
import struct

from address_link import address_fields, closed_cfg, relocation_types
from capstone.x86_const import X86_OP_MEM, X86_REG_FS
from graph_link import RECOVERY_INTEGER_OPS, RECOVERY_X87_OPS
from trial import require, v


SIZE = 328


def bounded(image, start, upper, runtime):
    end = start + SIZE
    require(start < end <= upper, 'WMF body exceeds bound')
    code = v.image_bytes(image, start, SIZE)
    require(code[:4] == bytes.fromhex('558bec83') and code[-5:] == bytes.fromhex('5b8be55dc3'),
            'WMF function ABI or logical end changed')
    instructions = list(v.decode(code, start))
    by_address = {ins.address: ins for ins in instructions}
    require(instructions[-1].address + instructions[-1].size == end, 'Incomplete WMF decode')
    relocations = relocation_types(image)
    frames, segments = [], set()
    for offset in (136, 183):
        registration = start + offset
        require(registration in by_address and code[offset:offset + 4] == bytes.fromhex('33c05568') and
                code[offset + 8:offset + 14] == bytes.fromhex('64ff30648920') and relocations.get(registration + 4) == 3,
                'WMF frame registration or relocation differs')
        handler = struct.unpack_from('<I', code, offset + 4)[0]
        continuation = handler + 7
        require(registration < handler < continuation < end, 'WMF handler escapes the method')
        thunk, back = by_address[handler], by_address[handler + 5]
        require(thunk.mnemonic == back.mnemonic == 'jmp' and thunk.size == 5 and back.size == 2 and
                thunk.operands[0].imm == runtime, 'WMF finally runtime or backward jump differs')
        unlink = bytes.fromhex('33c05a595964891068') + struct.pack('<I', continuation)
        require(code.count(unlink) == 1, 'WMF frame unlink is not unique')
        unlink_at = start + code.index(unlink)
        cleanup = unlink_at + len(unlink)
        require(unlink_at in by_address and relocations.get(unlink_at + 9) == 3 and
                registration < unlink_at < cleanup < handler and back.operands[0].imm == cleanup and
                by_address[handler - 1].bytes == b'\xc3', 'WMF cleanup or continuation differs')
        segments.update((registration + 8, registration + 11, unlink_at + 5))
        frames.append(dict(registration=registration, unlink=unlink_at, cleanup=cleanup,
                           handler=handler, continuation=continuation))
    first, second = frames
    require(first['registration'] < second['registration'] < second['continuation'] <= first['unlink'],
            'WMF finally frames are not nested')
    actual = set()
    for ins in instructions:
        require(ins.mnemonic in RECOVERY_INTEGER_OPS | RECOVERY_X87_OPS, 'Unsupported WMF opcode')
        for operand in ins.operands:
            if operand.type == X86_OP_MEM and operand.mem.segment:
                require(operand.mem.segment == X86_REG_FS, 'Foreign segment in WMF method')
                actual.add(ins.address)
    require(actual == segments, 'Unexpected WMF exception-frame access')
    fields = address_fields(instructions, start, image)
    closed_cfg(instructions, start, fields, (runtime,))
    return code, dict(end=end, upper_bound=upper, frames=frames, fs_instructions=sorted(actual),
                      instructions=[[ins.address - start, ins.size] for ins in instructions],
                      fields=[vars(field) for field in fields])
