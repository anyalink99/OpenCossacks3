"""Establish bitmap ownership and ABI through paired OSW classes and call sites."""
from address_link import image_bytes
from runtime_slots import call, slot
from capstone import Cs, CS_ARCH_X86, CS_MODE_32


def facts(v, c, n, mapped, native_by_name, source, classes, abi, class_chain, paired_fields, require):
    images = c, n
    peers, owners = {}, {}
    decoder = Cs(CS_ARCH_X86, CS_MODE_32)

    def at(label, native):
        left, = mapped[1, label.casefold()]
        return left, native

    def named(label, address):
        require(native_by_name[label.casefold().replace('osw','gl')] == {address},
                'Different native graphic routine ' + label)

    def raw(pair, offset, code):
        require(all(image_bytes(pe, start+offset, len(code)) == code for pe, start in zip(images, pair)),
                'Different graphic instruction at ' + str(offset))

    def factory(pair, offset):
        return tuple(slot(pe,start+offset) for pe,start in zip(images,pair))

    def dispatch(pair, offsets, dest, role):
        require(tuple(call(pe,start+offset) for pe,start,offset in zip(images,pair,offsets)) == dest,
                'Different typed graphics call ' + role)
        return dict(kind='paired_typed_graphics_call', role=role, caller=pair, offsets=offsets)

    def klass(old, new):
        left, = v.s.base.meta.vmts(c,old)
        record, = classes[new.casefold()]
        right = record['vmt']
        chain = tuple(class_chain(v,pe,at) for pe,at in zip(images,(left,right)))
        require([cls.casefold().replace('osw','gl') for cls,_ in chain[0]] ==
                [cls.casefold().replace('osw','gl') for cls,_ in chain[1]],
                'Different graphic class ancestry')
        return (left,right), record, chain

    def virtual(pair, cls, offsets, role):
        require(tuple(slot(pe,at+off) for pe,at,off in zip(images,cls,offsets)) == pair,
                'Different virtual graphics slot ' + role)
        return dict(kind='paired_typed_graphics_VMT', vmt=cls, slots=offsets, role=role)

    def field(record, name, number, typ):
        row, = [prop for prop in record['properties'] if prop['name']==name]
        require(row['get']==dict(kind='Field', value=number) and row['type']==typ,
                'Different native published '+name)

    bitmap, bitmap_record, _ = klass('TGLBitmap32','TOSWBitmap32')
    abi(*bitmap)
    assign = at('GLGraphics.TGLBitmap32.Assign',0x4C2284)
    root = virtual(assign,bitmap,(8,8),'TBitmap32.Assign(TPersistent)')
    named('OSWGraphics.TOSWBitmap32.Assign',assign[1])
    assign24 = at('GLGraphics.TGLBitmap32.AssignFrom24BitsBitmap',0x4C2458)
    code = source['glgraphics']
    require('TGLBitmap(Source).PixelFormat=glpf24bit then' in code and
            'AssignFrom24BitsBitmap(TGLBitmap(Source))' in code and
            'AssignFrom24BitsBitmap(bmp);' in code,'Different 24-bit bitmap conversion source')
    for pe, start, off in zip(images, assign, (183,196)):
        require(image_bytes(pe,start+off,4)==bytes.fromhex('3c06750e'),
                'Different pf24bit dispatch guard')
    first = dispatch(assign,(191,204),assign24,'24-bit source pixel format')
    second = dispatch(assign,(402,415),assign24,'24-bit temporary bitmap')
    owners[assign24[1]] = dict(root, parent_calls=[first,second], instance_bytes=bitmap_record['size'])

    scanline = at('GLCrossPlatform.BitmapScanLine',0x891620)
    base_scanline = at('Graphics.TBitmap.GetScanline',0x437770)
    named('Graphics.TBitmap.GetScanline',base_scanline[1])
    require('Result:=aBitmap.ScanLine[aRow];' in source['glcrossplatform'],
            'Different Delphi Bitmap.ScanLine wrapper source')
    wrapper = dispatch(scanline,(0,0),base_scanline,'TBitmap.ScanLine[row] returns pointer')
    raw(scanline,5,b'\xc3')
    for off in (86,111,126,142,156):
        dispatch(assign24,(off,off),scanline,'24-bit bitmap scanline')
    peers[scanline] = dict(wrapper,wrapper=scanline,extent=6)
    convert = at('GLGraphics.BGR24ToRGBA32',0x4C21B8)
    require(paired_fields(v,c,n,*convert,58),'Missing full BGR24-to-RGBA conversion')
    for off in (96,182):
        dispatch(assign24,(off,off),convert,'BGR24 to RGBA32 pixel conversion')
    peers[convert] = dict(kind='paired_exact_BGR24_to_RGBA32',extent=58, typed_caller=assign24,
                          call_offsets=[96,182],role='zero-credit pixel conversion dependency')

    picture, _, _ = klass('TGLPictureImage','TOSWPictureImage')
    abi(*picture)
    bitmap32 = at('GLTexture.TGLPictureImage.GetBitmap32',0x4EA820)
    acquire = virtual(bitmap32,picture,(40,56),'GetBitmap32(TGLUInt): TGLBitmap32')
    release = at('GLTexture.TGLPictureImage.ReleaseBitmap32',0x4EA8D4)
    release_slot = virtual(release,picture,(44,60),'ReleaseBitmap32')
    get_picture = at('GLTexture.TGLPictureImage.GetPicture',0x4EA8F4)
    named('OSWTexture.TOSWPersistentImage.GetPicture',get_picture[1])
    picture_change = at('GLTexture.TGLPictureImage.PictureChanged',0x4EA8EC)
    get_pc = paired_fields(v,c,n,*get_picture,43)
    require(tuple(f.target for f in get_pc[33])==picture_change and
            factory(bitmap32,135)==picture_change and
            'FGLPicture.OnChange:=PictureChanged' in source['gltexture'] and
            'Picture.OnChange:=PictureChanged' in source['gltexture'],
            'Different initialized and restored TPicture.OnChange method')
    raw(get_picture,24,bytes.fromhex('89732c895e14c74610'))
    raw(bitmap32,32,bytes.fromhex('8b55fc894228'))
    require(any(i.bytes==bytes.fromhex('8b4328') for i in decoder.disasm(
                image_bytes(n,release[1],28),release[1])),
            'Different released TGLBitmap32 storage')
    require(image_bytes(c,picture_change[0],5)==bytes.fromhex('5666befbff'),
            'Different Delphi dynamic Invalidate call')
    require(image_bytes(n,picture_change[1],6)==bytes.fromhex('8b10ff5234c3'),
            'Different PictureChanged invalidation virtual call')
    peers[picture_change] = dict(kind='paired_Picture_OnChange_method_pointer',installing=get_picture,
                                 restoring=bitmap32,offsets=[33,135],receiver_field=20,
                                 compiled_dynamic=-5,native_virtual=52)
    for off in (41,56,86,121,150):
        dispatch(bitmap32,(off,off),get_picture,'same TPicture instance during bitmap conversion')
    peers[get_picture] = dict(kind='paired_typed_picture_getter',type='TPicture',receiver=picture,
                              receiver_field=44,extent=43)
    owners[get_picture[1]] = dict(peers[get_picture],caller=bitmap32,entry='TGLPictureImage.GetPicture')
    owners[bitmap32[1]] = dict(acquire, bitmap_field=40, picture_field=44, release=release_slot)

    item, item_record, _ = klass('TGLTextureExItem','TOSWTextureExItem')
    display = at('GLTexture.TGLTextureExItem.GetDisplayName',0x4EE5AC)
    field(item_record,'TextureIndex',16,'Integer')
    raw(display,10,bytes.fromhex('8b4310'))
    owners[display[1]] = dict(virtual(display,item,(12,12),'GetDisplayName'), texture_index=16)

    picfile, picfile_record, _ = klass('TGLPicFileImage','TOSWPicFileImage')
    picfile_assign = at('GLTexture.TGLPicFileImage.Assign',0x4EABB4)
    source_class = factory(picfile_assign,10)
    require(tuple(slot(pe,cell) for pe,cell in zip(images,source_class))==picfile,
            'Different Assign class cast')
    field(picfile_record,'PictureFileName',56,'String')
    raw(picfile_assign,23,bytes.fromhex('8d43388b5638'))
    inherited = at('GLTexture.TGLPictureImage.Assign',0x4EA730)
    virtual(inherited,picture,(8,8),'inherited TGLPictureImage.Assign')
    peers[inherited] = dispatch(picfile_assign,(41,41),inherited,'inherited picture assignment')
    peers[source_class] = dict(kind='paired_file_picture_class_prefix',vmt=picfile, field=56, width=4)
    owners[picfile_assign[1]] = dict(virtual(picfile_assign,picfile,(8,8),'Assign'), filename_field=56)

    persistent, _, _ = klass('TPersistent','TPersistent')
    inherited_destroy = tuple(slot(pe,a-4) for pe,a in zip(images,persistent))
    destructor_abi = abi(*persistent)
    peers[inherited_destroy] = dict(destructor_abi,kind='inherited_TPersistent_destructor_VMT',slot=-4)
    for cc,nc,address,offset,owned_fields in (
            ('TGLColor','TOSWColor',0x4E9A24,31,[]),
            ('TGLFaceProperties','TOSWFaceProperties',0x4E9D34,50,
                [('Ambient',24),('Diffuse',28),('Emission',36),('Specular',32)]),
            ('TGLTextureExItem','TOSWTextureExItem',0x4EE3DC,42,
                [('Texture',12),('TextureOffset',20),('TextureScale',24)])):
        vc, record, _ = klass(cc,nc)
        va = at('GLTexture.'+cc+'.Destroy',address)
        desc = virtual(va,vc,(-4,-4),'Destroy')
        abi(*vc)
        if cc == 'TGLTextureExItem':
            collection, _, _ = klass('TCollectionItem','TCollectionItem')
            target = tuple(slot(pe,a-4) for pe,a in zip(images,collection))
            peers[target] = dict(abi(*collection),kind='inherited_TCollectionItem_destructor_VMT',slot=-4)
        else:
            target = inherited_destroy
        dispatch(va,(offset,offset),target,'inherited graphic destructor')
        for name, off in owned_fields:
            actual, = [prop for prop in record['properties'] if prop['name']==name]
            require(actual['get']==dict(kind='Field',value=off),'Different destroyed graphic field '+name)
        if cc=='TGLColor':
            raw(va,11,bytes.fromhex('8b4628ba10000000'))
            require('Dispose(FPDefaultColor)' in source['gltexture'],
                    'Different owned 16-byte color data')
            owned_fields = [('Color vector allocation',40)]
        owners[address] = dict(desc, fields=owned_fields)
    return peers, owners
