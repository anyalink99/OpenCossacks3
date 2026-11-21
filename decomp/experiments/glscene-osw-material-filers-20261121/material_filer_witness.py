"""Establish native material archive contracts and typed dependencies."""
from address_link import image_bytes, resource_string_identity
from runtime_slots import call, slot
from struct import unpack
from pathlib import Path
from json import loads

EXP = Path(__file__).resolve().parent.parent
RETAINED_PROOFS = (EXP/'glscene-osw-graphics-20261121/proof.json',)


def dmt(image,vmt,selector):
    table = slot(image,vmt-48)
    count, = unpack('<H',image_bytes(image,table,2))
    if not 0 < count <= 512:
        raise ValueError('Invalid material library dynamic table')
    ids = unpack('<'+'h'*count,image_bytes(image,table+2,2*count))
    if ids.count(selector)!=1:
        raise ValueError('Unmatched material library selector')
    return slot(image,table+2+2*count+4*ids.index(selector))


def facts(v,c,n,mapped,native_by_name,source,classes,abi,class_chain,paired_fields,accepted,require,
          syntax,directory,paths,map_text,line_table):
    images = c,n
    peers, owners = {},{}

    def entry(label, va):
        left, = mapped[1,label.casefold()]
        return left,va

    def call_pair(roots,offset):
        return tuple(call(pe,at+offset) for pe,at in zip(images,roots))

    def fields(roots,offset):
        return tuple(slot(pe,at+offset) for pe,at in zip(images,roots))

    def code(roots,offset,expected):
        raw = bytes.fromhex(expected)
        require(all(image_bytes(pe,at+offset,len(raw))==raw for pe,at in zip(images,roots)),
                'Different compiled material instruction at '+str(offset))

    def names(pair,label,native_label=None):
        cn = label.casefold()
        nn = (native_label or label).casefold().replace('osw','gl')
        require(pair[0] in mapped[1,cn] and pair[1] in native_by_name[nn],
                'Different material archive dependency '+label)

    def class_info(left,right):
        cv, = v.s.base.meta.vmts(c,left)
        record, = classes[right.casefold()]
        nv = record['vmt']
        chains = tuple(class_chain(v,pe,at) for pe,at in zip(images,(cv,nv)))
        require([n.casefold().replace('osw','gl') for n,_ in chains[0]] ==
                [n.casefold().replace('osw','gl') for n,_ in chains[1]],'Different material class ancestry')
        return (cv,nv),record

    def published(record,name,kind,value,typ,op='get'):
        prop, = [p for p in record['properties'] if p['name']==name]
        require(prop[op]==dict(kind=kind,value=value) and prop['type']==typ,
                'Different material property '+name)
        return prop

    def from_call(roots,offset,target,role):
        require(call_pair(roots,offset)==target,'Different material archive call '+role)
        return dict(kind='paired_typed_material_archive_call',root=roots,offset=offset,signature=role)

    def leaf(roots,offset,label,native_va,length,retained):
        dest = call_pair(roots,offset)
        require(dest[0] in mapped[1,label.casefold()] and dest[1]==native_va,
                'Different material helper '+label)
        operands = paired_fields(v,c,n,*dest,length)
        if retained:
            require(accepted[native_va]['ranges']==[[native_va,native_va+length]],
                    'Different accepted material helper extent '+label)
        info = dict(from_call(roots,offset,dest,label),extent=length,retained=retained)
        peers[dest] = info
        return dest,operands,info

    write = entry('GLTexture.TGLMaterialLibrary.WriteToFiler',0x4F1044)
    read = entry('GLTexture.TGLMaterialLibrary.ReadFromFiler',0x4F14E8)
    library, lib = class_info('TGLMaterialLibrary','TOSWMaterialLibrary')
    published(lib,'Materials','Field',52,'TOSWLibMaterials')
    lib_material, item = class_info('TGLLibMaterial','TOSWLibMaterial')
    for name,off,typ in (('Material',24,'TOSWMaterial'),('TextureOffset',28,'TOSWCoordinates'),
                         ('TextureScale',32,'TOSWCoordinates'),('Texture2Name',104,'String'),
                         ('Name',16,'String')):
        published(item,name,'Field',off,typ)
    material, material_record = class_info('TGLMaterial','TOSWMaterial')
    abi(*material)
    for name,off,typ in (('FrontProperties',24,'TOSWFaceProperties'),('BlendingMode',32,'TBlendingMode'),
                         ('LibTextureName',40,'String'),('LibTexture',44,'TOSWLibTexture'),
                         ('MaterialLibrary',56,'TOSWMaterialLibrary'),('LibMaterialName',60,'String'),
                         ('MaterialOptions',64,'TMaterialOptions'),('FaceCulling',65,'TFaceCulling'),
                         ('RegUserEnabled',72,'Boolean'),('NotifyTexEnabled',73,'Boolean')):
        published(material_record,name,'Field',off,typ)
    code(write,668,'8b45ec8b40188d5040b901000000')
    code(read,710,'8b55f08b521883c2408bc8')
    require('Write(libMat.Material.MaterialOptions, SizeOf(TMaterialOptions));' in source['gltexture']
            and 'Read(libMat.Material.FMaterialOptions, size);' in source['gltexture'],
            'Different typed material archive fields')
    for method,target,root,native_slot,selector,typ,constructor in (
            ('SaveToStream',write,0x4F1970,52,-17,'Writer',0x89D718),
            ('LoadFromStream',read,0x4F19C4,56,-18,'Reader',0x89D694)):
        wrap = entry('GLTexture.TGLMaterialLibrary.'+method,root)
        require(dmt(c,library[0],selector)==wrap[0]
                and slot(n,library[1]+native_slot)==wrap[1],
                'Different material archive stream selector '+method)
        desc = dict(kind='material_library_stream_dispatch',vmt=library,compiled_DMT=selector,
                    native_VMT=native_slot,direction=method)
        owners[wrap[1]] = desc
        owners[target[1]] = dict(from_call(wrap,43,target,typ+' material archive'),
                                  stream_method=desc, material_vmt=material,
                                  fields={'Materials':[52,4],'Material':[24,4],'MaterialOptions':[64,1]})
        peers[target] = owners[target[1]]
        bin_vmt, _ = class_info('TBinary'+typ,'TBinary'+typ)
        abi(*bin_vmt)
        cells = fields(wrap,10)
        require(tuple(slot(pe,at) for pe,at in zip(images,cells))==bin_vmt,
                'Different material binary filer factory')
        peers[cells] = dict(kind='typed_material_binary_filer_factory',vmt=bin_vmt,role=typ,operand=10)
        ctor = call_pair(wrap,16)
        names(ctor,'PersistentClasses.TVirtual'+typ+'.Create','OSWPersistentClasses.TBinary'+typ+'.Create')
        require(ctor[1]==constructor, 'Different binary filer allocator')
        peers[ctor] = dict(from_call(wrap,16,ctor,'Create(TStream)'),vmt=bin_vmt, argument='TStream')

    picture, _ = class_info('TGLPictureImage','TOSWPictureImage')
    get_picture = entry('GLTexture.TGLPictureImage.GetPicture',0x4EA8F4)
    require(accepted[get_picture[1]]['ranges']==[[get_picture[1],get_picture[1]+43]],
            'Different accepted material picture getter')
    paired_fields(v,c,n,*get_picture,43)
    picture_proof, = [r for r in loads(RETAINED_PROOFS[0].read_bytes())['functions']
                      if r['va']==0x4EA820]
    require(any(q['native_target']==get_picture[1] for q in picture_proof['patches'])
            and picture_proof['native_sha256']==v.sha(image_bytes(n,0x4EA820,picture_proof['size'])),
            'Different retained exact picture conversion')
    peers[get_picture] = dict(kind='retained_picture_getter_ABI',extent=43,receiver=picture,field=44)

    texture, rec = class_info('TGLTexture','TOSWTexture')
    published(rec,'Image','Field',36,'TOSWTextureImage')
    published(rec,'Disabled','Field',35,'Boolean')
    enabled = entry('GLTexture.TGLTexture.GetEnabled',0x4EC1A4)
    require('Result:=not Disabled;' in source['gltexture'] and
            accepted[enabled[1]]['ranges']==[[enabled[1],enabled[1]+6]] and
            image_bytes(c,enabled[0],6)==bytes.fromhex('8a40223401c3') and
            image_bytes(n,enabled[1],6)==bytes.fromhex('8a40233401c3'),
            'Different borrowed texture Boolean getter')
    peers[enabled] = dict(from_call(write,131,enabled,'Boolean GetEnabled'),vmt=texture,
                          compiled_disabled_field=34,native_disabled_field=35)
    enable = entry('GLTexture.TGLTexture.SetEnabled',0x4EC198)
    disable = entry('GLTexture.TGLTexture.SetDisabled',0x4EC124)
    published(rec,'Disabled','Static',disable[1],'Boolean',op='set')
    require('Disabled:=not val;' in source['gltexture'],
            'Different texture Enabled Boolean adapter source')
    code(enable,0,'80f201e8')
    code(enable,8,'c3')
    from_call(enable,3,disable,'Disabled := not val')
    peers[enable] = dict(from_call(read,963,enable,'SetEnabled(const Boolean)'),property='Disabled',
                         native_setter=disable[1],class_vmt=texture)
    color,_ = class_info('TGLColor','TOSWColor')
    coords,coord = class_info('TGLCoordinates','TOSWCoordinates')
    for i,field in enumerate('XYZ'):
        published(coord,field,'Field',28+4*i,'Single')
    for left,native_va,roles,layout,old_off,new_off in (
            ('GLTexture.TGLColor.AsAddress',0x4E9BEC,(375,398,421,444),color,24,24),
            ('GLMisc.TGLCoordinates.AsAddress',0x890CCC,(696,722,1109,1135),coords,24,28)):
        address = entry(left,native_va)
        require(accepted[native_va]['ranges']==[[native_va,native_va+4]]
                and all(image_bytes(pe,va,4)==bytes((0x83,0xc0,off,0xc3))
                        for pe,va,off in zip(images,address,(old_off,new_off))),
                'Different published material vector address')
        for off in roles:
            from_call(write,off,address,left)
        peers[address] = dict(kind='typed_borrowed_material_vector_address',vmt=layout,
                              compiled_field=old_off,native_field=new_off)

    for roots,off,label,addr,length,name,base_offset in (
        (write,89,'GLTexture.TGLLibMaterials.GetItems',0x4F0BE4,18,'Classes.TCollection.GetItem',10),
        (write,832,'GLTexture.TGLTextureEx.GetItems',0x4EE808,18,'Classes.TCollection.GetItem',10),
        (read,845,'GLTexture.TGLTextureEx.Add',0x4EE7CC,12,'Classes.TCollection.Add',5),
        (read,371,'GLTexture.TGLLibMaterials.Add',0x4F0C24,23,'Classes.TCollection.Add',5)):
        retained = addr in (0x4F0BE4,0x4F0C24)
        dest, _, evidence = leaf(roots,off,label,addr,length,retained)
        names(call_pair(dest,base_offset),name)
        if not retained:
            tc, _ = class_info('TGLTextureEx','TOSWTextureEx')
            owners[addr] = dict(evidence,vmt=tc, result='TGLTextureExItem')

    leaf(read,140,'GLTexture.TGLMaterialLibrary.LibMaterialByName',0x4F20B4,16,True)
    addition,_,evidence = leaf(read,269,'GLTexture.TGLMaterialLibrary.AddTextureMaterial',0x4F205C,88,True)
    tex_path = directory/paths['gltexture']
    inc = syntax.source_index(tex_path)
    refs = line_table(map_text,c,'GLTexture')
    overload = syntax.source_owner(inc,refs,'gltexture.tglmateriallibrary.addtexturematerial',addition[0],88)
    require(overload['declaration'].endswith('graphic : TGLGraphic) : TGLLibMaterial;'),
            'Different graphic AddTextureMaterial overload')
    evidence['declaration'] = overload['declaration']

    error = entry('PersistentClasses.RaiseFilerException',0x89D4AC)
    paired = paired_fields(v,c,n,*error,209)
    archive_fail = from_call(read,1106,error,'RaiseFilerException(TClass, Integer)')
    require('aClass.ClassName+cUnknownArchiveVersion+IntToStr(archiveVersion)' in source['persistentclasses'],
            'Different standalone archive failure source')
    owner_ids = tuple(resource_string_identity(pe,f.target) for pe,f in zip(images,paired[86]))
    require(all(value is not None for value in owner_ids)
            and owner_ids[0][1]=={0:' : unknown archive version '}
            and owner_ids[1][1]=={0:': unknown archive version '},
            'Different archive-version resource string')
    exception_cells = tuple(f.target for f in paired[139])
    exception_class = tuple(slot(pe,at) for pe,at in zip(images,exception_cells))
    exc = abi(*exception_class)
    require(exc['chain'][0][0]=='EFilerException','Different archive filer exception class')
    peers[error] = dict(archive_fail,extent=209,resource=owner_ids[1][1],exception_vmt=exception_class)
    peers[exception_cells] = dict(exc,kind='typed_filer_exception_class_cell')
    return peers,owners
