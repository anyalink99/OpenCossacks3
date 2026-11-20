"""Prove map extents for independently witnessed entries in unclassified CODE."""
from bisect import bisect_right
from collections import Counter, defaultdict, deque
import sys

import capstone
from capstone.x86 import X86_OP_IMM, X86_OP_MEM, X86_OP_REG, X86_REG_EAX

from audit_unknown import incoming
from build import ROOT
from residual_operands import (bounded_jump_table, compressed_jump_table, delphi_string_literal,
                               dynamic_call_slots)
from residual_units import class_context, contextual_aliases, evidence_for_class, unit_aliases, unit_category
from residual_seh import constructor_unwinds, recognized_frames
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


def entry_block(image, start, upper, protected):
    """An entry witness can bound the first block even when later edges stay open."""
    raw = image.read(start, upper - start)
    end = start
    for ins in image.decoder.disasm(raw, start):
        if (ins.address != end or any(at in protected for at in range(ins.address, ins.address + ins.size))
                or ins.mnemonic in ('ud2', 'ud2b', 'int3', 'hlt')):
            break
        end += ins.size
        if any(ins.group(group) for group in (capstone.CS_GRP_CALL, capstone.CS_GRP_JUMP,
                capstone.CS_GRP_BRANCH_RELATIVE, capstone.CS_GRP_RET, capstone.CS_GRP_INT)):
            return end
    return start


def cfg_extent(image, start, upper, entries, known_calls, protected_data, handlers, *,
               extended=False, catch_runtime=None, constructor_runtime=None, call_witness=None,
               layout=None, walk_facts=None, computed_dispatches=None, terminal_calls=(),
               early_finally_exit=None):
    raw = image.read(start, upper - start)
    expected_end = None
    if extended:
        frames = recognized_frames(image, raw, start, handlers, catch_runtime,
                                   expanded=constructor_runtime is not None,
                                   early_finally_exit=early_finally_exit)
    else:
        try:
            seh = finally_layout(image.pe, raw, start, upper, handlers) if b'\x64\xff\x30' in raw else None
        except (ValueError, KeyError):
            return None, 'unrecognized_finally'
        frames = []
        if seh:
            expected_end = seh['end']
            frames = [dict(seh, resume=seh['handler'] + 5, unlink=seh['cleanup'] - 13,
                           relocation_slots=[seh['registration'] + 4, seh['cleanup'] - 4])]
    pending = deque([start])
    thunks, seh_edges, fs = {}, set(), set()
    inline_tables = []
    active_frames = []
    by_registration = {frame['registration']: frame for frame in frames} if layout is not None else {}

    def activate(frame):
        active_frames.append(frame)
        thunks[frame['handler']] = frame
        edges = {frame[key] for key in ('handler', 'continuation', 'resume')}
        edges.update(frame.get('destinations', ()))
        seh_edges.update(edges)
        pending.extend(sorted(edges))
        fs.update(frame['fs_instructions'])
        inline_tables.extend(frame.get('tables', ()))

    if layout is None:
        for frame in frames:
            activate(frame)
        pending = deque([start, *sorted(seh_edges)])
    constructors = constructor_unwinds(raw, start, constructor_runtime) if constructor_runtime else {}
    dynamic = dynamic_call_slots(image, start, raw) if constructor_runtime else {}
    used_slots = set()
    defined = {}
    by_end = {}
    table_relocations = set()
    guarded_dispatches = set()
    branch_targets = set()
    controlled_entries = {}
    branch_origins = defaultdict(set)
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
        if any(lo <= address < hi for lo, hi in inline_tables):
            return None, 'branch_into_switch_table'
        if address in by_registration:
            activate(by_registration[address])
        offset = address - start
        ins = next(imap.disasm(raw[offset:offset + 15], address, count=1), None)
        if ins is None:
            return None, 'invalid_instruction'
        if layout is not None and any(at in protected_data for at in range(address, address + ins.size)):
            return None, 'instruction_overlaps_verified_data'
        defined[address] = ins
        by_end[address + ins.size] = ins
        allowed_segment = address in fs or address in constructors or bytes(ins.bytes) in (b'\xa5', b'\xf3\xa5')
        if constructor_runtime and bytes(ins.bytes) in (b'\xa4', b'\xf3\xa4'):
            allowed_segment = True
        if layout is not None and bytes(ins.bytes) in (
                b'\x66\xa5', b'\xf3\x66\xa5', b'\x66\xf3\xa5',
                b'\xaa', b'\xab', b'\xf3\xaa', b'\xf3\xab'):
            allowed_segment = True
        if not allowed_segment and any(o.type == X86_OP_MEM and o.mem.segment for o in ins.operands):
            return None, 'unsupported_segment_or_seh'
        if walk_facts is not None:
            walk_facts[ins.address] = ins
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
                if op.imm not in known_calls and not (call_witness and call_witness(op.imm)):
                    return None, 'unwitnessed_direct_call'
                direct.add(op.imm)
                if op.imm in terminal_calls:
                    exits.append(address)
                    continue
            elif op.type == X86_OP_REG or (op.type == X86_OP_MEM and
                    (op.mem.base or op.mem.index or op.mem.disp in image.imports)):
                indirect += 1
            elif (op.type == X86_OP_MEM and not op.mem.segment and op.mem.disp in dynamic
                  and image.relocations.get(address + ins.disp_offset) == op.mem.disp):
                indirect += 1
                used_slots.add(op.mem.disp)
            else:
                return None, 'unwitnessed_indirect_call'
        elif ins.group(capstone.CS_GRP_JUMP) or ins.group(capstone.CS_GRP_BRANCH_RELATIVE):
            if len(ins.operands) != 1 or ins.operands[0].type != X86_OP_IMM:
                if computed_dispatches and (dispatch := computed_dispatches.get(address)):
                    targets, dominated, owned_entry, source, field = dispatch
                    if not all(start <= at < upper for at in (*targets, *dominated, owned_entry, source)):
                        return None, 'unowned_computed_dispatch'
                    checked = [by_end.get(at) for at in dominated[1:]]
                    if any(not prev or prev.address != expected for prev, expected in zip(checked, dominated)):
                        return None, 'discontinuous_computed_dispatch'
                    guarded_dispatches.update(dominated[1:])
                    controlled_entries[owned_entry] = source
                    branch_targets.update(targets)
                    for target in targets:
                        branch_origins[target].add(address)
                    pending.extend(targets)
                    table_relocations.add(field)
                    continue
                if (layout is not None and ins.mnemonic == 'jmp' and len(ins.operands) == 1
                        and (op := ins.operands[0]).type == X86_OP_MEM and not (op.mem.base or op.mem.index)
                        and op.mem.disp in image.imports
                        and image.relocations.get(address + ins.disp_offset) == op.mem.disp):
                    exits.append(address)
                    continue
                guard = by_end.get(address)
                compare = by_end.get(guard.address) if guard else None
                if not extended or not compare or ins.mnemonic != 'jmp':
                    return None, 'indirect_branch'
                allowed = lambda va: start <= va < upper and va not in protected_data
                table = bounded_jump_table(image, (compare, guard, ins), 2, allowed)
                if table:
                    lo, hi, targets = table
                    fields = [ins.address + ins.disp_offset, *range(lo, hi, 4)]
                    dominated = (guard.address, address)
                elif constructor_runtime and (before := by_end.get(compare.address)) and (
                        table := compressed_jump_table(image, before, compare, guard, ins, allowed,
                                                       generalized=layout is not None)):
                    lo, hi, targets, fields = table
                    dominated = (compare.address, guard.address, address)
                else:
                    return None, 'indirect_branch'
                detached = layout is not None and start <= lo and not lo <= address < hi
                existing_table = layout is not None and all(at in protected_data for at in range(lo, hi))
                if ((lo != address + ins.size and not detached) or hi > upper
                        or any(at in entries or (at in protected_data and not existing_table) for at in range(lo, hi))):
                    return None, 'unsupported_inline_switch_layout'
                inline_tables.append((lo, hi))
                table_relocations.update(fields)
                guarded_dispatches.update(dominated)
                branch_targets.update(targets)
                if layout is not None:
                    for target in targets:
                        branch_origins[target].add(address)
                pending.extend(targets)
                continue
            target = ins.operands[0].imm
            if ins.mnemonic == 'jmp':
                if address in thunks and target == thunks[address]['runtime']:
                    continue
                if not start <= target < upper and target in known_calls:
                    exits.append(address)
                    continue
            elif layout is not None and not start <= target < upper and target in known_calls:
                # The taken edge exits into a separately verified entry.
                exits.append(address)
                pending.append(address + ins.size)
                continue
            branch_targets.add(target)
            branch_origins[target].add(address)
            pending.append(target)
            if ins.mnemonic == 'jmp':
                continue
        pending.append(address + ins.size)
    if guarded_dispatches & (branch_targets | seh_edges | {start}):
        return None, 'switch_guard_bypassed'
    for entry, source in controlled_entries.items():
        predecessor = by_end.get(entry)
        if (branch_origins[entry] != {source} or entry in seh_edges or
                (predecessor and predecessor.address not in exits)):
            return None, 'computed_dispatch_guard_bypassed'
    if any(any(at not in defined for at in dynamic[cell]) for cell in used_slots):
        return None, 'unwitnessed_dynamic_call_producer'
    for unlink, (setup, guard) in constructors.items():
        if unlink in defined and (setup not in defined or guard not in defined
                                  or (branch_targets | seh_edges) & {unlink, unlink - 5}):
            return None, 'constructor_unwind_without_matching_path'
    end = start
    ordered = [(address, ins.size) for address, ins in defined.items()]
    ordered.extend((lo, hi - lo) for lo, hi in inline_tables)
    holes = []
    for address, size in sorted(ordered):
        if address != end:
            if end > address or layout is None or not (fact := layout(end, address)):
                return None, 'uncovered_or_overlapping_instructions'
            holes.append((end, address, fact))
            end = address
        end += size
    if not exits or any(start < target < end for target in direct):
        return None, 'no_exit_or_call_into_body'
    if (expected_end is not None and end != expected_end) or not fs.issubset(defined):
        return None, 'partial_finally'
    for frame in active_frames:
        if any(frame[key] not in defined for key in ('registration', 'unlink', 'cleanup',
                                                     'handler', 'continuation', 'resume')):
            return None, 'partial_finally'
    authorized = {slot for frame in active_frames for slot in frame['relocation_slots']}
    authorized.update(table_relocations)
    literals = []
    if extended:
        def literal_candidate(address, width):
            row = image.row(address)
            return (row and row[6] == 'delphi_string_candidates' and address + width <= row[1]
                    and not any(at in entries for at in range(address, address + width)))

        for ins in defined.values():
            if literal := delphi_string_literal(image, ins, literal_candidate):
                literals.append(literal[:2])
    shape = dict(end=end, instructions=len(defined), direct=sorted(direct), indirect=indirect,
                 exits=sorted(exits), finally_slots=sorted(authorized), switch_tables=inline_tables,
                 literals=sorted(set(literals)))
    if layout is not None:
        runs = []
        for address, ins in sorted(defined.items()):
            if runs and runs[-1][1] == address:
                runs[-1] = runs[-1][0], address + ins.size
            else:
                runs.append((address, address + ins.size))
        shape.update(instruction_runs=runs, layout_holes=holes)
    return shape, None


def discover_code(image, metadata, idr, prior, types, structures, wrapper, *, extended=False,
                  catch_runtime=None, more_entries=(), unit_routines=(), installed=None,
                  additional_call_targets=(), published_methods=()):
    classes, class_records, units_by_vmt, slots = class_context(image, metadata, types)
    aliases = (contextual_aliases(image, idr, prior, classes, class_records, units_by_vmt,
                                  slots, installed or {})
               if extended else unit_aliases(idr, classes, units_by_vmt, prior))
    calls = bounded_calls(image)
    callbacks = callback_table(image)
    accessors = typed_accessors(image, types)
    startup = dict(unit_routines)
    published = defaultdict(list)
    for address, owner, name, table in published_methods:
        published[address].append((owner, name, table))
    witnessed_roots = set(calls) | set(slots) | set(callbacks) | set(accessors) | set(startup) | set(published)
    gap_roots = {}
    no_category = 0
    for root in sorted(witnessed_roots):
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
                found = evidence_for_class(parts[1], classes, units_by_vmt, prior, extended)
                if found:
                    evidence.append((found[0], 'IDR method on ' + parts[1]))
        for vmt, site in sorted(slots.get(root, ())):
            owner = class_records[vmt]['name']
            found = evidence_for_class(owner, classes, units_by_vmt, prior, extended)
            if found:
                evidence.append((found[0], f'{owner} VMT slot at {site:#x}'))
        for unit, name, prop, kind, site in accessors.get(root, ()):
            found = evidence_for_class(name, classes, units_by_vmt, prior, extended)
            category = found[0] if found else unit_category(unit, prior)
            if category != 'unknown':
                evidence.append((category, f'{unit}.{name}.{prop}.{kind} at {site:#x}'))
        for owner, name, table in published.get(root, ()):
            found = evidence_for_class(owner, classes, units_by_vmt, prior, extended)
            if found:
                evidence.append((found[0], f'{owner}.{name} published method table at {table:#x}'))
        if root in startup and not evidence:
            # The linker table proves the entry and role. Keep the same unit
            # category if it is known; otherwise it is Delphi unit startup.
            evidence.append(('rtl_vcl', startup[root]))
        if not evidence or len({row[0] for row in evidence}) != 1:
            no_category += 1
            continue
        gap_roots[root] = (gap[1], evidence)
    all_roots = witnessed_roots | set(idr)
    all_roots.update(item['address'] for item in metadata['entrypoints'])
    all_roots.update(startup)
    all_roots.update(more_entries)
    data_starts = set()
    protected_data = set()
    for lo, hi, _, _ in structures:
        data_starts.add(lo)
        protected_data.update(range(lo, hi))
    barriers = sorted(all_roots | data_starts)
    known_calls = set(witnessed_roots)
    known_calls.update(additional_call_targets)
    known_calls.update(owner for start, _, owner in image.code if start == owner)
    handlers = native_finally_handlers(image.pe)
    bodies = {}
    origins = Counter()
    rejected = {}
    for root, (limit, evidence) in gap_roots.items():
        if root in protected_data:
            rejected[root] = 'entry_overlaps_verified_data'
            continue
        next_barrier = bisect_right(barriers, root)
        upper = min(limit, root + 65536, barriers[next_barrier] if next_barrier < len(barriers) else limit)
        shape, why = cfg_extent(image, root, upper, all_roots, known_calls, protected_data, handlers,
                                extended=extended, catch_runtime=catch_runtime)
        if why:
            rejected[root] = why
            continue
        end = shape['end']
        if evidence[0][1].startswith('Delphi startup table') and end - root > 96:
            rejected[root] = 'startup_unit_without_category'
            continue
        if any(at in protected_data for at in range(root, end)):
            rejected[root] = 'body_overlaps_verified_data'
            continue
        if any(site not in shape['finally_slots'] for at in range(root + 1, end)
               for site in image.references.get(at, ())):
            rejected[root] = 'independent_pointer_into_body'
            continue
        group, basis = evidence[0]
        section = image.row(root)[4]
        offset = image.offset(root)
        names = '.'.join(idr[root]) if root in idr else basis
        bodies[root] = dict(shape, start=root, category=group, basis=basis, symbol=names,
                            offset=offset, section=section, sha256=sha(image.read(root, end - root)))
    spans = [(lo, hi) for lo, hi, _ in image.code]
    spans.extend((lo, hi) for lo, hi, _, kind in structures if kind == 'verified_thunk')
    witnessed_blocks = {}
    if extended:
        for root in sorted(witnessed_roots):
            gap = image.gap(root)
            if not gap or gap[2] != 'CODE' or root in protected_data:
                continue
            index = bisect_right(barriers, root)
            upper = min(gap[1], root + 768, barriers[index] if index < len(barriers) else gap[1])
            end = entry_block(image, root, upper, protected_data)
            if end > root and not any(image.references.get(at) for at in range(root + 1, end)):
                witnessed_blocks[root] = end
        spans.extend(witnessed_blocks.items())
    noncode = []
    for lo, hi in sorted([(a, b) for a, b, _, kind in structures
                          if kind not in {'verified_thunk', 'c_library_text'}] +
                         [(a, b) for a, b, _, kind in wrapper if kind != 'pe_wrapper_bootstrap'] +
                         [span for body in bodies.values() for span in body['literals']] +
                         [(a, b) for a, b, _, owner, _, category, kind in image.rows
                          if kind in {'vmt_metadata', 'data_sections'}
                          or (extended and owner is None and category == 'Данные')]):
        if noncode and lo <= noncode[-1][1]:
            noncode[-1] = (noncode[-1][0], max(hi, noncode[-1][1]))
        else:
            noncode.append((lo, hi))
    conflicts, dismissed = incoming(image.pe, bodies, image.relocations, spans, noncode)
    accepted = []
    for root, body in bodies.items():
        if conflicts[root]:
            rejected[root] = 'possible_external_branch_into_interior'
            continue
        accepted.append(body)
        origins['Steam callbacks' if root in callbacks else 'Other CODE'] += body['end'] - root
    blocks = []
    if extended:
        accepted_roots = {row['start'] for row in accepted}
        accepted_spans = [(row['start'], row['end']) for row in accepted]
        candidates = {}
        for root, (_, evidence) in gap_roots.items():
            if root in accepted_roots or root in protected_data or evidence[0][1].startswith('Delphi startup table'):
                continue
            end = witnessed_blocks.get(root, root)
            if end == root or any(a < end and root < b for a, b in accepted_spans):
                continue
            category, basis = evidence[0]
            candidates[root] = dict(end=end, category=category, basis=basis)
        edge_conflicts, _ = incoming(image.pe, candidates, image.relocations, spans, noncode)
        for start, row in candidates.items():
            if not edge_conflicts.get(start):
                blocks.append((start, row['end'], row['category'],
                               'Witnessed entry block: ' + row['basis'], 'native_entry_block'))
    graph = dict(roots=len(gap_roots), no_category=no_category,
                 callback_entries=len(callbacks), bytes_by_origin=origins,
                 deferred=Counter(rejected.values()), dismissed_raw_edges=dismissed,
                 sample_conflicts=[(hex(root), hits) for root, hits in list(conflicts.items())[:20] if hits])
    if extended:
        graph['deferred_entries'] = [
            dict(start=root, gap_end=gap_roots[root][0], category=gap_roots[root][1][0][0],
                 basis=gap_roots[root][1][0][1], reason=reason, branches=conflicts.get(root, []))
            for root, reason in sorted(rejected.items())]
    return accepted, graph, blocks
