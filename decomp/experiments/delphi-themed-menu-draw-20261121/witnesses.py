"""Bind both local menu draw routines to their accepted lexical caller."""
from struct import pack

import capstone
from capstone.x86_const import X86_OP_MEM
from address_link import address_fields, relocation_types
from runtime_slots import call, slot


def recover(v,helper,batch,nested,exp,manifest,index,ledger,compiled,native,entries,text,idr,selection,known):
    require=helper.require
    mapped,_=helper.symbols(entries)
    old=v.load('_menu_paired_retained_fields',exp/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
    bounds=v.load('_menu_complete_d7_frames',exp/'delphi-vcl-drawing-and-window-finally-20261121/finally_extents.py')
    accepted={row['va']:row for row in ledger['functions']}
    installed={row['va']:row for layer in [manifest['pascal'],*manifest['pascal_layers']] for row in layer['functions']}
    images=compiled,native
    src=(v.D/'recovered/pascal-menu-themed-draw/Menus.pas').read_text(encoding='latin1')
    require(src.count('if ThemeServices.ThemesEnabled then')==2
            and 'procedure NormalDraw;' in src and 'procedure BiDiDraw;' in src,
            'Different editable menu drawing source')

    def find(label):
        at,=mapped[1,label.casefold()]
        return at

    def pair(a,b,**evidence):
        known[a][b].append(evidence)

    def same_installed(va,name):
        body=installed[va]
        size=body['size']
        ca=find(name)
        require(accepted[va]['ranges']==[[va,va+size]] and body['map_symbol'].casefold()==name.casefold()
                and body['baseline_sha256']==v.sha(v.image_bytes(native,va,size)),
                'Different accepted Pascal body '+name)
        fields=old.paired_fields(v,compiled,native,ca,va,size)
        return ca,size,fields

    parent=0x482ea4
    cam,size,fields=same_installed(parent,'Menus.TMenuItem.AdvancedDrawItem')
    require(idr['menus.tmenuitem.advanceddrawitem']=={parent},'Different native lexical parent name')
    owners={}
    bodies={}
    for candidate in selection['candidates']:
        va,label=candidate['va'],candidate['symbol']
        ca=find(label)
        hits=[off for off,(a,b) in fields.items() if a.relative and b.relative and (a.target,b.target)==(ca,va)]
        off,=hits
        require(all(call(pe,at+off-1)==callee for pe,at,callee in zip(images,(cam,parent),(ca,va)))
                and 'NormalDraw\n    else\n      BiDiDraw;' in src,
                'Different scoped direct call into '+label)
        basis=dict(kind='paired_accepted_lexical_caller',parent=parent,operand=off,symbol=label,width=4)
        pair(ca,va,**basis)
        owners[va]=ca,basis
        extent=candidate['end']-va
        cg=bounds.bounded(compiled,ca,ca+extent,find('System.@HandleFinally'))[1]
        ng=bounds.bounded(native,va,va+extent,batch.FINALLY)[1]

        def shape(graph,base):
            frames=[{k:val if k=='register' else val-base for k,val in row.items()} for row in graph['frames']]
            return (frames,[x-base for x in graph['fs_sites']],graph['instructions'])
        require(shape(cg,ca)==shape(ng,va),'Different paired finally and static link shape')
        bodies[va]=(ca,extent)

    # Both Draw overloads share a public name. The forwarding overload has
    # the shorter ABI and loads DrawingStyle and ImageType from Self.
    label='imglist.tcustomimagelist.draw'
    native_draw={0x47ecb0,0x47ecd4}
    require(idr[label]==native_draw and len(mapped[1,label])==2, 'Different ImageList overload set')
    short,long=sorted(mapped[1,label])
    require(long-short==0x24 and min(native_draw)+0x24==max(native_draw),'Different forwarding overload extent')
    src_img=(v.D/'reference/delphi7/Source/Vcl/ImgList.pas').read_text(encoding='latin1')
    require('Draw(Canvas, X, Y, Index, DrawingStyle, ImageType, Enabled);' in src_img
            and '  ADrawingStyle: TDrawingStyle; AImageType: TImageType; Enabled: Boolean);' in src_img
            and src.count('ImageList.Draw(')==2,'Different source overload signatures')
    paired=old.paired_fields(v,compiled,native,short,min(native_draw),0x24)
    forwards=[(off,x,y) for off,(x,y) in paired.items() if x.relative and (x.target,y.target)==(long,max(native_draw))]
    off,a,b=forwards[0]
    require(len(forwards)==1 and call(compiled,short+off-1)==long and call(native,min(native_draw)+off-1)==max(native_draw),
            'Different live forwarding call to the longer overload')
    pair(short,min(native_draw),kind='paired_imagelist_forwarding_overload',symbol=label,operand=off,width=4)

    ca,extent,_=same_installed(0x4325f0,'Graphics.TCanvas.Draw')
    pair(ca,0x4325f0,kind='exact_previously_installed_pascal',symbol='Graphics.TCanvas.Draw',size=extent,width=4)

    for ca,va,name in ((0x437f94,0x4805e4,'TPopupMenu'),(0x41b004,0x43087c,'TBitmap')):
        vmts=tuple(slot(pe,at) for pe,at in zip(images,(ca,va)))
        a,b=(old.class_chain(v,pe,at) for pe,at in zip(images,vmts))
        require(a==b and a[0][0]==name,'Different menu object class ABI')
        pair(ca,va,kind='paired_menu_class_cell',symbol=name,class_chain=a,width=4)

    require('Alignments: array[TPopupAlignment] of Word = (DT_LEFT, DT_RIGHT, DT_CENTER);' in src
            and 'EdgeStyle: array[Boolean] of Longint = (BDR_RAISEDINNER, BDR_SUNKENOUTER);' in src,
             'Different local typed input tables')
    operands=[]
    for va,(ca,size) in bodies.items():
        operands.append((v.decode(v.image_bytes(compiled,ca,size),ca),ca,
                         v.decode(v.image_bytes(native,va,size),va),va))
    for ctable,ntable,symbol,contents,item_size in (
         (0x44dbe4,0x8f3e30,'Menus.EdgeStyle','0400000002000000',4),
         (0x44dbdc,0x8f3e28,'Menus.Alignments','000002000100',2)):
        require(ctable in mapped[2,symbol.casefold()], 'Different local menu table MAP')
        sites=[]
        for pe,at,col in ((compiled,ctable,0),(native,ntable,1)):
            require(v.image_bytes(pe,at,len(bytes.fromhex(contents)))==bytes.fromhex(contents),
                    'Different typed menu table values')
            refs={r for r,t in relocation_types(pe).items() if t==3 and v.image_bytes(pe,r,4)==pack('<I',at)}
            found=set()
            for cb,ca,nb,va in operands:
                code,base=(cb,ca) if col==0 else (nb,va)
                fields=address_fields(code,base,pe)
                local=[f for f in fields if f.kind=='image_memory' and f.target==at]
                field,=local
                mem_ins=next(q for q in code if q.address<=base+field.offset<q.address+q.size)
                require(any(op.type==X86_OP_MEM and op.mem.index and op.mem.scale==item_size and op.size==item_size
                            and op.access&capstone.CS_AC_READ and not op.access&capstone.CS_AC_WRITE
                            for op in mem_ins.operands),'Different menu table access role')
                found.add(base+field.offset)
            require(refs==found,'Different menu table xrefs')
            sites.append(sorted(refs))
        pair(ctable,ntable,kind='paired_source_scoped_menu_lookup',symbol=symbol,item_size=item_size,
             width=len(bytes.fromhex(contents)),uses=sites)
    return owners
