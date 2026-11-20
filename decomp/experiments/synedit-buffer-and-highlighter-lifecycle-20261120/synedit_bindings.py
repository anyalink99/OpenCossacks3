"""Verify the native identities used by the SynEdit buffer and highlighter paths."""
from pathlib import Path

from address_link import address_fields, has_relocation, relocation_types
from call_bindings import import_thunks
from trial import read, require, v
from runtime_slots import SYSTEM, call, slot
from string_filer import INPUTS as FILER_INPUTS, exact, named

HERE=Path(__file__).resolve().parent
SOURCE=v.D/'recovered/pascal-ui-synedit-20261116c/upstream'
CONTROL=v.D/'recovered/pascal-vcl-142/Controls.pas'
CLASSES=v.D/'recovered/pascal-fast-rtl-123/Classes.pas'
EXPERIMENTS=v.D/'experiments'
FROZEN=(
    ('synedit-wordwrap-more-20261117',0x46BA90,0x8B531C,'SynEdit.TCustomSynEdit.SetHighlighter'),
    ('synedit-78',0x4633BC,0x8AC898,'SynEdit.TCustomSynEdit.SynGetText'),
    ('fast-synedit-126',0x45C4AC,0x8A58E8,'SynEditTextBuffer.ListIndexOutOfBounds'),
    ('synedit-78',0x45C2BC,0x8A56F8,'SynEditTextBuffer.TSynEditFiler.SetBufferSize'),
    ('fast-synedit-126',0x45D6DC,0x8A6B18,'SynEditTextBuffer.TSynEditUndoList.Clear'),
)
INPUTS=(HERE/'synedit_bindings.py',CONTROL,CLASSES,*FILER_INPUTS,
        *(SOURCE/name for name in ('SynEdit.pas','SynEditTextBuffer.pas','SynEditHighlighter.pas','SynEditMiscClasses.pas')),
        *(EXPERIMENTS/module/'proof.json' for module,_,_,_ in FROZEN))


def shape(pe,at,size):
    raw=bytearray(v.image_bytes(pe,at,size))
    instructions=v.decode(raw,at)
    fields=address_fields(instructions,at,pe)
    layout=[]
    for field in fields:
        offset=field.target-at
        local=0<=offset<size
        layout.append((field.offset,field.width,field.kind,field.relative,field.read_width,offset if local else None))
        raw[field.offset:field.offset+field.width]=bytes(field.width)
    return bytes(raw),layout


def frozen_bindings(compiled,native,mapped):
    for module,ca,va,symbol in FROZEN:
        path=EXPERIMENTS/module/'proof.json'
        owner,=[r for r in read(path)['functions'] if r.get('va')==va and r['symbol'].casefold()==symbol.casefold()]
        size=owner['size']
        require(mapped[1,symbol.casefold()]=={ca} and
                v.sha(v.image_bytes(native,va,size))==owner['native_sha256'] and
                shape(compiled,ca,size)==shape(native,va,size),
                'Frozen SynEdit dependency identity or generated ABI differs')
        yield ca,va,dict(kind='Frozen verified native owner, Delphi MAP and matched full instruction/operand layout',
                         owner=symbol,witness=path.relative_to(v.D).as_posix(),native_sha256=owner['native_sha256'])


def buffer_bindings(compiled,native,mapped,idr,rows):
    images=compiled,native
    entries={at for addrs in idr.values() for at in addrs}
    for row in rows:
        a,b=row['va'],row['va']+row['size']
        require(idr[row['original_symbol']]=={a} and not any(a<x<b for x in entries),'Ambiguous SynEdit native owner')
    yield from frozen_bindings(compiled,native,mapped)

    for name,ca,va in (('TSynCustomHighlighter',0x457D78,0x8A14B0),('TFileStream',0x416A74,0x422C0C)):
        require(tuple(slot(pe,at) for pe,at in zip(images,(ca,va)))==tuple(v.s.class_identity(compiled,native,name)),
                'Wrong retained SynEdit class owner or extent')
        yield ca,va,dict(kind='Paired native Delphi VMT and class extent',class_name=name)

    dtor=0x419014,0x42566C
    require('vmtDestroy           = -4' in SYSTEM.read_text(encoding='latin1') and
            mapped[1,'classes.tpersistent.destroy']=={dtor[0]} and
            shape(compiled,dtor[0],44)==shape(native,dtor[1],44),
            'Different inherited Delphi destructor ABI')
    vmts=v.s.class_identity(compiled,native,'TPersistent')
    require(tuple(slot(pe,at-4) for pe,at in zip(images,vmts))==dtor,
            'Different actual TPersistent destructor slot')
    yield *dtor,dict(kind='TPersistent VMT destructor entry and full inherited calling convention',vmts=vmts)

    metadata=0x45BED0,0x8A530C
    buf=(SOURCE/'SynEditTextBuffer.pas').read_text(encoding='latin1')
    require('TSynEditStringRec = record\n    fString: string;' in buf and
            'SynEditStringRecSize = SizeOf(TSynEditStringRec);' in buf,
            'Different SynEdit line record declaration')
    for pe,cell in zip(images,metadata):
        desc=slot(pe,cell)
        raw=v.image_bytes(pe,desc,35)
        require(raw[:27]==b'\x0e\x11TSynEditStringRec\x14\0\0\0\x01\0\0\0' and raw[31:35]==bytes(4)
                and v.image_bytes(pe,slot(pe,slot(pe,desc+27)),8)==b'\x0a\x06String',
                'Different SynEdit line extent or managed AnsiString field')
    yield *metadata,dict(kind='Paired Delphi managed record RTTI with one AnsiString at zero',record_size=20)

    fin=0x404A2C,0x406270
    require(mapped[1,'system.@finalizearray']=={fin[0]},'Wrong Delphi array finalizer')
    deps=tuple(named(mapped,idr,'System.'+name) for name in (
        '@LStrClr','@LStrArrayClr','@WStrClr','@WStrArrayClr','@VarClr',
        '@FinalizeRecord','@IntfClear','@DynArrayClear','Error',
    ))
    yield *fin,dict(kind='Complete Delphi array finalizer and managed-record dispatch',proof=exact(images,fin,234,deps))

    ctor,rights=(0x41B2E0,0x42817C),(0x41B324,0x4281C0)
    require('constructor TFileStream.Create(const FileName: string; Mode: Word);' in CLASSES.read_text(encoding='latin1')
            and all({a,b}==known for a,b,known in zip(ctor,rights,
                (mapped[1,'classes.tfilestream.create'],idr['classes.tfilestream.create']))),
            'Different TFileStream overload or filename/mode roles')
    deps=(rights,named(mapped,idr,'System.@ClassCreate'),named(mapped,idr,'System.@AfterConstruction'))
    yield *ctor,dict(kind='Full TFileStream Mode Word constructor',proof=exact(images,ctor,66,deps))

    unlink=0x46B494,0x8B4CFC
    unhook=0x46B2F8,0x8B4B60
    source=(SOURCE/'SynEdit.pas').read_text(encoding='latin1')
    require('procedure TCustomSynEdit.RemoveLinesPointer;' in source and 'UnHookTextBuffer;' in source
            and mapped[1,'synedit.tcustomsynedit.removelinespointer']=={unlink[0]}
            and mapped[1,'synedit.tcustomsynedit.unhooktextbuffer']=={unhook[0]},
            'Different typed SynEdit borrowed line hook owner')
    require(shape(compiled,unhook[0],40)==shape(native,unhook[1],40),'UnHookTextBuffer argument paths differ')
    for off,name in ((0x18,'getwordwrap'),(0x23,'setwordwrap')):
        ca,=mapped[1,'synedit.tcustomsynedit.'+name]
        va,=idr['synedit.tsynedit.'+name]
        require(call(compiled,unhook[0]+off)==ca and call(native,unhook[1]+off)==va,
                'UnHookTextBuffer does not call the paired word-wrap methods')
    deps=(unhook,named(mapped,idr,'Classes.TComponent.RemoveFreeNotification'))
    yield *unlink,dict(kind='Full lines-pointer lifecycle wrapper and typed borrowed word-wrap hooks',
                      proof=exact(images,unlink,39,deps))

    trigger,fire=(0x459278,0x8A29B4),(0x45B680,0x8A4D30)
    text=(SOURCE/'SynEditHighlighter.pas').read_text(encoding='latin1')
    require('procedure TSynCustomHighlighter.DefHighlightChange(Sender: TObject);' in text
            and 'fAttrChangeHooks.Fire;' in text and mapped[1,'synedithighlighter.tsyncustomhighlighter.defhighlightchange']=={trigger[0]}
            and mapped[1,'syneditmiscclasses.tsynmethodchain.fire']=={fire[0]},
            'Different notification chain source roles')
    require(shape(compiled,fire[0],0x46)==shape(native,fire[1],0x46),'Different SynEdit method-chain iteration prefix')
    get=named(mapped,idr,'Classes.TList.Get')
    for pe,at,wanted in zip(images,fire,get):
        require(call(pe,at+0x30)==wanted and call(pe,at+0x41)==wanted,'Wrong method-chain list owner')
    yield *trigger,dict(kind='Full Delphi highlight-change path and paired method-chain calls',
                         proof=exact(images,trigger,31,(fire,)))

    border=0x478170,0x8FB7E4
    require('BorderStyles: array[TBorderStyle] of DWORD = (0, WS_BORDER);' in source
            and mapped[2,'synedit.borderstyles']=={border[0]} and all(
                v.image_bytes(pe,at,8)==bytes.fromhex('0000000000008000') and not has_relocation(pe,at,8)
                for pe,at in zip(images,border)), 'Different SynEdit Win32 border style table')
    yield *border,dict(kind='Verified TBorderStyle DWORD lookup table')

    style,initializers=(0x478350,0x8FC264),(0x456DEF,0x4973BB)
    require('NewStyleControls := Lo(GetVersion) >= 4;' in CONTROL.read_text(encoding='latin1')
            and mapped[2,'controls.newstylecontrols']=={slot(compiled,style[0])}, 'Wrong NewStyleControls MAP binding')
    for pe,cell,writer in zip(images,style,initializers):
        require(import_thunks(pe)(call(pe,writer-17))==(b'kernel32.dll',b'GetVersion') and
                v.image_bytes(pe,writer-12,12)==bytes.fromhex('25ff0000006683f8040f9305') and
                relocation_types(pe).get(writer)==3 and slot(pe,writer)==slot(pe,cell),
                'Different Win32 NewStyleControls Boolean producer')
    yield *style,dict(kind='Paired Controls initialized NewStyleControls field and GetVersion API')
