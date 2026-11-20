"""Extend open native CODE intervals from externally witnessed entries."""
from bisect import bisect_right
from collections import Counter, defaultdict

import capstone
from capstone.x86 import X86_OP_IMM, X86_OP_MEM, X86_OP_REG

from audit_unknown import incoming
from bounded_domains import CLASS_ROLES, lifecycle_slots
from bounded_signatures import bounded_signatures, literal_reference, variant_domains
from native_domains import native_domains, vector_domains
from open_layout import decoded_layout, literal_targets
from residual_cfg import (bounded_calls, callback_table, cfg_extent,
                          native_finally_handlers, typed_accessors)
from residual_layout import ALIGNMENT_BYTES, call_target, unit_startup_entries
from residual_structures import published_entries
from residual_units import class_context, contextual_aliases, evidence_for_class, unit_category
from verify_terrain_borders import sha


OPEN_CLASS_ROLES = {
    'TXHashMessageDigest4': 'math_containers', 'TXHashMessageDigest5': 'math_containers',
    'TXStretchLogicLine': 'gameplay', 'TXStretchLogicLinesCollection': 'gameplay',
    'TX64_Library': 'script_compiler',
    'TDSTypeClass': 'script_compiler', 'TDSProgramBlock': 'script_compiler',
    'TXActorProperty': 'render_assets', 'TXChildProperty': 'render_assets',
    'TXAutoChildrenProperty': 'render_assets', 'TXScaleProperty': 'render_assets',
    'TXDebugProperty': 'render_assets',
    'TXCmdsProperty': 'gameplay', 'TXMainProperty': 'gameplay',
    'TXStateMachineProperty': 'gameplay', 'TXMoveProperty': 'gameplay', 'TXRotateProperty': 'gameplay',
    'TXDirectionUpProperty': 'world_navigation', 'TXOffsetProperty': 'world_navigation',
    'TXSpaceChild': 'world_navigation', 'TXHeightFieldCacheInfo': 'world_navigation',
    'TXSelectionProperty': 'game_ui_tools', 'TXDesignProperty': 'game_ui_tools',
    'TXPickedObjects': 'game_ui_tools', 'TXPickedGameObjects': 'game_ui_tools',
    'TOSWKeyboard': 'game_ui_tools',
    'TOSWBlankTIE': 'game_ui_tools', 'TOSWPicFileTIE': 'game_ui_tools',
    'TOSWPersistentTIE': 'game_ui_tools', 'TOSWTextureImageEditor': 'game_ui_tools',
    'TOSWZipReader': 'persistence', 'TOSWMemoryStream': 'persistence',
    'TOSWProgressStream': 'persistence', 'TOSWDMemoryStream': 'persistence',
    'TOSWSMFMOD': 'audio', 'TOSWFMODSAMPLE': 'audio',
    'TXActionCameraTrack': 'camera', 'TXActionCamera': 'camera',
}


def dynamic_slots(image, classes):
    for vmt, cls in classes.items():
        methods = cls['dynamic_methods']
        table = image.relocations.get(vmt - 48)
        if not methods or table is None or image.word(table) != len(methods):
            continue
        targets = table + 2 + 2 * len(methods)
        if not all(image.word(table + 2 + 2 * i) == method['index'] & 0xffff
                   and image.relocations.get(targets + 4 * i) == method['address']
                   for i, method in enumerate(methods)):
            continue
        for i, method in enumerate(methods):
            yield (vmt, targets + 4 * i, method['address'], 'Dynamic method')


def merge_spans(spans):
    merged = []
    for lo, hi in sorted(set(spans)):
        if merged and lo <= merged[-1][1]:
            merged[-1] = (merged[-1][0], max(hi, merged[-1][1]))
        else:
            merged.append((lo, hi))
    return merged


def linked_constructors(image, classes):
    for vmt, cls in classes.items():
        for pointer in image.references.get(vmt - 76, ()):
            row = image.row(pointer)
            if not row or row[4] != 'CODE':
                continue
            try:
                raw = image.read(pointer - 3, 12)
            except ValueError:
                continue
            if raw[:3] == b'\xb2\x01\xa1' and raw[7] == 0xe8:
                address = pointer + 9 + int.from_bytes(raw[8:], 'little', signed=True)
                yield address, cls['name'], pointer - 3


def method_pointer_targets(image, instructions, idr):
    """Find a relocated code pointer and its adjacent TMethod.Data store."""
    for first, second in zip(instructions, instructions[1:]):
        if (first.mnemonic != 'mov' or second.mnemonic != 'mov'
                or first.address + first.size != second.address
                or len(first.operands) != 2 or len(second.operands) != 2):
            continue
        code, value = first.operands
        data, instance = second.operands
        if (code.type != X86_OP_MEM or data.type != X86_OP_MEM or code.size != 4 or data.size != 4
                or value.type != X86_OP_IMM or instance.type != X86_OP_REG
                or not code.mem.base or code.mem.base != data.mem.base
                or code.mem.index or data.mem.index or code.mem.segment or data.mem.segment
                or data.mem.disp != code.mem.disp + 4):
            continue
        address = image.relocations.get(first.address + first.imm_offset)
        row = image.row(address) if address else None
        if row and row[4] == 'CODE' and address in idr:
            yield address, first.address


def witness_roots(image, metadata, idr, prior, types, installed, unit_roles, prefixes, extra):
    classes, class_records, units_by_vmt, overrides = class_context(image, metadata, types)
    aliases = contextual_aliases(image, idr, prior, classes, class_records, units_by_vmt, overrides, installed)
    results = defaultdict(set)

    def class_role(name):
        role = CLASS_ROLES.get(name) or OPEN_CLASS_ROLES.get(name)
        if role and len(classes.get(name, ())) == 1:
            return role
        evidence = evidence_for_class(name, classes, units_by_vmt, prior, True)
        return evidence[0] if evidence else None

    def add(address, category, basis):
        results[address].add((category or '', basis))

    for va, sites in bounded_calls(image).items():
        add(va, None, f'Direct call at {sites[0][0]:#x}')
    for va, sites in overrides.items():
        for vmt, slot in sorted(sites):
            name = class_records[vmt]['name']
            add(va, class_role(name), f'{name} noninherited VMT slot at {slot:#x}')
    for vmt, slot, va, name in (*lifecycle_slots(image, class_records), *dynamic_slots(image, class_records)):
        cls = class_records[vmt]['name']
        add(va, class_role(cls), f'{cls}.{name} pointer at {slot:#x}')
    for va, name, method, table in published_entries(image, metadata):
        add(va, class_role(name), f'{name}.{method} published table at {table:#x}')
    for va, properties in typed_accessors(image, types).items():
        for unit, name, prop, kind, site in properties:
            key = class_role(name) or unit_category(unit, prior)
            if name == 'TXResource' and prop.endswith('FileName'):
                key = 'persistence'
            add(va, key if key != 'unknown' else None, f'{name}.{prop}.{kind} at {site:#x}')
    for va, name, site in linked_constructors(image, class_records):
        row = image.row(va)
        if row and row[4] == 'CODE':
            add(va, class_role(name), f'{name} allocation and constructor call at {site:#x}')
    for va, (number, site) in callback_table(image).items():
        add(va, 'script_tools', f'TSteamCallbacksManager callback {number} at {site:#x}')
    for va, basis in unit_startup_entries(image, idr):
        add(va, None, basis)
    for va, (end, category) in prefixes.items():
        add(va, category, f'Previously verified entry block ending {end:#x}')
    for va, category, basis in extra:
        add(va, category, basis)

    def named_role(va):
        parts = idr.get(va, ())
        if not parts:
            return
        unit = parts[0]
        if unit in unit_roles:
            return unit_roles[unit]
        if unit in aliases:
            return aliases[unit][0], f'Verified IDR unit {unit}'
        if len(parts) == 3 and (key := class_role(parts[1])):
            return key, f'IDR method of {parts[1]}'
        key = unit_category(unit, prior)
        if key != 'unknown':
            return key, 'Named IDR unit ' + unit

    return results, named_role


def next_linker_entry(image, end, idr, named_role):
    """Witness a strong Delphi prologue after the end of a separately verified body."""
    entry = (end + 3) & ~3
    if entry not in idr or not named_role(entry):
        return
    gap = image.gap(entry)
    if not gap or gap[2] != 'CODE' or entry + 3 > gap[1]:
        return
    pad = entry - end
    if pad and image.read(end, pad) not in (ALIGNMENT_BYTES[pad], bytes(pad)):
        return
    if image.read(entry, 3) == b'\x55\x8b\xec':
        return entry


def shape_instructions(image, root, shape):
    if 'instruction_runs' in shape:
        return [ins for lo, hi in shape['instruction_runs'] for ins in image.instructions(lo, hi)]
    at = root
    result = []
    for lo, hi in sorted(shape['switch_tables']):
        if at < lo:
            result.extend(image.instructions(at, lo))
        at = hi
    if at < shape['end']:
        result.extend(image.instructions(at, shape['end']))
    return result


def startup_signature(image, idr, instructions):
    strings = {literal[2]: ins.address for ins in instructions if (literal := literal_reference(image, ins))}
    if ('mov.s' in strings and 'mov.u' in strings
            and sum(text.startswith('args:') and 'modRM:' in text and 'code:' in text for text in strings) >= 30
            and any(idr.get(call_target(ins)) == ('_Unit369', 'TX64_Library', 'Create') for ins in instructions)):
        return 'script_compiler', f'TX64 instruction descriptor table, mov.s at {strings["mov.s"]:#x}'
    vk = {'LBUTTON': 1, 'RBUTTON': 2, 'ESCAPE': 0x1b, 'PGUP': 0x21, 'UP': 0x26, 'NUMLOCK': 0x90}
    bases = set()
    placed = set()
    for j, ins in enumerate(instructions[1:-1], 1):
        if ins.mnemonic != 'mov' or not ins.op_str.startswith('edx, '):
            continue
        prev, nxt = instructions[j - 1], instructions[j + 1]
        p = literal_reference(image, ins)
        if (p and p[2] in vk and prev.mnemonic == 'mov' and prev.op_str.startswith('eax, ')
                and idr.get(call_target(nxt)) == ('system', '@LStrAsg')
                and (cell := image.relocations.get(prev.address + prev.imm_offset))):
            bases.add(cell - 4 * vk[p[2]])
            placed.add(p[2])
    if len(bases) == 1 and placed == vk.keys():
        return 'game_ui_tools', f'Win32 virtual-key name table at {next(iter(bases)):#x}'


def runtime_aliases(image, idr, code):
    """Trace the executable's static RTL CPU-variant selection records."""
    slots = {}
    for j, ins in enumerate(code[3:], 3):
        if call_target(ins) != 0x4149F0:
            continue
        entry, prepare, chosen = code[j - 3:j]
        if (entry.mnemonic != 'mov' or not entry.op_str.startswith('eax, ')
                or call_target(prepare) != 0x4149DC or chosen.mnemonic != 'mov'
                or not chosen.op_str.startswith('edx, dword ptr [')):
            continue
        stub = image.relocations.get(entry.address + entry.imm_offset)
        slot = image.relocations.get(chosen.address + chosen.disp_offset)
        if not stub or not slot or stub >= 0x418000:
            continue
        raw = image.read(stub, 6)
        if raw[0] != 0xe8 or raw[5] != 0xc3:
            continue
        target = stub + 5 + int.from_bytes(raw[1:5], 'little', signed=True)
        name = idr.get(target, ())
        if len(name) != 2 or name[0].lower() not in ('system', 'sysutils', 'strutils'):
            continue
        slots[slot] = (stub, '.'.join(name))
    if set(slots) != set(range(0x8F2F74, 0x8F2FAC, 4)) or len({name for _, name in slots.values()}) != 14:
        return {}
    roots = defaultdict(set)
    for slot, (stub, name) in slots.items():
        roots[stub].add(name)
    for j, store in enumerate(code[2:], 2):
        slot = image.relocations.get(store.address + store.disp_offset)
        if slot not in slots or store.mnemonic != 'mov' or not store.op_str.endswith(', eax'):
            continue
        load, deref = code[j - 2:j]
        if ((deref.mnemonic, deref.op_str) != ('mov', 'eax, dword ptr [eax]')
                or load.mnemonic != 'mov' or not load.op_str.startswith('eax, dword ptr [')):
            continue
        pointer = image.relocations.get(load.address + load.disp_offset)
        selected = image.relocations.get(image.relocations.get(pointer))
        row = image.row(selected) if selected else None
        if row and row[4] == 'CODE':
            roots[selected].add(slots[slot][1])
    if len(roots) < 50:
        return {}
    return {va: ('rtl_vcl', 'RTL CPU dispatch variant for ' + next(iter(names)))
            for va, names in sorted(roots.items()) if len(names) == 1}


def infer_shape_roles(image, idr, accepted, evidence, existing):
    verified = {va: shape_instructions(image, va, shape) for va, shape in accepted.items()}
    signatures, _ = bounded_signatures(image, idr, verified)
    variants, _ = variant_domains(image, idr, verified)
    new = dict(variants)
    for va, result in signatures.items():
        if va not in new or new[va][0] == result[0]:
            new[va] = result
    for inferred in (native_domains(image, idr, verified, existing),
                     vector_domains(image, idr, verified, existing)):
        for va, found in inferred.items():
            if va not in new:
                new[va] = found
    for va, instructions in verified.items():
        if any(basis.startswith('Delphi startup table') for _, basis in evidence[va]):
            if signature := startup_signature(image, idr, instructions):
                new[va] = signature
        if len(instructions) == 1 and instructions[0].mnemonic == 'jmp':
            branch = instructions[0]
            if (len(branch.operands) == 1 and branch.operands[0].type == X86_OP_IMM
                    and (target := branch.operands[0].imm) in existing):
                category = existing[target]
                new[va] = (category, f'Direct forwarding thunk to {target:#x}')
    return new


def provisional_calls(image, protected, prefixes):
    def witnessed(address):
        if address in protected:
            return False
        gap = image.gap(address)
        return address in prefixes or (gap and gap[2] == 'CODE' and address % 4 == 0)
    return witnessed


def open_shapes(image, evidence, named_role, index_entries, prefixes, structures, old_noncode,
                runtime, fixed_code, idr, category_owners):
    protected = {at for lo, hi in structures for at in range(lo, hi)}
    starts_data = {lo for lo, _ in structures}
    record_ends = {hi for _, hi in structures}
    established = {owner for lo, _, owner in image.code if lo == owner}
    fixed_entries = {lo for lo, _ in fixed_code}
    covered = [(lo, hi) for lo, hi, _ in image.code] + list(prefixes_span(prefixes)) + fixed_code
    rejected = {}
    frontier = {}
    shapes = {}
    accepted = {}
    discarded = Counter()
    can_call = provisional_calls(image, protected, prefixes)
    handlers = native_finally_handlers(image.pe)
    literal_pool = literal_targets(image)
    learned_layout = set()
    catch = (runtime['system.@handleanyexception'], runtime['system.@doneexcept'],
             runtime['system.@handleonexception'])
    constructor = (runtime['system.@classcreate'], runtime['system.@afterconstruction'])
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    for root in sorted(index_entries):
        if not named_role(root) or root % 4 or root in evidence or not image.gap(root):
            continue
        if any(next_linker_entry(image, hi, idr, named_role) == root
               for hi in range(root - 3, root + 1) if hi in record_ends):
            evidence[root].add(('', 'Exact IDR prologue following a verified data extent'))
            continue
        previous = image.span(root - 1)
        if not previous:
            for padding in (1, 2, 3):
                candidate = image.span(root - 1 - padding)
                if candidate and candidate[1] == root - padding:
                    previous = candidate
                    break
        if not previous or root - previous[1] > 3:
            continue
        lo, hi, _ = previous
        last = None
        for last in decoder.disasm_lite(image.read(lo, hi - lo), lo):
            pass
        if last and last[0] + last[1] == hi and last[2] == 'ret' and next_linker_entry(image, hi, idr, named_role) == root:
            evidence[root].add(('', f'IDR prologue after verified exit at {last[0]:#x}'))
    rounds = 0

    for rounds in range(1, 9):
        witnessed = set(evidence)
        all_entries = witnessed | index_entries | fixed_entries | established
        barriers = sorted(all_entries | starts_data)
        known_calls = (witnessed | established | fixed_entries) - protected
        rejected = {}
        shapes = {}
        for root in sorted(witnessed):
            gap = image.gap(root)
            if root in prefixes:
                gap = image.gap(prefixes[root][0])
            if not gap or gap[2] != 'CODE' or root in protected or root in fixed_entries:
                continue
            q = bisect_right(barriers, root)
            upper = min(gap[1], root + 65536, barriers[q] if q < len(barriers) else gap[1])
            if upper <= root or (root in prefixes and upper <= prefixes[root][0]):
                continue
            shape, why = cfg_extent(image, root, upper, all_entries, known_calls, protected, handlers,
                                    extended=True, catch_runtime=catch, constructor_runtime=constructor,
                                    call_witness=can_call)
            if why == 'uncovered_or_overlapping_instructions':
                # The simpler profile can establish a body with fewer
                # exceptional entry patterns. It must still close every edge.
                simpler, _ = cfg_extent(image, root, upper, all_entries, known_calls, protected,
                                        handlers, extended=True, catch_runtime=catch[:2],
                                        call_witness=can_call)
                if simpler:
                    shape, why = simpler, None
            if why:
                rejected[root] = why
                continue
            if any(at in protected for at in range(root, shape['end'])):
                rejected[root] = 'body_overlaps_verified_data'
                continue
            slots = set(shape['finally_slots'])
            if any(site not in slots for at in range(root + 1, shape['end'])
                   for site in image.references.get(at, ())):
                rejected[root] = 'independent_pointer_into_body'
                continue
            shapes[root] = shape
        decoded = {va: (row['end'], shape_instructions(image, va, row)) for va, row in shapes.items()}
        additional = decoded_layout(image, decoded, all_entries, literal_pool) - learned_layout
        learned_layout.update(additional)
        data = merge_spans(old_noncode + structures
                           + [(lo, hi) for lo, hi, _, _ in learned_layout]
                           + [span for row in shapes.values() for span in row['literals']]
                           + [tuple(span) for row in shapes.values() for span in row['switch_tables']])
        conflicts, discarded = incoming(image.pe, shapes, image.relocations, covered, data)
        accepted = {}
        frontier = {}
        for root, shape in shapes.items():
            if conflicts[root]:
                rejected[root] = 'possible_external_branch_into_interior'
                continue
            accepted[root] = shape
            for target in shape['direct']:
                if target not in known_calls and can_call(target):
                    frontier[target] = ('', f'Call in witnessed CFG at {root:#x}')
            for target, site in method_pointer_targets(image, decoded[root][1], idr):
                if target not in known_calls and can_call(target):
                    frontier[target] = ('', f'Relocated TMethod code and object fields at {site:#x}')
            if (shape['end'] - 1 in shape['exits'] and image.read(shape['end'] - 1, 1) == b'\xc3'
                    and (target := next_linker_entry(image, shape['end'], idr, named_role))
                    and target not in known_calls):
                frontier[target] = ('', f'IDR prologue after verified CFG at {root:#x}')
        if 0x417930 in accepted:
            aliases = runtime_aliases(image, idr, decoded[0x417930][1])
            if aliases:
                evidence[0x417930].add(('rtl_vcl', 'Delphi startup selects 14 CPU-dependent RTL routines'))
                for target, identity in aliases.items():
                    if target in evidence:
                        evidence[target].add(identity)
                    elif can_call(target):
                        frontier[target] = identity
        if not frontier and not additional or rounds == 8:
            break
        for lo, hi, _, _ in additional:
            starts_data.add(lo)
            record_ends.add(hi)
            protected.update(range(lo, hi))
        for va, fact in sorted(frontier.items()):
            evidence[va].add(fact)

    inferred = infer_shape_roles(image, idr, accepted, evidence, category_owners)
    bodies = []
    for root, shape in sorted(accepted.items()):
        categories = {key for key, _ in evidence[root] if key}
        explicit = named_role(root)
        if explicit:
            categories.add(explicit[0])
        elif not categories and root in inferred:
            explicit = inferred[root]
            categories.add(explicit[0])
        if len(categories) != 1:
            rejected[root] = 'no_unique_subsystem'
            continue
        category = next(iter(categories))
        basis = '; '.join(sorted(text for key, text in evidence[root] if key == category)[:3])
        if not basis and explicit:
            basis = explicit[1]
        if root in prefixes and prefixes[root][0] >= shape['end']:
            continue
        size = shape['end'] - root
        bodies.append(dict(shape, start=root, category=category, basis=basis, offset=image.offset(root),
                           sha256=sha(image.read(root, size))))
    details = [dict(start=va, end=(accepted[va]['end'] if va in accepted else None),
                    reason=why, witness=sorted(evidence[va]),
                    branches=conflicts.get(va, [])) for va, why in sorted(rejected.items())]
    graph = dict(rounds=rounds, structural_extents=len(accepted), reached_roots=len(evidence),
                 deferred=Counter(rejected.values()), dismissed_raw_edges=discarded,
                 pending_call_targets=sorted(frontier))
    return bodies, graph, details, accepted, sorted(learned_layout)


def prefixes_span(prefixes):
    return ((start, row[0]) for start, row in prefixes.items())
