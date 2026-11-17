"""Independent PE32 Delphi VMT inventory for D7 and later 88-byte headers."""
import re
import struct
import pefile


def inventory(raw):
    pe = pefile.PE(data=raw)
    if pe.FILE_HEADER.Machine != 0x14c:
        raise ValueError('Only PE32 IA-32 metadata supported')
    base = pe.OPTIONAL_HEADER.ImageBase
    found = {}
    for section in pe.sections:
        data = section.get_data()
        for offset in range(0, len(data) - 88, 4):
            start = base + section.VirtualAddress + offset
            for size in (76, 88):
                vmt = start + size
                if struct.unpack_from('<I', data, offset)[0] != vmt:
                    continue
                try:
                    # Both profiles have eight initial metadata pointers before
                    # class name, instance size and indirect parent. Later VMTs
                    # add TObject methods, shifting negative offsets by 12.
                    pointer, instance_size, parent_indirect = struct.unpack_from('<III', data, offset + 32)
                    length = pe.get_data(pointer - base, 1)[0]
                    name = pe.get_data(pointer - base + 1, length).decode('ascii')
                    if not (1 <= length <= 120 and 4 <= instance_size < 1_000_000 and re.fullmatch(r'[A-Za-z_]\w*', name)):
                        continue
                    parent = struct.unpack('<I', pe.get_data(parent_indirect - base, 4))[0] if parent_indirect else 0
                    found[vmt] = {'name': name, 'vmt': f'{vmt:08X}', 'size': instance_size,
                                  'parent_vmt': f'{parent:08X}', 'header_size': size}
                except (ValueError, IndexError, UnicodeError, struct.error, pefile.PEFormatError):
                    continue
    for row in found.values():
        parent = found.get(int(row['parent_vmt'], 16))
        row['parent_name'] = parent['name'] if parent else None
    return sorted(found.values(), key=lambda r: r['vmt'])
