"""Check constructor-installed editor event ownership and typed result construction."""
from pathlib import Path
import re

from address_link import relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
EXP = v.D/'experiments'
REG = EXP/'tnt-unicode-registration-20261119/registration.py'
IDR = EXP/'fast-synedit-126/native-identities.map'
SOURCES = v.D/'recovered/pascal-synedit78/upstream'
DEPENDENCIES = {
    'synedit-78': (0x8AB4EC,0x8BCDE4,0x8A2E44,0x8B0CA0,0x8B1E1C,0x8ACABC,
                  0x8B06D4,0x8BCCE0,0x8ACC50,0x8ACAD0,0x8A5F2C,0x8B5538,0x8ACAC4),
    'fast-synedit-126': (0x8BC0A8,0x8B0404,0x8ABEB0,0x8B2E80),
    'ui-synedit-20261116c': (0x8AB5B8,),
    'synedit-editing-20261115': (0x8B8624,),
    'delphi-stock-rtl-properties-20261120': (0x43A1F4,),
}
INPUTS = (Path(__file__).resolve(), REG, IDR, *(SOURCES/name for name in
          ('SynEdit.pas','SynEditMiscClasses.pas','SynEditTypes.pas')),
          *(EXP/name/'proof.json' for name in DEPENDENCIES))
registration = v.load('_synedit_editor_event_cfg', REG)
EDITORS = (0x462528,0x8ABA04)
GLYPHS = (0x45B198,0x8A4848)
COORD = (0x457BCC,0x8A1304)
CALLBACKS = {
    'ScrollTimerHandler': ('fScrollTimer.OnTimer', (0x4628EA,0x8ABDC8), '5368'),
    'ListPutted': ('OnPutted', (0x4625A4,0x8ABA80), '89585cc74058'),
    'ListDeleted': ('OnDeleted', (0x462590,0x8ABA6C), '89584cc74048'),
    'ListCleared': ('OnCleared', (0x462586,0x8ABA62), '895844c74040'),
    'BookMarkOptionsChanged': ('fBookMarkOpt.OnChange', (0x46264D,0x8ABB29), '895e1cc74618'),
    'GlyphChange': ('fGlyph.OnChange', (0x45B20C,0x8A48BC), '897e14c74610'),
}


def callback_owner(item, compiled, native, ca, mapped):
    method = item['symbol'].rsplit('.',1)[1]
    property_name, stores, prefix = CALLBACKS[method]
    cls = item['symbol'].split('.')[1]
    name = item['symbol'].rsplit('.',1)[0]+'.Create'
    constructors = GLYPHS if cls=='TSynGlyph' else EDITORS
    source = (SOURCES/Path(item['source_path']).name).read_text(encoding='latin1')
    require(f'{property_name} := {method};' in source, 'Different source callback assignment')
    require(mapped[1,name.casefold()]=={constructors[0]}
            and re.search(r'\b'+re.escape(name)+f'_{constructors[1]:08X}' + r'\b', IDR.read_text(),re.I),
            'Different independently named owner constructor')
    images = compiled,native
    for pe, at, root, vm, target in zip(images, stores, constructors,
                                      v.s.class_identity(compiled,native,cls), (ca,item['va'])):
        reloc = relocation_types(pe)
        require(root < at < root+(0x450 if cls=='TCustomSynEdit' else 0xC0),
                'Callback operand outside its constructor')
        if cls=='TCustomSynEdit':
            require(reloc.get(vm+44)==3 and v.s.ptr(pe,vm+44)==root,
                    'Editor virtual constructor identity changed')
        encoded = bytes.fromhex(prefix)
        require(v.image_bytes(pe,at-len(encoded),len(encoded))==encoded
                and reloc.get(at)==3 and v.s.ptr(pe,at)==target,
                'Constructor binds a different Delphi event pointer')
        if method=='ScrollTimerHandler':
            require(v.image_bytes(pe,at+4,6)==bytes.fromhex('8b833c030000'),
                    'Different scroll-timer field or bound Self')
    return dict(kind='Relocated constructor callback',property_name=property_name,
                compiled_constructor=constructors[0],native_constructor=constructors[1],
                compiled_store=stores[0],native_store=stores[1])


def coord_owner(compiled,native,mapped):
    symbol = 'SynEditTypes.BufferCoord'
    source = (SOURCES/'SynEditTypes.pas').read_text(encoding='latin1')
    require('TBufferCoord = record\n    Char: integer;\n    Line: integer;' in source
            and 'Result.Char := AChar;' in source and 'Result.Line := ALine;' in source
            and mapped[1,symbol.casefold()]=={COORD[0]}, 'Different Pascal result record ABI')
    item, = [r for r in read(HERE/'forecast.json')['bodies'] if r['symbol'].endswith('.ListCleared')]
    callback_owner(item,compiled,native,item['compiled_va'],mapped)
    for pe, at, target in zip((compiled,native),(item['compiled_va'],item['va']),COORD):
        require(registration.direct_call(pe,at+0x48)==target
                and v.image_bytes(pe,target,6)==bytes.fromhex('8901895104c3'),
                'Different paired Char/Line result layout or caller ABI')
    return dict(kind='Typed two-Integer Delphi result used by anchored ListCleared',calling_offset=0x48)


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield *COORD, coord_owner(compiled,native,mapped)
    for module, addresses in DEPENDENCIES.items():
        path = EXP/module/'proof.json'
        rows = {row['va']:row for row in read(path)['functions']}
        for va in addresses:
            row = rows[va]
            label = row.get('map_symbol',row['symbol'])
            candidates = mapped[1,label.casefold()]
            if label=='Math.Max':
                ca = 0x42B110
                require(ca in candidates, 'Missing scoped Integer Max overload')
            else:
                ca, = candidates
            left,right = (v.image_bytes(pe,at,row['size']) for pe,at in ((compiled,ca),(native,va)))
            require(v.sha(right)==row['native_sha256'], 'Changed native dependency: '+label)
            if label=='Math.Max':
                require(left==right and len(left)==7, 'Different Integer Max overload')
            else:
                require(ca==row['compiled_va'] and v.sha(left)==row['compiled_sha256']
                        and row['status']=='full_pascal_exact'
                        and (left.hex(),right.hex())==(row['code'],row['native']),
                        'Different paired accepted dependency: '+label)
            yield ca,va,dict(kind='Accepted exact operand dependency',symbol=label,
                             proof=path.relative_to(v.D).as_posix())


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    owner = callback_owner(item,compiled,native,ca,mapped)
    row = registration.prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs)
    row['ownership'] = owner
    return row
