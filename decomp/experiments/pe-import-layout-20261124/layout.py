import struct


def render(imports, section_rva, strings=None):
    """Delphi 7 import descriptors, IAT, and WORD-aligned hint/name records."""
    iat = (len(imports) + 1) * 20
    names = iat + sum(4 * (len(symbols) + 1) for dll, symbols in imports)
    section = bytearray(names)

    def append_name(name):
        offset = len(section)
        section.extend(name.encode("ascii") + b"\0")
        if strings is not None:
            strings.append((offset, len(section)))
        if len(section) % 2:
            section.append(0)
        return section_rva + offset

    for index, (dll, symbols) in enumerate(imports):
        dll_rva = append_name(dll)
        struct.pack_into("<5I", section, index * 20, 0, 0, 0, dll_rva, section_rva + iat)
        for symbol in symbols:
            if isinstance(symbol, int):
                address = 0x80000000 | symbol
            else:
                address = section_rva + len(section)
                section.extend(b"\0\0")
                append_name(symbol)
            struct.pack_into("<I", section, iat, address)
            iat += 4
        iat += 4
    return bytes(section)
