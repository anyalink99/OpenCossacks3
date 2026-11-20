"""Inventory Delphi 7 AnsiString records and operand references without exporting text."""
import argparse
from bisect import bisect_left
from collections import Counter, defaultdict
import hashlib
import json
from pathlib import Path
import struct

from capstone.x86 import X86_OP_IMM

from residual_image import Image, ROOT, SCHEMA


HEADER = struct.Struct('<ii')  # System.StrRec: refCnt and length
CANDIDATE = 'delphi_string_candidates'


def record_end(blob, start, limit):
    """Bound a nonempty static record, including its trailing zero, within limit."""
    if not 0 <= start <= limit <= len(blob) or start + HEADER.size >= limit:
        return None
    refcount, length = HEADER.unpack_from(blob, start)
    end = start + HEADER.size + length + 1
    if refcount == -1 and length > 0 and end <= limit and blob[end - 1] == 0:
        return end


def operand_references(image, records):
    sites = {site: target for target in records for site in image.references.get(target, ())}
    ordered = sorted(sites)
    references = defaultdict(list)
    for start, end, owner in image.code:
        first = bisect_left(ordered, start)
        if first == len(ordered) or ordered[first] >= end or image.row(start)[4] != 'CODE':
            continue
        # Decode from the mapped chunk boundary rather than guessing the opcode at site-1.
        instructions = list(image.decoder.disasm(image.read(start, end - start), start))
        if not instructions or instructions[-1].address + instructions[-1].size != end:
            continue
        for ins in instructions:
            if ins.mnemonic not in ('mov', 'push') or ins.imm_size != 4:
                continue
            site = ins.address + ins.imm_offset
            target = sites.get(site)
            operand = ins.operands[-1]
            if target is not None and operand.type == X86_OP_IMM and (operand.imm & 0xffffffff) == target:
                references[target].append(dict(instruction_va=ins.address, relocation_va=site, owner_va=owner))
    return references


def inventory(image):
    code = next(section for section in image.pe.sections if section.Name.rstrip(b'\0') == b'CODE')
    code_start = code.PointerToRawData
    code_end = code.PointerToRawData + min(code.SizeOfRawData, code.Misc_VirtualSize)
    code_va = image.base + code.VirtualAddress
    relocations = sorted(image.relocations)
    records = {}
    unknown = SCHEMA['unknown'][0]
    candidates = SCHEMA['strings'][0]

    def add(start, limit, offset, origin):
        if offset < code_start or start - code_va != offset - code_start:
            raise ValueError(f'CODE VA and file offset disagree at {start:#x}')
        end_offset = record_end(image.blob, offset, min(limit, code_end))
        if end_offset is None:
            return
        end = start + end_offset - offset
        at = bisect_left(relocations, start - 3)
        if at < len(relocations) and relocations[at] < end:
            return
        records[start + HEADER.size] = dict(origin=origin, start_va=start, end_va=end,
                                             file_offset=offset, record_bytes=end_offset - offset)
        return end_offset

    for lo, hi, offset, owner, section, category, kind in image.rows:
        if section == 'CODE' and category == candidates and kind == CANDIDATE and owner is None:
            limit = offset + hi - lo
            cursor = offset
            while cursor < limit:
                start = lo + cursor - offset
                end_offset = add(start, limit, cursor, 'mapped_candidate')
                if end_offset is None:
                    raise ValueError(f'Candidate map range does not match static StrRec at {start:#x}')
                cursor = end_offset

    for target in image.references.keys() - records.keys():
        lo = target - HEADER.size
        row = image.row(lo)
        if target % 4 or row is None:
            continue
        start, end, offset, owner, section, category, kind = row
        if section == 'CODE' and category == unknown and owner is None and kind == 'executable_unresolved':
            add(lo, offset + end - start, offset + lo - start, 'unclassified_code')

    refs = operand_references(image, records)
    result = []
    totals = defaultdict(Counter)
    previous_end = 0
    for target, row in sorted(records.items()):
        sources = refs.get(target, [])
        if row['origin'] == 'unclassified_code' and not sources:
            continue
        if row['start_va'] < previous_end:
            raise ValueError(f'Overlapping string ranges at {target:#x}')
        previous_end = row['end_va']
        status = 'relocated_operand' if sources else 'structure_only'
        result.append(dict(row, payload_va=target, status=status, references=sources))
        count = totals[(row['origin'], status)]
        count.update(records=1, record_bytes=row['record_bytes'], operands=len(sources))

    summary = [dict(origin=origin, status=status, **count)
               for (origin, status), count in sorted(totals.items())]
    return summary, result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('ranges', type=Path, help='ranges.csv from a fresh semantic map')
    parser.add_argument('output', type=Path, help='New JSON file for the metadata and cross-references')
    args = parser.parse_args()
    ranges_sha256 = hashlib.sha256(args.ranges.read_bytes()).hexdigest()
    image = Image(args.ranges)
    expected = json.loads((ROOT / 'recovery/accepted.json').read_bytes())['binary_sha256']
    if image.digest != expected:
        raise ValueError('Reference EXE does not match the accepted ledger')
    if hashlib.sha256(args.ranges.read_bytes()).hexdigest() != ranges_sha256:
        raise ValueError('Semantic map ranges changed while being read')
    summary, records = inventory(image)
    report = dict(schema=1, binary_sha256=image.digest, ranges_sha256=ranges_sha256,
                  source_credit=0, summary=summary, records=records)
    with args.output.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(report, stream, indent=2)
        stream.write('\n')
    print(json.dumps(summary, indent=2))


if __name__ == '__main__':
    main()
