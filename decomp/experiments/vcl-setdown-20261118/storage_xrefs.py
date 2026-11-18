"""Read-only query for relocated references to a storage VA in the pinned native image."""
import argparse
from bisect import bisect_left
import json
from pathlib import Path
import sys

import capstone
from capstone.x86_const import X86_OP_MEM, X86_OP_IMM

D = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(D / 'toolchain/c3'))
from address_link import decode, image_bytes, load_pe, relocation_types, sha

IMAGE = '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
INDEX = 'dec02daa7e60854b1baa871e0207ad06e5346d1e2f2a37d67e6ed5697357edef'
EFFECTS = {capstone.CS_AC_READ: 'read', capstone.CS_AC_WRITE: 'write',
           capstone.CS_AC_READ | capstone.CS_AC_WRITE: 'read-modify-write'}


def describe_field(ins, field, target):
    for op in ins.operands:
        if (op.type == X86_OP_IMM and ins.address + ins.imm_offset == field
                and ins.imm_size == 4 and op.imm & 0xffffffff == target):
            return dict(effect='address', access_bytes=None)
        if (op.type == X86_OP_MEM and ins.address + ins.disp_offset == field
                and ins.disp_size == 4 and op.mem.disp & 0xffffffff == target):
            address_only = ins.mnemonic == 'lea'
            return dict(effect='address' if address_only else EFFECTS.get(op.access, 'unknown'),
                        access_bytes=None if address_only else op.size,
                        base=ins.reg_name(op.mem.base), index=ins.reg_name(op.mem.index),
                        segment=ins.reg_name(op.mem.segment), scale=op.mem.scale)
    return None


def storage(pe, start, count, width):
    size = count * width
    if width not in (1, 2, 4, 8) or count < 1 or not 0 <= start < start + size <= 2**32:
        raise ValueError('Expected a positive 32-bit range of 1/2/4/8-byte elements')
    rva = start - pe.OPTIONAL_HEADER.ImageBase
    sec = pe.get_section_by_rva(rva)
    if sec is None or rva + size > sec.VirtualAddress + sec.Misc_VirtualSize:
        raise ValueError('Storage outside a mapped section')
    raw = image_bytes(pe, start, size)
    return dict(va=start, rva=rva, file_offset=pe.get_offset_from_rva(rva),
                section=sec.Name.rstrip(b'\0').decode(), element_bytes=width,
                values=[int.from_bytes(raw[i:i+width], 'little') for i in range(0, size, width)])


def query(pe, index, start, count, width):
    table = storage(pe, start, count, width)
    end = start + count * width
    # Relocations are field addresses, not necessarily instructions or even code.
    sites = {}
    relocations = relocation_types(pe)
    for field, kind in relocations.items():
        if kind != 3:
            continue
        target = int.from_bytes(image_bytes(pe, field, 4), 'little')
        if start <= target < end:
            sites[field] = dict(field_va=field, target_va=target, owners=[])
    ordered = sorted(sites)
    for fn in index['snapshot']['functions']:
        for lo, hi in fn['chunks']:
            fields = ordered[bisect_left(ordered, lo):bisect_left(ordered, hi)]
            if not fields:
                continue
            try:
                instructions = decode(image_bytes(pe, lo, hi-lo), lo)
            except ValueError:
                instructions = []
            for field in fields:
                owner = dict(indexed_entry_va=fn['ea'], index_name=fn['name'], chunk=[lo, hi])
                sites[field]['owners'].append(owner)
                for ins in instructions:
                    if ins.address <= field < ins.address + ins.size:
                        operand = describe_field(ins, field, sites[field]['target_va'])
                        if operand:
                            owner.update(instruction_va=ins.address, instruction=ins.mnemonic+' '+ins.op_str,
                                         **operand)
                        break
    return dict(binary_sha256=IMAGE, native_ranges_sha256=INDEX, image_base=pe.OPTIONAL_HEADER.ImageBase,
                storage=table, highlow_fields=[sites[f] for f in ordered],
                scope='HIGHLOW operands whose encoded target lies in the requested interval; '
                      'instruction candidates decoded from archived native chunks. Other base addresses, '
                      'indirect effects, reachable paths and storage ownership are unresolved.')


def pinned(path, expected):
    data = path.read_bytes()
    if sha(data) != expected:
        raise ValueError(f'Input digest mismatch: {path}')
    return data


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('va', type=lambda s: int(s, 0))
    parser.add_argument('--count', type=int, default=1)
    parser.add_argument('--width', type=int, choices=(1, 2, 4, 8), default=1)
    args = parser.parse_args()
    pe = load_pe(pinned(D / 'game/cossacks.exe', IMAGE))
    index = json.loads(pinned(D / 'reference/native_ranges.json', INDEX))
    print(json.dumps(query(pe, index, args.va, args.count, args.width), indent=2))


if __name__ == '__main__':
    main()
