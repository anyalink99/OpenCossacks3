"""Batch native analysis of unclassified ranges from the semantic map."""
import argparse
from bisect import bisect_right
from collections import Counter, defaultdict, deque
import csv
import importlib.util
import json
from pathlib import Path
import re

import capstone
import pefile
from capstone.x86 import X86_OP_IMM, X86_OP_MEM

from build import EXP, ROOT, SCHEMA, classify_unit
from rtti_unknown import rtti_records
from verify_terrain_borders import IMAGE, RELATIVE_BRANCH, require, sha


def unknown_ranges(csv_path):
    regions = []
    with csv_path.open(encoding='utf-8-sig', newline='') as stream:
        for row in csv.DictReader(stream):
            if row['category'] != SCHEMA['unknown'][0]:
                continue
            lo = int(row['file_start'], 16)
            hi = int(row['file_end'], 16)
            va = int(row['VA'], 16)
            if (regions and not row['owner_VA'] and not regions[-1]['owner']
                    and regions[-1]['file_end'] == lo and regions[-1]['section'] == row['section']
                    and regions[-1]['kind'] == row['physical_kind']):
                regions[-1]['file_end'] = hi
            else:
                regions.append(dict(file_start=lo, file_end=hi, va=va, section=row['section'],
                                    kind=row['physical_kind'], owner=row['owner_VA']))
    return regions


def decoded_extent(decoder, raw, start, known_entries):
    pending = deque([start])
    visited = {}
    returns = []
    calls = set()
    while pending:
        address = pending.popleft()
        if address in visited:
            continue
        offset = address - start
        if not 0 <= offset < len(raw):
            return None, 'branch_or_fallthrough_outside_gap'
        if address != start and address in known_entries:
            return None, 'branch_or_fallthrough_into_another_entry'
        ins = next(decoder.disasm(raw[offset:offset + 15], address, count=1), None)
        if ins is None:
            return None, 'undecodable_instruction'
        visited[address] = ins.size
        implicit_es_copy = bytes(ins.bytes) in (b'\xa5', b'\xf3\xa5')
        if not implicit_es_copy and any(op.type == X86_OP_MEM and op.mem.segment for op in ins.operands):
            return None, 'segment_override_or_seh'
        if ins.group(capstone.CS_GRP_RET):
            if ins.mnemonic != 'ret':
                return None, 'unsupported_return'
            returns.append(address)
            continue
        if (ins.group(capstone.CS_GRP_INT) or ins.group(capstone.CS_GRP_IRET)
                or ins.mnemonic in ('ud2', 'ud2b', 'hlt', 'sysenter', 'sysexit')):
            return None, 'unsupported_terminal'
        if any(ins.group(group) for group in (capstone.CS_GRP_JUMP, capstone.CS_GRP_CALL,
                                             capstone.CS_GRP_BRANCH_RELATIVE)):
            if len(ins.operands) != 1 or ins.operands[0].type != X86_OP_IMM:
                return None, 'indirect_control_flow'
            target = ins.operands[0].imm
            if ins.group(capstone.CS_GRP_CALL):
                calls.add(target)
            else:
                pending.append(target)
                if ins.mnemonic == 'jmp':
                    continue
        pending.append(address + ins.size)
    end = start
    for address, size in sorted(visited.items()):
        if address != end:
            return None, 'gap_or_overlapping_instructions'
        end += size
    if not returns or any(start <= target < end for target in calls):
        return None, 'missing_return_or_internal_call'
    return dict(end=end, instructions=len(visited), returns=sorted(returns), calls=sorted(calls)), None


def incoming(pe, ranges, highlow, existing_spans, noncode_spans=(), *, include_start=False):
    starts = sorted(ranges)
    spans = list(existing_spans)
    for start in starts:
        if 'instruction_runs' in ranges[start]:
            spans.extend(ranges[start]['instruction_runs'])
            continue
        at = start
        for lo, hi in sorted(ranges[start].get('switch_tables', ())):
            if at < lo:
                spans.append((at, lo))
            at = hi
        if at < ranges[start]['end']:
            spans.append((at, ranges[start]['end']))
    spans.sort()
    span_starts = [start for start, _ in spans]
    noncode_starts = [start for start, _ in noncode_spans]
    sheet = {}
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    image_base = pe.OPTIONAL_HEADER.ImageBase
    conflicts = defaultdict(list)
    false_hits = Counter()
    for section in pe.sections:
        if not section.Characteristics & 0x20000000:
            continue
        raw = section.get_data()
        base = pe.OPTIONAL_HEADER.ImageBase + section.VirtualAddress
        for match in RELATIVE_BRANCH.finditer(raw):
            offset = match.start()
            opcode = raw[offset]
            prefix, width = (2, 4) if opcode == 0x0F else (1, 4 if opcode in (0xE8, 0xE9) else 1)
            finish = offset + prefix + width
            if finish > len(raw):
                continue
            target = base + finish + int.from_bytes(raw[offset + prefix:finish], 'little', signed=True)
            k = bisect_right(starts, target) - 1
            if k < 0:
                continue
            start = starts[k]
            site = base + offset
            end = ranges[start]['end']
            lower = start if include_start else start + 1
            if not lower <= target < end or start <= site < end:
                continue
            j = bisect_right(noncode_starts, site) - 1
            if j >= 0 and site < noncode_spans[j][1]:
                false_hits['inside_verified_data'] += 1
                continue
            # A HIGHLOW relocation on the opcode byte identifies a raw pointer, not a direct branch.
            if any(site - delta in highlow for delta in range(4)):
                false_hits['relocated_pointer'] += 1
                continue
            i = bisect_right(span_starts, site) - 1
            if i >= 0 and site < spans[i][1]:
                lo, hi = spans[i]
                if lo not in sheet:
                    ins = list(decoder.disasm_lite(pe.get_data(lo - image_base, hi - lo), lo))
                    sheet[lo] = ({x[0] for x in ins}
                                 if sum(x[1] for x in ins) == hi - lo else None)
                if sheet[lo] is not None and site not in sheet[lo]:
                    false_hits['inside_an_instruction'] += 1
                    continue
            conflicts[start].append([site, target])
    return conflicts, false_hits


def write_map_evidence(path, report):
    # Record facts used by the map. The main audit JSON retains the full checks
    # from which these compact rows were derived.
    header = {key: report[key] for key in ('input_sha256', 'source_map_csv_sha256', 'capstone', 'totals')}
    code = [[row['start'], row['end'], row['file_range'][0], row['sha256'], row['category'],
             row['roots'][0]['symbol']] for row in report['attributed']]
    data = [[*row['file_range'], row['symbol']] for row in report['data']]
    intervals = sorted([(row[2], row[2] + row[1] - row[0]) for row in code] +
                       [tuple(row[:2]) for row in data])
    require(all(a[1] <= b[0] for a, b in zip(intervals, intervals[1:])),
            'Overlapping code and metadata evidence')
    text = json.dumps(header, indent=2)[:-2]
    for key, rows in [('code', code), ('data', data)]:
        text += ',\n  ' + json.dumps(key) + ': [\n'
        text += ',\n'.join('    ' + json.dumps(row) for row in rows)
        text += '\n  ]'
    path.write_text(text + '\n}\n', encoding='utf-8', newline='\n')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('ranges', type=Path, help='ranges.csv from the semantic map before this batch')
    parser.add_argument('output', type=Path)
    parser.add_argument('--map-evidence', type=Path, help='Write the evidence consumed by the map generator')
    args = parser.parse_args()

    inputs = {}

    def read(path):
        data = (ROOT / path).read_bytes()
        inputs[path] = sha(data)
        return data

    blob = read(IMAGE)
    meta = json.loads(read('decomp/reference/delphi_metadata.json'))
    read('decomp/reference/delphi7/Source/Rtl/Common/TypInfo.pas')
    read('decomp/reference/delphi7/Source/Rtl/Sys/System.pas')
    candidates = json.loads(read('decomp/reference/native_index_v2.json'))['rows']
    ledger = json.loads(read('recovery/accepted.json'))
    idr_text = read('derived/cossacks_idr.map').decode('utf-8', errors='replace')
    idr = {int(va, 16): symbol.split('.')[0]
           for symbol, va in re.findall(r'^\s*0001:[0-9A-Fa-f]+\s+(\S+)_([0-9A-Fa-f]{8})\s*$',
                                        idr_text, re.M)}
    require(inputs[IMAGE] == meta['input_sha256'] == ledger['binary_sha256'], 'Wrong reference EXE')
    pe = pefile.PE(data=blob, fast_load=True)
    base = pe.OPTIONAL_HEADER.ImageBase
    pe.parse_data_directories([pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_BASERELOC']])
    highlow = {e.rva + base: int.from_bytes(pe.get_data(e.rva, 4), 'little')
               for block in pe.DIRECTORY_ENTRY_BASERELOC for e in block.entries
               if e.type == pefile.RELOCATION_TYPE['IMAGE_REL_BASED_HIGHLOW']}
    vmt_refs = defaultdict(set)
    for cls in meta['classes']:
        vmt = cls['vmt']
        if highlow.get(vmt - 76) != vmt:
            continue
        for method in cls['virtual_methods']:
            slot = vmt + method['offset']
            if highlow.get(slot) == method['address']:
                vmt_refs[(method['address'], cls['name'])].add(slot)

    spec = importlib.util.spec_from_file_location('prior', EXP / 'exe-inventory-20261116/inventory.py')
    prior = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(prior)
    evidence = defaultdict(list)
    for fact in meta['entrypoints']:
        if fact['kind'] != 'vmt_slot':
            continue
        cls = fact['name'].split('.')[0]
        slots = sorted(vmt_refs.get((fact['address'], cls), ()))
        key = classify_unit(fact['unit'] or '', prior)
        if slots:
            evidence[fact['address']].append(dict(symbol=fact['name'], unit=fact['unit'],
                                                 category=key, slots=slots))

    regions = unknown_ranges(args.ranges)
    gaps = [r for r in regions if r['section'] == 'CODE' and r['kind'] == 'executable_unresolved'
            and not r['owner']]
    starts = [r['va'] for r in gaps]
    entries = {r['va'] for r in candidates}
    entries.update(r['address'] for r in meta['entrypoints'])
    entry_addresses = sorted(entries)
    relocated_targets = sorted(set(highlow.values()))
    known_owners = {r['va'] for r in candidates if r['ranges']}
    decoded = {}
    deferred = Counter()
    located_roots = Counter()
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    decoder.detail = True
    for start, roots in sorted(evidence.items()):
        index = bisect_right(starts, start) - 1
        if index < 0:
            continue
        gap = gaps[index]
        offset = gap['file_start'] + start - gap['va']
        if offset >= gap['file_end']:
            continue
        located_roots[gap['file_start']] += 1
        groups = {root['category'] for root in roots}
        unit = idr.get(start, '')
        group = classify_unit(unit, prior)
        if group != 'unknown' and groups - {'unknown'} <= {group}:
            basis = 'IDR: ' + unit
        elif group == 'unknown' and len(groups) == 1 and 'unknown' not in groups:
            group = groups.pop()
            basis = 'VMT: ' + ', '.join(sorted({root['unit'] for root in roots}))
        else:
            deferred['ambiguous_or_unknown_category'] += 1
            continue
        shape, why = decoded_extent(decoder, blob[offset:gap['file_end']], start, entries)
        if why:
            deferred[why] += 1
            continue
        end = shape['end']
        if bisect_right(entry_addresses, start) != bisect_right(entry_addresses, end - 1):
            deferred['independent_entry'] += 1
            continue
        if bisect_right(relocated_targets, start) != bisect_right(relocated_targets, end - 1):
            deferred['relocated_pointer_into_body'] += 1
            continue
        # Use only calls into existing owners for the automatic attribution pass.
        if set(shape['calls']) - known_owners:
            deferred['calls_without_existing_owner'] += 1
            continue
        finish = offset + end - start
        decoded[start] = dict(shape, start=start, file_range=[offset, finish],
                              sha256=sha(blob[offset:finish]), category=group, basis=basis, roots=roots)

    require(all(decoded[a]['end'] <= b for a, b in zip(decoded, list(decoded)[1:])),
            'Overlapping candidate bodies')
    spans = [(p['start'], p['end']) for row in candidates for p in row['ranges']]
    conflicts, false_hits = incoming(pe, decoded, highlow, spans)
    attributed = []
    for start, row in decoded.items():
        if conflicts[start]:
            deferred['possible_external_branch_into_interior'] += 1
            continue
        attributed.append(row)
    totals = Counter()
    for row in attributed:
        totals[row['category']] += row['end'] - row['start']
    data = rtti_records(blob, pe, meta, highlow, gaps)
    totals['data'] = sum(b - a for row in data for a, b in [row['file_range']])
    workload = Counter()
    for row in regions:
        key = f'{row["section"]}:{"bounded" if row["owner"] else row["kind"]}'
        workload[key] += row['file_end'] - row['file_start']
    report = dict(input_sha256=inputs, source_map_csv_sha256=sha(args.ranges.read_bytes()),
                  capstone=capstone.__version__, workload=workload, seed_count=sum(located_roots.values()),
                  deferred=deferred, false_branch_hits=false_hits, totals=totals, attributed=attributed,
                  data=data,
                  largest_gaps=[dict(r, vmt_roots=located_roots[r['file_start']])
                                for r in sorted(gaps, key=lambda r: r['file_start'] - r['file_end'])[:25]])
    args.output.write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8', newline='\n')
    if args.map_evidence:
        write_map_evidence(args.map_evidence, report)
    print(json.dumps(dict(regions=dict(workload), seeded=report['seed_count'],
                          deferred=deferred, attributed_bodies=len(attributed), data_records=len(data),
                          bytes=totals)))


if __name__ == '__main__':
    main()
