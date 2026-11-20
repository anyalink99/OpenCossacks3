"""Prove map extents for independently witnessed entries in unclassified CODE."""
from bisect import bisect_right
from collections import Counter, defaultdict, deque
import sys

import capstone
from capstone.x86 import X86_OP_IMM, X86_OP_MEM, X86_OP_REG, X86_REG_EAX

from audit_unknown import incoming
from build import ROOT
from residual_units import class_context, evidence_for_class, unit_aliases, unit_category
from verify_terrain_borders import sha

sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
from recovery_seh import finally_layout, native_finally_handlers


def callback_table(image):
    """The existing TSteamCallbacksManager body stores 145 relocated entries."""
    address = 0x703D54
    body = image.span(address)
    if not body or body[0] != address or body[2] != address:
        return {}
    entries = []
    for ins in image.instructions(*body[:2]):
        if ins.mnemonic != 'mov' or len(ins.operands) != 2:
            continue
        dst, src = ins.operands
        if (dst.type != X86_OP_MEM or dst.size != 4 or dst.mem.base != X86_REG_EAX
                or dst.mem.index or src.type != X86_OP_IMM or not 0x6FB1E5 <= src.imm < 0x703830):
            continue
        field = ins.address + ins.imm_offset
        if image.relocations.get(field) != src.imm:
            return {}
        entries.append((dst.mem.disp, src.imm, field))
    if len(entries) != 145 or [offset for offset, _, _ in entries] != list(range(0, 145 * 4, 4)):
        return {}
    roots = [target for _, target, _ in entries]
    if roots != sorted(set(roots)):
        return {}
    return {root: (offset // 4, site) for offset, root, site in entries}


def bounded_calls(image):
    """Scan instruction boundaries in already bounded CODE, once per body."""
    calls = defaultdict(list)
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    for start, end, owner in image.code:
        row = image.row(start)
        if not row or row[4] != 'CODE':
            continue
        temp = []
        cursor = start
        for va, size, mnemonic, operand in decoder.disasm_lite(image.read(start, end - start), start):
            cursor = va + size
            if mnemonic == 'call' and operand.startswith('0x'):
                target = int(operand, 16)
                gap = image.gap(target)
                if gap is not None and gap[2] == 'CODE':
                    temp.append((target, va, owner))
        if cursor == end:
            for target, va, owner in temp:
                calls[target].append((va, owner))
    return calls


def typed_accessors(image, types):
    roots = defaultdict(list)
    for start, end, label, _ in types:
        if not label.endswith(' [tk=7]'):
            continue
        name, fields = image.short_string(start + 5)
        unit, count_at = image.short_string(fields + 10)
        cursor = count_at + 2
        for _ in range(image.word(count_at)):
            prop, next_record = image.short_string(cursor + 26)
            for index, kind in enumerate(('get', 'set', 'stored'), 1):
                site = cursor + index * 4
                target = image.relocations.get(site)
                if target:
                    roots[target].append((unit.decode(), name.decode(), prop.decode(), kind, site))
            cursor = next_record
        if cursor != end:
            raise ValueError(f'Unexpected property extent in {label}')
    return roots


def cfg_extent(image, start, upper, entries, known_calls, protected_data, handlers):
    raw = image.read(start, upper - start)
    try:
        seh = finally_layout(image.pe, raw, start, upper, handlers) if b'\x64\xff\x30' in raw else None
    except (ValueError, KeyError):
        return None, 'unrecognized_finally'
    pending = deque([start])
    if seh:
        pending.extend([seh['handler'], seh['continuation']])
    seh_edges = {seh['handler'], seh['continuation']} if seh else set()
    fs = set(seh['fs_instructions']) if seh else set()
    defined = {}
    exits = []
    direct = set()
    indirect = 0
    imap = image.decoder
    while pending:
        address = pending.popleft()
        if address in defined:
            continue
        if not start <= address < upper:
            return None, 'branch_to_unowned_or_fallthrough'
        if address != start and address in entries and address not in seh_edges:
            return None, 'branch_into_another_entry'
        if address in protected_data:
            return None, 'branch_into_verified_data'
        offset = address - start
        ins = next(imap.disasm(raw[offset:offset + 15], address, count=1), None)
        if ins is None:
            return None, 'invalid_instruction'
        defined[address] = ins.size
        allowed_segment = address in fs or bytes(ins.bytes) in (b'\xa5', b'\xf3\xa5')
        if not allowed_segment and any(o.type == X86_OP_MEM and o.mem.segment for o in ins.operands):
            return None, 'unsupported_segment_or_seh'
        if ins.group(capstone.CS_GRP_RET):
            if ins.mnemonic != 'ret':
                return None, 'unsupported_return'
            exits.append(address)
            continue
        if ins.group(capstone.CS_GRP_INT) or ins.group(capstone.CS_GRP_IRET) or ins.mnemonic in (
                'hlt', 'ud2', 'ud2b', 'sysenter', 'sysexit'):
            return None, 'unsupported_terminal'
        if ins.group(capstone.CS_GRP_CALL):
            if ins.mnemonic != 'call' or len(ins.operands) != 1:
                return None, 'unsupported_call'
            op = ins.operands[0]
            if op.type == X86_OP_IMM:
                if op.imm not in known_calls:
                    return None, 'unwitnessed_direct_call'
                direct.add(op.imm)
            elif op.type == X86_OP_REG or (op.type == X86_OP_MEM and
                    (op.mem.base or op.mem.index or op.mem.disp in image.imports)):
                indirect += 1
            else:
                return None, 'unwitnessed_indirect_call'
        elif ins.group(capstone.CS_GRP_JUMP) or ins.group(capstone.CS_GRP_BRANCH_RELATIVE):
            if len(ins.operands) != 1 or ins.operands[0].type != X86_OP_IMM:
                return None, 'indirect_branch'
            target = ins.operands[0].imm
            if ins.mnemonic == 'jmp':
                if seh and address == seh['handler'] and target == seh['runtime']:
                    # The checked Delphi thunk re-enters at its second jump.
                    pending.append(address + ins.size)
                    continue
                if not start <= target < upper and target in known_calls:
                    exits.append(address)
                    continue
            pending.append(target)
            if ins.mnemonic == 'jmp':
                continue
        pending.append(address + ins.size)
    end = start
    for address, size in sorted(defined.items()):
        if address != end:
            return None, 'uncovered_or_overlapping_instructions'
        end += size
    if not exits or any(start < target < end for target in direct):
        return None, 'no_exit_or_call_into_body'
    if seh and (end != seh['end'] or not fs.issubset(defined)):
        return None, 'partial_finally'
    authorized = {seh['registration'] + 4, seh['cleanup'] - 4} if seh else set()
    return dict(end=end, instructions=len(defined), direct=sorted(direct), indirect=indirect,
                exits=sorted(exits), finally_slots=sorted(authorized)), None


def discover_code(image, metadata, idr, prior, types, structures, wrapper):
    classes, class_records, units_by_vmt, slots = class_context(image, metadata, types)
    aliases = unit_aliases(idr, classes, units_by_vmt, prior)
    calls = bounded_calls(image)
    callbacks = callback_table(image)
    accessors = typed_accessors(image, types)
    gap_roots = {}
    no_category = 0
    for root in sorted(set(calls) | set(slots) | set(callbacks) | set(accessors)):
        gap = image.gap(root)
        if not gap or gap[2] != 'CODE':
            continue
        evidence = []
        parts = idr.get(root, ())
        if root in callbacks:
            offset, site = callbacks[root]
            evidence.append(('script_tools', f'TSteamCallbacksManager callback {offset} at {site:#x}'))
        if parts:
            if parts[0] in aliases:
                evidence.append((aliases[parts[0]][0], 'IDR group ' + parts[0]))
            elif (group := unit_category(parts[0], prior)) != 'unknown':
                evidence.append((group, 'Named IDR unit ' + parts[0]))
            if len(parts) >= 3:
                found = evidence_for_class(parts[1], classes, units_by_vmt, prior)
                if found:
                    evidence.append((found[0], 'IDR method on ' + parts[1]))
        for vmt, site in sorted(slots.get(root, ())):
            owner = class_records[vmt]['name']
            found = evidence_for_class(owner, classes, units_by_vmt, prior)
            if found:
                evidence.append((found[0], f'{owner} VMT slot at {site:#x}'))
        for unit, name, prop, kind, site in accessors.get(root, ()):
            found = evidence_for_class(name, classes, units_by_vmt, prior)
            category = found[0] if found else unit_category(unit, prior)
            if category != 'unknown':
                evidence.append((category, f'{unit}.{name}.{prop}.{kind} at {site:#x}'))
        if not evidence or len({row[0] for row in evidence}) != 1:
            no_category += 1
            continue
        gap_roots[root] = (gap[1], evidence)
    all_roots = set(calls) | set(slots) | set(callbacks) | set(accessors) | set(idr)
    all_roots.update(item['address'] for item in metadata['entrypoints'])
    data_starts = set()
    protected_data = set()
    for lo, hi, _, _ in structures:
        data_starts.add(lo)
        protected_data.update(range(lo, hi))
    barriers = sorted(all_roots | data_starts)
    known_calls = set(calls) | set(slots) | set(callbacks) | set(accessors)
    known_calls.update(owner for start, _, owner in image.code if start == owner)
    handlers = native_finally_handlers(image.pe)
    bodies = {}
    origins = Counter()
    deferred = Counter()
    for root, (limit, evidence) in gap_roots.items():
        if root in protected_data:
            deferred['entry_overlaps_verified_data'] += 1
            continue
        next_barrier = bisect_right(barriers, root)
        upper = min(limit, root + 65536, barriers[next_barrier] if next_barrier < len(barriers) else limit)
        shape, why = cfg_extent(image, root, upper, all_roots, known_calls, protected_data, handlers)
        if why:
            deferred[why] += 1
            continue
        end = shape['end']
        if any(at in protected_data for at in range(root, end)):
            deferred['body_overlaps_verified_data'] += 1
            continue
        if any(site not in shape['finally_slots'] for at in range(root + 1, end)
               for site in image.references.get(at, ())):
            deferred['independent_pointer_into_body'] += 1
            continue
        group, basis = evidence[0]
        section = image.row(root)[4]
        offset = image.offset(root)
        names = '.'.join(idr[root]) if root in idr else basis
        bodies[root] = dict(shape, start=root, category=group, basis=basis, symbol=names,
                            offset=offset, section=section, sha256=sha(image.read(root, end - root)))
    spans = [(lo, hi) for lo, hi, _ in image.code]
    noncode = []
    for lo, hi in sorted([(a, b) for a, b, _, _ in structures] +
                         [(a, b) for a, b, _, kind in wrapper if kind != 'pe_wrapper_bootstrap'] +
                         [(a, b) for a, b, _, _, _, _, kind in image.rows
                          if kind in {'vmt_metadata', 'data_sections'}]):
        if noncode and lo <= noncode[-1][1]:
            noncode[-1] = (noncode[-1][0], max(hi, noncode[-1][1]))
        else:
            noncode.append((lo, hi))
    conflicts, dismissed = incoming(image.pe, bodies, image.relocations, spans, noncode)
    accepted = []
    for root, body in bodies.items():
        if conflicts[root]:
            deferred['possible_external_branch_into_interior'] += 1
            continue
        accepted.append(body)
        origins['Steam callbacks' if root in callbacks else 'Other CODE'] += body['end'] - root
    return accepted, dict(roots=len(gap_roots), no_category=no_category,
                          callback_entries=len(callbacks), bytes_by_origin=origins,
                          deferred=deferred, dismissed_raw_edges=dismissed,
                          sample_conflicts=[(hex(root), hits) for root, hits in list(conflicts.items())[:20]
                                            if hits])
