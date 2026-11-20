"""Prove Pascal keyword body ownership from the existing typed method table."""
from functools import lru_cache
from pathlib import Path
import re

from address_link import address_fields, ansi_literal, relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
OLD = v.D/'experiments/synedit-78/proof.json'
REG = v.D/'experiments/tnt-unicode-registration-20261119/registration.py'
PASCAL = v.D/'recovered/pascal-synedit78/upstream/SynHighlighterPas.pas'
INPUTS = (Path(__file__).resolve(), OLD, REG, PASCAL)
reg = v.load('_syn_pascal_keyword_extent', REG)
CLASS = 'TSynPasSyn'
PREFIX = 'SynHighlighterPas.'+CLASS+'.'
TABLE = 0x888
COUNT = 192


@lru_cache(maxsize=1)
def historical_rows():
    return {row['symbol']:row for row in read(OLD)['functions'] if row['symbol'].startswith(PREFIX)}


def accepted_report(compiled, native, mapped, suffix):
    row = historical_rows()[PREFIX+suffix]
    ca,va = row['compiled_va'],row['va']
    left,right = (v.image_bytes(pe,at,row['size']) for pe,at in ((compiled,ca),(native,va)))
    require(mapped[1,row['symbol'].casefold()]=={ca}
            and v.sha(left)==row['compiled_sha256'] and v.sha(right)==row['native_sha256']
            and v.replay_link(left,ca,compiled,va,v.proof(row))==right,
            'Accepted highlighter proof differs: '+suffix)
    return row, (left,right)


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    key, _ = accepted_report(compiled,native,mapped,'KeyComp')
    yield key['compiled_va'],key['va'],dict(kind='Historical editable Pascal keyword comparator',
                                           native_sha256=key['native_sha256'])
    source = PASCAL.read_text(encoding='latin1')
    for row in read(HERE/'forecast.json')['bodies']:
        symbol = row['symbol'].removeprefix(PREFIX)
        function, = re.finditer(r'(?ms)^function '+re.escape(CLASS+'.'+symbol)+r': TtkTokenKind;\n.*?^end;',source)
        keys = set(re.findall(r"KeyComp\('([A-Za-z][A-Za-z0-9_]*)'\)", function.group()))
        observed = set()
        entries = row['compiled_va'],row['va']
        images = compiled,native
        fields = []
        for pe,at in zip(images,entries):
            raw = v.image_bytes(pe,at,row['size'])
            fields.append(address_fields(v.decode(raw,at),at,pe))
        for left,right in zip(*fields):
            if left.relative or right.relative:
                continue
            require(left.offset==right.offset and left.kind==right.kind=='image_immediate',
                    'Unexpected absolute operand in Pascal keyword body')
            a,b = (ansi_literal(pe,target) for pe,target in zip(images,(left.target,right.target)))
            require(a is not None and a==b and a[8:-1].decode('ascii') in keys,
                    'Different typed source keyword string')
            value = a[8:-1].decode('ascii')
            observed.add(value)
            yield left.target,right.target,dict(kind='Immutable source keyword text', text=value, method=symbol)
        require(observed==keys, 'Missing a declared keyword operand')


def table_owner(item, compiled, native, ca, mapped):
    init, blobs = accepted_report(compiled,native,mapped,'InitIdent')
    pair = ca,item['va']
    number = int(item['symbol'].rsplit('.Func',1)[1])
    require(0 <= number < COUNT and
            f'fIdentFuncTable[{number}] := Func{number};' in PASCAL.read_text(encoding='latin1'),
            'Different declared Pascal keyword index')
    instance_sizes = [v.s.ptr(pe,vmt-40) for pe,vmt
                      in zip((compiled,native),v.s.class_identity(compiled,native,CLASS))]
    require(all(size >= TABLE+COUNT*8 for size in instance_sizes), 'Invalid keyword table extent')
    patch, = [p for p in init['patches'] if (p['compiled_target'],p['native_target'])==pair
              and p['kind']=='image_immediate']
    site = patch['offset']
    displacement = TABLE+8*number
    for pe, blob, base, target in zip((compiled,native),blobs,(init['compiled_va'],init['va']),pair):
        require(blob[site-12:site]==b'\x89\x80'+(displacement+4).to_bytes(4,'little')
                +b'\xc7\x80'+displacement.to_bytes(4,'little')
                and int.from_bytes(blob[site:site+4],'little')==target
                and relocation_types(pe).get(base+site)==3,
                'Keyword initializer uses another method or object slot')
    return dict(kind='Paired accepted Pascal method table entry', index=number, displacement=displacement,
                compiled_initializer=init['compiled_va'], native_initializer=init['va'], assignment=site)


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    ownership = table_owner(item,compiled,native,ca,mapped)
    row = reg.prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs)
    row['ownership'] = ownership
    return row
