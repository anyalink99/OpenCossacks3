"""Close the SynEdit keyboard dispatch, method list, and mouse event bindings."""
from pathlib import Path
import re

from address_link import ansi_literal, has_relocation
from trial import read, require, v
from runtime_slots import slot
from string_filer import exact, named
from synedit_bindings import INPUTS as BUFFER_INPUTS, SOURCE, CLASSES, EXPERIMENTS, shape

HERE=Path(__file__).resolve().parent
SYSUTILS=CLASSES.parent/'SysUtils.pas'
FROZEN=(
    ('fast-synedit-126',0x46BE40,0x8B5724,'SynEdit.TCustomSynEdit.TranslateKeyCode'),
    ('synedit-78',0x4671A4,0x8B06D4,'SynEdit.TCustomSynEdit.GetCaretXY'),
    ('fast-synedit-126',0x462098,0x8AB574,'SynEdit.TCustomSynEdit.ComputeCaret'),
    ('synedit-78',0x461F7C,0x8AB458,'SynEdit.TCustomSynEdit.PixelsToNearestRowColumn'),
    ('synedit-78',0x459708,0x8A2E44,'SynEditMiscProcs.MinMax'),
    ('fast-synedit-126',0x471CDC,0x8BC0A8,'SynEdit.TCustomSynEdit.DisplayToBufferPos'),
    ('ui-synedit-20261116c',0x4620DC,0x8AB5B8,'SynEdit.TCustomSynEdit.ComputeScroll'),
    ('synedit-78',0x466D20,0x8B0210,'SynEdit.TCustomSynEdit.SetBlockBegin'),
    ('fast-synedit-126',0x466F14,0x8B0404,'SynEdit.TCustomSynEdit.SetBlockEnd'),
)
INPUTS=(
    HERE/'editor_input.py',SYSUTILS,*BUFFER_INPUTS,SOURCE/'SynEditKeyCmds.pas',SOURCE/'SynEditKbdHandler.pas',
    *(EXPERIMENTS/module/'proof.json' for module,_,_,_ in FROZEN),
)


def keyboard_bindings(compiled,native,mapped,idr,rows):
    images=compiled,native
    entries={a for addresses in idr.values() for a in addresses}
    for row in rows:
        a,b=row['va'],row['va']+row['size']
        require(idr[row['original_symbol']]=={a} and not any(a<x<b for x in entries),'Ambiguous SynEdit input owner')
    for scope,ca,va,label in FROZEN:
        path=EXPERIMENTS/scope/'proof.json'
        owner,=[r for r in read(path)['functions'] if r.get('va')==va and r['symbol'].casefold()==label.casefold()]
        size=owner['size']
        require(mapped[1,label.casefold()]=={ca} and v.sha(v.image_bytes(native,va,size))==owner['native_sha256']
                and shape(compiled,ca,size)==shape(native,va,size),'Different previously proved editor dependency')
        yield ca,va,dict(kind='Frozen exact native owner and current full compiled instruction layout',
                         symbol=label,proof=path.relative_to(v.D).as_posix())

    source=(SOURCE/'SynEditKbdHandler.pas').read_text(encoding='latin1')
    count=0x45F77C,0x8A8BA8
    item=0x45F78C,0x8A8BB8
    stem='syneditkbdhandler.tmethodlist.'
    require('function TMethodList.GetCount: integer;' in source and 'Result := fData.Count div 2;' in source
            and 'function TMethodList.GetItem(aIndex: integer): TMethod;' in source
            and 'Result.Data := fData[aIndex];' in source and 'Result.Code := fData[aIndex+1];' in source
            and mapped[1,stem+'getcount']=={count[0]} and mapped[1,stem+'getitem']=={item[0]},
            'Different Delphi method-list pair layout')
    exact(images,count,14,())
    exact(images,item,45,(named(mapped,idr,'Classes.TList.Get'),))
    h=named(mapped,idr,'System.@HandleFinally')
    t=named(mapped,idr,'System.@TryFinallyExit')
    for label,ca,va,size in (
        ('ExecuteKeyDown',0x45F364,0x8A8790,169),('ExecuteKeyUp',0x45F410,0x8A883C,169),
        ('ExecuteKeyPress',0x45F4BC,0x8A88E8,158),('ExecuteMouseUp',0x45F5F4,0x8A8A20,150),
    ):
        name='TSynEditKbdHandler.'+label
        require(re.search(r'procedure '+re.escape(name)+r'\s*\(',source,re.I) and mapped[1,'syneditkbdhandler.'+name.casefold()]=={ca},
                'Different SynEdit method-pointer callback signature')
        proof=exact(images,(ca,va),size,(count,item,h,t),finally_handlers=(h[1],))
        yield ca,va,dict(kind='Complete paired method-list dispatch with typed method-pointer results',
                         symbol=name,proof=proof)

    body=(SOURCE/'SynEdit.pas').read_text(encoding='latin1')
    owner=0x460E50,0x8AA358
    require('Source is TCustomSynEdit' in body and
            tuple(slot(pe,at) for pe,at in zip(images,owner))==tuple(v.s.class_identity(compiled,native,'TCustomSynEdit')),
            'Wrong owner for SynEdit drag type test')
    yield *owner,dict(kind='Paired SynEdit class RTTI and VMT instance extent')

    classes=CLASSES.read_text(encoding='latin1')
    shift=re.search(r'TShiftState = set of \(([^)]+)\);',classes)
    flags=re.search(r'TSynStateFlag = \(([^)]+)\);',body)
    require(shift and flags and 'Shift = [ssRight]' in body and
            'fStateFlags * [sfDblClicked, sfWaitForDragging] = [sfWaitForDragging]' in body,
            'Different Delphi Shift or SynEdit flags')
    for pair,members,enum in (
        ((0x4642E8,0x8AD814),('ssRight',),shift),
        ((0x4642EC,0x8AD818),('sfDblClicked','sfWaitForDragging'),flags),
        ((0x4642F0,0x8AD81C),('sfWaitForDragging',),flags),
    ):
        items=[kind.strip() for kind in enum.group(1).split(',')]
        mask=sum(1<<items.index(kind) for kind in members)
        require(all(v.image_bytes(pe,at,4)==mask.to_bytes(4,'little') and not has_relocation(pe,at,4)
                    for pe,at in zip(images,pair)), 'Different SynEdit mouse flag set')
        yield *pair,dict(kind='Source-owned Delphi ordinal mask',members=members,mask=mask)

    keys=(SOURCE/'SynEditKeyCmds.pas').read_text(encoding='latin1')
    table=0x477E44,0x8FB4BC
    require('Result := IntToIdent(Cmd, Ident, EditorCommandStrs);' in keys
            and 'TIdentMapEntry = record\n    Value: Integer;\n    Name: String;' in classes
            and mapped[2,'syneditkeycmds.editorcommandstrs']=={table[0]},'Different command name lookup declaration')
    contents=[]
    for i in range(101):
        names=[]
        ids=[]
        for pe,at in zip(images,table):
            record=at+8*i
            ids.append(v.s.ptr(pe,record))
            names.append(ansi_literal(pe,slot(pe,record+4)))
        require(ids[0]==ids[1] and names[0] and names[0]==names[1],'Different editor command id or text')
        contents.append([ids[0],names[0][8:-1].decode('ascii')])
    ident=0x45E488,0x8A78C4
    require(mapped[1,'syneditkeycmds.editorcommandtoident']=={ident[0]},'Different editor command lookup entry')
    exact(images,ident,13,(table,named(mapped,idr,'Classes.IntToIdent')))

    number=0x4088AC,0x40C758
    require('function IntToStr(Value: Integer): string;' in SYSUTILS.read_text(encoding='latin1')
            and number[0] in mapped[1,'sysutils.inttostr'] and number[1] in idr['sysutils.inttostr'],
            'Different Integer IntToStr overload')
    exact(images,number,29,(named(mapped,idr,'SysUtils.CvtInt'),named(mapped,idr,'System.@LStrFromPCharLen')))
    convert=0x45E498,0x8A78D4
    require('function EditorCommandToCodeString(Cmd: TSynEditorCommand): string;' in keys
            and mapped[1,'syneditkeycmds.editorcommandtocodestring']=={convert[0]},'Different command display overload')
    proof=exact(images,convert,36,(ident,number))
    yield *convert,dict(kind='Complete paired editor command display and 101 identical id/AnsiString entries',
                        table_sha256=v.sha(v.ENC(contents)),proof=proof)
