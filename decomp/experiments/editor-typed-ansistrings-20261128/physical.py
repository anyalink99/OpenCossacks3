"""Read the editable Delphi declarations and emit their selected physical fields."""
from pathlib import Path
import json
import re
import struct
from importlib.util import module_from_spec, spec_from_file_location

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PREVIOUS = HERE.parent / 'editor-type-declarations-20261126'
EXP = HERE.relative_to(ROOT).as_posix() + '/'
GROUP = re.compile(r'  (Table_[A-F0-9]{8}|DirectLiterals): array\[0\.\.(\d+)\] of AnsiString = \(')
FRAGMENT = re.compile(r"'(?:[^']|'')*'|#(\d{1,3})")


def load(name):
    spec = spec_from_file_location('editor_strings28_' + name, PREVIOUS / (name + '.py'))
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


producer = load('producer')
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = 'editor_typed_ansistrings_28/chunk_'
adapter = load('physical')


def source_groups(source):
    groups = {}
    lines = iter(source.decode('ascii').splitlines())
    for line in lines:
        match = GROUP.fullmatch(line)
        if not match:
            continue
        name, last = match.groups()
        producer.require(name not in groups, f'Duplicate string declaration {name}')
        values = []
        for k in range(int(last) + 1):
            line = next(lines).strip()
            trailer = ');' if k == int(last) else ','
            producer.require(line.endswith(trailer), 'Invalid Delphi source array form')
            value = line[:-len(trailer)]
            fragments = list(FRAGMENT.finditer(value))
            producer.require(''.join(item[0] for item in fragments) == value, 'Malformed AnsiString expression')
            binary = b''.join(bytes([int(item[1])]) if item[1] else
                              item[0][1:-1].replace("''", "'").encode('ascii') for item in fragments)
            producer.require(b'\0' not in binary, 'Embedded NUL in an AnsiString payload')
            values.append(binary)
        groups[name] = values
    producer.require(groups and 'DirectLiterals' in groups, 'Missing named Delphi string declarations')
    return groups


def storage_field(role, text):
    if role == 'references':
        return struct.pack('<i', -1), 'dd -1'
    if role == 'length':
        return struct.pack('<I', len(text)), f'dd {len(text)}'
    if role == 'payload':
        return text, 'db ' + ', '.join(f'{value:#x}' for value in text)
    if role == 'terminator':
        return b'\0', 'db 0'
    raise ValueError(f'Unknown AnsiString field {role}')


def fields(reader):
    groups = source_groups(reader(EXP+'RecoveredAnsiStrings.pas'))
    entries = []
    for offset, name, index, role in json.loads(reader(EXP+'selection.json')):
        text = groups[name][index]
        data, asm = storage_field(role, text)
        producer.require(data, 'Empty AnsiString storage field')
        entries.append((offset, f'{name}[{index}].{role}', role, data, asm))
    return entries


producer.fields = fields
adapter.producer = producer
prior_manifest = producer.prior_manifest
adapter.prior_manifest = prior_manifest
owners = adapter.owners
