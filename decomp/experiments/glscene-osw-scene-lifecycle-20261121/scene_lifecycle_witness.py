"""Prove scene lifecycle callbacks with the established native object layout."""
from address_link import image_bytes
from runtime_slots import call, slot
from pathlib import Path

EXP = Path(__file__).resolve().parent.parent
GEOMETRY = EXP/'glscene-osw-scene-objects-20261121/scene_object_witness.py'
RETAINED = (GEOMETRY, EXP/'glscene-osw-scene-objects-20261121/proof.json',
            EXP/'geometry-math-56/proof.json')


def facts(v,c,n,mapped,native_by_name,source,classes,abi,class_chain,paired_fields,require,accepted,candidates):
    images = c,n
    basic = v.load('_retained_scene_layout',GEOMETRY)
    peers,_ = basic.facts(v,c,n,mapped,native_by_name,source,classes,abi,class_chain,paired_fields,
                          require,accepted,candidates)
    owners={}

    def entry(name,va):
        left, = mapped[1,name.casefold()]
        return left,va

    def cls(old,new,minimum=0):
        left, = v.s.base.meta.vmts(c,old)
        record, = classes[new.casefold()]
        right=record['vmt']
        cchain,nchain=(class_chain(v,pe,at) for pe,at in zip(images,(left,right)))
        require(cchain[0][0]==old and nchain[0][0]==new
                and cchain[0][1]>=minimum and nchain[0][1]>=minimum,
                'Different concrete lifecycle class '+old)
        return (left,right),record

    def property_field(record,name,offset,typ,mode=None,address=None):
        prop, = [p for p in record['properties'] if p['name']==name]
        require(prop['get']==dict(kind='Field',value=offset) and prop['type']==typ
                and (mode is None or prop[mode]==dict(kind='Static',value=address)),
                'Different native lifecycle field '+name)
        return prop

    def vmt(vms,offsets,at,role):
        require(tuple(slot(pe,vm+off) for pe,vm,off in zip(images,vms,offsets))==at,
                'Different native lifecycle slot '+role)
        return dict(kind='paired_lifecycle_VMT',vmt=vms,slots=offsets,role=role)

    def raw(places,off,data):
        expected=bytes.fromhex(data)
        require(all(image_bytes(pe,addr+off,len(expected))==expected for pe,addr in zip(images,places)),
                'Different lifecycle field operand at '+str(off))

    def roots(scope,off,target,role):
        require(tuple(call(pe,at+off) for pe,at in zip(images,scope))==target,
                'Different lifecycle call '+role)
        return dict(kind='paired_typed_lifecycle_call',caller=scope,offset=off,role=role)

    def operand(scope,off):
        return tuple(slot(pe,at+off) for pe,at in zip(images,scope))

    def inherited_vmt(vms):
        return tuple(slot(pe,slot(pe,at-36)) for pe,at in zip(images,vms))

    scene,base=cls('TGLBaseSceneObject','TOSWBaseSceneObject',160)
    sphere,sp=cls('TGLSphere','TOSWSphere',196)
    custom,custom_rec=cls('TGLCustomSceneObject','TOSWCustomSceneObject',168)
    dim=entry('GLObjects.TGLSphere.AxisAlignedDimensionsUnscaled',0x8793B8)
    property_field(sp,'Radius',176,'Single')
    owners[dim[1]]=dict(vmt(sphere,(76,84),dim,'AxisAlignedDimensionsUnscaled'),radius=176)
    raw(dim,6,'d986b0000000')

    for name,cls_name,prop,addr,field in (
        ('GLScene.TGLCamera.StoreNearPlaneBias','TGLCamera','NearPlaneBias',0x4CEAD8,172),
        ('GLObjects.TGLLineBase.StoreLineWidth','TGLLineBase','LineWidth',0x8773EC,176)):
        pair,record=cls(cls_name,cls_name.replace('TGL','TOSW',1),field+4)
        store=entry(name,addr)
        property_field(record,prop,field,'Single','stored',addr)
        raw(store,2,'d982'+field.to_bytes(4,'little').hex())
        owners[addr]=dict(kind='published_stored_property_selector',vmt=pair,field=field,property=prop)

    for name,addr,cast_off,cls_name,base_label,base_n,call_off,extent in (
            ('GLObjects.TGLSphere.Assign',0x879334,14,'TGLSphere','GLObjects.TGLQuadricObject.Assign',0x878688,121,65),
            ('GLScene.TGLCameraInvariantObject.Assign',0x4CEBD0,10,'TGLCameraInvariantObject',
             'GLScene.TGLCustomSceneObject.Assign',0x4CD084,39,73)):
        pair,record=cls(cls_name,cls_name.replace('TGL','TOSW',1))
        target=entry(name,addr)
        cells=operand(target,cast_off)
        require(tuple(slot(pe,at) for pe,at in zip(images,cells))==pair,'Different Pascal assignment cast')
        peers[cells]=dict(kind='paired_scene_assignment_class_cell',vmt=pair)
        leaf=entry(base_label,base_n)
        peers[leaf]=dict(roots(target,call_off,leaf,'inherited Assign(TPersistent)'),extent=extent)
        require(accepted[base_n]['ranges']==[[base_n,base_n+extent]],
                'Different retained inherited scene Assign')
        paired_fields(v,c,n,*leaf,extent)
        owners[addr]=vmt(pair,(8,8),target,'Assign(TPersistent)')

    for unit,cls_name,addr,off,base_name,base_addr,used in (
            ('GLScene','TGLCustomSceneObject',0x4CD054,18,'GLScene.TGLBaseSceneObject.Destroy',0x4C980C,[160]),
            ('GLObjects','TGLLineBase',0x877330,29,'GLScene.TGLCustomSceneObject.Destroy',0x4CD054,[168]),
            ('GLObjects','TGLDummyCube',0x875450,40,'GLScene.TGLCustomSceneObject.Destroy',0x4CD054,[188,180])):
        vms,record=cls(cls_name,cls_name.replace('TGL','TOSW',1),max(used)+4)
        dtor=entry(unit+'.'+cls_name+'.Destroy',addr)
        base_dtor=entry(base_name,base_addr)
        roots(dtor,off,base_dtor,'inherited Delphi destructor')
        for pe,start,expected in zip(images,vms,base_dtor):
            parent_chain=[slot(pe,slot(pe,start-36))]
            for _ in range(4):
                if slot(pe,parent_chain[-1]-4)==expected:
                    break
                parent_chain.append(slot(pe,slot(pe,parent_chain[-1]-36)))
            require(slot(pe,parent_chain[-1]-4)==expected,'Different owning teardown ancestor')
        owners[addr]=dict(vmt(vms,(-4,-4),dtor,'Destroy'),owned_pointer_fields=used)

    camera,record=cls('TGLCamera','TOSWCamera',184)
    notify=entry('GLScene.TGLCamera.Notification',0x4CE638)
    setter=entry('GLScene.TGLCamera.SetTargetObject',0x4CE668)
    property_field(record,'TargetObject',180,'TOSWBaseSceneObject','set',setter[1])
    notify_parent=inherited_vmt(camera)
    native_notify=tuple(slot(pe,at+16) for pe,at in zip(images,notify_parent))
    peers[native_notify]=dict(roots(notify,37,native_notify,'inherited Notification'),ancestor=notify_parent)
    roots(notify,26,setter,'clear the removed camera target')
    owners[notify[1]]=dict(vmt(camera,(16,16),notify,'Notification(TComponent,TOperation)'),target=180)

    for name,addr,cls_name,field in (
        ('Behaviours',0x4CC3E4,'TGLBehaviours',144),
        ('Effects',0x4CC430,'TGLObjectEffects',148)):
        getter=entry('GLScene.TGLBaseSceneObject.Get'+name,addr)
        caller=entry('GLScene.TGLBaseSceneObject.Write'+name,0x4C9B7C if name=='Behaviours' else 0x4C9C34)
        require(accepted[caller[1]]['ranges']==[[caller[1],caller[1]+91]],
                'Different accepted scene archive caller')
        owners[addr]=dict(roots(caller,45,getter,'typed scene collection accessor'),field=field)
        factories=operand(getter,17)
        vc,cl=cls(cls_name,cls_name.replace('TGL','TOSW',1))
        require(tuple(slot(pe,a) for pe,a in zip(images,factories))==vc,
                'Different scene collection factory')
        peers[factories]=dict(kind='typed_scene_collection_factory',class_vmt=vc,field=field)

    for cls_name,unit,addr,offsets,role,field in (
            ('TGLDirectOpenGL','GLScene',0x4CEE04,(100,144),'BuildList',180),
            ('TGLRenderPoint','GLScene',0x4CEEF8,(100,144),'BuildList',168),
            ('TGLDummyCube','GLObjects',0x8754E0,(76,84),'AxisAlignedDimensionsUnscaled',176)):
        vms,record=cls(cls_name,cls_name.replace('TGL','TOSW',1),field+4)
        method=entry(unit+'.'+cls_name+'.'+role,addr)
        owners[addr]=dict(vmt(vms,offsets,method,role),field=field)
        if cls_name=='TGLDirectOpenGL':
            call_target=entry('XOpenGL.xglMapTexCoordToMain',0x4BEB0C)
            paired_fields(v,c,n,*call_target,188)
            peers[call_target]=roots(method,16,call_target,'restore texture coord mapping before callback')
        if cls_name=='TGLRenderPoint':
            raw(method,10,'8b83a8000000')

    loaded=entry('GLScene.TGLBaseSceneObject.Loaded',0x4C9AA4)
    owners[loaded[1]]=dict(vmt(scene,(12,12),loaded,'Loaded'),behaviours=144,effects=148)
    coords=entry('GLMisc.TGLCoordinates.SetCoordinate',0x890D34)
    code = [image_bytes(pe,va,21) for pe,va in zip(images,coords)]
    require(code[0]==bytes.fromhex('558bec8b4d08894c90188bd08b08ff51105dc20400') and
            code[1]==bytes.fromhex('558bec8b4d08894c901c8bd08b08ff51105dc20400'),
            'Different indexed Single coordinate setter')
    peers[coords]=dict(roots(loaded,23,coords,'SetCoordinate(3, Single)'),vectors=[24,28])
    onloaded=entry('XCollection.TXCollection.Loaded',0x4C4750)
    for off in (38,53):
        roots(loaded,off,onloaded,'propagate Loaded to persistent collection')
    require('procedure TXCollection.Loaded' in source['xcollection'] and
            image_bytes(n,onloaded[1]+31,3)==bytes.fromhex('ff5218'),
            'Different typed collection Loaded ABI')
    peers[onloaded]=dict(kind='paired_collection_Loaded',entry=onloaded,caller=loaded,
                          native_item_DMT_promotion_to_VMT=24)
    return peers, owners
