"""Tie Classes string-list methods and filer calls to their native type and ABI owners."""
from pathlib import Path

from address_link import has_relocation
from trial import digest, read, require, v
from error_maps import INPUTS as ERROR_INPUTS, load_resource_body
from runtime_slots import SYSTEM, call, slot

SOURCE = v.D/'recovered/pascal-fast-rtl-123/Classes.pas'
UPSTREAM = SOURCE.parent/'upstream.json'
INPUTS = Path(__file__).resolve(), SOURCE, UPSTREAM, *ERROR_INPUTS


def named(mapped,idr,name):
    key=name.casefold()
    ca,=mapped[1,key]
    va,=idr[key]
    return ca,va


def exact(images,roots,size,pairs,finally_handlers=()):
    left,right=[v.image_bytes(pe,start,size) for pe,start in zip(images,roots)]
    c,n=images
    v.prove_body(left,roots[0],c,right,roots[1],n,dict(pairs),finally_handlers=finally_handlers)
    return dict(size=size,compiled_sha256=v.sha(left),native_sha256=v.sha(right))


def classes_bindings(compiled,native,mapped,idr,rows):
    images=compiled,native
    source=SOURCE.read_text(encoding='latin1')
    runtime=SYSTEM.read_text(encoding='latin1')
    require(digest(SOURCE)==read(UPSTREAM)['sources'][SOURCE.name]['sha256'], 'Different pinned Classes source')
    entries={at for values in idr.values() for at in values}
    for row in rows:
        start,end=row['va'],row['va']+row['size']
        require(idr[row['original_symbol']]=={start} and not any(start<a<end for a in entries),
                'Ambiguous Classes native body')

    mod = mapped[2,'sysinit.hinstance'], {0x8FD668}
    from address_link import resource_string_identity
    for symbol,ca,va,text in (
        ('SDuplicateString',0x423534,0x8FBEF8,'String list does not allow duplicates'),
        ('SListIndexError',0x42367C,0x8FC920,'List index out of bounds (%d)'),
        ('SSortedListError',0x423594,0x8FC1DC,'Operation not allowed on sorted list'),
        ('SInvalidImage',0x4235A4,0x8FC248,'Invalid stream format'),
    ):
        require('@'+symbol in source,'Missing typed Classes resource use')
        for pe,at,allowed in zip(images,(ca,va),mod):
            record=resource_string_identity(pe,slot(pe,at))
            require(record and allowed=={record[0]} and record[1]=={0:text},'Different Classes error resource')
        yield ca,va,dict(kind='Paired string-list or filer resource and module',symbol=symbol,text=text)

    error=0x41A328,0x426508
    string_error=0x41A2F0,0x4264D0
    require('procedure TStrings.Error(Msg: PResStringRec; Data: Integer);' in source
            and 'procedure TStrings.Error(const Msg: string; Data: Integer);' in source
            and set((error[0],string_error[0]))==mapped[1,'classes.tstrings.error']
            and set((error[1],string_error[1]))==idr['classes.tstrings.error'],
            'Different overloaded TStrings error declarations or owners')
    loader=load_resource_body(compiled,native,mapped,idr)
    h=named(mapped,idr,'System.@HandleFinally')
    proof=exact(images,error,85,(
        loader,string_error,h,named(mapped,idr,'System.@LStrClr'),
    ),finally_handlers=(h[1],))
    yield *error,dict(kind='Complete PResStringRec overload and managed error text ABI',proof=proof)

    require('  TStringItem = record\n    FString: string;\n    FObject: TObject;' in source
            and 'procedure _FinalizeArray(p: Pointer; typeInfo: Pointer; elemCount: Cardinal);' in runtime,
            'Different Delphi string list element or finalizer ABI')
    metadata=0x4169E8,0x4229B4
    for pe,cell in zip(images,metadata):
        at=slot(pe,cell)
        raw=v.image_bytes(pe,at,29)
        require(raw[:21]==bytes.fromhex('0e0b54537472696e674974656d0800000001000000') and
                raw[25:29]==bytes(4) and v.image_bytes(pe,slot(pe,slot(pe,at+21)),8)==b'\x0a\x06String',
                'Different TStringItem record or managed AnsiString field')
    yield *metadata,dict(kind='Pascal TStringItem RTTI with one AnsiString at offset zero',width=8,managed_fields=1)

    finalize=0x404704,0x406270
    require(mapped[1,'system.@finalizearray']=={finalize[0]},'Wrong Delphi array finalizer MAP entry')
    finalizer_dependencies=tuple(named(mapped,idr,'System.'+name) for name in (
        '@LStrClr','@LStrArrayClr','@WStrClr','@WStrArrayClr','@VarClr',
        '@FinalizeRecord','@IntfClear','@DynArrayClear','Error',
    ))
    proof=exact(images,finalize,234,finalizer_dependencies)
    yield *finalize,dict(kind='Complete paired Delphi array finalizer with typed managed-record dispatch',proof=proof)

    class_cell=0x416C0C,0x422C0C
    require(tuple(slot(pe,at) for pe,at in zip(images,class_cell))==
            tuple(v.s.class_identity(compiled,native,'TFileStream')), 'Different TFileStream class')
    yield *class_cell,dict(kind='Matched relocated TFileStream VMT and RTTI')

    ctor=0x41B6CC,0x42817C
    with_rights=0x41B710,0x4281C0
    require('constructor TFileStream.Create(const FileName: string; Mode: Word);' in source and
            'create(filename, mode, 0);' in source.casefold(), 'Different TFileStream constructor overload')
    require(all({a,b}==names for a,b,names in zip(ctor,with_rights,
            (mapped[1,'classes.tfilestream.create'],idr['classes.tfilestream.create']))),
            'Different TFileStream constructor MAP ownership')
    dependencies=(with_rights,named(mapped,idr,'System.@ClassCreate'),named(mapped,idr,'System.@AfterConstruction'))
    proof=exact(images,ctor,66,dependencies)
    yield *ctor,dict(kind='Complete paired TFileStream Mode Word constructor ABI',proof=proof)

    property_name=0x41A228,0x426408
    require("Filer.DefineProperty('Strings', ReadData, WriteData, DoWrite);" in source, 'Different Delphi Strings property declaration')
    require(all(v.image_bytes(pe,at,8)==b'Strings\0' and not has_relocation(pe,at,8)
                for pe,at in zip(images,property_name)), 'Different filer property name')
    yield *property_name,dict(kind='Exact Strings zero-terminated property name')
    for name in ('ReadData','WriteData'):
        yield *named(mapped,idr,'Classes.TStrings.'+name),dict(kind='Paired named Delphi filer property callback',symbol=name)

    tag=0x423470,0x8F31B8
    require("FilerSignature: array[1..4] of Char = 'TPF0';" in source and mapped[2,'classes.filersignature']=={tag[0]}
            and all(v.image_bytes(pe,at,4)==b'TPF0' and not has_relocation(pe,at,4)
                    for pe,at in zip(images,tag)), 'Different Delphi filer signature')
    yield *tag,dict(kind='Identical four-byte Delphi component stream signature',text='TPF0')

    destroying=0x421764,0x42E660
    before=named(mapped,idr,'Classes.TComponent.BeforeDestruction')
    require('procedure TComponent.Destroying;' in source and 'csDestroying' in source
            and mapped[1,'classes.tcomponent.destroying']=={destroying[0]} and
            tuple(call(pe,at+6) for pe,at in zip(images,before))==destroying,
            'Different component child-destruction owner')
    proof=exact(images,destroying,57,(named(mapped,idr,'Classes.TList.Get'),))
    yield *destroying,dict(kind='Complete recursive destruction flag handler and paired caller',proof=proof)

    write=0x41F5D4,0x42C238
    require('procedure TWriter.WriteInteger(Value: Longint);' in source and all(
        at in candidates for at,candidates in zip(write,(mapped[1,'classes.twriter.writeinteger'],
                                                        idr['classes.twriter.writeinteger']))),
            'Different Longint filer integer overload')
    proof=exact(images,write,114,(
        named(mapped,idr,'Classes.TWriter.Write'),named(mapped,idr,'Classes.TWriter.WriteValue'),
    ))
    yield *write,dict(kind='Complete Longint serialization overload with signed one-, two- and four-byte paths',proof=proof)
