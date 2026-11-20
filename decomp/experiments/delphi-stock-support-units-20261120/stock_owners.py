"""Check stock-source identity and supported retained Delphi class cells."""
from pathlib import Path

from address_link import address_fields, relocation_types
from call_bindings import import_thunks
from trial import read, require, v

HERE = Path(__file__).resolve().parent
COPIES = {'Contnrs.pas','SyncObjs.pas','Registry.pas','Clipbrd.pas','ToolWin.pas',
          'BUTTONS.RES','CONTROLS.RES','EXTDLGS.RES'}
INPUTS = (HERE/'stock_owners.py', Path(v.scene.__file__),
          v.D/'reference/delphi7/Source/Rtl/Common/Contnrs.pas',
          v.D/'reference/delphi7/Source/Rtl/Common/SyncObjs.pas',
          v.D/'reference/delphi7/Source/Rtl/Common/Registry.pas',
          v.D/'reference/delphi7/Source/Vcl/Clipbrd.pas',
          v.D/'reference/delphi7/Source/Vcl/ToolWin.pas',
          *(v.D/'recovered/pascal-vcl-142'/name for name in ('BUTTONS.RES','CONTROLS.RES','EXTDLGS.RES')))


def verify_origin(carrier):
    records=read(carrier/'upstream.json')['sources']
    require(set(records)==COPIES,'Different direct-source stock units or resources selected')
    allowed={p.relative_to(v.D).as_posix() for p in INPUTS[2:]}
    for name,row in records.items():
        require(row['reference'] in allowed and Path(row['reference']).name==name,
                'Different Delphi snapshot source path')
        code=(carrier/name).read_bytes()
        require(code==(v.D/row['reference']).read_bytes() and v.sha(code)==row['sha256'],
                'Different direct Delphi source or resource bytes')


def stock_bindings(compiled,native,mapped,idr,rows,map_text,pairs):
    yield from list_and_clipboard_bindings(compiled,native,mapped,idr,rows,map_text,pairs)
    seen=set()
    relocs=relocation_types(compiled),relocation_types(native)
    for row in rows:
        ca,va,size=row['compiled_va'],row['va'],row['size']
        fields=[]
        for pe,at in ((compiled,ca),(native,va)):
            code=v.image_bytes(pe,at,size)
            fields.append(address_fields(v.decode(code,at),at,pe))
        for left,right in zip(*fields):
            pair=left.target,right.target
            if left.relative or right.relative or pair in seen or any(
                    reloc.get(target)!=3 for reloc,target in zip(relocs,pair)):
                continue
            seen.add(pair)
            witness=v.scene.class_cell(compiled,pair[0],native,pair[1])
            if witness and witness['compiled_class']['name']==witness['native_class']['name'] and (
                    witness['compiled_class']['instance_size']==witness['native_class']['instance_size']):
                yield *pair,dict(kind='Paired Delphi relocated class cell and matching RTTI',proof=witness)


NOTIFY = v.D/'experiments/vcl-notification-callers-20261119/definitions.py'
NOTIFY_PROOF = v.D/'experiments/action-family-20261118/proof.json'
INPUTS = (*INPUTS, NOTIFY, NOTIFY_PROOF)


def direct(pe,at):
    raw=v.image_bytes(pe,at,5)
    require(raw[0]==0xE8,'Expected a paired direct Delphi call')
    return at+5+int.from_bytes(raw[1:],'little',signed=True)


def pointer(pe,at):
    require(relocation_types(pe).get(at)==3,'Expected a relocated Delphi operand')
    return v.s.ptr(pe,at)


def list_and_clipboard_bindings(compiled,native,mapped,idr,rows,map_text,pairs):
    images=compiled,native
    notification=v.load('_stock_component_notify',NOTIFY).notification
    yield notification(compiled,native,mapped,idr,map_text,pairs)
    notify,=[r for r in rows if r['symbol']=='Contnrs.TComponentList.Notify']
    handler,=[r for r in rows if r['symbol']=='Contnrs.TComponentList.HandleFreeNotify']
    event=handler['compiled_va'],handler['va']
    require(mapped[1,'contnrs.tcomponentlist.handlefreenotify']=={event[0]}
            and mapped[1,'contnrs.tcomponentlist.notify']=={notify['compiled_va']},
            'Different typed component callback entry')
    for pe,at,target in zip(images,(notify['compiled_va'],notify['va']),event):
        raw=v.image_bytes(pe,at,notify['size'])
        fields=address_fields(v.decode(raw,at),at,pe)
        hits=[f for f in fields if f.target==target and not f.relative and f.kind=='image_immediate']
        require(len(hits)==1 and relocation_types(pe).get(at+hits[0].offset)==3,
                'Different generated TComponentList OnFreeNotify method reference')
    yield *event,dict(kind='Paired relocated component OnFreeNotify Code pointer')

    kind=0x453A7C,0x8FFF74
    clip=(v.D/'reference/delphi7/Source/Vcl/Clipbrd.pas').read_text(encoding='latin1')
    require(mapped[2,'clipbrd.cf_picture']=={kind[0]}
            and "CF_PICTURE := RegisterClipboardFormat('Delphi Picture');" in clip,
            'Different Delphi clipboard picture source')
    registered_names = b'Delphi Picture\0', b'Unicorn Picture\0'
    for pe,at,ref,name in zip(images,kind,(0x4281D1,0x4468D5),registered_names):
        require(v.image_bytes(pe,ref-2,2)==b'\x66\xa3' and pointer(pe,ref)==at and
                v.image_bytes(pe,ref-12,1)==b'\x68' and
                v.image_bytes(pe,pointer(pe,ref-11),len(name))==name and
                import_thunks(pe)(direct(pe,ref-7))==(b'user32.dll',b'RegisterClipboardFormatA'),
                'Different Word-valued registered clipboard picture identifier')
    yield *kind,dict(kind='Paired registered picture clipboard Word from unit initialization',
                    native_registration_retained=True)

    by_symbol={r['symbol']:r for r in rows}
    for r in rows:
        name=r.get('owner_from_callers')
        if not name:
            continue
        caller=by_symbol[name]
        a,b=r['compiled_va'],r['va']
        roots=caller['compiled_va'],caller['va']
        label=r['symbol'].rpartition('.')[2]
        key='classes.tlist.'+label.casefold()
        dependency=(next(iter(mapped[1,key])), next(iter(idr[key])))
        require(mapped[1,key]=={dependency[0]} and idr[key]=={dependency[1]}
                and mapped[1,r['symbol'].casefold()]=={a}
                and tuple(direct(pe,at+(10 if label=='Extract' else 0))
                          for pe,at in zip(images,roots))==(a,b),
                'Different typed component list call or TList dependency')
        l,rbytes=[v.image_bytes(pe,at,r['size']) for pe,at in zip(images,(a,b))]
        v.prove_body(l,a,compiled,rbytes,b,native,dict((dependency,)))
        yield a,b,dict(kind='Complete paired TObjectList wrapper with verified derived caller',
                       symbol=r['symbol'],caller=name,delegate=key)
