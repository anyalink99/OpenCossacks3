"""Query relocated references to native storage, including PE zero-filled ranges."""
import argparse
from bisect import bisect_left
import json
from pathlib import Path
import sys

D = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(D/'experiments/vcl-setdown-20261118'))
import storage_xrefs as old


def mapped_storage(pe, va, count, width):
    size = count * width
    if width not in (1, 2, 4, 8) or count < 1 or not 0 <= va < va+size <= 2**32:
        raise ValueError('Expected a positive 32-bit range of 1/2/4/8-byte elements')
    rva = va - pe.OPTIONAL_HEADER.ImageBase
    section = pe.get_section_by_rva(rva)
    if section is None or not section.VirtualAddress <= rva < rva+size <= section.VirtualAddress+section.Misc_VirtualSize:
        raise ValueError('Range extends outside the mapped section')
    offset = rva - section.VirtualAddress
    backed = max(0, min(size, section.SizeOfRawData-offset))
    data = old.image_bytes(pe, va, backed) if backed else b''
    initial = data + bytes(size-backed)
    return dict(va=va, rva=rva, section=section.Name.rstrip(b'\0').decode(), element_bytes=width,
                file_offset=pe.get_offset_from_rva(rva) if backed else None,
                file_bytes=backed, zero_fill_bytes=size-backed,
                initial_values=[int.from_bytes(initial[i:i+width], 'little') for i in range(0,size,width)])


def query(pe, index, start, count, width):
    storage = mapped_storage(pe, start, count, width)
    end = start + count*width
    sites = {}
    for field, kind in old.relocation_types(pe).items():
        if kind == 3:
            target = int.from_bytes(old.image_bytes(pe, field, 4), 'little')
            if start <= target < end:
                sites[field] = dict(field_va=field, target_va=target, owners=[])
    ordered = sorted(sites)
    for fn in index['snapshot']['functions']:
        for lo, hi in fn['chunks']:
            fields = ordered[bisect_left(ordered,lo):bisect_left(ordered,hi)]
            if not fields:
                continue
            try:
                instructions = old.decode(old.image_bytes(pe,lo,hi-lo),lo)
            except ValueError:
                instructions = []
            for field in fields:
                location = sites[field]
                owner = dict(indexed_entry_va=fn['ea'], index_name=fn['name'], chunk=[lo,hi])
                location['owners'].append(owner)
                for ins in instructions:
                    if ins.address <= field < ins.address + ins.size:
                        access = old.describe_field(ins, field, location['target_va'])
                        if access:
                            owner.update(instruction_va=ins.address, instruction=ins.mnemonic+' '+ins.op_str, **access)
                        break
    return dict(binary_sha256=old.IMAGE, native_ranges_sha256=old.INDEX, image_base=pe.OPTIONAL_HEADER.ImageBase,
                storage=storage, highlow_fields=[sites[f] for f in ordered],
                scope='PE initial values before relocations and program initialization. HIGHLOW targets inside '
                      'the requested interval; archived native chunks provide candidate instruction owners. '
                      'Other bases, register-indirect effects and runtime values are unresolved.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('va', type=lambda value:int(value,0))
    parser.add_argument('--count', type=int, default=1)
    parser.add_argument('--width', type=int, choices=[1,2,4,8], default=1)
    args = parser.parse_args()
    native = old.load_pe(old.pinned(D/'game/cossacks.exe',old.IMAGE))
    ranges = json.loads(old.pinned(D/'reference/native_ranges.json',old.INDEX))
    print(json.dumps(query(native,ranges,args.va,args.count,args.width),indent=2))
