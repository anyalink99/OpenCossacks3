"""Bind VCL grid keyboard scope, draw-origin changes and window flags."""
from pathlib import Path
import re

from address_link import address_fields, closed_cfg, relocation_types
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
DMT_PATH = BASE / 'vcl-control-message-dispatch-20261118/verify.py'
IME_PATH = BASE / 'vcl-ime-edit-20261119/ime_edit.py'
REG = v.load('_grid_edit_extent',REG_PATH)
DMT = v.load('_grid_edit_message_entries',DMT_PATH)
IME = v.load('_grid_edit_style_flags',IME_PATH)
RECT = BASE / 'classes-geometry-20261118/proof.json'
CARRIER = v.D / 'recovered/pascal-vcl-142'
CLASSES = v.D / 'reference/delphi7/Source/Rtl/Common/Classes.pas'
INPUTS = (CLASSES,Path(__file__).resolve(),REG_PATH,DMT_PATH,IME_PATH,RECT,*IME.INPUTS,
          CARRIER/'Grids.pas',CARRIER/'Controls.pas')
CREATE = 0x5ED38C


def dispatcher_bindings(compiled,native,mapped):
    for item in read(HERE/'forecast.json')['bodies']:
        name = item['symbol']
        cls,kind,slot = (item['dispatch'][k] for k in ('cls','kind','slot'))
        ca, = mapped[1,name.casefold()]
        va = item['va']
        vmts = v.s.class_identity(compiled,native,cls)
        for pe,vm,at in zip((compiled,native),vmts,(ca,va)):
            refs = relocation_types(pe)
            if kind == 'VMT':
                require(refs.get(vm+slot)==3 and v.s.ptr(pe,vm+slot)==at,'Grid virtual slot differs: '+name)
            else:
                require(kind=='DMT' and DMT.dmt(pe,vm,refs)[slot]['va']==at,'Grid dynamic selector differs: '+name)
        yield ca,va,dict(kind='Same Delphi grid dispatcher',symbol=name,dispatcher=kind,slot=slot,vmts=vmts)


def shift_sets(compiled,native,mapped):
    ca, = mapped[1,'grids.tinplaceedit.keydown']
    classes = CLASSES.read_text(encoding='latin1')
    grids = (CARRIER/'Grids.pas').read_text(encoding='latin1')
    shift, = re.findall(r'\bTShiftState\s*=\s*set of\s*\(([^)]+)\);',classes)
    require(shift.split(',')[0].strip()=='ssShift' and 'if Shift = [] then SendToParent' in grids
            and '(Shift = [ssShift])' in grids,'Keyboard modifier set declaration changed')
    for pe,entry,pool in ((compiled,ca,0x4B7770),(native,0x5E9594,0x5E97BC)):
        refs = relocation_types(pe)
        require(v.image_bytes(pe,pool,8)==bytes.fromhex('0000000001000000') and
                all(refs.get(entry+off)==3 and v.s.ptr(pe,entry+off)==pool+delta
                    for off,delta in ((0x94,0),(0xAA,4))), 'Keyboard modifier pool differs')
    yield 0x4B7770,0x5E97BC,dict(kind='Empty TShiftState constant',mask=0)
    yield 0x4B7774,0x5E97C0,dict(kind='Shift-only TShiftState constant',mask=1)


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from dispatcher_bindings(compiled,native,mapped)
    yield from shift_sets(compiled,native,mapped)
    yield next(IME.window_flags(compiled,native,mapped,idr))
    row, = [r for r in read(RECT)['functions'] if r['va']==0x4236A8]
    ca, = mapped[1,'classes.rect']
    require(row.get('map_symbol',row.get('symbol'))=='Classes.Rect' and row['status']=='full_pascal_exact' and
            row['native_sha256']==v.sha(v.image_bytes(native,row['va'],row['size'])), 'Accepted Classes.Rect changed')
    yield ca,row['va'],dict(kind='Accepted Delphi Rect helper',native_sha256=row['native_sha256'])


def window_graph(pe,at,size):
    code = v.image_bytes(pe,at,size)
    ins = v.decode(code,at)
    require(code[0x71:0x78]==bytes.fromhex('814e0400008000') and
            at+0x74 not in relocation_types(pe) and code[-1:]==b'\xc3',
            'Grid CreateParams WS_BORDER mask must be a numeric immediate')
    closed_cfg(ins,at,address_fields(ins,at,pe))
    return code,dict(end=at+size,frames=[],instruction_sizes=[i.size for i in ins],numeric_border_offset=0x74)


def prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs):
    va,size=item['va'],item['size']
    if va!=CREATE:
        return REG.prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs)
    chunks=index['ranges'].get(str(va),{}).get('chunks',[])
    require(chunks==item['native_chunks'] and ca+size<=bounds[ca]['upper_bound'] and va+size==item['native_bound'] and
            not any(c['start']<va+size and va<c['end'] for k,r in index['ranges'].items()
                    if int(k)!=va for c in r['chunks']), 'Grid CreateParams crosses another owner')
    code,graph=window_graph(compiled,ca,size)
    raw,native_graph=window_graph(native,va,size)
    patches=v.prove_body(code,ca,compiled,raw,va,native,pairs)
    symbol=item['symbol']
    indexed=sum(c['end']-c['start'] for c in chunks)
    row=dict(symbol=symbol,map_symbol=symbol,name=symbol.partition('.')[2],va=va,compiled_va=ca,size=size,
             indexed_bytes=indexed,outside_index_bytes=size-indexed,native_chunks=chunks,profile='ordinary',
             status='full_pascal_exact',code=code.hex(),native=raw.hex(),compiled_sha256=v.sha(code),
             native_sha256=v.sha(raw),patches=patches,graph=graph,native_graph=native_graph,
             compiled_finally_handlers=[],instruction_sizes=graph['instruction_sizes'])
    require(v.replay_link(code,ca,compiled,va,v.proof(row))==raw,'Grid creation replay differs')
    return row
