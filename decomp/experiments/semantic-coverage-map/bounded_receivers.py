"""Follow Delphi instance receivers within existing native function boundaries."""
from collections import defaultdict, deque

import capstone
from capstone.x86 import X86_OP_IMM, X86_OP_MEM, X86_OP_REG

from build import SCHEMA
from residual_layout import call_target
from residual_operands import bounded_jump_table


REG_NAMES = ('eax', 'ecx', 'edx', 'ebx', 'esi', 'edi', 'ebp', 'esp')
REG_ALIASES = (
    ('ax', 'al', 'ah'), ('cx', 'cl', 'ch'), ('dx', 'dl', 'dh'), ('bx', 'bl', 'bh'),
    ('si',), ('di',), ('bp',), ('sp',),
)
ALIAS = {alias: base for base, names in zip(REG_NAMES, REG_ALIASES) for alias in (base, *names)}
CALLER_SAVED = {'eax', 'ecx', 'edx'}


def branch(ins):
    return not ins.group(capstone.CS_GRP_CALL) and (
        ins.group(capstone.CS_GRP_JUMP) or ins.group(capstone.CS_GRP_BRANCH_RELATIVE))


def routed_fields(image, classes, types):
    """A published dword field provides an object type and offset."""
    typed = {}
    for lo, hi, label, _ in types:
        if label.endswith(' [tk=7]'):
            name, at = image.short_string(lo + 5)
            vmt = image.relocations[at]
            if vmt in classes and classes[vmt]['name'].encode('ascii') == name:
                typed[lo] = (vmt, hi, at)
    fields = defaultdict(dict)
    for lo, (vmt, end, at) in typed.items():
        cls = classes[vmt]
        _, count_at = image.short_string(at + 10)
        cursor = count_at + 2
        for _ in range(image.word(count_at)):
            prop, next_record = image.short_string(cursor + 26)
            tag = image.dword(cursor + 4)
            if tag >> 24 == 0xff and tag & 0xffffff < cls['size']:
                target = typed.get(image.relocations.get(cursor))
                field = tag & 0xffffff
                if target and target[0] != vmt:
                    name = classes[target[0]]['name']
                    value = (name, prop.decode(), cursor)
                    old = fields[cls['name']].get(field, value)
                    fields[cls['name']][field] = value if old == value else None
            cursor = next_record
        if cursor != end:
            raise ValueError(f'Unexpected end of the {cls["name"]} property table')
    return fields


def frame_slots(instructions):
    """Limit stack tracking to unescaped EBP-local dwords."""
    frame = ()
    if len(instructions) > 1:
        first, second = instructions[:2]
        frame = (first.mnemonic, first.op_str, second.mnemonic, second.op_str)
    if frame != ('push', 'ebp', 'mov', 'ebp, esp'):
        return set()
    accessed, escaped = set(), set()
    for ins in instructions:
        for operand in ins.operands:
            if operand.type == X86_OP_REG and ins.reg_name(operand.reg) == 'ebp':
                if ins.mnemonic not in ('push', 'pop') and (ins.mnemonic, ins.op_str) not in (
                        ('mov', 'ebp, esp'), ('mov', 'esp, ebp')):
                    return set()
            if operand.type != X86_OP_MEM or ins.reg_name(operand.mem.base) != 'ebp':
                continue
            if operand.mem.index or operand.mem.segment:
                return set()
            offset = operand.mem.disp
            if offset < 0 and ins.mnemonic == 'lea':
                escaped.add(offset)
            elif offset < 0 and operand.size == 4:
                accessed.add(offset)
    return {offset for offset in accessed if not any(offset <= other < offset + 4 for other in escaped)}


def value_of(ins, op, state, fields, slots):
    if op.size != 4:
        return None
    if op.type == X86_OP_REG:
        return state.get(ins.reg_name(op.reg))
    if op.type != X86_OP_MEM or op.mem.index or op.mem.segment:
        return None
    base = ins.reg_name(op.mem.base)
    offset = op.mem.disp
    if base == 'ebp' and offset in slots:
        return state.get(offset)
    owner = state.get(base)
    field = fields.get(owner[0], {}).get(offset) if owner else None
    if field:
        return field


def register_saves(instructions, block_entries):
    """Pair balanced same-register saves in an uninterrupted instruction run."""
    pushed, popped, stack = {}, {}, []
    next_address = None
    for ins in instructions:
        if ins.address != next_address or ins.address in block_entries:
            stack.clear()
        next_address = ins.address + ins.size
        op = ins.operands[0] if len(ins.operands) == 1 else None
        name = ins.reg_name(op.reg) if op and op.type == X86_OP_REG else None
        if ins.mnemonic == 'push' and name in REG_NAMES and name not in ('ebp', 'esp'):
            stack.append((ins.address, name))
            continue
        if ins.mnemonic == 'pop' and stack and stack[-1][1] == name:
            start, _ = stack.pop()
            pushed[start] = name
            popped[ins.address] = (start, name)
            continue
        if (branch(ins) or any(ins.group(flag) for flag in (
                capstone.CS_GRP_CALL, capstone.CS_GRP_RET, capstone.CS_GRP_INT))
                or any(ins.reg_name(reg) == 'esp' for reg in ins.regs_access()[1])
                or any(op.type == X86_OP_MEM and ins.reg_name(op.mem.base) == 'esp'
                       for op in ins.operands)):
            stack.clear()
    return pushed, popped


def transfer(ins, state, fields, slots, saves, restores):
    new = dict(state)
    _, written = ins.regs_access()
    for reg in written:
        name = ALIAS.get(ins.reg_name(reg))
        if name != 'esp':
            new.pop(name, None)
        if name == 'ebp':
            for offset in slots:
                new.pop(offset, None)
    for op in ins.operands:
        if (op.type == X86_OP_MEM and ins.reg_name(op.mem.base) == 'ebp'
                and op.access & capstone.CS_AC_WRITE):
            for offset in slots:
                if op.mem.disp < offset + 4 and offset < op.mem.disp + op.size:
                    new.pop(offset, None)
    if ins.group(capstone.CS_GRP_CALL):
        for reg in CALLER_SAVED:
            new.pop(reg, None)
    if reg := saves.get(ins.address):
        if value := state.get(reg):
            new[('saved', ins.address)] = value
    if restore := restores.get(ins.address):
        saved, reg = restore
        if value := new.pop(('saved', saved), None):
            new[reg] = value
    if ins.mnemonic == 'mov' and len(ins.operands) == 2:
        dst, src = ins.operands
        value = value_of(ins, src, state, fields, slots)
        if not value or dst.size != 4:
            return new
        if dst.type == X86_OP_REG and (reg := ins.reg_name(dst.reg)) not in ('ebp', 'esp'):
            new[reg] = value
        elif (dst.type == X86_OP_MEM and ins.reg_name(dst.mem.base) == 'ebp'
              and not dst.mem.index and dst.mem.disp in slots):
            new[dst.mem.disp] = value
    return new


def receiver_observations(image, start, receiver, instructions, fields, sizes):
    """Meet the inferred types at CFG joins and at relocated secondary entries."""
    if not instructions or instructions[0].address != start:
        return [], set()
    by_va = {ins.address: ins for ins in instructions}
    endings = {ins.address + ins.size: ins for ins in instructions}
    branch_entries = {ins.operands[0].imm for ins in instructions
                      if branch(ins) and len(ins.operands) == 1
                      and ins.operands[0].type == X86_OP_IMM}
    dispatch, table_sites = {}, set()
    for ins in instructions:
        if (ins.mnemonic != 'jmp' or len(ins.operands) != 1
                or ins.operands[0].type != X86_OP_MEM):
            continue
        guard = endings.get(ins.address)
        compare = endings.get(guard.address) if guard else None
        if not compare or any(at in branch_entries or image.references.get(at)
                              for at in (guard.address, ins.address)):
            continue
        table = bounded_jump_table(image, (compare, guard, ins), 2, by_va.__contains__)
        if table and table[0] == ins.address + ins.size:
            lo, hi, targets = table
            if not any(at in by_va for at in range(lo, hi)):
                dispatch[ins.address] = targets
                table_sites.update(range(lo, hi, 4))
    slots = frame_slots(instructions)
    secondary = {ins.address for ins in instructions[1:]
                 if any(site not in table_sites for site in image.references.get(ins.address, ()))}
    block_entries = branch_entries | secondary | {a for targets in dispatch.values() for a in targets}
    saves, restores = register_saves(instructions, block_entries)
    initial = (receiver, '', start)
    states = {start: {'eax': initial}}
    work = deque([start])
    for address in sorted(secondary):
        # A relocated interior pointer might be an exceptional entry
        # or an independently entered block. Assume no live type facts.
        states[address] = {}
        work.append(address)
    while work:
        address = work.popleft()
        ins = by_va[address]
        if ins.group(capstone.CS_GRP_RET):
            continue
        if ins.group(capstone.CS_GRP_INT) or ins.group(capstone.CS_GRP_IRET):
            return [], set()
        dst = ins.address + ins.size
        edges = [dst]
        if branch(ins):
            if address in dispatch:
                edges = dispatch[address]
            elif len(ins.operands) != 1 or ins.operands[0].type != X86_OP_IMM:
                return [], set()
            else:
                target = ins.operands[0].imm
                edges = [target] if ins.mnemonic == 'jmp' else [target, dst]
        outgoing = transfer(ins, states[address], fields, slots, saves, restores)
        for edge in edges:
            if edge not in by_va:
                if edge == dst and ins.mnemonic != 'jmp':
                    return [], set()
                continue
            old = states.get(edge)
            same = outgoing if old is None else {k: v for k, v in old.items() if outgoing.get(k) == v}
            if same != old:
                states[edge] = same
                work.append(edge)
    calls = []
    direct_fields = set()
    for va, state in states.items():
        ins = by_va[va]
        for op in ins.operands:
            if op.type != X86_OP_MEM or op.mem.index or op.mem.segment:
                continue
            base = ins.reg_name(op.mem.base)
            if state.get(base) == initial and 4 <= op.mem.disp < sizes[receiver]:
                direct_fields.add(op.mem.disp)
        if (address := call_target(ins)) and (value := state.get('eax')):
            calls.append((address, ins.address, value))
    return sorted(calls), direct_fields


def manager_methods(image, idr, class_records, fields, bodies):
    """Resolve mixed XManager methods using the typed object in EAX."""
    manager_categories = {'TXEditManager': 'game_ui_tools', 'TXGameManager': 'gameplay'}
    sizes = {row['name']: row['size'] for row in class_records.values()}
    if not {'TXProject', *manager_categories} <= sizes.keys():
        return {}
    if {off: field[0] for off, field in fields['TXProject'].items()
            if field and off in (0x64, 0x68)} != {0x64: 'TXEditManager', 0x68: 'TXGameManager'}:
        return {}
    work = deque()
    candidates = defaultdict(dict)
    examined = {}
    for address, parts in sorted(idr.items()):
        if address not in bodies:
            continue
        if parts[0] == 'XProject' and (len(parts) < 3 or parts[2] != 'Create'):
            work.append((address, 'TXProject'))
        elif (parts[0] == '_Unit268' and len(parts) >= 3
              and parts[1] in manager_categories and parts[2] != 'Create'):
            work.append((address, parts[1]))
    while work:
        address, receiver = work.popleft()
        if (address, receiver) in examined:
            continue
        insns = bodies[address]
        calls, state_fields = receiver_observations(image, address, receiver, insns, fields, sizes)
        examined[address, receiver] = state_fields
        if not state_fields or (receiver == 'TXProject' and len(state_fields) < 2):
            continue
        for target, site, (runtime_type, prop, table) in calls:
            if (runtime_type not in manager_categories or target not in bodies
                    or idr.get(target, ('',))[0] != '_Unit268'):
                continue
            if receiver == 'TXProject' and not prop:
                continue
            if receiver != 'TXProject' and (prop or runtime_type != receiver):
                continue
            basis = (f'TXProject.{prop} RTTI at {table:#x}, receiver passed at {site:#x}'
                     if prop else f'{receiver} receiver retained at {site:#x} from {address:#x}')
            candidates[target].setdefault(runtime_type, basis)
            work.append((target, runtime_type))
    result = {}
    for address, types in sorted(candidates.items()):
        if len(types) != 1 or image.row(address)[5] != SCHEMA['unknown'][0]:
            continue
        receiver, basis = next(iter(types.items()))
        if examined.get((address, receiver)):
            result[address] = (manager_categories[receiver], basis)
    return result
