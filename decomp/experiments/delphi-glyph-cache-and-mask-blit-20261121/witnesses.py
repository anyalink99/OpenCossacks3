"""Bind the initialized Win32 platform, glyph cache and actual Pascal overloads."""
from runtime_slots import call, slot


def recover(v, helper, batch, nested, exp, manifest, index, ledger, compiled, native, entries, text, idr, selection, known):
    require=helper.require
    prior=v.load('_paired_source_operand_graph',exp/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
    mapped,_=helper.symbols(entries)
    images=compiled,native
    ledger_rows={q['va']:q for q in ledger['functions']}
    installed={q['va']:q for layer in [manifest['pascal'],*manifest['pascal_layers']] for q in layer['functions']}

    def at(label,segment=1):
        operand,=mapped[segment,label.casefold()]
        return operand

    def bind(a,b,record):
        known[a][b].append(record)

    def exact(va,label,ca):
        record=installed[va]
        size=record['size']
        require(record['map_symbol']==label and ca in mapped[1,label.casefold()]
                and ledger_rows[va]['ranges']==[[va,va+size]]
                and record['baseline_sha256']==v.sha(v.image_bytes(native,va,size)),
                'Different accepted Delphi body '+label)
        return prior.paired_fields(v,compiled,native,ca,va,size)

    result={}
    for case in selection['candidates']:
        va,label=case['va'],case['symbol']
        ca=at(label)
        require(idr[label.casefold()]=={va},'Different declared native owner')
        evidence=dict(kind='paired_native_and_compiled_map_entry',symbol=label,width=4)
        bind(ca,va,evidence)
        result[va]=ca,evidence
    glyph_source=(v.D/'recovered/pascal-vcl-142/Buttons.pas').read_text(encoding='latin1')
    require('GlyphCache: TGlyphCache = nil;' in glyph_source
            and 'if GlyphCache = nil then GlyphCache := TGlyphCache.Create;' in glyph_source
            and 'GlyphCache := nil;' in glyph_source, 'Different glyph cache declaration or ownership')
    create='Buttons.TButtonGlyph.Create'
    destroy='Buttons.TButtonGlyph.Destroy'
    own=exact(0x447364,create,at(create))
    release=exact(0x4473F8,destroy,at(destroy))
    cells=at('Buttons.GlyphCache',2),0x8F3854
    require(all(tuple(f.target for f in fields[key])==cells and
                all(f.kind=='image_memory' and f.read_width==4 for f in fields[key])
                for fields,key in ((own,91),(own,111),(release,28),(release,62))),
            'Different glyph cache allocation, usage or cleanup cell')
    for image,where in zip(images,cells):
        section=image.get_section_by_rva(where-image.OPTIONAL_HEADER.ImageBase)
        require(section.Characteristics&0x80000000 and v.image_bytes(image,where,4)==bytes(4),
                'Different initial glyph cache pointer')
    bind(*cells,dict(kind='paired_glyph_cache_allocation_and_release',symbol='Buttons.GlyphCache',
                     width=4,allocation=0x447364,release=0x4473F8))
    for cls,offset in (('TGlyphCache',101),('TBitmap',35)):
        cc,nc=v.s.class_identity(compiled,native,cls)
        cells=cc-76,nc-76
        require(tuple(f.target for f in own[offset])==cells and
                all(slot(im,a)==b for im,a,b in zip(images,cells,(cc,nc))),
                'Different full glyph receiver class '+cls)
        bind(*cells,dict(kind='paired_glyph_receiver_vmt',symbol=cls,width=4,constructor_operand=offset))
    rect='Classes.Rect'
    glyph=result[0x447568][0]
    ca,va=call(compiled,glyph+240),0x4236A8
    require(call(native,0x447568+240)==va and call(native,0x447568+326)==va
            and call(compiled,glyph+326)==ca, 'Distinct rectangle overload at glyph sites')
    exact(va,rect,ca)
    bind(ca,va,dict(kind='exact_geometry_rectangle_overload',symbol=rect,width=4,operand_offsets=(241,327)))

    src=(v.D/'reference/delphi7/Source/Rtl/Sys/SysUtils.pas')
    if not src.is_file():
        src=v.D/'reference/delphi7/Source/Rtl/Common/SysUtils.pas'
    text=src.read_text(encoding='latin1')
    require('Win32Platform := dwPlatformId;' in text and 'if GetVersionEx(OSVersionInfo) then' in text,
            'Different Delphi platform role')
    va=0x4115E4
    require(idr['sysutils.initplatformid']=={va},'Different native Win32 initializer')
    cinit,ninit=at('SysUtils.InitPlatformId'),va
    cells=0x4C6A64,0x8FCDB8
    targets=at('SysUtils.Win32Platform',2),0x8F27F0
    for image,init,cell,target in zip(images,(cinit,ninit),cells,targets):
        code=v.image_bytes(image,init,32)
        require(code[:15]==bytes.fromhex('81c46cffffffc704249400000054e8')
                and code[19:28]==bytes.fromhex('85c074508b442410a3')
                and helper.import_thunks(image)(call(image,init+14))==(b'kernel32.dll',b'GetVersionExA')
                and slot(image,init+28)==slot(image,cell)==target,
                'Different Win32 version initializer and platform cell')
    bind(*cells,dict(kind='paired_osversioninfo_platform_id',symbol='SysUtils.Win32Platform',
                     width=4,owner=(cinit,ninit),field_offset=16))
    gsrc=(v.D/'recovered/pascal-vcl-142/Graphics.pas').read_text(encoding='latin1')
    require('SystemPalette16 := CreateSystemPalette(Pal16);' in gsrc
            and 'DeleteObject(SystemPalette16);' in gsrc, 'Different ownership for the 16-color system palette')
    labels='Graphics.InitScreenLogPixels','Graphics.CreateSystemPalette'
    require(idr[labels[0].casefold()]=={0x4391A0} and idr[labels[1].casefold()]=={0x43358C},
            'Different native graphics initializer names')
    roots=at(labels[0]),0x4391A0
    constructors=at(labels[1]),0x43358C
    cells=at('Graphics.SystemPalette16',2),0x8FFD50
    for pe,root,ctor,where in zip(images,roots,constructors,cells):
        ins=v.decode(v.image_bytes(pe,root,51),root)
        matches=[i.address for i in ins if i.mnemonic=='call' and i.op_str==hex(ctor)]
        require(len(matches)==1 and call(pe,matches[0])==ctor
                and v.image_bytes(pe,matches[0]+5,1)==b'\xa3'
                and slot(pe,matches[0]+6)==where,
                'Different typed palette allocation store')
    bind(*cells,dict(kind='retained_system_palette_allocation',symbol='Graphics.SystemPalette16',
                     width=4,owner=roots,initializer=constructors))
    return result
