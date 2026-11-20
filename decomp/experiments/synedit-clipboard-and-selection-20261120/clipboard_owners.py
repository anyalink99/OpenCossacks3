"""Bind clipboard selection, Undo insertion, and the registered format to paired owners."""
from pathlib import Path

from address_link import address_fields, ansi_literal, closed_cfg, relocation_types
from call_bindings import import_thunks
from helper_owners import INPUTS as HELPER_INPUTS, helper_bindings
from runtime_slots import call, slot, storage
from string_filer import exact, named
from synedit_bindings import SOURCE, EXPERIMENTS, shape
from trial import read, require, v

HERE = Path(__file__).resolve().parent
FROZEN = (
    ('ui-synedit-20261116c', 0x462ED4, 0x8AC3B0, 'GetSelText'),
    ('ui-synedit-20261116c', 0x4621FC, 0x8AB6D8, 'DoCopyToClipboard'),
    ('fast-synedit-126', 0x46E6F8, 0x8B844C, 'EndUndoBlock'),
    ('synedit-78', 0x462C84, 0x8AC160, 'GetBlockEnd'),
    ('synedit-78', 0x462C34, 0x8AC110, 'GetBlockBegin'),
    ('synedit-78', 0x46E69C, 0x8B83F0, 'SetActiveSelectionMode'),
    ('synedit-78', 0x46EDA4, 0x8B9210, 'GetOptions'),
    ('synedit-78', 0x468A50, 0x8B2024, 'UpdateScrollBars'),
    ('synedit-78', 0x46F73C, 0x8B9BA8, 'StatusChanged'),
)
INPUTS = (HERE/'clipboard_owners.py', SOURCE/'SynEditTextBuffer.pas', SOURCE/'SynEditTypes.pas',
          *HELPER_INPUTS, *(EXPERIMENTS/group/'proof.json' for group in sorted({r[0] for r in FROZEN})))

# Frame tuples are registration operand, handler thunk, normal resume operand,
# then the entry of that frame's shared cleanup and the normal resume target.
# The nested frames skip the ESynEditError and plain-text fallback paths.
FRAMES = {
    'CutToClipboard': ((0x12,0xA0,0x93,0x97,0xA7), (0x43,0x83,0x76,0x7A,0x8A)),
    'PasteFromClipboard': ((0x26,0x52B,0x519,0x51D,0x532), (0x5D,0x48A,0x446,0x44A,0x491),
                           (0x8E,0x2F2,0x2E3,0x2E7,0x43D), (0xC3,0x2BD,0x2AF,0x2B3,0x2DA),
                           (0x4AE,0x4E5,0x4D4,0x4D8,0x4EC)),
    'SetSelTextExternal': ((0x15,0x14A,0x13D,0x141,0x151), (0x2B,0x12D,0x120,0x124,0x134)),
}


def exact_prefix(images, roots, count):
    require(shape(images[0],roots[0],count)==shape(images[1],roots[1],count),
            'Different paired Delphi instruction or argument layout')


def clipboard_bindings(compiled, native, mapped, idr, rows):
    images = compiled, native
    known = {}
    for ca, va, evidence in helper_bindings(compiled,native,mapped,idr,[]):
        require(known.setdefault(ca,va)==va, 'Conflicting paired editor method')
        yield ca, va, evidence
    for group, ca, va, label in FROZEN:
        symbol = 'SynEdit.TCustomSynEdit.' + label
        path = EXPERIMENTS/group/'proof.json'
        previous, = [r for r in read(path)['functions'] if r['va']==va and r['symbol']==symbol]
        require(mapped[1,symbol.casefold()]=={ca}
                and v.sha(v.image_bytes(native,va,previous['size']))==previous['native_sha256'],
                'Different source MAP or frozen clipboard dependency')
        exact_prefix(images,(ca,va),previous['size'])
        yield ca, va, dict(kind='Matching paired ABI and frozen editor proof', symbol=symbol,
                           frozen_proof=path.relative_to(v.D).as_posix())
    for row in rows:
        require(known.get(row['compiled_va'])==row['va'], 'Missing independent clipboard/selection dispatch owner')

    source = (SOURCE/'SynEdit.pas').read_text(encoding='latin1')
    add = 0x45D5FC,0x8A6A38
    sel = 0x467A28,0x8B0F58
    sel_ex = 0x468740,0x8B1D14
    ensure = 0x46BCE8,0x8B5574
    ensure_ex = 0x46BCF0,0x8B557C
    coord = 0x457BCC,0x8A1304
    undo_source = (SOURCE/'SynEditTextBuffer.pas').read_text(encoding='latin1')
    require('procedure TSynEditUndoList.AddChange(AReason: TSynChangeReason; const AStart,' in undo_source
            and 'procedure TCustomSynEdit.SetSelTextPrimitive(const aValue: String);' in source
            and 'procedure TCustomSynEdit.SetSelTextPrimitiveEx(PasteMode: TSynSelectionMode;' in source
            and 'procedure TCustomSynEdit.EnsureCursorPosVisible;' in source
            and '  EnsureCursorPosVisibleEx(False);' in source
            and 'function BufferCoord(AChar, ALine: Integer): TBufferCoord;' in
            (SOURCE/'SynEditTypes.pas').read_text(encoding='latin1'),
            'Different typed edit/Undo source')
    for symbol, pair in (
        ('SynEditTextBuffer.TSynEditUndoList.AddChange',add),
        ('SynEdit.TCustomSynEdit.SetSelTextPrimitive',sel),
        ('SynEdit.TCustomSynEdit.SetSelTextPrimitiveEx',sel_ex),
        ('SynEdit.TCustomSynEdit.EnsureCursorPosVisible',ensure),
        ('SynEdit.TCustomSynEdit.EnsureCursorPosVisibleEx',ensure_ex),
        ('SynEditTypes.BufferCoord',coord),
    ):
        require(mapped[1,symbol.casefold()]=={pair[0]}, 'Different retained edit routine MAP owner')
    selection = 0x46E870,0x8B8640
    paste = 0x466700,0x8AFBF0
    require(known.get(selection[0])==selection[1] and known.get(paste[0])==paste[1],
            'Untyped clipboard owner')
    for pair, offset, dest in ((selection,0x77,add),(selection,0x112,add),
                               (selection,0xD4,sel),(sel,0x19,sel_ex),(paste,0x1C1,sel_ex),
                               (paste,0x4EF,ensure),(ensure,2,ensure_ex),(paste,0x22F,coord)):
        require(tuple(call(pe,at+offset) for pe,at in zip(images,pair))==dest,
                'Different edit routine typed destination')
    undo_cells = 0x45C070,0x8A54AC
    require(tuple(slot(pe,cell) for pe,cell in zip(images,undo_cells))==
            tuple(v.s.class_identity(compiled,native,'TSynEditUndoItem')),
            'Different typed Undo item allocation')
    for pe, at, cell, ctr in zip(images,add,undo_cells,named(mapped,idr,'System.TObject.Create')):
        require(slot(pe,at+0x1D)==cell and call(pe,at+0x21)==ctr
                and v.image_bytes(pe,at+0xD1,3)==bytes.fromhex('c20c00'),
                'Different AddChange receiver or three stack arguments')
    exact_prefix(images,add,212)
    yield *add,dict(kind='Undo item allocation, three stack arguments and two selection callers',extent=212)
    exact_prefix(images,sel_ex,244)
    yield *sel_ex,dict(kind='Paired managed selection body and independent PChar setter callers',extent=244)
    lstr = named(mapped,idr,'System.@LStrToPChar')
    yield *sel,dict(kind='Complete string-to-PChar wrapper and selection-mode field',
                    proof=exact(images,sel,33,(lstr,sel_ex)))
    yield *ensure,dict(kind='ForceToMiddle=False wrapper with matched inherited dispatch',
                       proof=exact(images,ensure,8,(ensure_ex,)))
    yield *coord,dict(kind='Delphi two-integer BufferCoord output ABI',proof=exact(images,coord,6,()))

    fmt = 0x479C10,0x90548C
    require(mapped[2,'synedit.syneditclipboardformat']=={fmt[0]}
            and "SYNEDIT_CLIPBOARD_FORMAT = 'SynEdit Control Block Type';" in source
            and 'SynEditClipboardFormat := RegisterClipboardFormat(SYNEDIT_CLIPBOARD_FORMAT);' in source,
            'Different registered clipboard format source')
    for pe,cell,store in zip(images,fmt,(0x472B3C,0x8BD1CC)):
        storage(pe,cell)
        require(v.image_bytes(pe,store-11,1)==b'\x68'
                and v.image_bytes(pe,store-1,1)==b'\xa3' and slot(pe,store)==cell
                and v.image_bytes(pe,slot(pe,store-10),27)==b'SynEdit Control Block Type\0'
                and import_thunks(pe)(call(pe,store-6))==(b'user32.dll',b'RegisterClipboardFormatA'),
                'Different Pascal clipboard-format initialization')
    yield *fmt,dict(kind='Writable UINT populated by RegisterClipboardFormatA',symbol='SynEditClipboardFormat')

    err = 0x4604C0,0x8A98C4
    require('ESynEditError = class(Exception);' in source and tuple(slot(pe,at) for pe,at in zip(images,err))==
            tuple(v.s.class_identity(compiled,native,'ESynEditError')), 'Different clipboard exception class')
    yield *err,dict(kind='Paired relocated ESynEditError VMT cell')
    message = b'Clipboard paste operation failed.'
    for pe,at in zip(images,(0x466C40,0x8B0130)):
        record = ansi_literal(pe,at)
        require(record is not None and record[8:]==message+b'\0' and message.decode() in source,
                'Different managed clipboard failure text')
    for pe,at in zip(images,(0x466C64,0x8B0154)):
        require(v.image_bytes(pe,at,4)==b'\x80\0\0\0' and at not in relocation_types(pe)
                and 'scInsertMode, scModified, scSelection, scReadOnly);' in source
                and 'StatusChanged([scSelection]);' in source, 'Different scSelection set mask')


def prove_clipboard_frames(item,compiled,native,ca,bounds,mapped,index,pairs):
    """Check all managed frames around the complete ordinary linked body."""
    va,size = item['va'],item['size']
    symbol = item['symbol']
    chunks = index['ranges'].get(str(va),{}).get('chunks',[])
    require(chunks==item['native_chunks'] and ca+size==bounds[ca]['upper_bound']
            and not any(x['start']<va+size and va<x['end'] for key,r in index['ranges'].items()
                        if int(key)!=va for x in r['chunks']), 'Different clipboard source extent')
    hc, = mapped[1,'system.@handlefinally']
    hn = 0x404D1C
    frames = FRAMES[symbol.rpartition('.')[2]]
    graphs = []
    for pe,at,handler in ((compiled,ca,hc),(native,va,hn)):
        code = v.image_bytes(pe,at,size)
        ins = v.decode(code,at)
        fields = address_fields(ins,at,pe)
        closed_cfg(ins,at,fields,(handler,))
        refs = {(f.offset, f.target-at) for f in fields if not f.relative and at<=f.target<at+size}
        expected = {(reg,thunk) for reg,thunk,_,_,_ in frames}
        relocs = relocation_types(pe)
        for reg,thunk,resume,cleanup,normal_target in frames:
            end = thunk+7
            expected.add((resume,normal_target))
            require(code[reg-1]==0x68 and code[reg+4:reg+10]==b'\x64\xff\x30\x64\x89\x20'
                    and code[resume-1]==0x68 and code[resume-4:resume-1]==b'\x64\x89\x10'
                    and code[thunk]==0xE9 and at+thunk+5+int.from_bytes(code[thunk+1:thunk+5],'little',signed=True)==handler
                    and code[thunk+5]==0xEB and end+int.from_bytes(code[thunk+6:end],'little',signed=True)==cleanup,
                    'Different Delphi clipboard frame registration or continuation')
        require(refs==expected and all(relocs.get(at+off)==3 for off,_ in expected),
                'Different clipboard exception/normal targets or HIGHLOW relocations')
        graphs.append((code,ins,dict(end=at+size,frames=len(frames),
             instructions=[[i.address-at,i.size] for i in ins],
             fields=[dict(offset=f.offset,target=f.target,relative=f.relative) for f in fields])))
    (left,code,cfg),(right,_,native_cfg) = graphs
    patches = v.prove_body(left,ca,compiled,right,va,native,pairs,finally_handlers=(hn,))
    indexed = sum(x['end']-x['start'] for x in chunks)
    row = dict(symbol=symbol,map_symbol=symbol,name=symbol.partition('.')[2],va=va,compiled_va=ca,
               size=size,native_chunks=chunks,indexed_bytes=indexed,outside_index_bytes=size-indexed,
               profile='ordinary',status='full_pascal_exact',code=left.hex(),native=right.hex(),
               compiled_sha256=v.sha(left),native_sha256=v.sha(right),patches=patches,
               graph=cfg,native_graph=native_cfg,compiled_finally_handlers=[hc],instruction_sizes=[i.size for i in code])
    require(v.replay_link(left,ca,compiled,va,v.proof(row))==right,'Clipboard link replay differs')
    return row
