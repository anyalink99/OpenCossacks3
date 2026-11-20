"""Check reused sources and typed class references from the pinned Delphi carrier."""
from pathlib import Path
import re

from address_link import address_fields, relocation_types
from call_bindings import import_thunks
from trial import read, require, v

HERE = Path(__file__).resolve().parent
ORIGIN = read(HERE/'origin.json')['sources']
INPUTS = (HERE/'additional_owners.py', Path(v.scene.__file__),
          *(v.D/row['reference'] for row in ORIGIN.values()))


def verify_origin(carrier):
    require(read(carrier/'upstream.json')['sources']==ORIGIN,
            'Different source provenance for the Delphi fixture')
    for name,row in ORIGIN.items():
        require(Path(name).name==name and row['reference'].startswith('reference/delphi7/Source/'),
                'Different vetted reference source path')
        raw=(carrier/name).read_bytes()
        require(raw==(v.D/row['reference']).read_bytes() and v.sha(raw)==row['sha256'],
                'Different direct-source original unit bytes')


def stock_bindings(compiled,native,mapped,idr,rows,map_text,pairs):
    yield from specific_bindings(compiled,native,mapped,rows)
    images=compiled,native
    relocs=tuple(relocation_types(pe) for pe in images)
    seen=set()
    for row in rows:
        fields=[]
        for pe,at in zip(images,(row['compiled_va'],row['va'])):
            raw=v.image_bytes(pe,at,row['size'])
            fields.append(address_fields(v.decode(raw,at),at,pe))
        for left,right in zip(*fields):
            pair=left.target,right.target
            if left.relative or right.relative or pair in seen or any(
                    reloc.get(target)!=3 for reloc,target in zip(relocs,pair)):
                continue
            seen.add(pair)
            witness=v.scene.class_cell(compiled,pair[0],native,pair[1])
            if witness and witness['compiled_class']['name']==witness['native_class']['name'] and (
                    witness['compiled_class']['instance_size']==witness['native_class']['instance_size']):
                yield *pair,dict(kind='Paired Delphi relocated class cell and matching RTTI',proof=witness)


GRAPHICS = v.D/'recovered/pascal-vcl-142/Graphics.pas'
FLAT = v.D/'reference/delphi7/Source/Rtl/Win/FlatSB.pas'
INPUTS = (*INPUTS, GRAPHICS)


def pointer(pe,at):
    require(relocation_types(pe).get(at)==3,'Expected relocated Delphi ABI address')
    return v.s.ptr(pe,at)


def target(pe,at):
    raw=v.image_bytes(pe,at,5)
    require(raw[0]==0xE8,'Expected a direct Delphi API call')
    return at+5+int.from_bytes(raw[1:],'little',signed=True)


def flat_slots(compiled,native,mapped,item):
    images=compiled,native
    roots=item['compiled_va'],item['va']
    source=FLAT.read_text(encoding='latin1')
    require("cctrl = 'comctl32.dll';" in source and 'ComCtl32DLL := GetModuleHandle(cctrl);' in source,
            'Different FlatSB library owner')
    spec=re.findall(r"@(\w+) := GetProcAddress\(ComCtl32DLL, '(\w+)'\);",source)
    fallback=dict(re.findall(r'@(\w+) := @(\w+);',source))
    require(len(spec)==12 and len(fallback)==8,'Different Delphi scrollbar API table')
    indexes=[]
    names=[]
    paths=[]
    for pe,at in zip(images,roots):
        imports=import_thunks(pe)
        raw=v.image_bytes(pe,at,item['size'])
        module=pointer(pe,at+3)
        require(raw[2]==0x68 and v.image_bytes(pe,module,13).lower()==b'comctl32.dll\0'
                and imports(target(pe,at+7))==(b'kernel32.dll',b'GetModuleHandleA')
                and raw[0xC:0x10]==bytes.fromhex('8bd885db'),'Different common-controls module handle')
        indexes.append(module)
        names_here=[]
        paths_here=[]
        cursor=0x16
        for variable,export in spec:
            name=export.encode('ascii')+b'\0'
            literal=pointer(pe,at+cursor+1)
            require(raw[cursor]==0x68 and raw[cursor+5]==0x53 and
                    v.image_bytes(pe,literal,len(name))==name and
                    imports(target(pe,at+cursor+6))==(b'kernel32.dll',b'GetProcAddress'),
                    'Different FlatSB export or handle argument')
            names_here.append(literal)
            store=cursor+11
            replacement=None
            if variable in fallback:
                require(raw[store:store+4]==bytes.fromhex('8bf08935') and
                        raw[store+8:store+13]==bytes.fromhex('85f6750ab8') and raw[store+17]==0xA3,
                        'Different optional scrollbar fallback branch')
                slot=pointer(pe,at+store+4)
                replacement=pointer(pe,at+store+13)
                require(pointer(pe,at+store+18)==slot and imports(replacement)==
                        (b'user32.dll',fallback[variable].encode('ascii')), 'Different fallback API or procedure slot')
                cursor=store+22
            else:
                require(raw[store]==0xA3,'Different procedure variable write')
                slot=pointer(pe,at+store+1)
                cursor=store+5
            sec=pe.get_section_by_rva(slot-pe.OPTIONAL_HEADER.ImageBase)
            require(sec and sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000,
                    'Scrollbar procedure slot must be writable state')
            paths_here.append((slot,replacement))
        require(raw[cursor:]==bytes.fromhex('5e5bc3') and len({at for at,_ in paths_here})==12,
                'Different FlatSB initializer end or shared variable ownership')
        names.append(names_here)
        paths.append(paths_here)
    yield *indexes,dict(kind='Paired ComCtl32 module name')
    for (variable,export),literals,c,n in zip(spec,zip(*names),*paths):
        require(mapped[2,'flatsb.'+variable.casefold()]=={c[0]},'Different scoped Delphi procedure variable')
        yield *literals,dict(kind='Paired immutable scrollbar API name',symbol=export)
        yield c[0],n[0],dict(kind='Paired Win32 procedure variable from same producer',symbol=variable,api=export)
        if variable in fallback:
            yield c[1],n[1],dict(kind='Matching imported optional scrollbar fallback',symbol=fallback[variable])


def specific_bindings(compiled,native,mapped,rows):
    images=compiled,native
    source=GRAPHICS.read_text(encoding='latin1')
    if any(r['symbol']=='FlatSB.InitFlatSB' for r in rows):
        row,=[r for r in rows if r['symbol']=='FlatSB.InitFlatSB']
        yield from flat_slots(compiled,native,mapped,row)

    meta=0x41F284,0x434510
    require('  TFileFormat = record' in source and 'Dispose(PFileFormat(Items[I]));' in source,
            'Different file-format allocation owner')
    for pe,cell in zip(images,meta):
        at=pointer(pe,cell)
        require(v.image_bytes(pe,at,21)==bytes.fromhex('0e0b5446696c65466f726d61741000000002000000'),
                'Different 16-byte TFileFormat record and managed field count')
        for k,offset in enumerate((4,8)):
            field=at+21+8*k
            info=pointer(pe,pointer(pe,field))
            require(v.image_bytes(pe,info,8)==b'\x0a\x06String' and v.s.ptr(pe,field+4)==offset,
                    'Different TFileFormat AnsiString field layout')
    yield *meta,dict(kind='Paired TFileFormat RTTI with two AnsiString fields',size=16,managed_offsets=[4,8])

    factories = (
        ('FileFormats', 'TFileFormatsList', (0x44F6D8, 0x8F34C8),
         (0x41F66E, 0x434D2E), (0x41F2B0, 0x43453C), (0x41F320, 0x4345AC)),
        ('ClipboardFormats', 'TClipboardFormats', (0x44F6D4, 0x8F34C4),
         (None, 0x434D4E), (None, 0x434B20), (None, 0x434B80)),
    )
    for name, kind, pair, writer, cells, constructors in factories:
        require(mapped[2, 'graphics.' + name.casefold()] == {pair[0]}
                and f'if {name} = nil then {name} := {kind}.Create;' in source,
                'Different lazy picture registry state')
        layouts = []
        for pe, at, ref, cell, constructor in zip(images, pair, writer, cells, constructors):
            require(v.image_bytes(pe, at, 4) == bytes(4), 'Different initialized nil graphics list')
            if ref is None:
                continue
            vmt, = v.s.base.meta.vmts(pe, kind)
            layouts.append(v.s.ptr(pe, vmt - 40))
            require(v.image_bytes(pe, ref - 13, 3) == b'\xb2\x01\xa1'
                    and pointer(pe, ref - 10) == cell and pointer(pe, cell) == vmt
                    and target(pe, ref - 6) == constructor
                    and v.image_bytes(pe, ref - 1, 1) == b'\xa3' and pointer(pe, ref) == at,
                    'Different graphics factory class, constructor, or output variable')
        require(len(set(layouts)) == 1 and layouts[0] >= 4, 'Different graphics registry object size')
        yield *pair, dict(kind='Typed nil-initialized VCL registry with a retained native producer',
                          symbol=name, class_name=kind, instance_size=layouts[0],
                          native_writer=writer[1], native_constructor=constructors[1])
