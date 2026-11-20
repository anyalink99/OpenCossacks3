"""Build the read-only address_link lookup on authenticated Delphi PE32 images."""
import struct

import pefile
from address_link import load_pe


class IndexedPE(pefile.PE):
    """Expose the raw relocation directory on demand for direct PE consumers."""
    def __getattr__(self, name):
        if name == 'DIRECTORY_ENTRY_BASERELOC':
            self.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_BASERELOC']])
            if name in vars(self):
                return vars(self)[name]
        raise AttributeError(name)


def highlow_index(raw, image_base, image_size):
    """Return a lossless lookup for ordered HIGHLOW pages, or None for another PE layout."""
    types = {}
    cursor = 0
    last_page = -1
    while cursor < len(raw):
        if len(raw) - cursor < 8:
            raise ValueError('Truncated PE relocation header')
        page, size = struct.unpack_from('<II', raw, cursor)
        end = cursor + size
        if size < 8 or size % 2 or size > image_size or end > len(raw):
            raise ValueError('Invalid PE relocation block size')
        if page <= last_page or page % 4096 or page >= image_size:
            return None
        last_page = page
        last_offset = -1
        padding = False
        for (word,) in struct.iter_unpack('<H', raw[cursor + 8:end]):
            if word == 0:
                # Delphi terminates a page with zero padding; the native image can repeat it.
                padding = True
                continue
            kind, offset = word >> 12, word & 0xfff
            if kind != 3 or padding or offset <= last_offset or page + offset + 4 > image_size:
                return None
            types[image_base + page + offset] = kind
            last_offset = offset
        cursor = end
    return types


def load_indexed_pe(data):
    pe = IndexedPE(data=data, fast_load=True)
    header = pe.OPTIONAL_HEADER
    slot = pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_BASERELOC']
    if header.Magic != 0x10b or pe.FILE_HEADER.Machine != 0x14c or len(header.DATA_DIRECTORY) <= slot:
        return load_pe(data)
    directory = header.DATA_DIRECTORY[slot]
    if not directory.VirtualAddress or not directory.Size:
        return load_pe(data)
    end_rva = directory.VirtualAddress + directory.Size
    section = pe.get_section_by_rva(directory.VirtualAddress)
    if section is None or not section.contains_rva(end_rva - 1) or end_rva > header.SizeOfImage:
        return load_pe(data)
    raw = pe.get_data(directory.VirtualAddress, directory.Size)
    if len(raw) != directory.Size:
        raise ValueError('Truncated PE relocation directory')
    types = highlow_index(raw, header.ImageBase, header.SizeOfImage)
    if types is None:
        return load_pe(data)
    pe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_'+name]
                                          for name in ('EXPORT', 'IMPORT')])
    pe._c3_relocation_types = types
    # Page and offset monotonicity were checked while reading. address_link uses bisect on this list.
    pe._c3_relocation_addresses = list(types)
    return pe
