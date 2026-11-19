"""Verify both linked Delphi finally frames of the Unicode window creator."""
from struct import pack

from address_link import address_fields, closed_cfg, relocation_types
from capstone.x86_const import X86_OP_MEM, X86_REG_FS
from trial import require, v


SIZE = 451


def bounded(image, start, upper, runtime):
    end = start + SIZE
    require(end <= upper, 'Unicode window creator exceeds its owner bound')
    raw = v.image_bytes(image, start, SIZE)
    instructions = v.decode(raw, start)
    by_address = {instruction.address: instruction for instruction in instructions}
    relocs = relocation_types(image)
    require(raw[:3] == b'\x55\x8b\xec' and raw[-3:] == b'\xc2\x04\x00',
            'Window creator parameter cleanup differs')
    frames, expected_fs = [], set()
    for entry, unlink in ((0x14, 0x19F), (0xEA, 0x173)):
        register = start + entry
        restore = start + unlink
        require(raw[entry:entry + 4] == bytes.fromhex('33c05568') and
                raw[entry + 8:entry + 14] == bytes.fromhex('64ff30648920') and relocs.get(register + 4) == 3,
                'Delphi finally registration differs')
        handler = v.s.ptr(image, register + 4)
        continuation = handler + 7
        require(register < restore < handler < continuation < end and handler in by_address,
                'Unicode window finally handler escapes its body')
        thunk, back = by_address[handler], by_address[handler + 5]
        require(thunk.mnemonic == back.mnemonic == 'jmp' and thunk.size == 5 and back.size == 2 and
                thunk.operands[0].imm == runtime, 'Unicode window finally runtime differs')
        suffix = bytes.fromhex('33c05a595964891068') + pack('<I', continuation)
        cleanup = restore + len(suffix)
        require(raw[unlink:unlink + len(suffix)] == suffix and relocs.get(restore + 9) == 3 and
                back.operands[0].imm == cleanup and by_address[handler - 1].bytes == b'\xc3',
                'Finally continuation or normal cleanup differs')
        expected_fs.update((register + 8, register + 11, restore + 5))
        frames.append(dict(registration=register, unlink=restore, handler=handler, cleanup=cleanup,
                           continuation=continuation))
    outer, inner = frames
    require(inner['continuation'] <= outer['unlink'], 'Unicode window finally frames are not nested')
    actual_fs = set()
    for instruction in instructions:
        for operand in instruction.operands:
            if operand.type == X86_OP_MEM and operand.mem.segment:
                require(operand.mem.segment == X86_REG_FS, 'Unexpected x86 segment in Unicode window creation')
                actual_fs.add(instruction.address)
    require(actual_fs == expected_fs, 'Unhandled Delphi exception bookkeeping')
    fields = address_fields(instructions, start, image)
    closed_cfg(instructions, start, fields, (runtime,))
    return raw, dict(end=end, upper_bound=upper, frames=frames, fs_instructions=sorted(actual_fs),
                     instructions=[[i.address - start, i.size] for i in instructions])
