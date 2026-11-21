"""Prove ABI for OSW filer callbacks and nested damping code."""
from address_link import image_bytes, relocation_types
from runtime_slots import call, slot
from struct import unpack


def dynamic(image, vmt, selector):
    table = slot(image,vmt-48)
    count, = unpack('<H',image_bytes(image,table,2))
    if not 0 < count <= 512:
        raise ValueError('Invalid Delphi dynamic table size')
    ids = unpack('<'+'h'*count,image_bytes(image,table+2,count*2))
    if ids.count(selector)!=1:
        raise ValueError('Nonunique Delphi dynamic method selector')
    return slot(image,table+2+count*2+4*ids.index(selector))


def facts(v, c, n, mapped, native_by_name, source, classes, abi, class_chain, paired_fields, accepted, require):
    images = c,n
    peers, owners = {},{}

    def at(name, right):
        left, = mapped[1,name.casefold()]
        return left,right

    def name_is(name, addr):
        require(native_by_name[name.casefold().replace('osw','gl')]=={addr},
                'Different filer identity '+name)

    def klass(old, new):
        left, = v.s.base.meta.vmts(c,old)
        record, = classes[new.casefold()]
        right = record['vmt']
        chains = tuple(class_chain(v,pe,va) for pe,va in zip(images,(left,right)))
        require([name.casefold().replace('osw','gl').replace('txcollection','tglcollection')
                 for name,_ in chains[0]] ==
                [name.casefold().replace('osw','gl').replace('txcollection','tglcollection')
                 for name,_ in chains[1]], 'Different filer class ancestry')
        return (left,right),record,chains

    def direct(caller, offset, target, role):
        require(tuple(call(pe,va+offset) for pe,va in zip(images,caller))==target,
                'Different paired filer call '+role)
        return dict(kind='paired_typed_filer_call',caller=caller,offset=offset,role=role)

    def vslot(cls, offsets, target, signature):
        require(tuple(slot(pe,va+off) for pe,va,off in zip(images,cls,offsets))==target,
                'Different typed VMT filer slot '+signature)
        return dict(kind='paired_filer_VMT',vmt=cls,offsets=offsets,signature=signature)

    def slot_pair(cls, dynamic_id, virtual_off, target, signature):
        require(dynamic(c,cls[0],dynamic_id)==target[0] and slot(n,cls[1]+virtual_off)==target[1],
                'Different dynamic and virtual filer slot '+signature)
        return dict(kind='paired_filer_dispatch',vmt=cls,compiled_DMT=dynamic_id,
                    native_VMT=virtual_off,signature=signature)

    def raw(pair, offset, bytes_hex):
        signature = bytes.fromhex(bytes_hex)
        require(all(image_bytes(pe,va+offset,len(signature))==signature for pe,va in zip(images,pair)),
                'Different filer instruction at '+str(offset))

    if 'glbehaviours' in source:
        cls, r, chains = klass('TGLBInertia','TOSWBInertia')
        require(chains[0][0][1]==chains[1][0][1]==44,'Different inertial object extent')
        write = at('GLBehaviours.TGLBInertia.WriteToFiler',0x5F19AC)
        props = {'Mass':(12,'Single'),'TranslationSpeed':(16,'TOSWCoordinates'),
                 'TurnSpeed':(20,'Single'),'RollSpeed':(24,'Single'),'PitchSpeed':(28,'Single'),
                 'DampingEnabled':(40,'Boolean'),'TranslationDamping':(32,'TOSWDamping'),
                 'RotationDamping':(36,'TOSWDamping')}
        for name,(offset,typ) in props.items():
            prop, = [p for p in r['properties'] if p['name']==name]
            require(prop['get']==dict(kind='Field',value=offset) and prop['type']==typ,
                    'Different inertia filer field '+name)
        owners[write[1]] = dict(vslot(cls,(16,16),write,'WriteToFiler(writer: TWriter)'), fields=props)
        base,_,_ = klass('TGLBaseBehaviour','TOSWBaseBehaviour')
        base_write = at('GLScene.TGLBaseBehaviour.WriteToFiler',0x4CC59C)
        peers[base_write] = vslot(base,(16,16),base_write,'inherited WriteToFiler(writer: TWriter)')
        direct(write,10,base_write,'ancestor archive version')

        coord = at('GLMisc.TGLCoordinates.WriteToFiler',0x890980)
        direct(write,46,coord,'TranslationSpeed.WriteToFiler(writer)')
        require('TranslationSpeed.WriteToFiler(writer);' in source['glbehaviours']
                and 'procedure TGLCoordinates.WriteToFiler(writer : TWriter);' in source['glmisc'],
                'Different typed coordinate filer source')
        raw(write,43,'8b4310')
        for off, name, dest in ((11,'WriteInteger',0x42C238),(49,'WriteBoolean',0x42BA14),
                                 (68,'Write',0x42B928)):
            label = ('Classes.TWriter.'+name).casefold()
            target = tuple(call(pe,start+off) for pe,start in zip(images,coord))
            require(target[0] in mapped[1,label] and target[1]==dest
                    and dest in native_by_name[label], 'Different typed TWriter operation '+name)
            if name=='WriteInteger':
                raw(coord,7,'33d28bc7')
                raw(write,15,'33d28bc6')
                peers[target] = direct(write,19,target,'TWriter.WriteInteger(Longint) archive version')
        for pe,va,disp in zip(images,coord,(0x18,0x1c)):
            require(all(image_bytes(pe,va+d,3)==bytes((0x8d,0x56,disp)) for d in (25,58)) and
                    image_bytes(pe,va+61,7)==bytes.fromhex('b9100000008bc7'),
                    'Different 16-byte coordinate filer payload')
        peers[coord] = dict(kind='paired_coordinate_filer_typed_writer', caller=write,
                            operand=47, native_vector=28, compiled_vector=24, vector_bytes=16)

        damping = at('GLBehaviours.TGLDamping.WriteToFiler',0x5F16F8)
        paired_fields(v,c,n,*damping,132)
        require(accepted[damping[1]]['ranges']==[[damping[1],damping[1]+132]],
                'Different accepted damping serialization body')
        for offset, field_offset in [(117,32),(127,36)]:
            raw(write,offset-3,bytes((0x8b,0x43,field_offset)).hex())
            direct(write,offset,damping,'typed damping serializer')
        peers[damping] = dict(kind='exact_accepted_typed_damping_serializer',extent=132,
                              callers=[dict(entry=write,operands=[118,128])])
        progress = at('GLBehaviours.TGLBInertia.DoProgress',0x5F2740)
        nested = at('GLBehaviours.ApplyRotationDamping',0x5F26B0)
        scope = vslot(cls,(44,52),progress,'DoProgress(const progressTime: TProgressTimes)')
        require('RotationDamping.Calculate(rotationSpeed, progressTime.deltaTime)' in source['glbehaviours'],
                'Different nested source context')
        for off,field in ((194,20),(207,24),(220,28)):
            direct(progress,off,nested,'nested ApplyRotationDamping')
            raw(progress,off-7,bytes((0x55,0x8b,0x45,0xfc,0x83,0xc0,field)).hex())
        owners[nested[1]] = dict(scope,kind='paired_nested_inertia_damping',caller=progress,calls=[194,207,220],
                                  field_offsets=[20,24,28],damping_offset=36)
        calc = at('GLBehaviours.TGLDamping.Calculate',0x5F17D0)
        paired_fields(v,c,n,*calc,133)
        require(accepted[calc[1]]['ranges']==[[calc[1],calc[1]+133]],
                'Different accepted typed damping calculation')
        direct(nested,48,calc,'forward angular damping')
        direct(nested,107,calc,'reverse angular damping')
        peers[calc] = dict(kind='exact_accepted_typed_damping_calculation',extent=133,
                           caller=nested,call_offsets=[48,107])
        return peers,owners

    particle,_,prefix = klass('TGLParticle','TOSWParticle')
    listing,_,_ = klass('TGLParticleList','TOSWParticleList')
    parent,_,_ = klass('TPersistentObject','TPersistentObject')
    abi(*listing)
    abi(*parent)
    writer,_,_ = klass('TVirtualWriter','TVirtualWriter')
    reader,_,_ = klass('TVirtualReader','TVirtualReader')
    abi(*writer)
    abi(*reader)
    write = at('GLParticleFX.TGLParticle.WriteToFiler',0x888D3C)
    read = at('GLParticleFX.TGLParticle.ReadFromFiler',0x888D94)
    read_list = at('GLParticleFX.TGLParticleList.ReadFromFiler',0x888EA0)
    owners[write[1]] = slot_pair(particle,-4,32,write,'WriteToFiler(writer: TVirtualWriter)')
    owners[read[1]] = slot_pair(particle,-5,36,read,'ReadFromFiler(reader: TVirtualReader)')
    owners[read_list[1]] = slot_pair(listing,-5,36,read_list,'ReadFromFiler(reader: TVirtualReader)')
    require(min(chain[0][1] for chain in prefix)>=56,'Different stored particle layout extent')
    text = source['glparticlefx']
    for left,right in (('WriteInteger(FID)','FID:=ReadInteger'),('Write(FPosition, SizeOf(FPosition))','Read(FPosition, SizeOf(FPosition))'),
                       ('Write(FVelocity, SizeOf(FVelocity))','Read(FVelocity, SizeOf(FVelocity))'),
                       ('WriteFloat(FCreationTime)','FCreationTime:=ReadFloat')):
        require(left in text and right in text,'Different reciprocal persistent particle source')
    for target, checks in ((write,((25,'8b5308'),(35,'8d5314b90c000000'),(50,'8d5320b90c000000'),(65,'dd4330'))),
                           (read,((34,'894308'),(37,'8d5314b90c000000'),(52,'8d5320b90c000000'),(74,'dd5b30')))):
        for off, encoded in checks:
            raw(target,off,encoded)
        owners[target[1]].update(fields={'ID':[8,4],'Position':[20,12],'Velocity':[32,12],'CreationTime':[48,8]},
                                  instance_extents=[chain[0][1] for chain in prefix])
    for method,native,selector,off,caller in (
            ('WriteToFiler',0x89D868,-4,32,write),('ReadFromFiler',0x89D86C,-5,36,read)):
        inherited = at('PersistentClasses.TPersistentObject.'+method,native)
        peers[inherited] = slot_pair(parent,selector,off,inherited,'inherited '+method)
        direct(caller,11,inherited,'inherited '+method)
        raw(inherited,0,'c3')
    error = at('PersistentClasses.TPersistentObject.RaiseFilerException',0x89D870)
    require(accepted[error[1]]['ranges']==[[error[1],error[1]+209]] and
            paired_fields(v,c,n,*error,209), 'Different accepted filer exception routine')
    direct(read,84,error,'unsupported particle archive version')
    peers[error] = dict(kind='same_accepted_filer_exception',extent=209,method='RaiseFilerException')
    return peers,owners
