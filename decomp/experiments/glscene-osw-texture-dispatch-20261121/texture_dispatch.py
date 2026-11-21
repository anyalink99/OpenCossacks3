"""Verify OSW texture dispatch and independently identified scene methods."""
from address_link import image_bytes
from runtime_slots import call, slot
from pathlib import Path

EXP = Path(__file__).resolve().parent.parent
GRAPHICS = EXP/'glscene-osw-graphics-20261121/graphics_witness.py'
DYNAMIC = EXP/'delphi-vcl-drawing-and-window-finally-20261121/witnesses.py'
RETAINED = (GRAPHICS,DYNAMIC)


def facts(v,c,n,mapped,native_by_name,source,classes,abi,class_chain,paired_fields,require,seed):
    ims = c,n
    peers, owners = {},{}
    dm = v.load('_texture_DMT',DYNAMIC).messages

    def entry(name,va):
        at, = mapped[1,name.casefold()]
        return at,va

    def cls(left,right):
        a, = v.s.base.meta.vmts(c,left)
        record, = classes[right.casefold()]
        b = record['vmt']
        left,right = (class_chain(v,pe,at) for pe,at in zip(ims,(a,b)))
        if left[0][0]=='TGLBaseSceneObject':
            require(left[1]==('TGLCoordinatesUpdateAbleComponent',48) and left[2][1]==48,
                    'Different field-free source component ancestor')
            left=left[:1]+left[2:]
        require([name.casefold().replace('osw','gl').replace('txcollection','tglcollection') for name,_ in left] ==
                [name.casefold().replace('osw','gl').replace('txcollection','tglcollection') for name,_ in right],
                'Different texture dispatch class ancestry')
        return (a,b),record

    def encode(roots,off,h):
        buf=bytes.fromhex(h)
        require(all(image_bytes(pe,at+off,len(buf))==buf for pe,at in zip(ims,roots)),
                'Different texture ABI bytes at '+str(off))

    def cells(roots,off):
        return tuple(slot(pe,at+off) for pe,at in zip(ims,roots))

    def rooted_call(roots,off,target,role):
        require(tuple(call(pe,at+off) for pe,at in zip(ims,roots))==target,
                'Different scoped texture call '+role)
        return dict(kind='paired_typed_texture_call',roots=roots,offset=off,role=role)

    def vmt(roots,offsets,method,name):
        require(tuple(slot(pe,at+offset) for pe,at,offset in zip(ims,roots,offsets))==method,
                'Different texture dispatch slot '+name)
        return dict(kind='paired_texture_VMT_dispatch',vmt=roots,slots=offsets,method=name)

    def dynamic(roots,selectors,target,role):
        require(tuple(dm(v,pe,at)[s] for pe,at,s in zip(ims,roots,selectors))==target,
                'Different dynamic scene selector '+role)
        return dict(kind='paired_scene_DMT',vmt=roots,selectors=selectors,role=role)

    def promoted(roots,selector,off,target,role):
        require(dm(v,c,roots[0])[selector]==target[0] and slot(n,roots[1]+off)==target[1],
                'Different conversion from dynamic to virtual method '+role)
        return dict(kind='paired_dynamic_to_virtual_texture_method',vmt=roots,
                    compiled_DMT=selector,native_VMT=off,role=role)

    if seed != 'fast-script-98ae':
        node, record = cls('TGLNode','TOSWNode')
        abi(*node)
        require([(p['name'],p['get'],p['type']) for p in record['properties']]==[
            (name,dict(kind='Field',value=12+4*i),'Single') for i,name in enumerate('XYZ')],
            'Different native vector node display fields')
        display = entry('GLMisc.TGLNode.GetDisplayName',0x890DE0)
        owners[display[1]] = dict(vmt(node,(12,12),display,'GetDisplayName'),fields=[12,16,20])
        return peers,owners

    graphics = v.load('_prior_OSW_graphics',GRAPHICS)
    peers,_ = graphics.facts(v,c,n,mapped,native_by_name,source,classes,abi,class_chain,paired_fields,require)
    base, _ = cls('TGLTextureImage','TOSWTextureImage')
    abi(*base)
    invalidate = entry('GLTexture.TGLTextureImage.Invalidate',0x4EA110)
    peers[invalidate] = promoted(base,-5,52,invalidate,'TGLTextureImage.Invalidate')
    read_file = entry('GLTexture.TGLTextureImage.LoadFromFile',0x4EA144)
    owners[read_file[1]] = promoted(base,-4,36,read_file,'LoadFromFile(const String)')

    picture, _ = cls('TGLPictureImage','TOSWPictureImage')
    file_image, _ = cls('TGLPicFileImage','TOSWPicFileImage')
    persistent, _ = cls('TGLPersistentImage','TOSWPersistentImage')
    get_picture = entry('GLTexture.TGLPictureImage.GetPicture',0x4EA8F4)
    changed = entry('GLTexture.TGLPictureImage.PictureChanged',0x4EA8EC)
    abi(*file_image)
    abi(*persistent)
    file_invalidate = entry('GLTexture.TGLPicFileImage.Invalidate',0x4EAC28)
    owners[file_invalidate[1]] = promoted(file_image,-5,52,file_invalidate,'TGLPicFileImage.Invalidate')
    for off in (10,40,76):
        rooted_call(file_invalidate,off,get_picture,'TGraphic picture cache')
    require(cells(file_invalidate,90)==changed,'Different restored TPicture.OnChange callback')
    encode(file_invalidate,57,'895028')
    rooted_call(file_invalidate,105,invalidate,'inherited Invalidate')
    persistent_save = entry('GLTexture.TGLPersistentImage.SaveToFile',0x4EA998)
    owners[persistent_save[1]] = promoted(persistent,-3,32,persistent_save,'SaveToFile(const String)')
    rooted_call(persistent_save,8,get_picture,'same TPicture instance')

    cube,cube_record = cls('TGLCubeMapImage','TOSWCubeMapImage')
    cube_get = entry('GLTexture.TGLCubeMapImage.GetBitmap32',0x4EB2DC)
    owners[cube_get[1]] = dict(vmt(cube,(40,56),cube_get,'GetBitmap32(TGLUInt)'),
                               pixel_cache=40,faces=[48,72])
    for off,h in ((130,'8b449030'),(169,'8b549130'),(202,'8b448230'),(209,'895014c74010')):
        encode(cube_get,off,h)
    require(len(cube_record['properties'])==6 and all(
        q['name'] in ('PicturePX','PictureNX','PicturePY','PictureNY','PicturePZ','PictureNZ')
        and q['type']=='TPicture' and q['index']==i for i,q in enumerate(cube_record['properties'])),
        'Different six indexed cube-face properties')
    callback = entry('GLTexture.TGLCubeMapImage.PictureChanged',0x4EB558)
    require(cells(cube_get,215)==callback and
            image_bytes(c,callback[0],5)==bytes.fromhex('5666befbff') and
            image_bytes(n,callback[1],6)==bytes.fromhex('8b10ff5234c3') and
            slot(n,cube[1]+52)==invalidate[1] and 'FPicture[i].OnChange:=PictureChanged;' in source['gltexture'],
            'Different typed cube invalidation callback')
    peers[callback] = dict(kind='paired_cube_face_TPicture_OnChange',body=cube_get,operand=215,
                           receiver_field=20,compiled_DMT=-5,native_VMT=52)

    for name,native_va,native_get,compiled_get in (
            ('PictureImage',0x4EA8D4,None,None),('CubeMapImage',0x4EB3CC,None,None),
            ('BlankImage',0x4EA458,0x4EA420,'TGLBlankImage'),
            ('FloatDataImage',0x4F226C,0x4F2234,'TGLFloatDataImage')):
        pair,record=cls('TGL'+name,'TOSW'+name)
        base_size = 52 if name!='CubeMapImage' else 72
        require(record['size']>=base_size,'Different bitmap cache owning extent')
        release = entry('GLTexture.TGL'+name+'.ReleaseBitmap32',native_va)
        owners[native_va] = dict(vmt(pair,(44,60),release,'ReleaseBitmap32'),owned_bitmap=40)
        encode(release,3,'8b4328')
        encode(release,17,'894328')
        if native_get is None:
            continue
        getter = entry('GLTexture.'+compiled_get+'.GetBitmap32',native_get)
        owners[native_get] = dict(vmt(pair,(40,56),getter,'GetBitmap32(TGLUInt)'),
                                  owned_bitmap=40,dimensions=[44,48])
        abi(*pair)
        for off,candidate,label,size in ((32,0x4C26F8,'SetWidth',50),(43,0x4C272C,'SetHeight',33)):
            callee = entry('GLGraphics.TGLBitmap32.'+label,candidate)
            paired_fields(v,c,n,*callee,size)
            peers[callee] = dict(rooted_call(getter,off,callee,label+'(Integer)'),extent=size)

    scene, _ = cls('TGLScene','TOSWScene')
    object_vmt,_ = cls('TGLBaseSceneObject','TOSWBaseSceneObject')
    get_children=entry('GLScene.TGLBaseSceneObject.GetChildren',0x4C9D30)
    owners[get_children[1]] = dynamic(object_vmt,(-3,-3),get_children,'GetChildren(TGetChildProc,TComponent)')
    encode(get_children,8,'8b4660')
    encode(get_children,31,'8b46608b4008')
    encode(get_children,43,'8b450cff5508')
    require('AProc(TComponent(FChildren.List[i]));' in source['glscene'],
            'Different source child collection dispatch')
    count = entry('GLScene.TGLBaseSceneObject.GetCount',0x4C9D90)
    encode(count,0,'8b506085d274048b420cc333c0c3')
    owners[get_children[1]].update(count_body=count,children=96,list=8,count=12,method_pointer_bytes=8)

    set_order = entry('GLScene.TGLScene.SetChildOrder',0x4CFEB4)
    owners[set_order[1]] = dynamic(scene,(-7,-7),set_order,'SetChildOrder(TComponent,Integer)')
    cast = cells(set_order,10)
    require(tuple(slot(pe,at) for pe,at in zip(ims,cast))==object_vmt,'Different scene child class cast')
    peers[cast] = dict(kind='paired_scene_child_class_cast',vmt=object_vmt)
    index = entry('GLScene.TGLBaseSceneObject.SetIndex',0x4CB748)
    peers[index] = rooted_call(set_order,21,index,'TGLBaseSceneObject.SetIndex(Integer)')
    encode(index,8,'8b435885c0')
    require('(AChild as TGLBaseSceneObject).Index:=Order;' in source['glscene'],
            'Different typed scene child index setter source')

    coll, _ = cls('TXCollection','TOSWCollection')
    can_add = entry('XCollection.TXCollection.CanAdd',0x4C4C94)
    peers[can_add] = vmt(coll,(20,24),can_add,'inherited CanAdd(TXCollectionItemClass)')
    for name,naddr in (('Behaviours',0x4CC8D0),('ObjectEffects',0x4CCCD0)):
        group,_ = cls('TGL'+name,'TOSW'+name)
        can = entry('GLScene.TGL'+name+'.CanAdd',naddr)
        candidate_class = cells(can,8)
        group_limit,_ = cls('TGLObjectEffect','TOSWObjectEffect')
        require(tuple(slot(pe,at) for pe,at in zip(ims,candidate_class))==group_limit,
                'Different inherited collection item class filter')
        peers[candidate_class] = dict(kind='paired_collection_item_cast_class',vmt=group_limit)
        rooted_call(can,27,can_add,'inherited collection CanAdd result')
        owners[naddr] = vmt(group,(20,24),can,'CanAdd(TXCollectionItemClass)')
    return peers,owners
