"""Check scene ownership, serializer callbacks and the native geometry ABI."""
from address_link import image_bytes, ansi_literal
from runtime_slots import call, slot
from capstone import Cs, CS_ARCH_X86, CS_MODE_32
from pathlib import Path
from json import loads

EXP = Path(__file__).resolve().parent.parent
RETAINED = (EXP/'geometry-math-56/proof.json',)


def facts(v,c,n,mapped,native_by_name,source,classes,abi,class_chain,paired_fields,require,accepted,candidates):
    images = c,n
    peers,owners = {},{}

    def entry(label, va):
        left, = mapped[1,label.casefold()]
        return left,va

    def cls(left,right):
        a, = v.s.base.meta.vmts(c,left)
        record, = classes[right.casefold()]
        b = record['vmt']
        chains = tuple(class_chain(v,pe,at) for pe,at in zip(images,(a,b)))
        canonical = lambda name:name.casefold().replace('osw','gl').replace('txcollection','tglcollection')
        def ancestry(chain):
            field_free = {'TGLCoordinatesUpdateAbleComponent','TGLSceneObject'}
            for i,(name,size) in enumerate(chain):
                if name in field_free and i+1<len(chain):
                    require(size==chain[i+1][1],'Different field-free Delphi class wrapper')
            return [canonical(name) for name,_ in chain if name not in field_free]
        related = tuple(ancestry(chain) for chain in chains)
        require(related[0]==related[1] and chains[0][0][1]==chains[1][0][1],
                'Different native owned extent or hierarchy for '+left)
        return (a,b),record

    def roots(owners,off,target,role):
        require(tuple(call(pe,at+off) for pe,at in zip(images,owners))==target,
                'Different paired scene call '+role)
        return dict(kind='paired_typed_scene_call',roots=owners,offset=off,role=role)

    def get_calls(owners,off):
        return tuple(call(pe,at+off) for pe,at in zip(images,owners))

    def cell(owners,off):
        return tuple(slot(pe,at+off) for pe,at in zip(images,owners))

    def raw(owners,off,h):
        code=bytes.fromhex(h)
        require(all(image_bytes(pe,at+off,len(code))==code for pe,at in zip(images,owners)),
                'Different paired scene instruction at '+str(off))

    def vmt(cls,offs,target,role):
        require(tuple(slot(pe,at+off) for pe,at,off in zip(images,cls,offs))==target,
                'Different virtual scene slot '+role)
        return dict(kind='paired_scene_VMT',class_vmt=cls,slots=offs,role=role)

    def fields(record,values):
        for name,off,typ in values:
            p, = [r for r in record['properties'] if r['name']==name]
            require(p['type']==typ and p['get']==dict(kind='Field',value=off),
                    'Different native scene field '+name)

    def identity(owner,off,label,va,size):
        pair = get_calls(owner,off)
        require(pair[0] in mapped[1,label.casefold()] and pair[1]==va,
                'Different Delphi overload or entry '+label)
        paired_fields(v,c,n,*pair,size)
        fact = dict(roots(owner,off,pair,label),extent=size)
        peers[pair] = fact
        return pair,fact

    base,base_record = cls('TGLBaseSceneObject','TOSWBaseSceneObject')
    scene = source['glscene']
    require(base_record['size']==160 and 'FReservedSceneState : array[0..15] of Byte;' in scene,
            'Different scene object extents')
    define=entry('GLScene.TGLBaseSceneObject.DefineProperties',0x4C9AE0)
    owners[define[1]]=dict(vmt(base,(4,4),define,'DefineProperties(TFiler)'),behaviours=144,effects=148)
    raw(define,28,'8b8390000000')
    raw(define,74,'8b8394000000')
    for name,ofs,number,callback in (
            ('Behaviours',18,0x4C9BD8,'Read'),('Behaviours',24,0x4C9B7C,'Write'),
            ('Effects',64,0x4C9C90,'Read'),('Effects',70,0x4C9C34,'Write')):
        label='GLScene.TGLBaseSceneObject.'+callback+name
        pair=entry(label,number)
        paired_fields(v,c,n,*pair,91)
        require(cell(define,ofs)==pair and 'procedure TGLBaseSceneObject.'+callback+name in scene,
                'Different persisted scene handler '+label)
        text_offset=51 if name=='Behaviours' else 97
        expected=(name+'Data').encode('ascii')+b'\0'
        require(all(ansi_literal(pe,at)[8:]==expected for pe,at in zip(images,cell(define,text_offset))),
                'Different registered scene property name')
        peers[pair]=dict(kind='typed_scene_binary_property_callback',caller=define,operand=ofs,
                         property=name+'Data',direction=callback,extent=91)
        if callback=='Read':
            require(accepted[number]['ranges']==[[number,number+91]],
                    'Different retained read callback interval')
            continue
        owners[number]=peers[pair]
        cls_arg=cell(pair,15)
        writer=tuple(slot(pe,cell_at) for pe,cell_at in zip(images,cls_arg))
        details=abi(*writer)
        require(details['chain'][0][0]=='TWriter','Different scene streaming writer class')
        peers[cls_arg]=dict(details,kind='typed_TWriter_factory')
        coll,parent=identity(pair,53,'XCollection.TXCollection.WriteToFiler',0x4C4780,292)
        require(accepted[coll[1]]['ranges']==[[coll[1],coll[1]+292]],
                'Different accepted collection writer')
        prop_addr=0x4CC3E4 if name=='Behaviours' else 0x4CC430
        getter,_=identity(pair,45,'GLScene.TGLBaseSceneObject.Get'+name,prop_addr,40)
        raw(getter,3,('83bb9000000000' if name=='Behaviours' else '83bb9400000000'))

    progress=entry('GLScene.TGLBaseSceneObject.DoProgress',0x4CBB04)
    owners[progress[1]]=dict(vmt(base,(48,48),progress,'DoProgress(const TProgressTimes)'),
                              behaviours=144,effects=148)
    for name,off,addr,member in (('Behaviours',57,0x4CC900,144),('ObjectEffects',74,0x4CCD00,148)):
        target=entry('GLScene.TGL'+name+'.DoProgress',addr)
        require('procedure TGL'+name+'.DoProgress(const progressTime' in scene and
                image_bytes(c,target[0],16)==bytes.fromhex('535657558bea8bf88b5f0c4b85db7c17') and
                image_bytes(n,target[1],16)==bytes.fromhex('5356578bfa8bf08b5e0c4b83fb007c16') and
                image_bytes(c,target[0]+32,3)==bytes.fromhex('ff512c') and
                image_bytes(n,target[1]+29,3)==bytes.fromhex('ff5134'),
                'Different typed behaviour list iteration '+name)
        peers[target]=dict(roots(progress,off,target,'DoProgress(const TProgressTimes)'),
                           owner_member=member,element_dispatch=[44,52])

    for label,va,off in (('GLScene.TGLCustomSceneObject.Assign',0x4CD084,11),
                         ('GLObjects.TGLQuadricObject.Assign',0x878688,14)):
        cls_name=label.split('.')[1]
        cv,_=cls(cls_name,cls_name.replace('TGL','TOSW',1))
        target=entry(label,va)
        cast=cell(target,off)
        require(tuple(slot(pe,at) for pe,at in zip(images,cast))==cv,'Different assignment class')
        peers[cast]=dict(kind='paired_native_scene_cast',vmt=cv)
        owners[va]=vmt(cv,(8,8),target,'Assign(TPersistent)')

    light,light_record=cls('TGLLightSource','TOSWLightSource')
    fields(light_record,[('SpotDirection',164,'TOSWCoordinates'),('Ambient',192,'TOSWColor'),
                         ('Diffuse',196,'TOSWColor'),('Specular',200,'TOSWColor')])
    destroy=entry('GLScene.TGLLightSource.Destroy',0x4CF5DC)
    owners[destroy[1]]=dict(vmt(light,(-4,-4),destroy,'Destroy'),owned_fields=[164,192,196,200])
    require(slot(c,base[0]-4) in mapped[1,'glscene.tglbasesceneobject.destroy']
            and slot(n,base[1]-4) in native_by_name['glscene.tglbasesceneobject.destroy'],
            'Different inherited light base teardown')

    render,render_record=cls('TGLRenderPoint','TOSWRenderPoint')
    clear=entry('GLScene.TGLRenderPoint.Clear',0x4CF0AC)
    dtor=tuple(slot(pe,at-4) for pe,at in zip(images,render))
    require(dtor[0] in mapped[1,'glscene.tglrenderpoint.destroy'] and
            'FFreeCallBacks[High(FCallBacks)](Self);' in scene and
            'SetLength(FCallBacks, Length(FCallBacks)-1);' in scene,
            'Different callback destruction source')
    offsets=[]
    for pe,at,fn in zip(images,dtor,clear):
        md=Cs(CS_ARCH_X86,CS_MODE_32)
        sites=[i.address-at for i in md.disasm(image_bytes(pe,at,44),at)
               if i.bytes[0]==0xE8 and call(pe,i.address)==fn]
        call_site, = sites
        offsets.append(call_site)
    type_cells=cell(clear,59)
    tables=tuple(slot(pe,at) for pe,at in zip(images,type_cells))
    require(all(image_bytes(pe,desc,2)==b'\x11\x03' and
                image_bytes(pe,desc+5,4)==b'\x08\x00\x00\x00' for pe,desc in zip(images,tables)),
                'Different eight-byte dynamic callback type')
    peers[type_cells]=dict(kind='typed_array_of_method_pointers',element_bytes=8,descriptors=tables)
    owners[clear[1]]=dict(kind='paired_renderpoint_destructor_callback_cleanup',
                          vmt=render,destructors=dtor,call_offsets=offsets,array_fields=[168,172])

    sphere,sphere_record=cls('TGLSphere','TOSWSphere')
    fields(sphere_record,[('Radius',176,'Single'),('Slices',180,'Integer'),('Stacks',184,'Integer')])
    ray=entry('GLObjects.TGLSphere.RayCastIntersect',0x878FEC)
    silhouette=entry('GLObjects.TGLSphere.GenerateSilhouette',0x8790A8)
    owners[ray[1]]=dict(vmt(sphere,(84,100),ray,'RayCastIntersect'),radius=176)
    owners[silhouette[1]]=dict(vmt(sphere,(88,104),silhouette,'GenerateSilhouette'),
                                 dimensions=[176,180,184])
    for scope,off,label,addr,size in (
            (ray,22,'GLScene.TGLBaseSceneObject.AbsoluteToLocal',0x4CA4D8,31),
            (ray,33,'VectorGeometry.SetVector',0x4A229C,23),
            (ray,95,'VectorGeometry.RayCastSphereIntersect',0x4A76EC,262),
            (silhouette,55,'VectorGeometry.VectorCrossProduct',0x4A2A60,50),
            (silhouette,64,'VectorGeometry.VectorLength',0x4A31FC,21),
            (silhouette,220,'VectorGeometry.SinCos',0x4A6644,22),
            (silhouette,245,'VectorGeometry.VectorCombine',0x4A27D0,58),
            (silhouette,257,'VectorLists.TVectorList.AddPoint',0x4AA1FC,33)):
        identity(scope,off,label,addr,size)
    transformed=entry('GLScene.TGLBaseSceneObject.LocalToAbsolute',0x4CA518)
    require('function TGLBaseSceneObject.LocalToAbsolute' in scene and
            image_bytes(c,transformed[0],8)==bytes.fromhex('53565783c4c08bf9') and
            image_bytes(n,transformed[1],9)==bytes.fromhex('5356578bf98bf28bd8') and
            all(get_calls(ray,i)==transformed for i in (120,155)),
            'Different homogeneous local coordinate transform ABI')
    peers[transformed]=dict(kind='paired_homogeneous_scene_transform',caller=ray,
                            native_receiver='TOSWBaseSceneObject',result_argument='ECX',offsets=[120,155])

    for scope,off,label,addr in (
            (ray,64,'VectorGeometry.NormalizeVector',0x4A3418),
            (silhouette,122,'VectorGeometry.NormalizeVector',0x4A328C)):
        pair=get_calls(scope,off)
        require(pair[0] in mapped[1,label.casefold()] and pair[1]==addr,'Different normalization overload')
        (a,end),=accepted[addr]['ranges']
        require(a==addr,'Different retained normalization extent')
        paired_fields(v,c,n,*pair,end-a)
        peers[pair]=dict(roots(scope,off,pair,label),extent=end-a)

    max_target=entry('VectorGeometry.MaxInteger',0x4A6D18)
    peers[max_target]=roots(silhouette,32,max_target,'MaxInteger(Integer,Integer)')
    require(image_bytes(c,max_target[0],6)==bytes.fromhex('39d00f4cc2c3') and
            image_bytes(n,max_target[1],7)==bytes.fromhex('3bd07c028bc2c3'),
            'Different signed two-register integer maximum')

    null_proof,=[r for r in loads(RETAINED[0].read_bytes())['constant_evidence']
                 if r['name']=='C3VectorValues.NullHmgVector']
    for scope,off,name,native_cell,expected in (
        (ray,85,'NullHmgVector',null_proof['native_va'],'00000000000000000000000000000000'),
        (silhouette,47,'XVector',0x8FC834,'0000803f0000000000000000'),
        (silhouette,88,'YVector',0x8FC6BC,'000000000000803f00000000'),
        (silhouette,329,'NullHmgPoint',0x8FC98C,'0000000000000000000000000000803f')):
        pair=cell(scope,off)
        pointers=tuple(slot(pe,at) for pe,at in zip(images,pair))
        data=bytes.fromhex(expected)
        label='vectorgeometry.'+name.casefold()
        require(pair[1]==native_cell and pointers[0] in mapped[2,label]
                and all(image_bytes(pe,va,len(data))==data for pe,va in zip(images,pointers)),
                'Different geometric constant '+name)
        peers[pair]=dict(kind='paired_typed_geometry_vector_reference',symbol=label,
                         storage=pointers,initial_hex=expected)

    factory=cell(silhouette,139)
    vms=tuple(slot(pe,at) for pe,at in zip(images,factory))
    desc=abi(*vms)
    require(desc['chain'][0][0] in ('TGLSilhouette','TOSWSilhouette'),'Different silhouette result object type')
    peers[factory]=dict(desc,kind='paired_silhouette_class_factory')
    ctor=entry('GLSilhouette.TGLSilhouette.Create',0x4C5BF0)
    peers[ctor]=roots(silhouette,143,ctor,'Create silhouette storage')

    for off,label,va,extent,func in (
           (279,'VectorLists.TIntegerList.Add',0x4AA598,54,'TIntegerList'),
           (304,'VectorLists.TIntegerList.Add',0x4AA5D0,70,'TIntegerList'),
           (336,'VectorLists.TVectorList.Add',0x4AA168,56,'TVectorList')):
        target=get_calls(silhouette,off)
        data=[bytearray(image_bytes(pe,addr,extent)) for pe,addr in zip(images,target)]
        differences=[i for i,(a,b) in enumerate(zip(*data)) if a!=b]
        require(target[0] in mapped[1,label.casefold()] and target[1]==va and len(differences)==1
                and tuple(d[differences[0]-2:differences[0]+1] for d in data)==
                    (bytearray.fromhex('ff511c'),bytearray.fromhex('ff5140')),
                'Different typed vector list append growth dispatch')
        left,record=cls(func,func)
        setter=entry('VectorLists.'+func+'.SetCapacity',
                     0x4AA66C if func=='TIntegerList' else 0x4AA250)
        vmt(left,(28,64),setter,'SetCapacity(Integer)')
        peers[target]=dict(roots(silhouette,off,target,label),list_vmt=left,
                           element_bytes=4 if func=='TIntegerList' else 16,growth=setter)
    return peers,owners
