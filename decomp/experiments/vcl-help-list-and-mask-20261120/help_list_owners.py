"""Prove viewer collection ABI and typed toolbar, action and locale operands."""
from pathlib import Path

from address_link import relocation_types
from dispatch_tables import TABLE_INPUTS, verify_dispatch
from trial import read, require, v

HERE = Path(__file__).resolve().parent
SOURCE = v.D/'recovered/pascal-fast-vcl-129'
LOCALE = v.D/'experiments/fast-sysutils-138/proof.json'
INPUTS = (HERE/'help_list_owners.py', LOCALE, *TABLE_INPUTS,
          *(SOURCE/f'{name}.pas' for name in ('HelpIntfs','ToolWin','ListActns','MaskUtils')))


def direct(pe,at):
    raw=v.image_bytes(pe,at,5)
    require(raw[:1]==b'\xe8','Expected a direct Delphi call')
    return at+5+int.from_bytes(raw[1:],'little',signed=True)


def slot(pe,at):
    require(relocation_types(pe).get(at)==3,'Expected relocated Delphi address')
    return v.s.ptr(pe,at)


def exact(images,roots,size,pairs):
    compiled,native=images
    code,raw=[v.image_bytes(pe,at,size) for pe,at in zip(images,roots)]
    v.prove_body(code,roots[0],compiled,raw,roots[1],native,dict(pairs))
    return dict(size=size,compiled_sha256=v.sha(code),native_sha256=v.sha(raw))


def help_list_bindings(compiled,native,mapped,idr,rows):
    images=compiled,native
    yield from verify_dispatch(compiled,native,mapped,[r for r in rows if 'style' in r])
    setter=0x42531C,0x43B638
    item=0x41B468,0x43A68C
    help_src=(SOURCE/'HelpIntfs.pas').read_text(encoding='latin1')
    destructor,=[r for r in rows if r['symbol']=='HelpIntfs.THelpManager.Destroy']
    require('procedure THelpManager.UnloadAllViewers;' in help_src and
            mapped[1,'helpintfs.thelpmanager.unloadallviewers']=={setter[0]}
            and mapped[1,'contnrs.tobjectlist.getitem']=={item[0]}
            and idr['contnrs.tobjectlist.getitem']=={item[1]},
            'Different Delphi help manager viewer or object-list declaration')
    lists=(next(iter(mapped[1,'classes.tlist.get'])),next(iter(idr['classes.tlist.get'])))
    require(mapped[1,'classes.tlist.get']=={lists[0]} and idr['classes.tlist.get']=={lists[1]},
            'Ambiguous Delphi list item lookup')
    yield *item,dict(kind='Complete typed TObjectList to TList item ABI',proof=exact(images,item,18,(lists,)))
    for pe,at,size,target in zip(images,(destructor['compiled_va'],destructor['va']),[destructor['size']]*2,setter):
        raw=v.image_bytes(pe,at,size)
        require(sum(i.mnemonic=='call' and i.size==5 and direct(pe,i.address)==target
                    for i in v.decode(raw,at))==1,'Paired destructor uses a different help-viewer cleanup')
    yield *setter,dict(kind='Complete viewer cleanup reached through paired destructor slot',
                       proof=exact(images,setter,63,(item,)))

    empty=0x426FA0,0x43D790
    tool=(SOURCE/'ToolWin.pas').read_text(encoding='latin1')
    require('if FEdgeBorders <> [] then RecreateWnd;' in tool and
            all(v.image_bytes(pe,at,4)==bytes(4) and all(at+off not in relocation_types(pe) for off in range(4))
                for pe,at in zip(images,empty)),'Different toolbar empty edge-border set')
    yield *empty,dict(kind='Paired zero-initialized four-byte edge-border set')

    cell=0x42AD20,0x44A790
    cls='TListControlItem'
    require('Result := TListControlItem;' in (SOURCE/'ListActns.pas').read_text(encoding='latin1') and
            tuple(slot(pe,at) for pe,at in zip(images,cell))==tuple(v.s.class_identity(compiled,native,cls)),
            'Different typed list-item factory VMT')
    yield *cell,dict(kind='Paired TListControlItem factory class',class_name=cls)

    mask=(SOURCE/'MaskUtils.pas').read_text(encoding='latin1')
    for label,pair,selector,fallback in (
        ('TimeSeparator',(0x458E58,0x8FBA54),0x1E,':'),
        ('DateSeparator',(0x458F04,0x8FBE48),0x1D,'/'),
    ):
        key='SysUtils.'+label
        previous,=[r for r in read(LOCALE)['native_boundaries'] if r.get('symbol')==key]
        ca,=mapped[2,key.casefold()]
        va=previous['native_va']
        require(f'Result := {label};' in mask and previous['type']=='Char' and previous['size']==1
                and tuple(slot(pe,at) for pe,at in zip(images,pair))==(ca,va),
                'Different initialized mask separator reference')
        writer=previous['native_writer']
        require(v.image_bytes(native,writer,1)==b'\xa2' and slot(native,writer+1)==va
                and v.image_bytes(native,writer-14,2)==bytes((0xB1,ord(fallback)))
                and v.image_bytes(native,writer-12,5)==b'\xba'+selector.to_bytes(4,'little')
                and direct(native,writer-5)==0x410630,
                'Different native mask separator producer or locale selector')
        yield *pair,dict(kind='Paired one-byte separator with verified GetLocaleChar writer',
                         symbol=key,selector=selector,native_writer=writer)
    row,=[r for r in rows if r['symbol']=='MaskUtils.MaskIntlLiteralToChar']
    yield row['compiled_va'],row['va'],dict(kind='Unique Delphi mask source and paired typed separators',
                                           symbol=row['symbol'])
