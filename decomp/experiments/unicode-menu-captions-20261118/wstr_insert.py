"""Retained WStrInsert ABI for the two observed Delphi 7 spill layouts."""

from address_link import decode, image_bytes, relocation_types, sha


def insert_trace(code, start, calls, native_layout):
    instructions = list(decode(code, start))
    dest = 'ebp' if native_layout else 'dword ptr [esp + 4]'
    buffer = 'dword ptr [esp + 4]' if native_layout else 'ebp'
    branch_names = {'jle', 'jge', 'jmp'}
    targets = {op.operands[0].imm for op in instructions if op.mnemonic in branch_names}
    assert instructions[6].mnemonic == 'mov' and instructions[6].op_str == f'{dest}, edx'
    dereferences = 0
    address_calculations = 0
    rows = []
    pos = 0
    while pos < len(instructions):
        op = instructions[pos]
        mnemonic, operands = op.mnemonic, op.op_str
        if mnemonic == 'call':
            operands = calls[op.operands[0].imm]
        elif mnemonic in branch_names:
            operands = op.operands[0].imm
        elif mnemonic == 'mov':
            if native_layout and operands == 'eax, dword ptr [ebp]':
                operands = 'eax, [destination]'
                dereferences += 1
            elif not native_layout and operands == f'eax, {dest}':
                following = instructions[pos + 1]
                if following.mnemonic == 'mov' and following.op_str == 'eax, dword ptr [eax]':
                    assert following.address not in targets
                    operands = 'eax, [destination]'
                    dereferences += 1
                    pos += 1
            elif native_layout and operands == f'eax, {buffer}':
                following = instructions[pos + 1]
                assert following.mnemonic == 'lea'
                assert following.op_str in ('edx, [eax + ebx*2]', 'edx, [eax + esi*2]')
                assert following.address not in targets
                # The temporary EAX is overwritten before the copy and is not
                # read by the address-independent length operations in between.
                moves = [(q.mnemonic, q.op_str) for q in instructions[pos + 2:pos + 6]]
                if following.op_str == 'edx, [eax + ebx*2]':
                    assert moves[0] == ('mov', 'eax, dword ptr [esp]')
                else:
                    assert moves == [('sub', 'edi, ebx'), ('mov', 'ecx, edi'),
                                     ('add', 'ecx, ecx'), ('mov', 'eax, dword ptr [ebp]')]
                mnemonic = 'lea'
                operands = following.op_str.replace('eax', 'buffer')
                address_calculations += 1
                pos += 1
            if operands != 'eax, [destination]' and mnemonic == 'mov':
                operands = ', '.join({'ebp': 'destination' if native_layout else 'buffer',
                                     'dword ptr [esp + 4]': 'buffer' if native_layout else 'destination'}.get(part, part)
                                     for part in operands.split(', '))
        elif mnemonic == 'lea' and not native_layout and operands in ('edx, [ebp + ebx*2]', 'edx, [ebp + esi*2]'):
            operands = operands.replace('ebp', 'buffer')
            address_calculations += 1
        rows.append((op.address, mnemonic, operands))
        pos += 1
    assert dereferences == 3 and address_calculations == 2
    positions = {at: index for index, (at, _, _) in enumerate(rows)}
    trace = [(op, positions[args] if op in branch_names else args) for _, op, args in rows]
    assert [args for op, args in trace if op == 'call'] == [
        'length', 'length', 'allocate', 'copy', 'copy', 'copy', 'assign',
    ]
    assert trace[-7:] == [('pop', x) for x in ('ecx', 'edx', 'ebp', 'edi', 'esi', 'ebx')] + [('ret', '')]
    return trace


def verify(compiled, native, names, code_entries, bounded, unique, imports, finally_c, finally_n):
    """Verify argument roles and all branches of the zero-credit RTL terminal."""
    comp = names['System.@WStrInsert']
    original = 0x406000
    code, graph = bounded(compiled, comp, min(at for at in code_entries if at > comp), finally_c)
    raw, native_graph = bounded(native, original, original + 153, finally_n)
    assert len(code) == 154 and len(raw) == 153
    spec = {
        'System.@WStrLen': (0x405D84, 'length'),
        'System.@NewWideString': (0x405B20, 'allocate'),
        'System.Move': (0x403104, 'copy'),
        'System.WStrSet': (0x405B38, 'assign'),
    }
    compiled_calls = {names[symbol]: role for symbol, (_, role) in spec.items()}
    native_calls = {va: role for va, role in spec.values()}
    assert len(compiled_calls) == len(native_calls) == 4
    set_c = names['System.WStrSet']
    set_n = spec['System.WStrSet'][0]
    set_code, _ = bounded(compiled, set_c, min(at for at in code_entries if at > set_c), finally_c)
    set_raw, _ = bounded(native, set_n, set_n + 16, finally_n)
    assert len(set_code) == len(set_raw) == 13
    assert image_bytes(compiled, set_c, 7) == image_bytes(native, set_n, 7) == bytes.fromhex('871085d2740652')
    for image, entry, body in ((compiled, set_c, set_code), (native, set_n, set_raw)):
        free, = [op.operands[0].imm for op in decode(body, entry) if op.mnemonic == 'call']
        thunk = image_bytes(image, free, 6)
        assert thunk[:2] == b'\xff\x25' and relocation_types(image).get(free + 2) == 3
        assert imports(image)[int.from_bytes(thunk[2:], 'little')] == ('oleaut32.dll', 'SysFreeString')
    set_identity = unique(set_code, set_c, compiled, native, set_n)
    trace = insert_trace(code, comp, compiled_calls, False)
    assert trace == insert_trace(raw, original, native_calls, True)
    return dict(compiled_va=comp, native_va=original, compiled_bytes=code.hex(), native_bytes=raw.hex(),
                compiled_sha256=sha(code), native_sha256=sha(raw), compiled_graph=graph,
                native_graph=native_graph, local_role_trace=trace, retained_setter=set_identity,
                native_named_callees=spec, source_credit=0)
