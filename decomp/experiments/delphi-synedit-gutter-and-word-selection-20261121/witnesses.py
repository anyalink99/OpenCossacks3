"""Pair editor paint and text methods with installed scope and exact Delphi ABI."""
from bisect import bisect_right
import json

from address_link import closed_cfg, address_fields
from runtime_slots import call, slot

ROOTS=(
    (0x8B9B28,'SynEdit.TCustomSynEdit.HighlighterAttrChanged',0x8B531C,89,'HighlighterAttrChanged'),
    (0x8B3478,'SynEdit.TCustomSynEdit.SetWordBlock',0x8B35D4,81,'SetWordBlock'),
)
CHILDREN=(
    (0x8ADA78,'SynEdit.DrawMark',0x8ADC18,1823,'DrawMark('),
    (0x8A33F8,'SynEditMiscProcs.SynDrawGradient',0x8ADC18,154,'SynDrawGradient(Canvas'),
    (0x8B32D0,'SynEdit.MultiByteScan',0x8B3478,232,'MultiByteScan'),
)


def recover(v, helper, batch, nested, exp, manifest, index, ledger, compiled, native, entries, text, idr, selection, known):
    require=helper.require
    prior=v.load('_paired_pascal_source_fields',exp/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
    extents=v.load('_verified_editor_finally_extents',exp/'delphi-vcl-drawing-and-window-finally-20261121/finally_extents.py')
    mapped,_=helper.symbols(entries)
    handler,=mapped[1,'system.@handlefinally']
    images=compiled,native
    accepted={q['va']:q for q in ledger['functions']}
    installed={q['va']:q for layer in [manifest['pascal'],*manifest['pascal_layers']] for q in layer['functions']}
    starts=sorted({at for options in idr.values() for at in options}|{int(va) for va in index['ranges']})
    dir=v.D/'recovered/pascal-synedit79/upstream'
    units=('SynEdit','SynEditMiscProcs')
    lines={u:helper.source_check.vcl.scene.line_table(text,compiled,u) for u in units}
    bounds={a:q for u in units for a,q in v.code_symbols(text,compiled,u,allow_methods=True).items()}
    sources={u:batch.source_index(dir/(u+'.pas')) for u in units}
    texts={u:(dir/(u+'.pas')).read_text(encoding='latin1').splitlines() for u in units}
    owners, bodies={},{}

    def at(label,seg=1):
        value,=mapped[seg,label.casefold()]
        return value

    def bind(ca,va,record):
        known[ca][va].append(record)

    def clause(label,ca,size):
        unit=label.split('.')[0]
        q=batch.source_owner(sources[unit],lines[unit],label.casefold(),ca,size)
        return q,'\n'.join(texts[unit][q['first_line']-1:q['end_line']-1])

    def exact(va,label,ca,allow_unlabelled=False):
        row=installed[va]
        size=row['size']
        require((row.get('map_symbol')==label or allow_unlabelled and not row.get('map_symbol'))
                and ca in mapped[1,label.casefold()] and accepted[va]['ranges']==[[va,va+size]]
                and row['baseline_sha256']==v.sha(v.image_bytes(native,va,size)),
                'Different installed Pascal ABI '+label)
        return prior.paired_fields(v,compiled,native,ca,va,size)

    def add(va,label,ca,record):
        tops=bounds[ca]['upper_bound'],starts[bisect_right(starts,va)]
        blobs=[]
        for pe,base,top,h in zip(images,(ca,va),tops,(handler,batch.FINALLY)):
            if va in (0x8ADC18,0x8B9B28):
                data,_=extents.bounded(pe,base,top,h)
            else:
                data,_=batch.graph(helper,pe,base,top,h,(),False,nested)
            blobs.append(data)
        require(len(blobs[0])==len(blobs[1]),'Different paired complete body extent')
        source,body=clause(label,ca,len(blobs[0]))
        fields=prior.paired_fields(v,compiled,native,ca,va,len(blobs[0]))
        evidence=dict(record,symbol=label,width=4,declaration=source['declaration'],lexical_parent=source['parent'])
        owners[va]=ca,evidence
        bodies[va]=ca,fields,body
        bind(ca,va,evidence)

    va=0x8ADC18
    label='SynEdit.TCustomSynEdit.PaintGutter'
    ca=at(label)
    cv,nv=v.s.class_identity(compiled,native,'TCustomSynEdit')
    meta=json.loads((v.D/'reference/delphi_metadata.json').read_bytes())
    require(meta['input_sha256']==v.sha(native.__data__), 'Different native VMT input')
    record,=(q for q in meta['classes'] if q['vmt']==nv and q['name']=='TCustomSynEdit')
    require(any(q['offset']==224 and q['address']==va for q in record['virtual_methods'])
            and slot(compiled,cv+224)==ca and slot(native,nv+224)==va,'Different PaintGutter VMT')
    add(va,label,ca,dict(kind='paired_synedit_gutter_slot',slot=224,receiver=(cv,nv)))

    for va,label,parent,offset,marker in (*ROOTS,*CHILDREN):
        if parent in bodies:
            pca,fields,body=bodies[parent]
        else:
            q=installed[parent]
            parent_label=q['map_symbol']
            pca=at(parent_label)
            fields=exact(parent,parent_label,pca)
            _,body=clause(parent_label,pca,q['size'])
        ca=at(label)
        a,b=fields[offset]
        require(marker in body and a.kind==b.kind=='relative_branch' and (a.target,b.target)==(ca,va)
                and all(call(img,at+offset-1)==target
                        for img,at,target in zip(images,(pca,parent),(ca,va))),
                'Different lexical or typed editor call for '+label)
        add(va,label,ca,dict(kind='paired_scoped_pascal_call',parent=parent,operand=offset))

    q=installed[0x8B16C0]
    ca=at(q['map_symbol'])
    f=exact(0x8B16C0,q['map_symbol'],ca)[618]
    bf=at('SynEditTypes.BufferCoord'),0x8A1304
    require(tuple(field.target for field in f)==bf,'Different installed BufferCoord call')
    bind(*bf,dict(kind='typed_editor_buffer_coordinate',symbol='SynEditTypes.BufferCoord',width=4,
                  parent=0x8B16C0,operand=618))

    for group in bodies.values():
        _,fields,_=group
        for a,b in fields.values():
            if not a.relative or b.target not in accepted or b.target not in installed:
                continue
            q=installed[b.target]
            label=q.get('map_symbol')
            if label and mapped[1,label.casefold()]=={a.target}:
                exact(b.target,label,a.target)
                bind(a.target,b.target,dict(kind='accepted_exact_editor_dependency',symbol=label,width=4,
                                            baseline_sha256=q['baseline_sha256']))
    label='SynEdit.TCustomSynEdit.GetFont'
    pair=at(label),0x8AC1C8
    exact(pair[1],label,pair[0],allow_unlabelled=True)
    bind(*pair,dict(kind='accepted_editor_font_getter',symbol=label,width=4))

    for cls,va,offset,marker in (
            ('TSynCustomHighlighter',0x8B9B28,22,'Sender is TSynCustomHighlighter'),
            ('TSynInternalImage',0x8ADA78,248,'fInternalImage := TSynInternalImage.Create'),
            ('Exception',0x8B32D0,142,"raise Exception.Create('GetStringTypeEx failed')")):
        _,fields,body=bodies[va]
        pair=tuple(f.target for f in fields[offset])
        vmts=tuple(slot(im,cell) for im,cell in zip(images,pair))
        chains=tuple(prior.class_chain(v,im,vmt) for im,vmt in zip(images,vmts))
        require(marker in body and chains[0]==chains[1] and chains[0][0][0]==cls
                and all(vmt-76==cell for vmt,cell in zip(vmts,pair)),
                'Different typed editor class '+cls)
        bind(*pair,dict(kind='paired_editor_class_self_pointer',symbol=cls,width=4,owner=va,operand=offset))

    module=at('SysInit.HInstance',2),0x8FD668
    _,fields,body=bodies[0x8ADA78]
    require('TSynInternalImage.Create( HINSTANCE,' in body
            and tuple(f.target for f in fields[241])==module,'Different internal image HInstance')
    bind(*module,dict(kind='retained_delphi_module_handle',symbol='SysInit.HInstance',width=4))

    name='imglist.tcustomimagelist.draw'
    first=tuple(f.target for f in fields[179])
    require(first[0] in mapped[1,name] and idr[name]=={first[1],0x47ECD4},'Different native Draw overloads')
    img_source=(v.D/'reference/delphi7/Source/Vcl/ImgList.pas').read_text(encoding='latin1')
    require('Draw(Canvas, X, Y, Index, DrawingStyle, ImageType, Enabled);' in img_source
            and 'BookmarkImages.Draw( Canvas, LeftMargin + aGutterOff,' in body,
            'Different Pascal Draw overload')
    args=prior.paired_fields(v,compiled,native,*first,34)
    require(args[25][0].target in mapped[1,name]-{first[0]} and args[25][1].target==0x47ECD4,
            'Different complete TCustomImageList.Draw forwarding body')
    bind(*first,dict(kind='four_argument_pascal_image_draw',symbol='ImgList.TCustomImageList.Draw',
                     width=4,forwarded_size=34,forwarded_target=0x47ECD4))

    _,fields,body=bodies[0x8A33F8]
    wd=(v.D/'reference/delphi7/Source/Rtl/Win/Windows.pas').read_text(encoding='latin1')
    for channel,va,offset in (('R',0x408FC4,77),('G',0x408FC8,105),('B',0x408FCC,133)):
        label='Get'+channel+'Value'
        ca=at('Windows.'+label)
        a,b=fields[offset]
        require(label+'(' in body and 'function '+label+'(rgb: DWORD): Byte;' in wd
                and (a.target,b.target)==(ca,va),'Different Pascal color component extractor')
        codes=[v.image_bytes(im,ad,4) for im,ad in zip(images,(ca,va))]
        require(codes[0]==codes[1], 'Different native RGB bytes')
        for image,base,code in zip(images,(ca,va),codes):
            decoder=v.decode(code,base)
            ret=next(i for i,q in enumerate(decoder) if q.mnemonic=='ret')
            ops=decoder[:ret+1]
            require([q.mnemonic for q in ops] in (['ret'],['mov','ret'],['shr','ret']),
                    'Unexpected RGB helper calling contract')
            f=address_fields(ops,base,image)
            require(not f,'Unexpected address in pure RGB helper')
            closed_cfg(ops,base,f)
        bind(ca,va,dict(kind='exact_rgb_byte_extractor',symbol='Windows.'+label,width=4,native=va))

    require({q['va'] for q in selection['candidates']}==set(owners),'Different editor painting package')
    return owners
