"""SynEdit 2.0.6 Delphi data-table witnesses tied to paired full initializers."""
from collections import deque
import re
import struct

import capstone
from capstone.x86_const import X86_OP_IMM

from address_link import Field, LinkFailure, address_fields, decode, image_bytes, relocation_types, sha

TOKEN_PROFILE = 'synedit-pascal-token-two-tables-v1'
TOKEN_INITIALIZER = 0x8BEEF8
TOKEN_BYTES = 0x30D


def require(condition, reason):
    if not condition:
        raise LinkFailure('synedit_tables_' + reason)


def target(instruction):
    require(len(instruction.operands) == 1 and instruction.operands[0].type == X86_OP_IMM,
            'direct_branch')
    return instruction.operands[0].imm & 0xffffffff


def one(pe, address):
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    instruction = next(md.disasm(image_bytes(pe, address, 15), address, count=1))
    return instruction


def token_owner(compiled, native, names, bindings, source, class_identity, ptr):
    """Root the generated method-table writer in TSynPasSyn's virtual constructor."""
    require('fProcTable: array[#0..#255] of TProcTableProc;' in source, 'source_token_extent')
    require(re.search(r'(?ms)^constructor TSynPasSyn\.Create\(.*?\bMakeMethodTables;', source) is not None,
            'source_constructor_call')
    label = 'SynHighlighterPas.TSynPasSyn.MakeMethodTables'
    ca, va = names[label], TOKEN_INITIALIZER
    result = []
    cv, nv = class_identity(compiled, native, 'TSynPasSyn')
    for pe, vmt, writer in ((compiled, cv, ca), (native, nv, va)):
        require(ptr(pe, vmt-40) >= 0x78+256*8 and relocation_types(pe).get(vmt+44) == 3,
                'token_vmt_width')
        ctor = ptr(pe, vmt+44)
        call = one(pe, ctor+0x2B0)
        require(call.mnemonic == 'call' and call.size == 5 and target(call) == writer, 'token_constructor_call')
        result.append(dict(vmt=vmt, constructor=ctor, call=call.address, writer=writer))
    require(names['SynHighlighterPas.TSynPasSyn.Create'] == result[0]['constructor']
            and bindings.pairs().get(result[0]['constructor']) == result[1]['constructor'], 'token_constructor_owner')
    bindings.add(ca, va, 'TSynPasSyn virtual constructor and typed writer at +0x2B0')
    return result


def token_graph(pe, start, upper):
    """Check this exact D7 two-switch format, including the compact byte index."""
    require(start + TOKEN_BYTES <= upper, 'token_body_owner_bound')
    raw = image_bytes(pe, start, TOKEN_BYTES)
    relocations = relocation_types(pe)
    first_table, first_count = 0x25, 39
    index_table, index_count = 0x227, 25
    second_table, second_count = 0x240, 8
    # EDX is the Char loop variable. ECX is zero-extended for the first
    # guard and stays in [0,24] before the second MOV CL index lookup.
    encodings = {0: '33d233c98aca', 0x15: '83f926', 0x18: '0f87',
                 0x1e: 'ff248d', 0x20a: '33c98aca83c1d8', 0x211: '83f918', 0x214: '0f87',
                 0x21a: '8a89', 0x220: 'ff248d'}
    for position, encoding in encodings.items():
        require(raw.startswith(bytes.fromhex(encoding), position), 'token_guard_encoding_'+hex(position))
    for site, position in ((0x21, first_table), (0x21c, index_table), (0x223, second_table)):
        require(relocations.get(start+site) == 3 and struct.unpack_from('<I', raw, site)[0] == start+position,
                'token_table_address')
    selector = raw[index_table:index_table+index_count]
    require(set(selector) == set(range(second_count)) and
            not any(start+i in relocations for i in range(index_table, index_table+index_count)),
            'token_byte_index_extent')
    tables = {}
    pointer_fields = []
    data = set(range(index_table, index_table+index_count))
    for dispatch, position, count in ((0x1e, first_table, first_count), (0x220, second_table, second_count)):
        targets = []
        for site in range(position, position+4*count, 4):
            require(relocations.get(start+site) == 3 and
                    not any(start+site+i in relocations for i in range(1, 4)), 'token_table_cell_relocation')
            dest, = struct.unpack_from('<I', raw, site)
            require(start <= dest < start+len(raw), 'token_table_edge_outside_body')
            targets.append(dest-start)
            pointer_fields.append(Field(site, 4, 'synedit_jump_cell', dest, False))
            data.update(range(site, site+4))
        tables[dispatch] = targets
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    todo = deque([0])
    instructions = {}
    edges = set()
    occupied = set(data)
    allowed = {'xor', 'mov', 'cmp', 'jg', 'jge', 'jl', 'jle', 'je', 'ja', 'jmp', 'add', 'sub', 'inc', 'dec',
               'jne', 'jb', 'jbe', 'jae', 'test', 'lea', 'ret'}
    while todo:
        pos = todo.popleft()
        if pos in instructions:
            continue
        require(0 <= pos < len(raw) and pos not in data, 'token_cfg_owner')
        ins = next(md.disasm(raw[pos:], start+pos, count=1), None)
        require(ins is not None and ins.mnemonic in allowed,
                'token_cfg_opcode_'+(ins.mnemonic if ins else 'undecoded')+'_'+hex(pos))
        slots = set(range(pos, pos+ins.size))
        require(not occupied & slots, 'token_cfg_overlapping_instruction')
        occupied.update(slots)
        instructions[pos] = ins
        if pos in tables:
            next_positions = tables[pos]
        elif ins.group(capstone.CS_GRP_RET):
            require(pos+ins.size == len(raw), 'token_cfg_terminal_return')
            next_positions = ()
        elif ins.group(capstone.CS_GRP_JUMP):
            dest = target(ins)-start
            next_positions = [dest]
            if ins.mnemonic != 'jmp':
                next_positions.append(pos+ins.size)
        else:
            next_positions = (pos+ins.size,)
        edges.update((pos, nxt) for nxt in next_positions)
        todo.extend(next_positions)
    require(occupied == set(range(len(raw))), 'token_cfg_uncovered_bytes')
    for guarded, predecessor in ((0x18, 0x15), (0x1e, 0x18), (0x214, 0x211), (0x21a, 0x214), (0x220, 0x21a)):
        require({src for src, dst in edges if dst == guarded} == {predecessor}, 'token_cfg_bypassed_guard')
    code = [instructions[i] for i in sorted(instructions)]
    fields = sorted(address_fields(code, start, pe) + pointer_fields, key=lambda row: row.offset)
    graph = dict(profile=TOKEN_PROFILE, instructions=[[i.address-start, i.size] for i in code],
                 edges=sorted(edges), jump_targets=tables, byte_index=selector.hex(), table_bytes=len(data))
    return raw, code, fields, graph


def token_proof(compiled, native, ca, va, cu, nu, pairs):
    left, right = (token_graph(pe, at, upper) for pe, at, upper in ((compiled, ca, cu), (native, va, nu)))
    code, instructions, fields, graph = left
    raw, _, n_fields, n_graph = right
    require(graph == n_graph, 'token_cfg_or_table_differs')
    shape = lambda fields: [(f.offset, f.width, f.kind, f.relative, f.read_width) for f in fields]
    require(shape(fields) == shape(n_fields), 'token_operand_layout')
    linked = bytearray(code)
    patches = []
    callbacks = []
    for a, b in zip(fields, n_fields):
        if ca <= a.target < ca+len(code):
            require(b.target-va == a.target-ca, 'token_internal_edge')
            evidence = 'paired encoded switch/CFG'
        else:
            require(a.kind == 'image_immediate' and pairs.get(a.target) == b.target, 'token_callback_binding')
            prefix = code[a.offset-8:a.offset]
            require(prefix == bytes.fromhex('8944c87cc744c878'), 'token_bound_delphi_method')
            callbacks.append(dict(compiled=a.target, native=b.target, field=a.offset))
            evidence = 'named accepted Delphi callback'
        value = b.target
        if a.relative:
            address = ca + a.offset
            ins, = [i for i in instructions if i.address <= address < i.address+i.size]
            value -= va + ins.address-ca + ins.size
        value %= 1 << (8*a.width)
        encoded = value.to_bytes(a.width, 'little')
        linked[a.offset:a.offset+a.width] = encoded
        patches.append(dict(offset=a.offset, width=a.width, kind=a.kind, compiled_target=a.target,
                            native_target=b.target, native_field_hex=encoded.hex(), evidence=evidence))
    require(linked == raw, 'token_non_address_bytes')
    return dict(va=va, compiled_va=ca, size=len(code), code=code.hex(), native=raw.hex(),
                compiled_sha256=sha(code), native_sha256=sha(raw), graph=graph, native_graph=n_graph,
                patches=patches, callbacks=callbacks, instance_slots=256, instance_bytes=2048)


def keyword_table(compiled, native, ca, va, code, raw, patches, names, source):
    """Read each of the source-declared 192 bound method slots from InitIdent."""
    prefix = 'SynHighlighterPas.TSynPasSyn.'
    count = 192
    declared = {int(i): f'Func{n}' for i, n in re.findall(r'fIdentFuncTable\[(\d+)\] := Func(\d+);', source)}
    require(declared and max(declared) < count, 'keyword_declarations')
    header = bytes.fromhex('538d9888080000bac0000000894304c703')
    loop = bytes.fromhex('83c3084a75f1')
    require(code.startswith(header) and raw.startswith(header) and
            code[len(header)+4:len(header)+4+len(loop)] == raw[len(header)+4:len(header)+4+len(loop)] == loop,
            'keyword_default_initializer')
    typed = {p['offset']:p for p in patches if p['kind']=='image_immediate'}
    default = typed.pop(len(header))
    require(default['compiled_target'] == names[prefix+'AltFunc'], 'keyword_default_target')
    numbers = {}
    for offset, patch in typed.items():
        displacement, = struct.unpack_from('<I', code, offset-4)
        index, remainder = divmod(displacement-0x888, 8)
        require(remainder == 0 and index in declared and index not in numbers, 'keyword_index')
        shape = b'\x89\x80'+struct.pack('<I', displacement+4)+b'\xc7\x80'+struct.pack('<I', displacement)
        require(code[offset-12:offset] == raw[offset-12:offset] == shape, 'keyword_bound_delphi_method')
        require(patch['compiled_target'] == names[prefix+declared[index]], 'keyword_source_method')
        for pe, address, side in ((compiled, ca, 'compiled'), (native, va, 'native')):
            require(relocation_types(pe).get(address+offset) == 3 and
                    struct.unpack('<I', image_bytes(pe, address+offset, 4))[0] == patch[side+'_target'],
                    'keyword_target_relocation')
        numbers[index] = patch
    require(set(numbers) == set(declared), 'keyword_missing_assignment')
    entries = []
    for i in range(count):
        patch = numbers.get(i, default)
        entries.append(dict(index=i, symbol=declared.get(i, 'AltFunc'),
                            compiled=patch['compiled_target'], native=patch['native_target']))
    return dict(compiled_writer=ca, native_writer=va, count=count, instance_bytes=count*8,
                default_count=count-len(numbers), entries=entries)


def short_string(pe, address):
    size = image_bytes(pe, address, 1)[0]
    return (image_bytes(pe, address+1, size).decode('ascii') if size else ''), address+1+size


def version_rtti(pe, vmt, ptr, property_name):
    """Read the actual published TPropInfo and enum from the TSynPasSyn VMT."""
    relocations = relocation_types(pe)
    rtti = ptr(pe, vmt-60)
    require(relocations.get(vmt-60)==3 and image_bytes(pe, rtti, 1)==b'\x07', 'class_rtti')
    cls, metadata = short_string(pe, rtti+1)
    require(cls=='TSynPasSyn' and ptr(pe, metadata)==vmt and relocations.get(metadata)==3,
            'rtti_class_owner')
    unit, start = short_string(pe, metadata+10)
    require(unit=='SynHighlighterPas', 'rtti_unit')
    count = int.from_bytes(image_bytes(pe, start, 2), 'little')
    require(0<count<512, 'rtti_property_count')
    position = start+2
    properties = []
    record = None
    for _ in range(count):
        prop, finish = short_string(pe, position+26)
        properties.append(prop)
        if prop==property_name:
            require(record is None, 'rtti_unique_property')
            kind_cell = ptr(pe, position)
            require(all(relocations.get(at)==3 for at in (position, kind_cell, position+8)),
                    'rtti_property_pointer')
            enum = ptr(pe, kind_cell)
            require(image_bytes(pe, enum, 1)==b'\x03', 'rtti_enum')
            enum_name, data = short_string(pe, enum+1)
            require(image_bytes(pe, data, 9)==bytes.fromhex('010000000008000000'), 'rtti_enum_range')
            values = []
            at = data+13
            for _ in range(9):
                name, at = short_string(pe, at)
                values.append(name)
            getter, setter, stored, _, default = struct.unpack('<IIIII', image_bytes(pe, position+4, 20))
            record = dict(property=prop, enum=enum_name, values=values, getter=getter, setter=setter, stored=stored,
                          default=default, property_record=position, enum_record=enum)
        position = finish
    require(record is not None and record['default']==8, 'rtti_version_property_default')
    return dict(vmt=vmt, width=ptr(pe, vmt-40), properties=properties, **record)
