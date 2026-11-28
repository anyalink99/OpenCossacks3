"""Generate typed Delphi data fields from named signatures and type references."""
from pathlib import Path
from importlib.util import module_from_spec, spec_from_file_location
import json
import re
import struct

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix()+'/'
TYPE_SOURCE = 'decomp/reference/delphi7/Source/Rtl/Common/TypInfo.pas'
PREVIOUS = HERE.parent/'editor-type-declarations-20261126'


def load(name):
    spec = spec_from_file_location('typeinfo_signatures28_'+name, PREVIOUS/(name+'.py'))
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


producer = load('producer')
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = 'editor_typeinfo_signatures_28/chunk_'
adapter = load('physical')
require = producer.require


def ordinals(reader):
    source = reader(TYPE_SOURCE).decode('latin1')
    out = {}
    for name in ('TTypeKind','TMethodKind','TParamFlag','TOrdType','TFloatType'):
        match = re.search(r'\b'+name+r'\s*=\s*\(([^)]+)\);',source,re.S)
        content = re.sub(r'\{[^}]*\}','',match[1])
        out[name] = [s.strip() for s in content.split(',')]
    return out


def encode(expression, enum, bindings):
    kind,value = expression
    if kind=='identifier':
        text = value.encode('ascii')
        require(len(text)<=255 and all(32<=b<127 for b in text),'Invalid Pascal type or parameter name')
        data = bytes([len(text)])+text
        return data,'db '+', '.join(str(b) for b in data)
    if kind=='type_reference':
        address = bindings[value] if value else 0
        return struct.pack('<I',address),'dd '+hex(address)
    if kind in enum:
        number = enum[kind].index(value)
        return bytes([number]),f'db {number} ; {value}'
    if kind=='parameter_flags':
        number = sum(1<<enum['TParamFlag'].index(flag) for flag in value)
        return bytes([number]),f'db {number} ; {", ".join(value)}'
    width = {'uint8':1,'uint32':4,'int32':4,'int64':8}[kind]
    return int(value).to_bytes(width,'little',signed=kind.startswith('int')), {
        1:'db',4:'dd',8:'dq'}[width]+f' {value}'


def fields(reader):
    shapes = json.loads(reader(EXP+'types.json'))
    bindings = json.loads(reader(EXP+'bindings.json'))
    enum = ordinals(reader)
    out = []
    for offset,name,role in json.loads(reader(EXP+'selection.json')):
        shape = shapes[name][role]
        data,asm = encode(shape,enum,bindings)
        out.append((offset,name+'.'+role,role,data,asm))
    return out


producer.fields = fields
adapter.producer = producer
prior_manifest = producer.prior_manifest
adapter.prior_manifest = prior_manifest
owners = adapter.owners
