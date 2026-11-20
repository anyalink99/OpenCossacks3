"""Read the pinned image and the input map for an offline semantic audit."""
from bisect import bisect_left, bisect_right
from collections import defaultdict
import csv
from pathlib import Path
import struct

import capstone
import pefile

from build import ROOT, SCHEMA
from verify_terrain_borders import IMAGE, sha


class Image:
    def __init__(self, ranges):
        self.blob = (ROOT / IMAGE).read_bytes()
        self.digest = sha(self.blob)
        self.pe = pefile.PE(data=self.blob, fast_load=True)
        self.base = self.pe.OPTIONAL_HEADER.ImageBase
        self.pe.parse_data_directories([pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_BASERELOC'],
                                        pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_IMPORT']])
        self.relocations = {}
        self.references = defaultdict(list)
        for block in self.pe.DIRECTORY_ENTRY_BASERELOC:
            for entry in block.entries:
                if entry.type == pefile.RELOCATION_TYPE['IMAGE_REL_BASED_HIGHLOW']:
                    site = self.base + entry.rva
                    target = self.dword(site)
                    self.relocations[site] = target
                    self.references[target].append(site)
        self.imports = {entry.address: (group.dll.decode('ascii'), entry.name.decode('ascii'))
                        for group in self.pe.DIRECTORY_ENTRY_IMPORT for entry in group.imports
                        if entry.name}
        self.rows = []
        self.gaps = []
        self.code = []
        with Path(ranges).open(encoding='utf-8-sig', newline='') as stream:
            for row in csv.DictReader(stream):
                if not row['VA']:
                    continue
                start = int(row['VA'], 16)
                end = start + int(row['bytes'])
                offset = int(row['file_start'], 16)
                owner = int(row['owner_VA'], 16) if row['owner_VA'] else None
                name = row['section']
                key = row['category']
                self.rows.append((start, end, offset, owner, name, key, row['physical_kind']))
                if key == SCHEMA['unknown'][0] and owner is None:
                    self.append(self.gaps, start, end, name)
                if owner is not None:
                    self.append(self.code, start, end, owner)
        self.row_starts = [row[0] for row in self.rows]
        self.gap_starts = [row[0] for row in self.gaps]
        self.code_starts = [row[0] for row in self.code]
        self.decoded = {}
        self.decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
        self.decoder.detail = True

    @staticmethod
    def append(rows, lo, hi, value):
        if rows and rows[-1][1] == lo and rows[-1][2] == value:
            rows[-1] = (rows[-1][0], hi, value)
        else:
            rows.append((lo, hi, value))

    def offset(self, address):
        return self.pe.get_offset_from_rva(address - self.base)

    def read(self, address, size):
        section = self.pe.get_section_by_rva(address - self.base)
        if section is None or address + size > self.base + section.VirtualAddress + section.SizeOfRawData:
            raise ValueError(f'Invalid file-backed range {address:#x} + {size}')
        offset = self.offset(address)
        return self.blob[offset:offset + size]

    def dword(self, address):
        return struct.unpack('<I', self.read(address, 4))[0]

    def word(self, address):
        return struct.unpack('<H', self.read(address, 2))[0]

    def short_string(self, address):
        length = self.read(address, 1)[0]
        return self.read(address + 1, length), address + 1 + length

    def row(self, address):
        index = bisect_right(self.row_starts, address) - 1
        if index >= 0 and address < self.rows[index][1]:
            return self.rows[index]

    def gap(self, address):
        index = bisect_right(self.gap_starts, address) - 1
        if index >= 0 and address < self.gaps[index][1]:
            return self.gaps[index]

    def span(self, address):
        index = bisect_right(self.code_starts, address) - 1
        if index >= 0 and address < self.code[index][1]:
            return self.code[index]

    def instructions(self, lo, hi):
        if (lo, hi) not in self.decoded:
            instructions = list(self.decoder.disasm(self.read(lo, hi - lo), lo))
            self.decoded[(lo, hi)] = instructions if sum(i.size for i in instructions) == hi - lo else []
        return self.decoded[(lo, hi)]

    def project(self, start, end, category, label, kind):
        """Emit only still-unclassified bytes of an independently bounded object."""
        index = max(0, bisect_right(self.gap_starts, start) - 1)
        stop = bisect_left(self.gap_starts, end)
        for lo, hi, _ in self.gaps[index:stop]:
            a, b = max(lo, start), min(hi, end)
            if a < b:
                offset = self.offset(a)
                yield (offset, offset + b - a, category, label, kind)
