"""Check typed Winsock dispatch cells and the service alias array descriptor."""
import re
import struct

from address_link import relocation_types


def recover(v, require, c, n, mapped, idr):
    src = v.D/'recovered/pascal-network-indy-20261115'
    winsock = (src/'IdWinsock2.pas').read_text(encoding='latin1')
    stack = (src/'IdStackWindows.pas').read_text(encoding='latin1')
    layout = winsock.split('WS2StubTable : Array', 1)[1].split(');', 1)[0]
    declared = {name: (stub, var) for stub, var, name in re.findall(
        r"StubProc:\s*@WS2Stub_(\w+)\s*;\s*ProcVar:\s*@@(\w+)\s*;\s*Name:\s*'([^']+)'", layout)}
    ordinals = {m[1].casefold(): int(m[2]) for m in re.finditer(
        r'procedure\s+WS2Stub_(\w+)\s*;\s*asm\s+mov eax,\s*(\d+);\s*call WS2Call;\s*jmp eax;', winsock, re.I)}
    count = 112
    c_table, = mapped[2,'idwinsock2.ws2stubtable']
    images = {id(c): relocation_types(c), id(n): relocation_types(n)}

    def pointer(image, at):
        require(images[id(image)].get(at) == 3, 'Expected a relocated Indy field')
        return v.s.ptr(image, at)

    def call(image, at):
        code = v.image_bytes(image, at, 5)
        require(code[0] == 0xE8, 'Expected an Indy direct call')
        return at+5+int.from_bytes(code[1:], 'little', signed=True)

    def symbol_name(image, table, i):
        return v.image_bytes(image, pointer(image, table+12*i+8), 96).split(bytes([0]))[0].decode('ascii')

    names = [symbol_name(c, c_table, i) for i in range(count)]
    require(all(name in declared for name in names), 'Different Winsock export names')

    def inspect(image, table):
        variables, dispatchers = {}, set()
        for i, name in enumerate(names):
            base = table+12*i
            stub, var = pointer(image, base), pointer(image, base+4)
            require(symbol_name(image, table, i) == name, 'Different Winsock export at ordinal '+str(i))
            raw = v.image_bytes(image, stub, 12)
            require(raw[:5] == struct.pack('<BI', 0xB8, i) and raw[10:] == bytes.fromhex('ffe0'),
                    'Different Winsock trampoline ABI')
            dispatchers.add(call(image, stub+5))
            variables[name] = var
        dispatcher, = dispatchers
        for offset in (36, 194):
            require(pointer(image, dispatcher+offset) == table, 'Different Winsock dispatcher table reference')
        return variables, dispatcher

    c_vars, c_dispatch = inspect(c, c_table)
    mapped_dispatch, = mapped[1,'idwinsock2.ws2call']
    require(c_dispatch == mapped_dispatch and names[28] == 'getservbyname', 'Different Winsock dispatcher MAP scope')
    candidates = []
    for at, kind in images[id(n)].items():
        if kind != 3 or v.s.ptr(n, at) != 0x9041B0:
            continue
        table = at-12*28-4
        try:
            variables, dispatcher = inspect(n, table)
        except (AssertionError, IndexError, KeyError, ValueError):
            continue
        candidates.append((table, variables, dispatcher))
    (n_table, n_vars, n_dispatch), = candidates
    pairs = {}
    funcs = (
        ('getservbyname', 0x5B0048, 43),
        ('ntohs', 0x5B0048, 63),
        ('htons', 0x5B0150, 75),
        ('getservbyport', 0x5B0150, 88),
    )
    for name in ('getservbyname', 'getservbyport', 'htons', 'ntohs'):
        stub, var = declared[name]
        require(ordinals[stub.casefold()] == names.index(name)
                and mapped[2,'idwinsock2.'+var.casefold()] == {c_vars[name]},
                'Different Winsock stub or typed variable')
    for name, n_body, offset in funcs:
        method = 'wsgetservbyname' if n_body == 0x5B0048 else 'wsgetservbyport'
        c_body, = mapped[1,'idstackwindows.tidstackwindows.'+method]
        ca, na = pointer(c, c_body+offset), pointer(n, n_body+offset)
        require(pointer(c, ca) == c_vars[name] and pointer(n, na) == n_vars[name],
                'Different Winsock typed import indirection')
        pairs[ca,na] = dict(kind='independent_winsock_dispatch_table', name=name,
                            ordinal=names.index(name), entries=count, compiled_table=c_table, native_table=n_table,
                            compiled_dispatcher=c_dispatch, native_dispatcher=n_dispatch,
                            compiled_variable=c_vars[name], native_variable=n_vars[name])

    port = re.search(r'(?is)function\s+TIdStackWindows\.WSGetServByPort\s*\(\s*const\s+APortNumber\s*:\s*Integer\s*\)\s*:\s*TStrings\s*;(.*?)\nend;', stack)
    require(port and re.search(r'(?i)\bp\s*:\s*array of PChar;', port[1])
            and re.search(r'(?i)\bp\s*:=\s*pointer\(ps\^\.s_aliases\);', port[1]),
            'Different Pascal service alias type')
    c_body, = mapped[1,'idstackwindows.tidstackwindows.wsgetservbyport']
    n_body = 0x5B0150
    c_cell, n_cell = pointer(c, c_body+48), pointer(n, n_body+48)
    c_info, n_info = pointer(c, c_cell), pointer(n, n_cell)
    payload = bytes.fromhex('11022e340400000000000000ffffffff000000000e4964537461636b57696e646f7773')
    for image, body, cell, info, symbols in (
        (c, c_body, c_cell, c_info, lambda name: mapped[1, name]),
        (n, n_body, n_cell, n_info, lambda name: idr[name]),
    ):
        require(v.image_bytes(image, info, len(payload)) == payload
                and not any(info <= at < info+len(payload) for at in images[id(image)]),
                'Different array of PChar RTTI payload')
        for offset, op, runtime in ((48, '8b15', 'clear'), (133, '8b0d', 'asg'), (235, '8b15', 'clear')):
            require(v.image_bytes(image, body+offset-2, 2) == bytes.fromhex(op)
                    and pointer(image, body+offset) == cell
                    and symbols('system.@dynarray'+runtime) == {call(image, body+offset+4)},
                    'Different array of PChar runtime consumer')
    pairs[c_cell,n_cell] = dict(kind='paired_delphi_dynarray_type', declared_type='array of PChar',
                               compiled_descriptor=c_info, native_descriptor=n_info, payload=payload.hex(),
                               uses=[48, 133, 235])
    return pairs
