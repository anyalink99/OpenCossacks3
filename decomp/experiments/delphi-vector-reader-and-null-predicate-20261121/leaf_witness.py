"""Check mixed Delphi dispatch and the typed callers of the null-vector predicate."""
from address_link import address_fields, image_bytes, readonly_literal
from runtime_slots import call, slot


def retained(v, require, n, installed, accepted, va, size):
    row=installed[va]
    require(row['size']==size and accepted[va]['ranges']==[[va,va+size]]
            and row['baseline_sha256']==v.sha(image_bytes(n,va,size)),
            'Different retained native vector proof')
    return row


def reader(v, helper, c, n, mapped, idr, accepted, installed, row, messages):
    require=helper.require
    ca,va=row['compiled_va'],row['va']
    cv,nv=v.s.class_identity(c,n,'TBaseVectorList')
    cb,nb=v.s.class_identity(c,n,'TBaseList')
    require(va==0x4A9828 and idr['oswvectorlists.sub_004a9828']=={va},
            'Different complete native vector-reader entry')
    cm=messages(v,c,cv)
    bm=messages(v,c,cb)
    require(cm[-5]==ca and slot(n,nv+36)==va
            and slot(n,nv+32)==0x4A9810 and cm[-4] in mapped[1,'vectorlists.tbasevectorlist.writetofiler'],
            'Different adjacent reader/writer overrides')
    prior=retained(v,require,n,installed,accepted,0x4A9810,21)
    wc,nw=cm[-4],0x4A9810
    writer_c,writer_n=(bytearray(image_bytes(pe,at,21)) for pe,at in ((c,wc),(n,nw)))
    require(call(c,wc+5)==bm[-4] and call(n,nw+5)==slot(n,nb+32)
            and prior['link_proof']['patches'][0]['native_target']==slot(n,nb+32),
            'Different inherited writer used to align the pair')
    writer_c[6:10]=writer_n[6:10]=bytes(4)
    require(writer_c==writer_n,'Different retained filer writer CFG')
    base,exc=0x4A9554,0x89D870
    base_record=retained(v,require,n,installed,accepted,base,94)
    error_record=retained(v,require,n,installed,accepted,exc,209)
    base_c,error_c=call(c,ca+10),call(c,ca+30)
    require(base_c==bm[-5] and base_c in mapped[1,'vectorlists.tbaselist.readfromfiler']
            and call(n,va+10)==slot(n,nb+36)==base
            and error_c in mapped[1,'persistentclasses.tpersistentobject.raisefilerexception']
            and call(n,va+30)==exc and call(c,base_c+86)==error_c and call(n,base+86)==exc
            and any(q['offset']==87 and q['native_target']==exc for q in base_record['link_proof']['patches']),
            'Different retained base reader or inherited typed error path')
    owner=dict(kind='paired_vector_reader_writer_overrides', compiled_receiver=cv,native_receiver=nv,
               compiled_selectors=[-4,-5],native_slots=[32,36],native_writer_sha256=prior['baseline_sha256'])
    return owner,{
        (base_c,base):dict(kind='paired_retained_vector_base_reader',native_sha256=base_record['baseline_sha256']),
        (error_c,exc):dict(kind='retained_typed_filer_error',native_sha256=error_record['baseline_sha256']),
    }


def null_vector(v, helper, c, n, mapped, idr, accepted, installed, row, metadata, scene, misc):
    require=helper.require
    ca,va=row['compiled_va'],row['va']
    require(va==0x4A38BC and idr['_unit87.sub_004a38bc']=={va}
            and metadata['input_sha256']==v.sha(n.__data__),
            'Different native vector null-test identity inputs')
    coords,=[q for q in metadata['classes'] if q['name']=='TOSWCoordinates']
    scene_n,=[q for q in metadata['classes'] if q['name']=='TOSWImmaterialSceneObject']
    floats={prop['name']:prop['get'] for prop in coords['properties'] if prop['type']=='Single'}
    require([floats[k] for k in ('X','Y','Z')]==[dict(kind='Field',value=k) for k in (28,32,36)]
            and 'FCoords : TVector;' in misc and 'TGLCoordinates = class (TGLUpdateAbleObject)' in misc,
            'Different independently typed native affine coordinate offsets')
    owner_meta={p['name']:p for p in scene_n['properties']}
    setters=[]
    setter=retained(v,require,n,installed,accepted,0x890C10,39)
    for prop,root,field in (('Direction',0x4CC354,72),('Up',0x4CC37C,76)):
        croot,=mapped[1,'glscene.tglbasesceneobject.set'+prop.casefold()]
        info=owner_meta[prop]
        require(info['type']=='TOSWCoordinates' and info['set']==dict(kind='Static',value=root)
                and info['get']==dict(kind='Field',value=field)
                and idr['oswscene.toswimmaterialsceneobject.set'+prop.casefold()]=={root}
                and f'procedure TGLBaseSceneObject.Set{prop}(AVector: TGLCoordinates);' in scene,
                'Different scoped affine-vector setter identity')
        x,y=(bytearray(image_bytes(pe,at,38)) for pe,at in ((c,croot),(n,root)))
        require(call(c,croot+9)==ca and call(n,root+9)==va
                and call(c,croot+30) in mapped[1,'glmisc.tglcoordinates.setvector']
                and call(n,root+30)==0x890C10, 'Different typed vector predicate or update case')
        for idx,old,new in ((8,24,28),(20,24,28),(23,28,32),(26,32,36)):
            require(x[idx]==old and y[idx]==new,'Different paired affine-vector field in setter')
            x[idx]=new
        for idx in (10,31):
            x[idx:idx+4]=y[idx:idx+4]=bytes(4)
        require(x==y,'Different full setter instructions outside the typed field offset')
        setters.append(dict(native=root,property=prop,operand=10,field=field,paired_instruction_sha256=v.sha(y)))
    literal_c,literal_n=ca+52,va+52
    require(readonly_literal(c,literal_c,4)==readonly_literal(n,literal_n,4)==bytes(4)
            and all((a.target,b.target)==(literal_c,literal_n) and a.literal_read and b.literal_read
                    for a,b in zip(row['compiled_fields_raw'],row['native_fields_raw']) if not a.relative),
            'Different complete compiler-produced affine zero constant')
    owner=dict(kind='paired_native_RTTI_affine_setters',setters=setters,native_xyz=[28,32,36],
               compiled_xyz=[24,28,32],retained_setter_sha256=setter['baseline_sha256'])
    return owner,{(literal_c,literal_n):dict(kind='complete_readonly_Single_zero',size=4,sha256=v.sha(bytes(4)))}
