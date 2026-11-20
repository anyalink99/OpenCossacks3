"""Bind virtual VCL grid and group box Paint methods and their typed literals."""
from pathlib import Path
import re

from address_link import address_fields, closed_cfg, relocation_types
from capstone.x86_const import X86_OP_MEM
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
REG = v.load('_grid_group_paint_extent', REG_PATH)
GEOMETRY = BASE / 'classes-geometry-20261118/proof.json'
THEMES = BASE / 'vcl-theme-detail-conversions-20261118/proof.json'
CARRIER = v.D / 'recovered/pascal-vcl-142'
INPUTS = (Path(__file__).resolve(), REG_PATH, GEOMETRY, THEMES, *(CARRIER / source for source in (
    'Grids.pas','StdCtrls.pas','Graphics.pas')))
GRID = 0x5EAC4C
GROUP = 0x467BA0


def address(mapped, symbol):
    at, = mapped[1,symbol.casefold()]
    return at


def owners(compiled,native,mapped):
    for unit,cls,va in (('Grids','TCustomGrid',GRID),('StdCtrls','TCustomGroupBox',GROUP)):
        ca = address(mapped,f'{unit}.{cls}.Paint')
        vmts = v.s.class_identity(compiled,native,cls)
        require(all(relocation_types(pe).get(vm+200) == 3 and v.s.ptr(pe,vm+200) == at
                    for pe,vm,at in zip((compiled,native),vmts,(ca,va))),
                'Virtual paint entry changed: '+cls)
        yield ca,va,dict(kind='Named Paint class virtual slot',cls=cls,slot=200,vmts=vmts)


def constants(compiled,native,mapped):
    grid = address(mapped,'Grids.TCustomGrid.Paint')
    label = address(mapped,'StdCtrls.TCustomGroupBox.Paint')
    source = (CARRIER/'Grids.pas').read_text(encoding='latin1')
    states, = re.findall(r'\bTGridDrawState\s*=\s*set of\s*\(([^)]+)\);',source)
    fixed = 1 << [name.strip() for name in states.split(',')].index('gdFixed')
    require(fixed == 4 and '[gdFixed]' in source and "TextHeight('0')" in
            (CARRIER/'StdCtrls.pas').read_text(encoding='latin1'),
            'Grid draw-state enum or group-box text metric literal changed')
    for pe,g,box,fixed_set,digit in (
        (compiled,grid,label,0x4B90F0,0x48188C), (native,GRID,GROUP,0x5EB13C,0x467F58),
    ):
        refs = relocation_types(pe)
        for offset,target in ((0x2CA,fixed_set),(0x2F0,fixed_set),(0x327,fixed_set),(0x352,fixed_set+4)):
            require(refs.get(g+offset) == 3 and v.s.ptr(pe,g+offset) == target, 'Grid draw-state cell differs')
        require(v.image_bytes(pe,fixed_set,8) == bytes((fixed,0,0,0,0,0,0,0)) and
                refs.get(box+0x1C2) == 3 and v.s.ptr(pe,box+0x1C2) == digit and
                v.image_bytes(pe,digit-8,10) == bytes.fromhex('ffffffff010000003000'),
                'Grid draw-state literal or Delphi AnsiString constant changed')
    yield 0x4B90F0,0x5EB13C,dict(kind='GD fixed set mask',mask=fixed)
    yield 0x4B90F4,0x5EB140,dict(kind='Empty grid draw-state set mask',mask=0)
    yield 0x48188C,0x467F58,dict(kind='Pinned Delphi AnsiString digit for the font metric',text='0')


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from owners(compiled,native,mapped)
    yield from constants(compiled,native,mapped)
    for path,va,symbol in ((GEOMETRY,0x4236A8,'Classes.Rect'),
                           (THEMES,0x460EE0,'Themes.TThemeServices.GetElementDetails')):
        row, = [r for r in read(path)['functions'] if r['va'] == va]
        ca = row['compiled_va'] if path == THEMES else address(mapped,symbol)
        require(ca in mapped[1,symbol.casefold()] and
                row.get('map_symbol',row.get('symbol')) == symbol and row['status'] == 'full_pascal_exact' and
                row['native_sha256'] == v.sha(v.image_bytes(native,va,row['size'])),
                'Accepted drawing dependency identity changed')
        if path == THEMES:
            require(row['compiled_sha256'] == v.sha(v.image_bytes(compiled,ca,row['size'])),
                    'Group box call does not select the accepted typed theme overload')
        yield ca,va,dict(kind='Accepted drawing dependency',symbol=symbol,native_sha256=row['native_sha256'])
    ca = address(mapped,'Math.Max')
    va = 0x43A1F4
    body = bytes.fromhex('3bd07c028bc2c3')
    require(index['ranges'][str(va)]['chunks'] == [dict(start=va,end=va+len(body))] and
            v.image_bytes(compiled,ca,len(body)) == v.image_bytes(native,va,len(body)) == body,
            'Delphi Math.Max overload is not the complete signed integer comparison')
    yield ca,va,dict(kind='Named signed integer Math.Max leaf',native_sha256=v.sha(body))


def grid_graph(pe,at,size):
    code = v.image_bytes(pe,at,size)
    graph = v.decode(code,at)
    segments = [i.address-at for i in graph if any(o.type == X86_OP_MEM and o.mem.segment for o in i.operands)]
    refs = relocation_types(pe)
    require(segments == list(range(0x408,0x40C)) and code[0x408:0x40C] == b'\xa5'*4 and
            code[0xD0:0xD5] == bytes.fromhex('be80808000') and (at+0xD1) not in refs and code[-1:] == b'\xc3',
            'Grid Paint numeric color and complete TRect copy differ')
    closed_cfg(graph,at,address_fields(graph,at,pe))
    return code,dict(end=at+size,frames=[],instruction_sizes=[i.size for i in graph],
                    rect_copy_offsets=segments,numeric_cl_gray_offset=0xD1)


def prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs):
    va,size = item['va'],item['size']
    if va != GRID:
        return REG.prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs)
    chunks = index['ranges'].get(str(va),{}).get('chunks',[])
    require(chunks == item['native_chunks'] and ca+size <= bounds[ca]['upper_bound'] and va+size == item['native_bound']
            and not any(c['start'] < va+size and va < c['end'] for key,row in index['ranges'].items()
                        if int(key) != va for c in row['chunks']), 'Grid Paint crosses another owner')
    code,graph = grid_graph(compiled,ca,size)
    raw,native_graph = grid_graph(native,va,size)
    patches = v.prove_body(code,ca,compiled,raw,va,native,pairs)
    symbol = item['symbol']
    indexed = sum(c['end']-c['start'] for c in chunks)
    row = dict(symbol=symbol,map_symbol=symbol,name=symbol.partition('.')[2],va=va,compiled_va=ca,size=size,
               indexed_bytes=indexed,outside_index_bytes=size-indexed,native_chunks=chunks,profile='ordinary',
               status='full_pascal_exact',code=code.hex(),native=raw.hex(),compiled_sha256=v.sha(code),
               native_sha256=v.sha(raw),patches=patches,graph=graph,native_graph=native_graph,
               compiled_finally_handlers=[],instruction_sizes=graph['instruction_sizes'])
    require(v.replay_link(code,ca,compiled,va,v.proof(row)) == raw, 'Grid Paint replay differs')
    return row
