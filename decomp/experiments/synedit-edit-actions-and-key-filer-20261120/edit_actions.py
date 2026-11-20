"""Verify SynEdit action command, DMT, and keystroke filer ownership."""
from pathlib import Path
import re
import sys

from address_link import has_relocation, relocation_types
from trial import read, require, v
from runtime_slots import call, slot
from string_filer import exact, named
from synedit_bindings import INPUTS as BUFFER_INPUTS, SOURCE, EXPERIMENTS, shape

HERE=Path(__file__).resolve().parent
DMT=EXPERIMENTS/'vcl-control-message-dispatch-20261118/verify.py'
SYSINIT=v.D/'reference/delphi7/Source/Rtl/Sys/SysInit.pas'
MESSAGES=v.D/'reference/delphi7/Source/Rtl/Win/Messages.pas'
FROZEN=(
    ('synedit-78',0x462D34,0x8AC210,'SynEdit.TCustomSynEdit.GetSelAvail'),
    ('ui-synedit-20261116c',0x469F38,0x8B36A0,'SynEdit.TCustomSynEdit.GetCanPaste'),
    ('synedit-78',0x469F10,0x8B3650,'SynEdit.TCustomSynEdit.GetCanUndo'),
    ('ui-synedit-20261116c',0x4623AC,0x8AB888,'SynEdit.TCustomSynEdit.CopyToClipboard'),
    ('fast-synedit-126',0x466C68,0x8B0158,'SynEdit.TCustomSynEdit.SelectAll'),
    ('synedit-78',0x4671A4,0x8B06D4,'SynEdit.TCustomSynEdit.GetCaretXY'),
    ('fast-synedit-126',0x46E6EC,0x8B8440,'SynEdit.TCustomSynEdit.BeginUndoBlock'),
    ('fast-synedit-126',0x45D85C,0x8A6C98,'SynEditTextBuffer.TSynEditUndoList.LastChangeReason'),
    ('fast-synedit-126',0x45D7B8,0x8A6BF4,'SynEditTextBuffer.TSynEditUndoList.PeekItem'),
)
INPUTS=(HERE/'edit_actions.py',DMT,SYSINIT,MESSAGES,*BUFFER_INPUTS,
        SOURCE/'SynEditTypes.pas',SOURCE/'SynEditKeyCmds.pas',
        *(EXPERIMENTS/module/'proof.json' for module,_,_,_ in FROZEN))


def paired_calls(images, roots, offset, expected):
    require(tuple(call(pe,at+offset) for pe,at in zip(images,roots))==expected,
            'Different retained SynEdit typed call')


def action_bindings(compiled,native,mapped,idr,rows):
    require(not sys.flags.optimize,'SynEdit message table witnesses require assertions')
    images=compiled,native
    source=(SOURCE/'SynEdit.pas').read_text(encoding='latin1')
    entries={at for addresses in idr.values() for at in addresses}
    for r in rows:
        a,b=r['va'],r['va']+r['size']
        require(idr[r['original_symbol']]=={a} and not any(a<x<b for x in entries),'Ambiguous SynEdit action owner')

    frozen={}
    for group,ca,va,label in FROZEN:
        path=EXPERIMENTS/group/'proof.json'
        owner,=[r for r in read(path)['functions'] if r.get('va')==va and r['symbol'].casefold()==label.casefold()]
        size=owner['size']
        require(mapped[1,label.casefold()]=={ca} and v.sha(v.image_bytes(native,va,size))==owner['native_sha256']
                and shape(compiled,ca,size)==shape(native,va,size),'Different frozen editor method or compiled ABI')
        yield ca,va,dict(kind='Current matching Delphi MAP and frozen exact native editor method',
                         symbol=label,proof=path.relative_to(v.D).as_posix())
        frozen[label]=(ca,va)

    nil=0x4770A0,0x8F20B8
    require('PtrToNil: Pointer = nil;' in SYSINIT.read_text(encoding='latin1') and mapped[2,'sysinit.ptrtonil']=={nil[0]}
            and all(v.image_bytes(pe,at,4)==bytes(4) and not has_relocation(pe,at,4)
                    for pe,at in zip(images,nil)),'Different compiler nil-pointer storage')
    yield *nil,dict(kind='Matched Delphi SysInit.PtrToNil zero initialization',width=4)

    dmt=v.load('_synedit_edit_message_table',DMT).dmt
    vmts=v.s.class_identity(compiled,native,'TCustomSynEdit')
    selectors=[dmt(pe,at,relocation_types(pe)) for pe,at in zip(images,vmts)]
    messages=MESSAGES.read_text(encoding='latin1')
    entry_points={}
    for callback,selector in (('Cut',0x300),('Paste',0x302),('Clear',0x303),('Undo',0x304)):
        key='WM_'+callback.upper()
        require(re.search(r'(?i)\b'+key+rf'\s*=\s*\$0*{selector:X};',messages) and
                re.search(r'procedure WM'+callback+r'\([^)]*TMessage\); message '+key+';',source),
                'Different VCL edit command message declaration')
        roots=named(mapped,idr,'SynEdit.TCustomSynEdit.WM'+callback)
        require(tuple(s[selector]['va'] for s in selectors)==roots,'Different SynEdit native message owner')
        entry_points[callback]=roots

    selection=0x46E870,0x8B8640
    require('procedure TCustomSynEdit.SetSelTextExternal(const Value: string);' in source and
            mapped[1,'synedit.tcustomsynedit.setseltextexternal']=={selection[0]},
            'Different typed SynEdit string setter')
    paired_calls(images,entry_points['Clear'],0x15,selection)
    paired_calls(images,selection,0x22,frozen['SynEdit.TCustomSynEdit.BeginUndoBlock'])
    paired_calls(images,selection,0x38,frozen['SynEdit.TCustomSynEdit.GetSelAvail'])
    require(shape(compiled,selection[0],0x3D)==shape(native,selection[1],0x3D),
            'Different retained string selection setter argument prefix')
    dragging=named(mapped,idr,'SynEdit.TCustomSynEdit.DragDrop')
    for pe,root,off,target in zip(images,dragging,(0x20B,0x230),selection):
        require(call(pe,root+off)==target and
                v.image_bytes(pe,root+off-6,6)==bytes.fromhex('8b55d88b45fc'),
                'Different independent drag/drop use of the same AnsiString setter')
    yield *selection,dict(kind='Typed retained AnsiString selection setter, independent drag and WM_CLEAR owners')

    ret=0x46E204,0x8B7F58
    require(mapped[1,'synedit.tcustomsynedit.clearselection']=={ret[0]} and 'procedure TCustomSynEdit.ClearSelection;' in source,
            'Different clear-selection entry')
    proof=exact(images,ret,25,(selection,frozen['SynEdit.TCustomSynEdit.GetSelAvail']))
    yield *ret,dict(kind='Complete matched ClearSelection helper and typed string setter',proof=proof)

    cut=0x46247C,0x8AB958
    paste=0x466700,0x8AFBF0
    for method,declaration,roots,size in (
        ('Cut','CutToClipboard',cut,0x6D),('Paste','PasteFromClipboard',paste,0x78),
    ):
        require(f'procedure TCustomSynEdit.{declaration};' in source and
                mapped[1,'synedit.tcustomsynedit.'+declaration.casefold()]=={roots[0]},
                'Different Pascal clipboard method')
        require(shape(compiled,roots[0],size)==shape(native,roots[1],size),
                'Different retained clipboard method argument or call prefix')
        paired_calls(images,entry_points[method],0x16,roots)
    paired_calls(images,cut,0x2E,frozen['SynEdit.TCustomSynEdit.GetSelAvail'])
    paired_calls(images,cut,0x3A,frozen['SynEdit.TCustomSynEdit.BeginUndoBlock'])
    paired_calls(images,cut,0x68,selection)
    paired_calls(images,paste,0x33,frozen['SynEdit.TCustomSynEdit.GetCanPaste'])
    paired_calls(images,paste,0x67,named(mapped,idr,'Clipbrd.Clipboard'))
    paired_calls(images,paste,0x73,named(mapped,idr,'Clipbrd.TClipboard.HasFormat'))
    yield *cut,dict(kind='WM_CUT Delphi message entry, typed undo block and AnsiString update witness')
    yield *paste,dict(kind='WM_PASTE Delphi message entry, typed clipboard format check')

    undo=0x46A884,0x8B4058
    require(mapped[1,'synedit.tcustomsynedit.undo']=={undo[0]} and 'procedure TCustomSynEdit.Undo;' in source
            and shape(compiled,undo[0],494)==shape(native,undo[1],494),'Different retained undo loop wiring')
    paired_calls(images,entry_points['Undo'],0,undo)
    require(all(v.image_bytes(pe,root+5,1)==b'\xc3' for pe,root in zip(images,entry_points['Undo'])),
            'Different WM_UNDO callback return')
    paired_calls(images,undo,0x2E,frozen['SynEditTextBuffer.TSynEditUndoList.LastChangeReason'])
    paired_calls(images,undo,0x5A,frozen['SynEditTextBuffer.TSynEditUndoList.PeekItem'])
    yield *undo,dict(kind='WM_UNDO message dispatch and paired exact undo-list ABI',extent=494)

    word=0x469D44,0x8B3478
    select_word=0x46E828,0x8B85F8
    require('procedure TCustomSynEdit.SetWordBlock(Value: TBufferCoord);' in source and
            'procedure TCustomSynEdit.SetSelWord;' in source and
            mapped[1,'synedit.tcustomsynedit.setwordblock']=={word[0]} and
            mapped[1,'synedit.tcustomsynedit.setselword']=={select_word[0]},
            'Different coordinate argument ownership for editor word selection')
    for pe,at in zip(images,word):
        raw=v.image_bytes(pe,at+0x11,7)
        require(raw[:4]==b'\x8b\xf2\x8d\x7d' and raw[-2:]==b'\xa5\xa5',
                'SetWordBlock does not copy the paired two-DWORD coordinates')
    exact(images,select_word,28,(word,frozen['SynEdit.TCustomSynEdit.GetCaretXY']))
    paired_calls(images,named(mapped,idr,'SynEdit.TCustomSynEdit.DblClick'),0x50,word)
    yield *word,dict(kind='Independent SetSelWord and DblClick callers pass the same typed two-DWORD coordinates')

    keys=0x45DB00,0x8A6F3C
    require(tuple(slot(pe,at) for pe,at in zip(images,keys))==
            tuple(v.s.class_identity(compiled,native,'TSynEditKeyStrokes')), 'Different keystroke collection class')
    reset=0x45EA84,0x8A7EB0
    key_source=(SOURCE/'SynEditKeyCmds.pas').read_text(encoding='latin1')
    require('procedure TSynEditKeyStrokes.ResetDefaults;' in key_source and
            mapped[1,'syneditkeycmds.tsyneditkeystrokes.resetdefaults']=={reset[0]} and
            shape(compiled,reset[0],10)==shape(native,reset[1],10),
            'Different default keystroke initialization entry')
    paired_calls(images,reset,5,named(mapped,idr,'Classes.TCollection.Clear'))
    compare=0x47238C,0x8BC7D4
    exact(images,compare,10,(named(mapped,idr,'Classes.CollectionsEqual'),))
    has=0x472398,0x8BC7E0
    h=named(mapped,idr,'System.@HandleFinally')
    constructor=named(mapped,idr,'SynEditKeyCmds.TSynEditKeyStrokes.Create')
    require('function HasKeyData: boolean;' in source and 'iDefKeys.ResetDefaults;' in source
            and mapped[1,'synedit.haskeydata']=={has[0]},'Different key-delta helper')
    proof=exact(images,has,154,(keys,reset,compare,constructor,h,named(mapped,idr,'System.TObject.Free')),
                finally_handlers=(h[1],))
    yield *has,dict(kind='Complete keystroke delta predicate and default collection ownership',proof=proof)

    for label,ca,va,off,consumer in (
        ('ReadRemovedKeystrokes',0x472590,0x8BC9D8,0x47,'Classes.TReader.ReadCollection'),
        ('ReadAddedKeystrokes',0x4724F4,0x8BC93C,0x41,'Classes.TReader.ReadCollection'),
        ('WriteRemovedKeystrokes',0x4727B0,0x8BCBF8,0xBC,'Classes.TWriter.WriteCollection'),
        ('WriteAddedKeystrokes',0x47267C,0x8BCAC4,0xEE,'Classes.TWriter.WriteCollection'),
    ):
        arg='Reader: TReader' if label.startswith('Read') else 'Writer: TWriter'
        require(re.search(r'procedure TCustomSynEdit\.'+label+r'\s*\(\s*'+arg+r'\s*\);',source,re.I)
                and mapped[1,'synedit.tcustomsynedit.'+label.casefold()]=={ca}
                and shape(compiled,ca,off+5)==shape(native,va,off+5),
                'Different typed reader/writer callback declaration or instruction prefix')
        paired_calls(images,(ca,va),off,named(mapped,idr,consumer))
        yield ca,va,dict(kind='Matched Delphi keystroke serialization callback and collection consumer',symbol=label)
