"""Witness form property names and the namespace lock's retained ownership."""
from pathlib import Path
import re

from address_link import ansi_literal, closed_cfg, image_contains, relocation_types
from call_bindings import import_thunks
from capstone import CS_GRP_CALL, CS_GRP_JUMP
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
ABI_PATH = BASE / 'ds-array-support-20261117/runtime_abi.py'
NORMALIZED = BASE / 'save-replay-01/runtime_identity.py'
GLOBALS = BASE / 'fast-vcl-117/global_contracts.py'
CLASS_PROOF = BASE / 'fast-classes-135/proof.json'
DEF_SOURCE = v.D / 'recovered/pascal-vcl-107/Controls.pas'
CLASSES = v.D / 'reference/delphi7/Source/Rtl/Common/Classes.pas'
WINDOWS = v.D / 'reference/delphi7/Source/Rtl/Win/Windows.pas'
FORMS = v.D / 'recovered/pascal-vcl-142/Forms.pas'
REG = v.load('_form_lifecycle_extent', REG_PATH)
ABI = v.load('_form_lifecycle_abi', ABI_PATH)
GLOBAL = v.load('_form_lifecycle_screen', GLOBALS)
INPUTS = (Path(__file__).resolve(), REG_PATH, ABI_PATH, NORMALIZED, GLOBALS, CLASS_PROOF, DEF_SOURCE, CLASSES, FORMS, WINDOWS)


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled, native
    relocs = tuple(relocation_types(pe) for pe in images)
    source = FORMS.read_text(encoding='latin1')
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'], row['va']
        ca, = mapped[1,symbol.casefold()]
        require(idr[symbol.casefold()] == {na}, 'Native form entry differs: '+symbol)
        yield ca, na, dict(kind='Paired Delphi MAP and named native form method', symbol=symbol)
    for name, ca, na in (('PixelsPerInch',0x48F2DC,0x47579C), ('TextHeight',0x48F2F4,0x4757B4),
                         ('IgnoreFontProperty',0x48F308,0x4757C8)):
        chars = name.encode('ascii')
        expected = bytes.fromhex('ffffffff')+len(chars).to_bytes(4,'little')+chars+b'\0'
        require(f"Filer.DefineProperty('{name}'," in source and all(ansi_literal(pe,at)==expected
                    for pe,at in zip(images,(ca,na))), 'Form source or persisted property literal differs')
        yield ca, na, dict(kind='Exact Delphi persistent form property name', text=name)
    entries = v.s.base.b.b.b.map_entries(map_text,compiled)
    names = {q['symbol']:q['address'] for q in entries if q['segment'] in (1,2)}
    symbols, witnesses = GLOBAL.pin(compiled,native,names,index,v.s)
    screen, = mapped[2,'forms.screen']
    require(symbols.get(screen)==0x900038, 'Screen reference differs')
    witness, = [q for q in witnesses if q['symbol']=='Forms.Screen']
    yield screen, 0x900038, dict(kind='Named Forms.Screen set by Controls.InitControls', report=[witness])
    c_data, = mapped[2,'classes.globalnamespace']
    n_item, = [q for q in read(CLASS_PROOF)['native_boundaries'] if q.get('symbol')=='Classes.GlobalNameSpace']
    cells = 0x4C59E0, 0x8FCD40
    n_data = n_item['native_va']
    for pe, rel, cell, data in zip(images,relocs,cells,(c_data,n_data)):
        require(rel.get(cell)==3 and v.s.ptr(pe,cell)==data, 'GlobalNameSpace level of indirection differs')
    c_init, = mapped[1,'classes.classes']
    n_init = n_item['native_initializer']
    c_copy, = mapped[1,'system.@intfcopy']
    n_copy, = idr['system.@intfcopy']
    require('GlobalNameSpace := TMultiReadExclusiveWriteSynchronizer.Create;' in CLASSES.read_text(encoding='latin1'),
            'Namespace lock initializer source differs')
    c_ctor, = mapped[1,'sysutils.tmultireadexclusivewritesynchronizer.create']
    n_ctor, = idr['sysutils.tmultireadexclusivewritesynchronizer.create']
    vmts = v.s.class_identity(compiled,native,'TMultiReadExclusiveWriteSynchronizer')
    stores = []
    for pe,rel,start,data,copy,ctor,vm in zip(images,relocs,(c_init,n_init),(c_data,n_data),(c_copy,n_copy),(c_ctor,n_ctor),vmts):
        pattern = bytes.fromhex('8bd085d2740383ead4b8')+data.to_bytes(4,'little')
        raw = v.image_bytes(pe,start,148)
        off = raw.find(pattern)
        require(off >= 11 and raw.count(pattern)==1 and raw[off-12:off-9]==bytes.fromhex('b201a1') and
                v.s.ptr(pe,start+off-9)==vm-76 and rel.get(start+off-9)==3 and
                REG.direct_call(pe,start+off-5)==ctor and rel.get(start+off+10)==3 and
                REG.direct_call(pe,start+off+14)==copy, 'Namespace constructor/interface copy witness differs')
        stores.append(start+off+9)
    require(stores[1]==n_item['native_write'], 'Accepted native GlobalNameSpace write changed')
    yield *cells, dict(kind='GlobalNameSpace reference backed by constructed IReadWriteSync', stores=stores)
    classes = v.code_symbols(map_text,compiled,'Classes',allow_methods=True)
    for name, ca, va, authorized_size in (('Classes.TComponent.Destroying',0x421A84,0x42E660,57),
                                           ('Classes.TWriter.WriteInteger',0x41FC50,0x42C238,None)):
        require(ca in mapped[1,name.casefold()], 'Retained Delphi form dependency lacks MAP owner: '+name)
        upper = classes[ca]['upper_bound']
        left, _ = v.s.managed.bounded(compiled, ca, upper, 0)
        right, _ = v.s.managed.bounded(native, va, va+upper-ca, 0)
        require(len(left)==len(right) and (authorized_size is None or len(right)==authorized_size),
                'Retained Delphi form dependency complete body differs')
        yield ca, va, dict(kind='Unique complete native correspondence of Delphi MAP entry', symbol=name,
                           **ABI.unique(left,ca,compiled,native,va))


def scrollbar_body(pe, start, size):
    code, fields = REG.code_fields(pe,start,size)
    require(code[0x23:0x28]==bytes.fromhex('a900008400') and
            start+0x24 not in relocation_types(pe) and 0x24 not in fields and
            import_thunks(pe)(REG.direct_call(pe,start+0x1E))==(b'user32.dll',b'GetWindowLongA') and code[-1]==0xC3,
            'ControlSize does not test the numeric scroll-border mask on a Win32 window style')
    instructions = v.decode(code,start)
    for q in instructions:
        require(not any(o.type==X86_OP_MEM and o.mem.segment for o in q.operands), 'Unexpected ControlSize segment operand')
        if q.group(CS_GRP_CALL) or q.group(CS_GRP_JUMP):
            continue
        require(not any(o.type==X86_OP_IMM and image_contains(pe,o.imm & 0xffffffff) for o in q.operands)
                or q.address-start+q.imm_offset in fields or q.address==start+0x23,
                'Unexpected additional ControlSize immediate resembling an image address')
    closed_cfg(instructions,start,list(fields.values()))
    return code, dict(end=start+size, frames=[], win32_style_mask=0x840000,
                      instruction_sizes=[q.size for q in instructions])


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    va, size = item['va'], item['size']
    if va != 0x473CD0:
        return REG.prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs)
    source = FORMS.read_text(encoding='latin1')
    definitions = WINDOWS.read_text(encoding='latin1')
    require('(WS_BORDER or WS_THICKFRAME) <> 0' in source and
            re.search(r'\bWS_BORDER\s*=\s*\$800000;', definitions) and
            re.search(r'\bWS_THICKFRAME\s*=\s*\$40000;', definitions), 'Win32 non-client border mask source differs')
    chunks = index['ranges'].get(str(va),{}).get('chunks',[])
    require(chunks==item['native_chunks'] and va+size==item['native_bound'] and ca+size<=bounds[ca]['upper_bound'] and
            not any(c['start']<va+size and va<c['end'] for k,r in index['ranges'].items() if int(k)!=va for c in r['chunks']),
            'ControlSize proof overlaps another native owner')
    code, graph = scrollbar_body(compiled,ca,size)
    raw, native_graph = scrollbar_body(native,va,size)
    patches = v.prove_body(code,ca,compiled,raw,va,native,pairs)
    symbol = item['symbol']
    indexed = sum(c['end']-c['start'] for c in chunks)
    row = dict(symbol=symbol,map_symbol=symbol,name=symbol.partition('.')[2],va=va,compiled_va=ca,size=size,
               indexed_bytes=indexed,outside_index_bytes=size-indexed,native_chunks=chunks,profile='ordinary',
               status='full_pascal_exact',code=code.hex(),native=raw.hex(),compiled_sha256=v.sha(code),
               native_sha256=v.sha(raw),patches=patches,graph=graph,native_graph=native_graph,
               compiled_finally_handlers=[],instruction_sizes=graph['instruction_sizes'])
    require(v.replay_link(code,ca,compiled,va,v.proof(row))==raw,'ControlSize exact replay differs')
    return row
