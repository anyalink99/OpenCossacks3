"""Emit WinSock PAnsiChar exports from the Delphi dispatch table declarations."""
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import re
import struct

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = 'decomp/experiments/' + HERE.name + '/'
REC = 'decomp/recovered/'
PREFIX = 'winsock_export_names/chunk_'
SOURCE = REC + 'pascal-network-indy-20261115/IdWinsock2.pas'
PROOF = 'decomp/experiments/delphi-indy-service-lookups-20261121/proof.json'


def read(path):
    return (ROOT / path).read_bytes()


def digest(data):
    return sha256(data).hexdigest()


def require(test, reason):
    if not test:
        raise ValueError(reason)


def names(reader):
    source = reader(SOURCE).decode('latin1')
    layout = source.split('WS2StubTable : Array', 1)[1].split(');', 1)[0]
    unicode_branch = re.compile(r'\{\$IFDEF UNICODE\}.*?\{\$ELSE\}(.*?)\{\$ENDIF\}', re.S)
    layout, branches = unicode_branch.subn(r'\1', layout)
    require(branches == 1, 'Different ANSI/Unicode dispatch declarations')
    matches = re.findall(r"StubProc:\s*@WS2Stub_(\w+)\s*;\s*ProcVar:\s*@@(\w+)\s*;\s*Name:\s*'([A-Za-z0-9_]+ ?)'", layout)
    declarations = {stub.casefold(): name for stub, variable, name in matches}
    ordinals = {int(index): stub.casefold() for stub, index in re.findall(
        r'procedure\s+WS2Stub_(\w+)\s*;\s*asm\s+mov eax,\s*(\d+)', source, re.I)}
    require(len(matches) == len(declarations) == 112 and set(ordinals) == set(range(112)), 'Changed Winsock source table')
    return [declarations[ordinals[i]] for i in range(112)]


def fields(reader):
    offsets = json.loads(reader(EXP + 'locations.json'))
    require(len(offsets) == 112 and len(set(offsets)) == 100, 'Wrong number of distinct name locations')
    unique = {}
    for off, name in zip(offsets, names(reader)):
        require(unique.setdefault(off, name) == name, 'Two names at one location')
    result = sorted((off, 'WinSock.' + name, 'WinSock', name.encode('ascii') + b'\0', f'db "{name}", 0')
                    for off, name in unique.items())
    require(all(a[0] + len(a[3]) <= b[0] for a, b in zip(result, result[1:])), 'Overlapping WinSock names')
    require(sum(len(row[3]) for row in result) == 1537, 'Wrong WinSock name extent')
    return result


def verify_table(reader, native):
    from pefile import PE
    image = PE(data=native)
    image_base = image.OPTIONAL_HEADER.ImageBase
    def offset(va):
        return image.get_offset_from_rva(va - image_base)
    relocations = {image_base + entry.rva for block in image.DIRECTORY_ENTRY_BASERELOC for entry in block.entries if entry.type == 3}
    proof = json.loads(reader(PROOF))
    bindings = [binding for row in proof['functions'] for binding in row['bindings'].values()
                if binding.get('kind') == 'independent_winsock_dispatch_table']
    table, = {binding['native_table'] for binding in bindings}
    dispatcher, = {binding['native_dispatcher'] for binding in bindings}
    require(len(bindings) == 4 and all(b['entries'] == 112 for b in bindings), 'Changed accepted table or dispatcher')
    slots = set()
    offsets = json.loads(reader(EXP + 'locations.json'))
    for i, (spelling, off) in enumerate(zip(names(reader), offsets)):
        entry = table + 12 * i
        require({entry, entry+4, entry+8} <= relocations, 'Missing table relocations')
        stub, variable, pointer = struct.unpack_from('<III', native, offset(entry))
        require(variable not in slots, 'Duplicate function pointer cell')
        slots.add(variable)
        code = native[offset(stub):offset(stub) + 12]
        require(code[:5] == struct.pack('<BI', 0xB8, i) and code[5] == 0xE8 and code[10:] == b'\xff\xe0', 'Changed stub ordinal')
        require(stub + 10 + struct.unpack_from('<i', code, 6)[0] == dispatcher, 'Different stub dispatcher')
        require(offset(pointer) == off and pointer - 0x400c00 == off, 'Wrong table-to-string pointer')
        expected = spelling.encode('ascii') + b'\0'
        require(native[off:off+len(expected)] == expected, 'Wrong terminated dispatch name')


_path = HERE.parent / 'editor-published-schema-20261126/producer.py'
_spec = importlib.util.spec_from_file_location('_winsock_export_span_writer', _path)
_shared = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_shared)
_shared.PREFIX = PREFIX
_shared.EXP = EXP
compose = _shared.compose
prior_manifest = _shared.prior_manifest
pins = _shared.pins
