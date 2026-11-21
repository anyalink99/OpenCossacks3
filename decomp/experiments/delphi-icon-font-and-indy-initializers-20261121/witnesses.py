"""Independently bind the retained graphics and Indy data and paired font slots."""
import json

from address_link import relocation_types
from runtime_slots import call, slot

NAMES = {
    0x433A8C: 'Graphics.ReadIcon',
    0x5B0B30: 'IdGlobal.FetchCaseInsensitive',
    0x4D30F4: 'jpeg.TJPEGImage.Create',
    0x8A0BC0: 'SynTextDrawer.TheFontStock.Create',
    0x8A0EA8: 'SynTextDrawer.TheTextDrawer.Create',
    0x8BCFB0: 'SynEdit.TSynEditMark.SetImage',
}


def recover(v, helper, batch, nested, exp, manifest, index, ledger, compiled, native, entries, text, idr, selection, known):
    require = helper.require
    prior = v.load('_delphi_paired_exact_body', exp/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
    mapped, _ = helper.symbols(entries)
    relocations = relocation_types(compiled), relocation_types(native)
    images = compiled,native
    metadata = json.loads((v.D/'reference/delphi_metadata.json').read_bytes())
    require(metadata['input_sha256']==v.sha(native.__data__), 'Different checked image for VMT inventory')
    installed={r['va']:r for l in [manifest['pascal'],*manifest['pascal_layers']] for r in l['functions']}
    accepted={r['va']:r for r in ledger['functions']}
    result = {}

    def at(symbol, segment=1):
        value, = mapped[segment,symbol.casefold()]
        return value

    def bind(a,b,row):
        known[a][b].append(row)

    for row in selection['candidates']:
        va,cls=row['va'],row['class_name']
        label=NAMES[va]
        ca=at(label)
        if cls:
            cv,nv=v.s.class_identity(compiled,native,cls)
            info,=(r for r in metadata['classes'] if r['name']==cls and r['vmt']==nv)
            offset,=(r['offset'] for r in info['virtual_methods'] if r['address']==va)
            require(slot(compiled,cv+offset)==ca and slot(native,nv+offset)==va
                    and v.s.ptr(native,nv-40)==info['size'], 'Different paired receiver or ownership slot')
            owner=dict(kind='paired_class_slots',symbol=label,compiled_vmt=cv,native_vmt=nv,
                       virtual_slot=offset,receiver_size=info['size'],width=4)
        else:
            require(idr[label.casefold()]=={va},'Different named native MAP owner')
            owner=dict(kind='unique_native_and_fresh_map_symbol',symbol=label,width=4)
        result[va]=ca,owner
        bind(ca,va,owner)

    if 0x433A8C in result:
        pair=at('SysInit.HInstance',2),0x8FD668
        for image,cell in zip(images,pair):
            section=image.get_section_by_rva(cell-image.OPTIONAL_HEADER.ImageBase)
            require(section.Name.rstrip(b'\0')==b'BSS' and section.Characteristics & 0x80000000,
                    'Different retained module handle storage')
        src=(v.D/'recovered/pascal-vcl-142/Graphics.pas').read_text(encoding='latin1')
        ca,va=result[0x433A8C][0],0x433A8C
        require('Icon := CreateIcon(HInstance, IconSize.X, IconSize.Y,' in src
                and all(slot(image,base+639)==cell for image,base,cell in zip(images,(ca,va),pair)),
                'Different CreateIcon module handle argument')
        bind(*pair,dict(kind='retained_vcl_module_handle',symbol='SysInit.HInstance',width=4))

    if 0x8A0EA8 in result:
        pair=at('SynTextDrawer.TheFontStock.Create'),0x8A0BC0
        cv,nv=v.s.class_identity(compiled,native,'TheFontStock')
        cls_cells = cv-76,nv-76
        text_drawer=(result[0x8A0EA8][0],0x8A0EA8)
        src=(v.D/'recovered/pascal-synedit79/upstream/SynTextDrawer.pas').read_text(encoding='latin1')
        require('FFontStock := TheFontStock.Create(BaseFont);' in src
                and all(slot(im,root+43)==ptr and call(im,root+47)==target
                        for im,root,ptr,target in zip(images,text_drawer,cls_cells,pair))
                and slot(compiled,cls_cells[0])==cv and slot(native,cls_cells[1])==nv,
                'Different font stock class allocation')
        bind(*cls_cells,dict(kind='paired_font_stock_class_header',symbol='TheFontStock',
                             compiled_vmt=cv,native_vmt=nv,width=4))

    if 0x4D30F4 in result:
        cbase,nbase=at('jpeg.JPEGDefaults',2),0x8F4E24
        ca=at('jpeg.InitDefaults')
        va=0x4D43CC
        record=installed[va]
        size=record['size']
        require(idr['jpeg.initdefaults']=={va} and record['map_symbol']=='jpeg.InitDefaults'
                and accepted[va]['ranges']==[[va,va+size]]
                and record['baseline_sha256']==v.sha(v.image_bytes(native,va,size)),
                'Different installed JPEG defaults initializer')
        fields=prior.paired_fields(v,compiled,native,ca,va,size)
        require({i for i,(a,b) in fields.items() if (a.target,b.target)==(cbase+3,nbase+3)
                 and a.read_width==b.read_width==1}=={39,48}, 'Different JPEG default pixel format writes')
        src=(v.D/'recovered/pascal-fast-script-98aa/jpeg.pas').read_text(encoding='latin1')
        require(all(word in src for word in ('JPEGDefaults: TJPEGDefaults = (',
                                            'JPEGDefaults.PixelFormat := jf8Bit',
                                            'JPEGDefaults.PixelFormat := jf24Bit;',
                                            'FPerformance := JPEGDefaults.Performance;'))
                and all(v.image_bytes(im,ptr,8)==bytes.fromhex('5a00000000000001')
                        for im,ptr in zip(images,(cbase,nbase))),
                'Different typed JPEG defaults record')
        bind(cbase,nbase,dict(kind='typed_jpeg_default_settings',symbol='jpeg.JPEGDefaults',
                             width=8,size=8,native_initializer=va,pixel_format_offset=3))

    if 0x5B0B30 in result:
        pair=at('IdGlobal.IndyPos',2),0x8F78A8
        initializer=at('IdGlobal.IdGlobal'),0x5B0D8C
        sb=at('IdGlobal.SBPos'),0x5B0CC8
        ansi=at('SysUtils.AnsiPos'),0x411B90
        rtl=at('System.@LStrPos'),0x405A04
        set_equal=at('System.@SetEq'),0x403F68
        init_lead=at('SysUtils.InitLeadBytes'),0x411E9C
        lead_set=at('SysUtils.LeadBytes',2),0x8F2838
        require(idr['system.@seteq']=={set_equal[1]} and idr['sysutils.initleadbytes']=={init_lead[1]},
                'Different Delphi set comparison and lead byte initializer')
        require(idr['idglobal.initialization']=={initializer[1]} and idr['sysutils.ansipos']=={ansi[1]}
                and idr['system.@lstrpos']=={rtl[1]}, 'Different IdGlobal initialization or string routines')
        ids=v.D/'recovered/pascal-network-indy-20261115/IdGlobal.pas'
        ss=ids.read_text(encoding='latin1')
        require(all(x in ss for x in ('TPosProc = function(const Substr, S: string): Integer;',
                                      'if LeadBytes = [] then begin','IndyPos := SBPos;', 'IndyPos := AnsiPos;')),
                'Different modeled Delphi function pointer type and source assignments')
        for image,init,cell,s,a,impl,rel,compare,leadinit,lead in zip(
                images,initializer,pair,sb,ansi,rtl,relocations,set_equal,init_lead,lead_set):
            mask=v.image_bytes(image,init+0x42,19)
            require(mask[:1]==b'\xa1' and mask[5]==0xba and mask[10:13]==b'\xb1\x20\xe8'
                    and mask[17:19]==b'\x75\x0c' and call(image,init+0x4e)==compare
                    and slot(image,slot(image,init+0x43))==slot(image,leadinit+61)==lead
                    and v.image_bytes(image,slot(image,init+0x48),32)==bytes(32),
                    'Different Indy single-byte locale comparison')
            require(v.image_bytes(image,init+0x55,2)==b'\xc7\x05'
                    and slot(image,init+0x57)==cell and slot(image,init+0x5b)==s
                    and v.image_bytes(image,init+0x5f,3)==b'\xeb\x0a\xb8'
                    and slot(image,init+0x62)==a and v.image_bytes(image,init+0x66,1)==b'\xa3'
                    and slot(image,init+0x67)==cell and call(image,s)==impl
                    and v.image_bytes(image,s+5,1)==b'\xc3'
                    and v.image_bytes(image,cell,4)==bytes(4) and cell not in rel,
                    'Different typed TPosProc initializer or short comparison ABI')
        bind(*pair,dict(kind='initialized_indy_string_position_proc',symbol='IdGlobal.IndyPos',
                        width=4,initializer=initializer,short_compare=sb,locale_compare=ansi))

    return result
