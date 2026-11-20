"""Bind graphics resource strings, managed file-format records and GDI stores."""
from pathlib import Path
import re

from address_link import ansi_literal, relocation_types, resource_string_identity
from call_bindings import import_thunks
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
ABI_PATH = BASE / 'ds-array-support-20261117/runtime_abi.py'
NORMALIZED = BASE / 'save-replay-01/runtime_identity.py'
LOADER_PATH = BASE / 'vcl-listbox-text-20261119/listbox.py'
STREAM_PATH = BASE / 'vcl-graphic-save-file-20261119/stream_constructor.py'
SOURCE = v.D / 'recovered/pascal-vcl-142/Graphics.pas'
CONSTS = v.D / 'reference/delphi7/Source/Vcl/Consts.pas'
SYSUTILS = v.D / 'reference/delphi7/Source/Rtl/Sys/SysUtils.pas'
REG = v.load('_gfx_formats_extent',REG_PATH)
ABI = v.load('_gfx_formats_rtl',ABI_PATH)
LOADER = v.load('_gfx_formats_loader',LOADER_PATH)
STREAM = v.load('_gfx_formats_stream',STREAM_PATH)
INPUTS = (Path(__file__).resolve(),REG_PATH,ABI_PATH,NORMALIZED,LOADER_PATH,STREAM_PATH,SOURCE,CONSTS,SYSUTILS,
          *LOADER.INPUTS,*STREAM.INPUTS)
prove_owner = REG.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled,native
    relocs = tuple(relocation_types(pe) for pe in images)
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'],row['va']
        ca, = mapped[1,symbol.casefold()]
        require(idr[symbol.casefold()]=={na},'Native graphics format entry differs: '+symbol)
        yield ca,na,dict(kind='Paired Delphi MAP and native graphics owner',symbol=symbol)
    yield LOADER.loader(compiled,native,mapped,idr,index)
    yield from STREAM.bindings(compiled,native,mapped,idr,map_text,pairs,index)
    source = SOURCE.read_text(encoding='latin1')
    for ca,na,literal in ((0x427DA0,0x434ACC,'|'),(0x427DAC,0x434AD8,';'),
                          (0x427DB8,0x434AE4,'%s%s (*.%s)|*.%2:s'),(0x427DD4,0x434B00,'%s*.%s'),
                          (0x427DE4,0x434B10,'%s (%s)|%1:s|%s')):
        payload = literal.encode('ascii')
        raw = bytes.fromhex('ffffffff')+len(payload).to_bytes(4,'little')+payload+b'\0'
        require(f"'{literal}'" in source and all(ansi_literal(pe,at)==raw for pe,at in zip(images,(ca,na))),
                'File-format filters use a different Delphi format string')
        yield ca,na,dict(kind='Exact Delphi file filter AnsiString',text=literal)
    text, = re.findall(r"\bsAllFilter\s*=\s*'([^']+)';",CONSTS.read_text(encoding='latin1'))
    module, = mapped[2,'sysinit.hinstance']
    ca,na = 0x4C58FC,0x8FC9EC
    require('sAllFilter, Filters, Descriptions' in source and all(rel.get(at)==3 and
                resource_string_identity(pe,v.s.ptr(pe,at))==(owner,{0:text})
                for pe,rel,at,owner in zip(images,relocs,(ca,na),(module,0x8FD668))),
            'File-filter resource text or module differs')
    yield ca,na,dict(kind='Complete Delphi sAllFilter resource',text=text)
    require(re.search(r'TFileFormat = record\s*GraphicClass: TGraphicClass;\s*Extension: string;\s*Description: string;\s*DescResID: Integer;',source),
            'Managed file-format record declaration differs')
    ca,na = 0x427830,0x434510
    items = []
    for pe,rel,at in zip(images,relocs,(ca,na)):
        raw = v.image_bytes(pe,at,41)
        require(rel.get(at)==3 and v.s.ptr(pe,at)==at+4 and raw[4:25]==b'\x0e\x0bTFileFormat\x10\0\0\0\x02\0\0\0' and
                raw[29:33]==bytes.fromhex('04000000') and raw[37:41]==bytes.fromhex('08000000') and
                rel.get(at+25)==rel.get(at+33)==3, 'File-format managed record offsets differ')
        cell = v.s.ptr(pe,at+25)
        require(v.s.ptr(pe,at+33)==cell and rel.get(cell)==3 and v.s.ptr(pe,cell)==cell+4 and
                v.image_bytes(pe,cell+4,8)==b'\x0a\x06String', 'File-format descriptor is not a pair of managed strings')
        items.append(cell)
    yield ca,na,dict(kind='TFileFormat RTTI with managed strings at 4 and 8',record_size=16,type_info=items)
    c_init, = mapped[1,'graphics.finalization']
    n_init, = idr['graphics.finalization']
    for name, c_var, n_var, off, stock, const in (
        ('StockPen',0x4C68A0,0x8FFD5C,0x102,7,'BLACK_PEN'), ('StockBrush',0x4C68A4,0x8FFD60,0x10E,5,'HOLLOW_BRUSH'),
        ('StockFont',0x4C68A8,0x8FFD64,0x11A,13,'SYSTEM_FONT'),
    ):
        require(f'{name} := GetStockObject({const});' in source and mapped[2,'graphics.'+name.casefold()]=={c_var},
                'Stock object Pascal declaration differs')
        for pe,rel,start,at in zip(images,relocs,(c_init,n_init),(c_var,n_var)):
            pos = start+off
            require(v.image_bytes(pe,pos-8,2)==bytes((0x6A,stock)) and v.image_bytes(pe,pos-1,1)==b'\xa3' and
                    import_thunks(pe)(REG.direct_call(pe,pos-6))==(b'gdi32.dll',b'GetStockObject') and
                    rel.get(pos)==3 and v.s.ptr(pe,pos)==at, 'Stock object API result stores in a different cell')
        yield c_var,n_var,dict(kind='Named GetStockObject API result store',symbol=name,stock_object=stock,offset=off)
    ca, = mapped[1,'sysutils.loadstr']
    c_finder, = mapped[1,'sysutils.findstringresource']
    na, n_finder = 0x40CD18, 0x40CCA4
    require('function LoadStr(Ident: Integer): string;\nbegin\n  Result := FindStringResource(Ident);' in
            SYSUTILS.read_text(encoding='latin1') and index['ranges'][str(na)]['chunks']==[dict(start=na,end=na+18)] and
            REG.direct_call(compiled,ca+10)==c_finder and REG.direct_call(native,na+10)==n_finder,
            'LoadStr wrapper does not delegate to matching resource routine')
    extents = v.code_symbols(map_text,compiled,'SysUtils',allow_methods=True)
    c_finally, = mapped[1,'system.@handlefinally']
    c_code, c_graph = v.s.managed.bounded(compiled,c_finder,extents[c_finder]['upper_bound'],c_finally)
    n_code, n_graph = v.s.managed.bounded(native,n_finder,na,0x404D1C)
    require(len(c_code)==len(n_code)==115,'FindStringResource complete routine extent differs')
    finder = ABI.unique(c_code,c_finder,compiled,native,n_finder)
    raw = v.image_bytes(compiled,ca,18)
    original = v.image_bytes(native,na,18)
    require(raw[-1]==original[-1]==0xC3,'LoadStr wrapper return differs')
    patches = v.prove_body(raw,ca,compiled,original,na,native,{c_finder:n_finder})
    yield ca,na,dict(kind='Paired exact Delphi LoadStr and uniquely identified FindStringResource',
                     finder=finder, patch=patches)
