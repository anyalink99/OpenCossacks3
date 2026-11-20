"""Verify VCL paint and print dispatch and pin the retained window theme overload."""
from pathlib import Path
import re
import struct

from address_link import address_fields, closed_cfg, relocation_types
from graph_link import RECOVERY_INTEGER_OPS
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
DMT_PATH = BASE / 'vcl-control-message-dispatch-20261118/verify.py'
SOURCE_CHECK = BASE / 'network-sockets-20261115/verify.py'
REG = v.load('_window_paint_extent', REG_PATH)
DMT = v.load('_window_paint_message_entries', DMT_PATH)
SOURCE = v.load('_window_paint_source', SOURCE_CHECK)
RECT = BASE / 'classes-geometry-20261118/proof.json'
CARRIER = v.D / 'recovered/pascal-vcl-142'
INPUTS = (Path(__file__).resolve(), REG_PATH, DMT_PATH, SOURCE_CHECK, RECT,
          CARRIER / 'Controls.pas', CARRIER / 'Themes.pas')
PAINT = 0x490360
NCPAINT = 0x493C08
PRINT = 0x493C74
THEME = 0x461264


def address(mapped, symbol):
    at, = mapped[1, symbol.casefold()]
    return at


def dispatch(compiled, native, mapped):
    nc = address(mapped, 'Controls.THintWindow.NCPaint')
    pr = address(mapped, 'Controls.THintWindow.WMPrint')
    paint = 0x4A19E4
    require(paint in mapped[1, 'controls.twincontrol.paintto'], 'HDC overload is absent from MAP')
    vmts = v.s.class_identity(compiled, native, 'THintWindow')
    for pe, vm, ncp, printer, target in zip((compiled, native), vmts, (nc, NCPAINT), (pr, PRINT), (paint, PAINT)):
        refs = relocation_types(pe)
        require(refs.get(vm+204) == 3 and v.s.ptr(pe, vm+204) == ncp and
                DMT.dmt(pe, vm, refs)[0x317]['va'] == printer and
                REG.direct_call(pe, printer+0xF) == target and
                v.image_bytes(pe, printer+0x1B, 6) == bytes.fromhex('ff91cc000000'),
                'Hint WM_PRINT no longer calls PaintTo(HDC) and virtual NCPaint')
    yield nc, NCPAINT, dict(kind='THintWindow virtual NCPaint', slot=204, vmts=vmts)
    yield pr, PRINT, dict(kind='Named THintWindow WM_PRINT message entry', selector=0x317, vmts=vmts)
    yield paint, PAINT, dict(kind='Direct PaintTo(HDC) use from the confirmed THintWindow print handler')


def theme_detail(pe, at, size, count, kind, table_count):
    data = v.image_bytes(pe, at, size)
    tag = bytes((0xC6, 1, kind, 0x33, 0xC0, 0x8A, 0xC2, 0x83, 0xF8, count-1, 0x0F, 0x87))
    require(data.startswith(tag) and data[16:18] == b'\x8a\x80' and data[22:25] == b'\xff\x24\x85',
            'Window theme dispatch header changed')
    selectors_at = 29
    targets_at = selectors_at + count
    tail_at = targets_at + table_count*4
    fields = {18, 25, *range(targets_at, tail_at, 4)}
    refs = relocation_types(pe)
    require({site-at for site in refs if at <= site < at+size} == fields and
            all(refs[at+f] == 3 for f in fields) and
            struct.unpack_from('<I',data,18)[0] == at+selectors_at and
            struct.unpack_from('<I',data,25)[0] == at+targets_at,
            'Window theme table relocation layout changed')
    selector = list(data[selectors_at:targets_at])
    require(set(selector) == set(range(table_count)), 'Window theme selector outside target table')
    targets = [x-at for x in struct.unpack_from(f'<{table_count}I',data,targets_at)]
    tail = {i.address-at: i for i in v.decode(data[tail_at:],at+tail_at)}
    require(set(targets) <= tail.keys() and all(i.mnemonic in RECOVERY_INTEGER_OPS for i in tail.values()),
            'Window theme targets must all own valid integer case instructions')
    pending = [16+struct.unpack_from('<i',data,12)[0], *targets]
    seen = set()
    while pending:
        off = pending.pop()
        if off in seen:
            continue
        require(off in tail, 'Window theme case leaves the admitted tail')
        seen.add(off)
        ins = tail[off]
        if ins.mnemonic == 'ret':
            require(off == size-1, 'Window theme case has an unexpected return')
        elif ins.mnemonic == 'jmp':
            pending.append(ins.operands[0].imm-at)
        else:
            require(not ins.mnemonic.startswith(('j','call')), 'Unexpected secondary window theme dispatch')
            pending.append(off+ins.size)
    require(seen == tail.keys(), 'Unreachable window theme case tail')
    return dict(selectors=selector,targets=targets,header=data[:18].hex(),tail=data[tail_at:].hex())


def theme_binding(compiled, native, mapped, index, map_text):
    symbol = 'Themes.TThemeServices.GetElementDetails'
    ca = REG.direct_call(compiled, address(mapped, 'Controls.THintWindow.NCPaint')+0x48)
    require(ca in mapped[1, symbol.casefold()] and REG.direct_call(native, NCPAINT+0x48) == THEME,
            'NCPaint does not use the expected theme overload')
    chunks = index['ranges'][str(THEME)]['chunks']
    require(chunks == [dict(start=THEME,end=THEME+29),dict(start=THEME+286,end=THEME+905)],
            'Native window theme owner and table gap differ')
    source = SOURCE.source_owner(CARRIER, symbol, map_text, compiled, ca, 905)
    require(source['declaration'].splitlines()[0] ==
            'function TThemeServices.GetElementDetails(Detail: TThemedWindow): TThemedElementDetails;',
            'NCPaint selects another Pascal overload')
    themes = re.sub(r'\{.*?\}|//[^\n]*','',(CARRIER/'Themes.pas').read_text(encoding='latin1'),flags=re.S)
    variants, = re.findall(r'\bTThemedWindow\s*=\s*\(([^)]+)\);',themes)
    elements, = re.findall(r'\bTThemedElement\s*=\s*\(([^)]+)\);',themes)
    count = len(variants.split(','))
    require(count == 105, 'TThemedWindow ordinal list differs')
    kind = [s.strip() for s in elements.split(',')].index('teWindow')
    left,right = (theme_detail(pe,at,905,count,kind,38) for pe,at in ((compiled,ca),(native,THEME)))
    require(left == right, 'Complete theme overload instructions or dispatch differ')
    yield ca, THEME, dict(kind='Typed retained TThemedWindow overload with complete guarded dispatch',
                         source=source, scope=right, size=905, native_sha256=v.sha(v.image_bytes(native,THEME,905)))


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    yield from dispatch(compiled, native, mapped)
    yield from theme_binding(compiled, native, mapped, index, map_text)
    row, = [r for r in read(RECT)['functions'] if r['va'] == 0x4236A8]
    symbol = 'Classes.Rect'
    raw = v.image_bytes(native, row['va'], row['size'])
    require(row.get('map_symbol',row.get('symbol')) == symbol and
            row['status'] == 'full_pascal_exact' and row['native_sha256'] == v.sha(raw),
            'Accepted Classes.Rect wrapper changed')
    yield address(mapped, symbol), row['va'], dict(kind='Accepted four-coordinate Rectangle wrapper', native_sha256=v.sha(raw))


def paint_graph(pe, at, size):
    data = v.image_bytes(pe, at, size)
    ins = v.decode(data, at)
    refs = relocation_types(pe)
    require(data[0x74:0x79] == bytes.fromhex('a900008000') and (at+0x75) not in refs and data[-3:] == bytes.fromhex('c20400'),
            'The numeric WS_BORDER test must have no image relocation')
    closed_cfg(ins, at, address_fields(ins, at, pe))
    return data, dict(end=at+size,frames=[],instruction_sizes=[i.size for i in ins],numeric_ws_border_offset=0x75)


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    va, size = item['va'], item['size']
    if va != PAINT:
        return REG.prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs)
    chunks = index['ranges'][str(va)]['chunks']
    require(chunks == item['native_chunks'] == [dict(start=va,end=va+size)] and
            ca+size <= bounds[ca]['upper_bound'] and va+size == item['native_bound'],
            'Complete indexed PaintTo(HDC) extent differs')
    code,graph = paint_graph(compiled,ca,size)
    raw,native_graph = paint_graph(native,va,size)
    patches = v.prove_body(code,ca,compiled,raw,va,native,pairs)
    symbol = item['symbol']
    row = dict(symbol=symbol,map_symbol=symbol,name=symbol.partition('.')[2],va=va,compiled_va=ca,size=size,
               indexed_bytes=size,outside_index_bytes=0,native_chunks=chunks,profile='ordinary',
               status='full_pascal_exact',code=code.hex(),native=raw.hex(),compiled_sha256=v.sha(code),
               native_sha256=v.sha(raw),patches=patches,graph=graph,native_graph=native_graph,
               compiled_finally_handlers=[],instruction_sizes=graph['instruction_sizes'])
    require(v.replay_link(code,ca,compiled,va,v.proof(row)) == raw, 'Window paint replay differs')
    return row
