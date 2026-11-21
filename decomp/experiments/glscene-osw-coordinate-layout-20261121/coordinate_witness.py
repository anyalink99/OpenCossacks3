"""Verify the native coordinate prefix and the typed callers of its filer methods."""
from address_link import image_bytes
from runtime_slots import call, slot
from pathlib import Path
from json import loads

HERE = Path(__file__).resolve().parent
EXP = HERE.parent
DATA_PROOFS = (
    EXP/'glscene-data-01/proof.json',
    EXP/'geometry-math-56/proof.json',
)


def facts(v,c,n,mapped,native_by_name,source,classes,abi,class_chain,paired_fields,accepted,require):
    ims = c,n
    peers, owners = {},{}

    def entry(name, right):
        left, = mapped[1,name.casefold()]
        return left,right

    def transported(pair,off,data):
        expected = bytes.fromhex(data)
        require(all(image_bytes(pe,addr+off,len(expected))==expected for pe,addr in zip(ims,pair)),
                'Different coordinate field or ABI instruction at '+str(off))

    def refs(pair,off):
        return tuple(slot(pe,addr+off) for pe,addr in zip(ims,pair))

    def direct(caller, off, target, role):
        require(tuple(call(pe,addr+off) for pe,addr in zip(ims,caller))==target,
                'Different typed coordinate call '+role)
        return dict(kind='paired_typed_coordinate_call',caller=caller,call_offset=off,role=role)

    def class_pair(left, right):
        cv, = v.s.base.meta.vmts(c,left)
        record, = classes[right.casefold()]
        nv = record['vmt']
        require(class_chain(v,c,cv)[0][0]==left and class_chain(v,n,nv)[0][0]==right,
                'Different native coordinate class')
        return (cv,nv),record

    def vslot(vmt, offsets, entry, role):
        require(tuple(slot(pe,a+off) for pe,a,off in zip(ims,vmt,offsets))==entry,
                'Different class dispatch for '+role)
        return dict(kind='paired_coordinate_class_dispatch',class_vmts=vmt,slots=offsets,role=role)

    def independent(entry, count, role):
        require(accepted[entry[1]]['ranges']==[[entry[1],entry[1]+count]],
                'Different accepted coordinate dependency '+role)
        paired_fields(v,c,n,*entry,count)
        return dict(kind='paired_accepted_coordinate_dependency', extent=count,role=role)

    def properties(record, items):
        for name, getter, setter, typ in items:
            prop, = [x for x in record['properties'] if x['name']==name]
            require(prop['get']==getter and (setter is None or prop['set']==setter) and prop['type']==typ,
                    'Different published coordinate property '+name)

    coord, coord_record = class_pair('TGLCoordinates','TOSWCoordinates')
    abi(*coord)
    coords_layout = dict(coordinates_offset=28,coordinates_width=16,default_pointer_offset=44)
    properties(coord_record, [(name,dict(kind='Field',value=28+4*i),None,'Single')
                              for i,name in enumerate('XYZ')])
    text = source['glmisc']
    require(text.index('FStyle : TGLCoordinatesStyle;') < text.index('FCoords : TVector;')
            and 'FCoords:=TGLCoordinates(Source).FCoordselseinherited;' in ''.join(text.split()),
            'Different declared native coordinate field layout')
    assign = entry('GLMisc.TGLCoordinates.Assign',0x89094C)
    class_cell = refs(assign,11)
    require(tuple(slot(pe,addr) for pe,addr in zip(ims,class_cell))==coord,'Different Assign receiver type')
    peers[class_cell] = dict(kind='paired_coordinate_class_cell',vmt=coord)
    owners[assign[1]] = dict(vslot(coord,(8,8),assign,'Assign(TPersistent)'),**coords_layout)

    inertia, inertia_record = class_pair('TGLBInertia','TOSWBInertia')
    properties(inertia_record,[(name,dict(kind='Field',value=off),None,typ) for name,off,typ in (
        ('Mass',12,'Single'),('TranslationSpeed',16,'TOSWCoordinates'),('TurnSpeed',20,'Single'),
        ('RollSpeed',24,'Single'),('PitchSpeed',28,'Single'),('TranslationDamping',32,'TOSWDamping'),
        ('RotationDamping',36,'TOSWDamping'),('DampingEnabled',40,'Boolean'))])
    write_inertia = entry('GLBehaviours.TGLBInertia.WriteToFiler',0x5F19AC)
    read_inertia = entry('GLBehaviours.TGLBInertia.ReadFromFiler',0x5F1A34)
    progress = entry('GLBehaviours.TGLBInertia.DoProgress',0x5F2740)
    vslot(inertia,(16,16),write_inertia,'WriteToFiler(TWriter)')
    owners[read_inertia[1]] = vslot(inertia,(20,20),read_inertia,'ReadFromFiler(TReader)')
    owners[progress[1]] = vslot(inertia,(44,52),progress,'DoProgress(const TProgressTimes)')
    writer = entry('GLMisc.TGLCoordinates.WriteToFiler',0x890980)
    reader = entry('GLMisc.TGLCoordinates.ReadFromFiler',0x8909D0)
    owners[writer[1]] = dict(direct(write_inertia,46,writer,'TranslationSpeed.WriteToFiler'),**coords_layout)
    owners[reader[1]] = dict(direct(read_inertia,38,reader,'TranslationSpeed.ReadFromFiler'),**coords_layout)
    peers[reader] = owners[reader[1]]
    transported(write_inertia,43,'8b4310')
    transported(read_inertia,35,'8b4310')
    base, _ = class_pair('TGLBaseBehaviour','TOSWBaseBehaviour')
    inherited = entry('GLScene.TGLBaseBehaviour.ReadFromFiler',0x4CC5B4)
    peers[inherited] = vslot(base,(20,20),inherited,'inherited ReadFromFiler')
    direct(read_inertia,10,inherited,'ancestor archive version')
    damping = entry('GLBehaviours.TGLDamping.ReadFromFiler',0x5F1780)
    peers[damping] = independent(damping,78,'ReadFromFiler(TReader)')
    for off,field in ((91,32),(101,36)):
        transported(read_inertia,off-3,bytes((0x8b,0x43,field)).hex())
        direct(read_inertia,off,damping,'typed damping reader')

    int_writer = tuple(call(pe,at+11) for pe,at in zip(ims,writer))
    require(int_writer[0] in mapped[1,'classes.twriter.writeinteger']
            and int_writer[1] in native_by_name['classes.twriter.writeinteger'],
            'Different integer writer overload')
    transported(writer,7,'33d28bc7')
    peers[int_writer] = dict(kind='paired_TWriter_WriteInteger_Longint',typed_EDX_zero=writer)
    init = entry('GLMisc.TGLCoordinates.Initialize',0x890910)
    flag = refs(init,18)
    require(flag==refs(writer,18) and flag[0] in mapped[2,'glmisc.vusedefaultsets']
            and 'vUseDefaultSets : Boolean = False;' in text,
            'Different shared default-coordinate flag')
    data_proof = loads(DATA_PROOFS[0].read_bytes())
    init_proof, = [x for x in data_proof['functions'] if x.get('native_va',x.get('va'))==init[1]]
    require(accepted[init[1]]['ranges']==[[init[1],init[1]+57]]
            and init_proof['baseline_sha256']==v.sha(image_bytes(n,init[1],57)),
            'Different accepted coordinate initialization')
    flag_record, = [x for x in init_proof['boundaries'] if x.get('symbol')=='GLMisc.vUseDefaultSets']
    require(flag_record['native_va']==flag[1] and flag_record['size']==1
            and all(v.sha(image_bytes(pe,at,1))==flag_record['initial_sha256'] for pe,at in zip(ims,flag)),
            'Different initialized Boolean flag storage')
    peers[flag] = dict(kind='same_retained_coordinate_default_flag',producer=init,operand=18,extent=1,
                       baseline=flag_record['initial_sha256'])
    equals = tuple(call(pe,at+31) for pe,at in zip(ims,writer))
    require(equals[0] in mapped[1,'vectorgeometry.vectorequals']
            and 'VectorEquals(FPDefaultCoords^, FCoords)' in text,
            'Different homogeneous vector equality overload')
    compare4 = ('8b0a3b08751e8b4a043b480475168b4a083b4808750e8b4a0c3b480c7506b801000000c331c0c3',
                '89c18b023b01751b8b42043b410475138b42083b4108750b8b420c3b410c7503b001c331c0c3')
    require(all(image_bytes(pe,at,len(bytes.fromhex(code)))==bytes.fromhex(code)
                for pe,at,code in zip(ims,equals,compare4)), 'Different complete 4-lane equality ABI')
    peers[equals] = dict(kind='paired_four_DWORD_coordinate_equality',offsets=[0,4,8,12],
                         argument_registers=['EAX','EDX'], result='AL')

    for off,name,naddr,extent in (
            (34,'GLMisc.TGLCoordinates.VectorLength',0x890BDC,18),
            (77,'GLBehaviours.TGLDamping.Calculate',0x5F17D0,133),
            (123,'GLMisc.TGLCoordinates.SetAsVector',0x890CD0,47),
            (149,'GLMisc.TGLCoordinates.Scale',0x890BBC,31),
            (273,'GLMisc.TGLCoordinates.AddScaledVector',0x890B1C,39)):
        fn = entry(name,naddr)
        direct(progress,off,fn,name)
        peers[fn] = independent(fn,extent,name)
    nested = entry('GLBehaviours.ApplyRotationDamping',0x5F26B0)
    peers[nested] = independent(nested,137,'ApplyRotationDamping(var Single)')
    for off in (194,207,220):
        direct(progress,off,nested,'nested ApplyRotationDamping')
    copy4 = tuple(call(pe,at+166) for pe,at in zip(ims,progress))
    require(copy4[0] in mapped[1,'vectorgeometry.setvector'] and copy4[1]==0x4A229C,
            'Different homogeneous copy overload')
    peers[copy4] = independent(copy4,23,'SetVector(var TVector; const TVector)')
    for off in (182,240):
        direct(progress,off,copy4,'homogeneous coordinate copy')

    null_cell = refs(progress,101)
    require(null_cell==refs(progress,175),'Different paired NullHmgVector use')
    retained, = [row for row in loads(DATA_PROOFS[1].read_bytes())['constant_evidence']
                 if row['name']=='C3VectorValues.NullHmgVector']
    null_storage = tuple(slot(pe,at) for pe,at in zip(ims,null_cell))
    require(null_storage[0] in (mapped[2,'vectorgeometry.nullhmgvector'] | mapped[3,'vectorgeometry.nullhmgvector'])
            and null_cell[1]==retained['native_va'] and null_storage[1]==retained['native_pointee']
            and retained['initial_hex']=='00'*16 and retained['width']==16
            and all(image_bytes(pe,at,16)==bytes(16) for pe,at in zip(ims,null_storage)),
            'Different initialized null homogeneous vector storage')
    peers[null_cell] = dict(kind='typed_null_homogeneous_vector_reference',size=16,storage=null_storage)

    owner = entry('GLScene.TGLBaseBehaviour.OwnerBaseSceneObject',0x4CC5C8)
    require(accepted[owner[1]]['ranges']==[[owner[1],owner[1]+14]] and
            image_bytes(c,owner[0],7)==bytes.fromhex('8b40048b4004c3') and
            image_bytes(n,owner[1],14)==bytes.fromhex('8b500485d274048b4204c333c0c3'),
            'Different owner lookup through the typed behaviour collection')
    peers[owner] = direct(progress,248,owner,'registered scene object owner')
    _, native_object = class_pair('TGLBaseSceneObject','TOSWImmaterialSceneObject')
    properties(native_object,[('Position',dict(kind='Field',value=68),None,'TOSWCoordinates')])
    for name,calls,targets in (
            ('TurnAngle',(280,307),(0x4CB5F4,0x4CB524)),
            ('RollAngle',(314,341),(0x4CB604,0x4CB374)),
            ('PitchAngle',(348,375),(0x4CB5E4,0x4CB1B4))):
        properties(native_object,[(name,dict(kind='Static',value=targets[0]),
                                    dict(kind='Static',value=targets[1]),'Single')])
        for action,off,va in zip(('Get','Set'),calls,targets):
            target = entry('GLScene.TGLBaseSceneObject.'+action+name,va)
            peers[target] = dict(direct(progress,off,target,action+name),value_type='Single',
                                 property=name,native_class=native_object['name'])
    return peers, owners
