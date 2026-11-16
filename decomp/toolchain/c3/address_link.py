"""Conservative fixed-address linking of freshly compiled Delphi bodies.

Only decoded address operands may change. Byte equality after linking is a
body proof, not recovery of callees, original names, or the whole Pascal game.
"""
from collections import deque
from bisect import bisect_left
from dataclasses import dataclass
import hashlib
import struct

import capstone
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM
import pefile


class LinkFailure(ValueError):
    def __init__(self, reason, detail=''):
        self.reason = reason
        super().__init__(reason + (': ' + detail if detail else ''))


def sha(data):
    return hashlib.sha256(data).hexdigest()


def load_pe(data):
    """Do not parse the enormous Delphi resource tree for instruction linking."""
    pe = pefile.PE(data=data, fast_load=True)
    pe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY[name] for name in
                             ('IMAGE_DIRECTORY_ENTRY_BASERELOC',
                              'IMAGE_DIRECTORY_ENTRY_EXPORT',
                              'IMAGE_DIRECTORY_ENTRY_IMPORT')])
    return pe


def image_contains(pe, target):
    base = pe.OPTIONAL_HEADER.ImageBase
    return any(base + s.VirtualAddress <= target < base + s.VirtualAddress +
               max(s.Misc_VirtualSize, s.SizeOfRawData) for s in pe.sections)


def image_bytes(pe, target, size):
    section = pe.get_section_by_rva(target - pe.OPTIONAL_HEADER.ImageBase)
    if not section or size < 1 or target - pe.OPTIONAL_HEADER.ImageBase + size > (
            section.VirtualAddress + section.SizeOfRawData):
        raise LinkFailure('unbacked_image_range', hex(target))
    data = pe.get_data(target - pe.OPTIONAL_HEADER.ImageBase, size)
    if len(data) != size:
        raise LinkFailure('truncated_image_range')
    return data


def decode(code, address):
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    instructions = list(md.disasm(code, address))
    if not code or sum(i.size for i in instructions) != len(code):
        raise LinkFailure('incomplete_decode', hex(address))
    return instructions


def relocation_types(pe):
    if not hasattr(pe, '_c3_relocation_types'):
        pe._c3_relocation_types = {pe.OPTIONAL_HEADER.ImageBase + e.rva: e.type
                                  for b in getattr(pe, 'DIRECTORY_ENTRY_BASERELOC', [])
                                  for e in b.entries if e.type}
        pe._c3_relocation_addresses = sorted(pe._c3_relocation_types)
    return pe._c3_relocation_types


def has_relocation(pe, start, size):
    relocation_types(pe)
    addresses = pe._c3_relocation_addresses
    at = bisect_left(addresses, start)
    return at < len(addresses) and addresses[at] < start + size


@dataclass(frozen=True)
class Field:
    offset: int
    width: int
    kind: str
    target: int
    relative: bool = False
    read_width: int = 0
    literal_read: bool = False


def address_fields(instructions, start, pe):
    relocs = relocation_types(pe)
    result = []
    for ins in instructions:
        branch = ins.group(capstone.CS_GRP_CALL) or ins.group(capstone.CS_GRP_JUMP)
        fields = []
        if branch and len(ins.operands) == 1 and ins.operands[0].type == X86_OP_IMM:
            if ins.imm_size not in (1, 4):
                raise LinkFailure('unsupported_branch_width')
            fields.append(Field(ins.address - start + ins.imm_offset, ins.imm_size,
                                'relative_branch', ins.operands[0].imm & 0xffffffff, True))
        for op in ins.operands:
            if op.type == X86_OP_IMM and not branch:
                field, width, target = ins.address + ins.imm_offset, ins.imm_size, op.imm & 0xffffffff
                kind, read_width, literal_read = 'image_immediate', 0, False
            elif op.type == X86_OP_MEM and ins.disp_size:
                field, width, target = ins.address + ins.disp_offset, ins.disp_size, op.mem.disp & 0xffffffff
                kind = 'image_memory'
                # Indexed addressing can walk beyond one element: no literal
                # proof is allowed unless the base/index are both absent.
                read_width = op.size if not op.mem.base and not op.mem.index else 0
                literal_read = bool(read_width and op.access == capstone.CS_AC_READ)
            else:
                continue
            if field in relocs:
                if relocs[field] != pefile.RELOCATION_TYPE['IMAGE_REL_BASED_HIGHLOW'] or width != 4:
                    raise LinkFailure('unsupported_relocation', hex(field))
                if not image_contains(pe, target):
                    raise LinkFailure('relocation_target_outside_image', hex(target))
                fields.append(Field(field - start, width, kind, target, False, read_width,literal_read))
            elif image_contains(pe, target) and kind == 'image_memory' and not op.mem.base:
                raise LinkFailure('image_address_without_relocation', hex(field))
        owned = {start + f.offset for f in fields if not f.relative}
        if any(r in relocs and r not in owned for r in range(ins.address, ins.address + ins.size)):
            raise LinkFailure('relocation_not_in_address_operand', hex(ins.address))
        result.extend(fields)
    return result


def readonly_literal(pe, target, width):
    section = pe.get_section_by_rva(target - pe.OPTIONAL_HEADER.ImageBase)
    if not section or section.Characteristics & 0x80000000 or width not in (1, 2, 4, 8, 10, 16):
        return None
    if has_relocation(pe, target, width):
        return None
    return image_bytes(pe, target, width)


def ansi_literal(pe, target):
    """A Delphi immortal AnsiString, not an arbitrary zero-terminated prefix."""
    section = pe.get_section_by_rva(target - 8 - pe.OPTIONAL_HEADER.ImageBase)
    if not section or section.Characteristics & 0x80000000:
        return None
    try:
        header = image_bytes(pe, target - 8, 8)
        refcount, length = struct.unpack('<iI', header)
        if refcount != -1 or not 0 < length <= 65535:
            return None
        value = image_bytes(pe, target, length + 1)
        if value[-1:] != b'\0':
            return None
        if has_relocation(pe, target - 8, length + 9):
            return None
        return header + value
    except LinkFailure:
        return None


def string_resources(pe, identifier):
    """Read only one RT_STRING block; do not decode icons/DFMs/other resources."""
    directory = pe.OPTIONAL_HEADER.DATA_DIRECTORY[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_RESOURCE']]
    if not directory.VirtualAddress or not directory.Size:
        return None
    data = pe.get_data(directory.VirtualAddress, directory.Size)
    def entries(offset):
        if offset < 0 or offset + 16 > len(data):
            raise LinkFailure('invalid_resource_directory')
        named, numeric = struct.unpack_from('<HH', data, offset + 12)
        if offset + 16 + 8 * (named + numeric) > len(data):
            raise LinkFailure('invalid_resource_directory')
        return [struct.unpack_from('<II', data, offset + 16 + 8*i) for i in range(named+numeric)]
    def sub(offset, wanted):
        matches = [value & 0x7fffffff for name, value in entries(offset)
                   if name == wanted and value & 0x80000000]
        if len(matches) != 1:
            raise LinkFailure('missing_or_ambiguous_resource_directory')
        return matches[0]
    try:
        block = sub(sub(0, 6), identifier // 16 + 1)
        languages = {}
        for language, leaf in entries(block):
            if language & 0x80000000 or leaf & 0x80000000 or leaf + 16 > len(data) or language in languages:
                raise LinkFailure('invalid_resource_language')
            rva, size, _, _ = struct.unpack_from('<IIII', data, leaf)
            if size > 16*131072:
                raise LinkFailure('oversized_string_resource')
            raw, position = pe.get_data(rva, size), 0
            for index in range(16):
                if position + 2 > len(raw):
                    raise LinkFailure('truncated_string_resource')
                length = struct.unpack_from('<H', raw, position)[0]
                position += 2
                if position + length*2 > len(raw):
                    raise LinkFailure('truncated_string_resource')
                value = raw[position:position+length*2].decode('utf-16-le')
                position += length*2
                if index == identifier % 16:
                    languages[language] = value
        return languages or None
    except (LinkFailure, UnicodeError, struct.error):
        return None


def resource_string_identity(pe, target):
    section = pe.get_section_by_rva(target - pe.OPTIONAL_HEADER.ImageBase)
    if not section or section.Characteristics & 0x80000000:
        return None
    try:
        module, identifier = struct.unpack('<II', image_bytes(pe, target, 8))
        relocs = relocation_types(pe)
        if relocs.get(target) != 3 or any(at in relocs for at in range(target+1,target+8)) or identifier > 65535:
            return None
        texts = string_resources(pe, identifier)
        return (module, texts) if texts else None
    except (LinkFailure, struct.error):
        return None


def closed_cfg(instructions, start, fields, finally_handlers=()):
    """Reachability includes relocated internal Delphi exception handler entries.

    Indirect tail branches/jump tables remain unsupported. External direct
    branches are explicit native dependencies, not silently truncated bodies.
    """
    rows = {i.address: i for i in instructions}
    end = instructions[-1].address + instructions[-1].size
    entries = [start] + [f.target for f in fields if not f.relative and start <= f.target < end]
    pending, visited = deque(entries), set()
    while pending:
        at = pending.popleft()
        if at in visited:
            continue
        ins = rows.get(at)
        if ins is None:
            raise LinkFailure('cfg_edge_not_instruction', hex(at))
        visited.add(at)
        if ins.group(capstone.CS_GRP_RET):
            continue
        jump = ins.group(capstone.CS_GRP_JUMP)
        call = ins.group(capstone.CS_GRP_CALL)
        if jump:
            if len(ins.operands) != 1 or ins.operands[0].type != X86_OP_IMM:
                raise LinkFailure('indirect_jump_requires_table_proof', hex(at))
            target = ins.operands[0].imm & 0xffffffff
            if start <= target < end:
                pending.append(target)
            if ins.mnemonic == 'jmp':
                following = rows.get(at + ins.size)
                # Delphi @HandleFinally consumes the immediately following
                # backward JMP as its continuation. Small frames use EB rel8;
                # large frames use E9 rel32. Require a relocated internal EH
                # entry, an identified runtime, and this exact two-instruction
                # shape; ordinary tail JMPs do not fall through.
                if (target in finally_handlers and at in entries and following is not None
                        and following.mnemonic == 'jmp' and following.size in (2, 5)
                        and following.bytes[0] == (0xeb if following.size == 2 else 0xe9)
                        and len(following.operands) == 1 and following.operands[0].type == X86_OP_IMM
                        and start <= following.operands[0].imm < at):
                    pending.append(following.address)
                continue
        if call and len(ins.operands) == 1 and ins.operands[0].type == X86_OP_IMM:
            target = ins.operands[0].imm & 0xffffffff
            if start <= target < end:
                pending.append(target)
        following = at + ins.size
        if following == end:
            raise LinkFailure('unterminated_body')
        pending.append(following)
    if visited != set(rows):
        raise LinkFailure('unreachable_body_bytes', str(len(set(rows) - visited)))


def prove_body(compiled_code, compiled_va, compiled_pe, native_code, native_va,
               native_pe, bindings, spans=(), finally_handlers=()):
    if len(compiled_code) != len(native_code):
        raise LinkFailure('body_size_differs')
    old, new = decode(compiled_code, compiled_va), decode(native_code, native_va)
    if [i.size for i in old] != [i.size for i in new]:
        raise LinkFailure('instruction_boundaries_differ')
    old_fields = address_fields(old, compiled_va, compiled_pe)
    new_fields = address_fields(new, native_va, native_pe)
    shape = lambda fields: [(f.offset, f.width, f.kind, f.relative, f.read_width,f.literal_read) for f in fields]
    if shape(old_fields) != shape(new_fields):
        raise LinkFailure('address_operand_layout_differs')
    compiled_handlers = {a for a, b in bindings.items() if b in finally_handlers}
    closed_cfg(old, compiled_va, old_fields, compiled_handlers)
    closed_cfg(new, native_va, new_fields, finally_handlers)
    linked, patches = bytearray(compiled_code), []
    boundaries = {i.address - compiled_va for i in old}
    for left, right in zip(old_fields, new_fields):
        evidence = None
        dependency = None
        if compiled_va <= left.target < compiled_va + len(compiled_code):
            offset = left.target - compiled_va
            if offset in boundaries and right.target == native_va + offset:
                evidence = 'same_internal_instruction'
        elif bindings.get(left.target) == right.target:
            evidence = 'pinned_symbol_binding'
        elif not left.relative:
            owners = [s for s in spans if s['rebuilt'] <= left.target < s['rebuilt'] + s['size']
                      and s['native'] + left.target - s['rebuilt'] == right.target
                      and left.target - s['rebuilt'] + max(left.read_width, 1) <= s['size']]
            if len(owners) == 1:
                evidence = 'typed_symbol_span_' + str(owners[0]['size'])
        if evidence is None and left.literal_read and left.kind == 'image_memory':
            a = readonly_literal(compiled_pe, left.target, left.read_width)
            b = readonly_literal(native_pe, right.target, right.read_width)
            if a is not None and a == b:
                evidence = 'readonly_literal_' + sha(a)
                dependency = {'va': left.target, 'size': len(a), 'sha256': sha(a)}
        if evidence is None and left.kind == 'image_immediate':
            a, b = ansi_literal(compiled_pe, left.target), ansi_literal(native_pe, right.target)
            if a is not None and a == b:
                evidence = 'immortal_ansi_string_' + sha(a)
                dependency = {'va': left.target - 8, 'size': len(a), 'sha256': sha(a)}
            else:
                a = resource_string_identity(compiled_pe, left.target)
                b = resource_string_identity(native_pe, right.target)
                if a and b and bindings.get(a[0]) == b[0] and a[1] == b[1]:
                    evidence = 'resourcestring_all_languages_' + sha(repr(sorted(a[1].items())).encode())
                    dependency = {'resource_descriptor': left.target, 'module': a[0], 'texts': a[1]}
        if evidence is None:
            raise LinkFailure('unresolved_address_identity',
                              '%08x -> %08x (%s)' % (left.target, right.target, left.kind))
        instruction = next(i for i in old if i.address - compiled_va <= left.offset <
                           i.address - compiled_va + i.size)
        value = right.target
        if left.relative:
            value -= native_va + instruction.address - compiled_va + instruction.size
            low, high = -(1 << (left.width*8-1)), (1 << (left.width*8-1)) - 1
            if not low <= value <= high:
                raise LinkFailure('branch_out_of_range')
        encoded = (value & ((1 << (left.width*8)) - 1)).to_bytes(left.width, 'little')
        linked[left.offset:left.offset + left.width] = encoded
        patches.append({'offset': left.offset, 'width': left.width, 'kind': left.kind,
                        'compiled_target': left.target, 'native_target': right.target,
                        'relative': left.relative, 'evidence': evidence,
                        'access_width':left.read_width,'literal_read':left.literal_read,
                        'native_field_hex': encoded.hex(), 'dependency': dependency})
    if bytes(linked) != native_code:
        raise LinkFailure('non_address_bytes_differ')
    return patches


def replay_link(code, va, pe, native_va, proof, allow_changes=False):
    """Apply a pinned proof without reading the reference EXE at build time.

    Intentional edits must keep the instruction layout/reference set. New code
    or grown bodies require a separate proof/relocatable placement mechanism.
    """
    if not allow_changes and sha(code) != proof['compiled_sha256']:
        raise LinkFailure('compiled_body_changed')
    if native_va != proof['native_va']:
        raise LinkFailure('native_body_placement_changed')
    if va != proof['compiled_va'] or len(code) != proof['size']:
        raise LinkFailure('compiled_body_placement_changed')
    instructions = decode(code, va)
    if [i.size for i in instructions] != proof['instruction_sizes']:
        raise LinkFailure('edited_instruction_boundaries_changed')
    fields = address_fields(instructions, va, pe)
    closed_cfg(instructions, va, fields, proof.get('compiled_finally_handlers', []))
    actual = [(f.offset, f.width, f.kind, f.target, f.relative) for f in fields]
    expected = [(f['offset'], f['width'], f['kind'], f['compiled_target'], f['relative'])
                for f in proof['patches']]
    if actual != expected:
        raise LinkFailure('edited_address_operands_changed')
    if [(f.read_width,f.literal_read) for f in fields]!=[(p['access_width'],p['literal_read']) for p in proof['patches']]:
        raise LinkFailure('edited_address_access_changed')
    result = bytearray(code)
    for patch in proof['patches']:
        dependency = patch.get('dependency')
        if dependency:
            if 'resource_descriptor' in dependency:
                actual = resource_string_identity(pe, dependency['resource_descriptor'])
                expected_texts = {int(k): v for k, v in dependency['texts'].items()}
                if actual != (dependency['module'], expected_texts):
                    raise LinkFailure('referenced_resource_string_changed')
            elif sha(image_bytes(pe, dependency['va'], dependency['size'])) != dependency['sha256']:
                raise LinkFailure('referenced_literal_changed')
        result[patch['offset']:patch['offset'] + patch['width']] = bytes.fromhex(patch['native_field_hex'])
    if not allow_changes and sha(result) != proof['native_sha256']:
        raise LinkFailure('linked_body_differs_from_proof')
    return bytes(result)
