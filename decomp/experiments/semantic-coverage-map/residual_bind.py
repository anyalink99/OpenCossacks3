"""Validate file extents read by the PE entry wrapper's own copy loops."""
import struct

from residual_layout import call_target
from verify_terrain_borders import require


def instruction(image, address):
    return next(image.decoder.disasm(image.read(address, 15), address, count=1))


def validate_reader(image, checks):
    for address, mnemonic, operands in checks:
        ins = instruction(image, address)
        require((ins.mnemonic, ins.op_str) == (mnemonic, operands),
                f'PE wrapper instruction differs at {address:#x}')


def bind_layout(image):
    """Read the wrapper header's extent fields, without interpreting its payload."""
    section = next(s for s in image.pe.sections if s.Name.rstrip(b'\0') == b'.bind')
    start = image.base + section.VirtualAddress
    end = start + section.SizeOfRawData
    entry = image.base + image.pe.OPTIONAL_HEADER.AddressOfEntryPoint
    require(call_target(instruction(image, entry + 0x1E)) == 0x96C3A0,
            'PE entry wrapper call differs')
    validate_reader(image, [
        (entry, 'call', '0x96c315'),
        (0x96C31C, 'mov', 'eax, dword ptr [esp + 0x1c]'),
        (0x96C320, 'sub', 'eax, 5'),
        (0x96C32D, 'push', 'eax'),
        (0x96C3AA, 'mov', 'dword ptr [ebp - 0x140], 0xf0'),
        (0x96C3C3, 'sub', 'ecx, 0xf0'),
        (0x96C3E4, 'mov', 'cl, byte ptr [eax]'),
        (0x96C40C, 'sub', 'ecx, 1'),
        (0x96C415, 'jmp', '0x96c3cf'),
        (0x96C4AD, 'cmp', 'dword ptr [ecx + 4], 0xc0dec0df'),
        (0x96C4D5, 'sub', 'edx, dword ptr [ecx + 0x18]'),
        (0x96C529, 'mov', 'edx, dword ptr [ecx + 0x2c]'),
        (0x96C52C, 'add', 'edx, 0xf'),
        (0x96C52F, 'and', 'edx, 0xfffffff0'),
        (0x96C56C, 'add', 'edx, dword ptr [ecx + 0x28]'),
        (0x96C5A2, 'mov', 'cl, byte ptr [eax]'),
        (0x96C5CA, 'sub', 'ecx, 1'),
        (0x96C5D3, 'jmp', '0x96c58d'),
        (0x96CF3B, 'mov', 'edx, dword ptr [ecx + 0x34]'),
        (0x96CF4D, 'add', 'ecx, dword ptr [eax + 0x30]'),
        (0x96CF80, 'mov', 'al, byte ptr [edx]'),
        (0x96CFA8, 'sub', 'eax, 1'),
        (0x96CFB1, 'jmp', '0x96cf6b'),
        (0x96D2C9, 'mov', 'eax, dword ptr [ebp + 8]'),
        (0x96D2CC, 'mov', 'dword ptr [ebp - 0x354], eax'),
        (0x96D2D2, 'mov', 'dword ptr [ebp - 0x104], 0'),
        (0x96D2F0, 'mov', 'eax, dword ptr [edx + 0x1c]'),
        (0x96D2F6, 'and', 'eax, 0xfffffff0'),
        (0x96D2F9, 'cmp', 'dword ptr [ebp - 0x104], eax'),
        (0x96D301, 'mov', 'ecx, dword ptr [ebp - 0x354]'),
        (0x96D307, 'add', 'ecx, dword ptr [ebp - 0x104]'),
        (0x96D30D, 'movzx', 'edx, byte ptr [ecx]'),
    ])

    header_at = entry - 0xF0
    encoded = struct.unpack('<60I', image.read(header_at, 0xF0))

    def field(offset):
        index = offset // 4
        return encoded[index] ^ encoded[index - 1]

    require(field(4) == 0xC0DEC0DF and field(0x10) == entry - image.base
            and entry - field(0x18) == start and field(0x40) == end - start,
            'PE wrapper header does not match the section')
    prefix = start + field(0x28)
    prefix_end = prefix + ((field(0x2C) + 15) & ~15)
    tail = start + field(0x30)
    tail_end = tail + field(0x34)
    bootstrap_end = entry + ((field(0x1C) + 15) & ~15)
    require(prefix == start < prefix_end == header_at < entry < bootstrap_end == tail < tail_end == end,
            'PE wrapper consumer ranges do not partition the section')
    return [
        (prefix, prefix_end, 'PE wrapper auxiliary record block', 'pe_wrapper_metadata'),
        (header_at, entry, 'PE wrapper header', 'pe_wrapper_metadata'),
        (entry, bootstrap_end, 'PE bootstrap region', 'pe_wrapper_bootstrap'),
        (tail, tail_end, 'PE wrapper opaque payload', 'pe_wrapper_payload'),
    ]
