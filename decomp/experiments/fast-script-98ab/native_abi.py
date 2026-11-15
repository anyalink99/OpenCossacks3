"""Native ownership of Indy Winsock procedure slots and shared stack storage."""
import re
import struct

from address_link import image_bytes, prove_body, relocation_types, sha

NATIVE_TABLE = 0x8F730C
NATIVE_DISPATCHER = 0x5AEAD8
NATIVE_TABLE_INIT = 0x5AEB8C
SLOT_COUNT = 112


def pointer(pe, at):
    return struct.unpack("<I", image_bytes(pe, at, 4))[0]


def writable(pe, at):
    section = pe.get_section_by_rva(at - pe.OPTIONAL_HEADER.ImageBase)
    return section is not None and bool(section.Characteristics & 0x80000000)


def imported(pe, target):
    raw = image_bytes(pe, target, 6)
    assert raw[:2] == b"\xff\x25" and relocation_types(pe)[target + 2] == 3
    iat = struct.unpack_from("<I", raw, 2)[0]
    return [(dll.dll.lower(), entry.name) for dll in pe.DIRECTORY_ENTRY_IMPORT
            for entry in dll.imports if entry.address == iat]


def table_entries(pe, table, resolver):
    records = []
    relocs = relocation_types(pe)
    for i in range(SLOT_COUNT):
        row = table + i * 12
        assert all(relocs.get(row + delta) == 3 for delta in (0, 4, 8))
        stub, storage, literal = struct.unpack("<III", image_bytes(pe, row, 12))
        name, nul, _ = image_bytes(pe, literal, 64).partition(b"\0")
        assert nul and re.fullmatch(rb"[A-Za-z_][A-Za-z0-9_]* ?", name) and writable(pe, storage), (i, name, hex(storage), writable(pe, storage))
        # The original zero-credit thunk invokes the resolver with the row ordinal.
        code = image_bytes(pe, stub, 12)
        assert code[:6] == b"\xb8" + struct.pack("<I", i) + b"\xe8"
        assert code[10:] == b"\xff\xe0" and stub + 10 + struct.unpack_from("<i", code, 6)[0] == resolver
        records.append((name.decode(), storage))
    assert len({storage for _, storage in records}) == SLOT_COUNT
    return records


def resolver_evidence(pe, address, table):
    # The original success path indexes the typed record, reads its name, calls
    # kernel32.GetProcAddress and updates the corresponding procedure variable.
    prefix = image_bytes(pe, address + 30, 10)
    assert prefix == bytes.fromhex("8d04408d1c85") + struct.pack("<I", table)
    path = image_bytes(pe, address + 114, 22)
    assert path[:5] == bytes.fromhex("8b430850a1")
    assert pointer(pe, address + 119) == table - 4
    assert path[9:11] == b"\x50\xe8"
    import_target = address + 129 + struct.unpack_from("<i", path, 11)[0]
    assert imported(pe, import_target) == [(b"kernel32.dll", b"GetProcAddress")]
    assert path[15:] == bytes.fromhex("8bf08b43048930")
    return sha(prefix + path)


def names_to_slots(carrier, native, names):
    compiled_table = names["IdWinSock2.WS2StubTable"]
    compiled_dispatcher = names["IdWinSock2.WS2Call"]
    left = table_entries(carrier, compiled_table, compiled_dispatcher)
    right = table_entries(native, NATIVE_TABLE, NATIVE_DISPATCHER)
    assert [name for name, _ in left] == [name for name, _ in right]
    left_dispatch = resolver_evidence(carrier, compiled_dispatcher, compiled_table)
    right_dispatch = resolver_evidence(native, NATIVE_DISPATCHER, NATIVE_TABLE)

    init = names["IdWinSock2.WS2StubInit"]
    a = image_bytes(carrier, init, 35)
    b = image_bytes(native, NATIVE_TABLE_INIT, 35)
    bindings = {compiled_table: NATIVE_TABLE, compiled_table - 4: NATIVE_TABLE - 4}
    patches = prove_body(a, init, carrier, b, NATIVE_TABLE_INIT, native, bindings)
    assert {row["compiled_target"] for row in patches if not row["relative"]} == set(bindings)
    mapping = {left_slot: (right_slot, name) for (name, left_slot), (_, right_slot) in zip(left, right)}
    return mapping, dict(kind="Winsock_proc_table", count=SLOT_COUNT,
                         compiled_table=compiled_table, native_table=NATIVE_TABLE,
                         compiled_resolver=compiled_dispatcher, native_resolver=NATIVE_DISPATCHER,
                         compiled_resolver_sha256=left_dispatch, native_resolver_sha256=right_dispatch,
                         compiled_initialization_sha256=sha(a), native_initialization_sha256=sha(b),
                         source_credit=0)


def shared_stack_slots(carrier, native, names, class_windows):
    cc, nc = names["IdComponent.TIdComponent.Create"], 0x5B11C0
    ci, ni = names["IdGlobal.IdGlobal"], 0x5B0D8C
    cs, ns = names["IdStack.TIdStack.CreateStack"], 0x5AF100
    compiled_global = names["IdStack.GStack"]
    compiled_class = names["IdStack.GStackClass"]
    native_global, native_class = 0x8F784C, 0x8F7850
    for pe, create, init, create_stack, global_at, class_at, vmt in (
            (carrier, cc, ci, cs, compiled_global, compiled_class, class_windows[0]),
            (native, nc, ni, ns, native_global, native_class, class_windows[1])):
        allocate = image_bytes(pe, create + 77, 13)
        assert allocate[:1] == b"\xe8"
        assert create + 82 + struct.unpack_from("<i", allocate, 1)[0] == create_stack
        assert allocate[5:7] == b"\x8b\x15" and allocate[11:] == b"\x89\x02"
        assert relocation_types(pe)[create + 84] == 3
        assert pointer(pe, pointer(pe, create + 84)) == global_at
        write = image_bytes(pe, init + 53, 13)
        assert write[:1] == b"\xa1" and write[5:7] == b"\x8b\x15" and write[11:] == b"\x89\x10"
        assert pointer(pe, pointer(pe, init + 54)) == class_at
        assert pointer(pe, pointer(pe, init + 60)) == vmt
        assert writable(pe, global_at) and writable(pe, class_at)
    mapping = {compiled_global: (native_global, "IdStack.GStack"),
               compiled_class: (native_class, "IdStack.GStackClass")}
    return mapping, dict(kind="Indy_stack_storage", native_constructor=nc, native_initializer=ni,
                         native_stack_class=class_windows[1], native_stack_global=native_global,
                         native_stack_class_global=native_class, source_credit=0)
