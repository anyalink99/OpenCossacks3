"""Bind SynEdit renderer and mouse callbacks to typed scope and original state."""
from pathlib import Path

from address_link import relocation_types
from call_bindings import import_thunks
from dispatch_owners import INPUTS as DISPATCH_INPUTS, dispatch_bindings
from runtime_slots import call, slot, storage
from string_filer import exact, named
from synedit_bindings import EXPERIMENTS, SOURCE, shape
from trial import read, require, v

HERE = Path(__file__).resolve().parent
FONTS = EXPERIMENTS/'synedit-font-and-highlighter-data-20261120/proof.json'
SCREEN = EXPERIMENTS/'tnt-stored-hint-20261119/proof.json'
CARET = EXPERIMENTS/'synedit-editing-20261115/proof.json'
DEPENDENCIES = (
    (FONTS,0x4570A8,0x8A07E0,'SynTextDrawer.GetFontsInfoManager'),
    (EXPERIMENTS/'synedit-78/proof.json',0x462010,0x8AB4EC,'SynEdit.TCustomSynEdit.PixelsToRowColumn'),
    (EXPERIMENTS/'fast-synedit-126/proof.json',0x471CDC,0x8BC0A8,'SynEdit.TCustomSynEdit.DisplayToBufferPos'),
    (EXPERIMENTS/'synedit-78/proof.json',0x46EBA8,0x8B9014,'SynEdit.TCustomSynEdit.IsPointInSelection'),
)
INPUTS = (HERE/'renderer_owners.py', FONTS, SCREEN, CARET, SOURCE/'SynEditTypes.pas', *DISPATCH_INPUTS,
          *dict.fromkeys(r[0] for r in DEPENDENCIES),
          *(SOURCE/(name+'.pas') for name in ('SynTextDrawer','SynEditMiscClasses','SynEditKbdHandler')))


def renderer_bindings(compiled,native,mapped,idr,rows):
    images=compiled,native
    roots=[r for r in rows if 'style' in r]
    yield from dispatch_bindings(compiled,native,mapped,idr,roots)
    for path,ca,va,symbol in DEPENDENCIES:
        row,=[r for r in read(path)['functions'] if (r['va'],r['symbol'])==(va,symbol)]
        size=row['size']
        require(mapped[1,symbol.casefold()]=={ca} and v.sha(v.image_bytes(native,va,size))==row['native_sha256']
                and shape(compiled,ca,size)==shape(native,va,size),'Different frozen renderer or mouse routine')
        yield ca,va,dict(kind='Frozen paired renderer dependency',symbol=symbol,extent=size,
                         proof=path.relative_to(v.D).as_posix())

    font=read(FONTS)
    manager=0x4570A8,0x8A07E0
    state=0x479BD4,0x905450
    primary,=[r for r in font['functions'] if r['symbol']=='SynTextDrawer.GetFontsInfoManager']
    require(mapped[2,'syntextdrawer.gfontsinfomanager']=={state[0]} and
            all(v.sha(v.image_bytes(pe,at,primary['size']))==primary[side+'_sha256']
                for pe,at,side in zip(images,manager,('compiled','native'))) and
            any((p['compiled_target'],p['native_target'])==state for p in primary['patches']),
            'Different previously verified font manager singleton')
    yield *state,dict(kind='Exact matching font singleton allocation and returned pointer',source=primary['va'])

    screen=0x4785A8,0x8FCD5C
    value,=mapped[2,'forms.screen']
    before,=[r for r in read(SCREEN)['functions'] if r['symbol']=='TntControls.TTntCustomHintWindow.Paint']
    require(tuple(slot(pe,at) for pe,at in zip(images,screen))==(value,0x900038) and
            any(p['native_target']==screen[1] and p['evidence']=='pinned_symbol_binding' for p in before['patches'])
            and v.sha(v.image_bytes(native,before['va'],before['size']))==before['native_sha256'],
            'Different previously verified screen state')
    yield *screen,dict(kind='Paired TScreen variable and native retained screen initializer',frozen_call=before['va'])

    resources=0x479BFC,0x905478
    cls=0x4162CC,0x422354
    make=named(mapped,idr,'System.TObject.Create')
    get=named(mapped,idr,'Classes.TList.Get')
    require(mapped[2,'syneditmiscclasses.internalresources']=={resources[0]} and
            'InternalResources := TList.Create;' in (SOURCE/'SynEditMiscClasses.pas').read_text(encoding='latin1')
            and tuple(slot(pe,cell) for pe,cell in zip(images,cls))==tuple(v.s.class_identity(compiled,native,'TList')),
            'Different internal image resource list class or declaration')
    for pe,at,cell,create,store in zip(images,resources,cls,make,(0x45B9C9,0x8A5079)):
        storage(pe,at)
        require(v.image_bytes(pe,store-12,3)==b'\x01\xa1'+bytes((cell&0xFF,)) and
                slot(pe,store-10)==cell and call(pe,store-6)==create and
                v.image_bytes(pe,store-1,1)==b'\xa3' and slot(pe,store)==at,
                'Different paired TList construction and bitmap-cache store')
    yield *resources,dict(kind='Matched writable bitmap list from typed TList constructor',
                          source='SynEditMiscClasses.InternalResources')

    find=0x45BA98,0x8A5148
    free_bitmap=0x45BAD4,0x8A5184
    drop_dc=0x45725C,0x8A0994
    unlock=0x4571E8,0x8A0920
    free_shared=0x45731C,0x8A0A54
    drop_stock=0x4575C0,0x8A0CF8
    cursor=0x45F68C,0x8A8AB8
    current={(r['compiled_va'],r['va']):r for r in rows}
    win_delete=0x4064A4,0x408544
    require(all(import_thunks(pe)(at)==(b'gdi32.dll',b'DeleteObject') for pe,at in zip(images,win_delete)),
            'Wrong retained GDI font-handle cleanup')
    handler=named(mapped,idr,'System.@HandleFinally')
    free=named(mapped,idr,'System.TObject.Free')
    for pair,dependencies in (
        (drop_dc,(win_delete,)),
        (unlock,(drop_dc,)),
        (free_shared,(named(mapped,idr,'Classes.TList.Remove'),free,named(mapped,idr,'System.@FreeMem'))),
        (drop_stock,(manager,unlock,free_shared)),
        (find,(resources,get)),
        (free_bitmap,(find,resources,get,free,named(mapped,idr,'Classes.TList.Delete'))),
        (cursor,((0x45F77C,0x8A8BA8),(0x45F78C,0x8A8BB8),handler)),
    ):
        row=current[pair]
        require(mapped[1,row['symbol'].casefold()]=={pair[0]},'Different renderer source symbol')
        proof=exact(images,pair,row['size'],dependencies,finally_handlers=(handler[1],) if pair==cursor else ())
        sites=[]
        for parent,item in current.items():
            if parent==pair:
                continue
            occurrences=[]
            for pe,at,target in zip(images,parent,pair):
                raw=v.image_bytes(pe,at,item['size'])
                occurrences.append([i.address-at for i in v.decode(raw,at) if i.mnemonic=='call' and i.size==5
                                    and raw[i.address-at]==0xE8 and call(pe,i.address)==target])
            if occurrences[0] and occurrences[0]==occurrences[1]:
                sites.append(dict(caller=item['symbol'],offsets=occurrences[0]))
        require(sites,'No independent scoped renderer call')
        yield *pair,dict(kind='Complete typed renderer callback with paired call evidence',
                         symbol=row['symbol'],calls=sites,proof=proof)


    pair = 0x457BC4,0x8A12FC
    parent = 0x46eff4,0x8b9460
    witness, = [r for r in read(CARET)['functions']
                if r['symbol']=='SynEdit.TCustomSynEdit.MoveCaretHorz' and r['va']==parent[1]]
    source = (SOURCE/'SynEditTypes.pas').read_text(encoding='latin1')
    require('function DisplayCoord(AColumn, ARow: Integer): TDisplayCoord;' in source
            and mapped[1,'synedittypes.displaycoord']=={pair[0]}
            and mapped[1,'synedit.tcustomsynedit.movecarethorz']=={parent[0]},
            'Different paired horizontal-display coordinate source')
    require(v.sha(v.image_bytes(native,parent[1],witness['size']))==witness['native_sha256']
            and shape(compiled,parent[0],witness['size'])==shape(native,parent[1],witness['size'])
            and tuple(call(pe,at+0xBC) for pe,at in zip(images,parent))==pair,
            'Different previously established horizontal caret terminal')
    yield *pair,dict(kind='Paired typed TDisplayCoord constructor in horizontal caret motion',
                     proof=exact(images,pair,6,()),caller=witness['symbol'])
