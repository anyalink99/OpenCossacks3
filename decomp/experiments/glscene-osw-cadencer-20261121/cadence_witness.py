"""Verify cadencer dispatch, owned subscription storage and published fields."""
from address_link import image_bytes
from runtime_slots import call,slot


def facts(v,c,n,mapped,native_by_name,source,classes,abi,class_chain,paired_fields,require):
    images=(c,n)
    support,owners={},{}
    code=source['glcadencer']
    fire=source['glfirefx']

    def at(label,address,confirm=None):
        left,=mapped[1,label]
        if confirm:
            require(native_by_name[confirm]=={address},'Different native typed entry '+confirm)
        return left,address

    def direct(roots,off,dest,role):
        require(tuple(call(image,start+off) for image,start in zip(images,roots))==dest,
                'Different cadencer call '+role)
        fact=dict(kind='typed_cadencer_call',roots=roots,offset=off,role=role)
        support[dest]=fact
        return fact

    def encoded(pair,off,raw):
        require(all(image_bytes(pe,entry+off,len(raw))==raw for pe,entry in zip(images,pair)),
                'Different typed field instruction at '+str(off))

    def klass(compiled,native):
        cv,=v.s.base.meta.vmts(c,compiled)
        record,=classes[native.casefold()]
        nv=record['vmt']
        require([name.casefold().replace('osw','gl') for name,_ in class_chain(v,c,cv)] ==
                [name.casefold().replace('osw','gl') for name,_ in class_chain(v,n,nv)],
                'Different cadencer class ancestry')
        return (cv,nv),record

    def prop(record,name,get,field,value):
        row,=[q for q in record['properties'] if q['name']==name]
        require(row['get']==dict(kind='Field',value=get)
                and (field is None or row[field]==dict(kind='Static',value=value)),
                'Different cadencer published '+name+' property')
        return row

    def vmt_owner(pair,cls,offset):
        require(tuple(slot(pe,vmt+offset) for pe,vmt in zip(images,cls))==pair,
                'Different VMT entry for cadencer callback')
        owners[pair[1]]=dict(kind='paired_cadencer_VMT_entry',vmt=cls,offset=offset)

    cad,record=klass('TGLCadencer','TOSWCadencer')
    destroy=at('glcadencer.tglcadencer.destroy',0x50AB70,'glcadencer.tglcadencer.destroy')
    notify=at('glcadencer.tglcadencer.notification',0x50AC1C,'glcadencer.tglcadencer.notification')
    loaded=at('glcadencer.tglcadencer.loaded',0x50AC54,'glcadencer.tglcadencer.loaded')
    store=at('glcadencer.tglcadencer.storetimemultiplier',0x50AE08)
    mode=at('glcadencer.tglcadencer.setmode',0x50AE20,'glcadencer.tglcadencer.setmode')
    restart=at('glcadencer.tglcadencer.restartasap',0x50AC78)
    unregister=at('glcadencer.unregisterasapcadencer',0x50A7A0)
    for target,offset in ((destroy,-4),(notify,16),(loaded,12)):
        vmt_owner(target,cad,offset)
    timing=prop(record,'TimeMultiplier',56,'stored',store[1])
    require(timing['type']=='Double' and 'Result:=(FTimeMultiplier<>1);' in code,
            'Different stored Double time multiplier test')
    encoded(store,2,b'\xdd\x42\x38')
    owners[store[1]]=dict(kind='native_TimeMultiplier_stored_selector',vmt=cad,field=56, width=8)
    direct(mode,19,unregister,'SetMode leaves previous ASAP cadence')
    direct(destroy,13,unregister,'destructor leaves previous ASAP cadence')
    direct(mode,29,restart,'SetMode restarts cadence')
    direct(loaded,12,restart,'Loaded restarts cadence')

    subscribe=at('glcadencer.tglcadencer.subscribe',0x50ABAC)
    unsubscribe=at('glcadencer.tglcadencer.unsubscribe',0x50ABEC)
    fire_set=at('glfirefx.tglfirefxmanager.setcadencer',0x885844,'glfirefx.tglfirefxmanager.setcadencer')
    fire_v,fire_class=klass('TGLFireFXManager','TOSWFireFXManager')
    prop(fire_class,'Cadencer',64,'set',fire_set[1])
    encoded(fire_set,6,bytes.fromhex('8b4340'))
    encoded(fire_set,26,bytes.fromhex('894340'))
    require('FCadencer.UnSubscribe(Self)' in fire and 'FCadencer.Subscribe(Self)' in fire,
            'Different fire manager subscription source')
    direct(fire_set,19,unsubscribe,'FireFXManager removes previous subscriber')
    owners[subscribe[1]]=direct(fire_set,35,subscribe,'FireFXManager registers new subscriber')
    owners[fire_set[1]]=dict(kind='FireFXManager_Cadencer_property_setter',vmt=fire_v,field=64)

    require('FSubscribedCadenceableComponents:=TList.Create;' in code
            and 'FSubscribedCadenceableComponents.Free;' in code
            and 'FSubscribedCadenceableComponents.Remove(AComponent);' in code,
            'Different cadence list construction and destruction source')
    encoded(subscribe,24,bytes.fromhex('894330'))
    encoded(destroy,18,bytes.fromhex('8b4630'))
    encoded(destroy,28,bytes.fromhex('894630'))
    encoded(notify,24,bytes.fromhex('8b4630'))
    prop(record,'Scene',52,None,None)
    encoded(notify,14,bytes.fromhex('3b7e34'))
    encoded(notify,21,bytes.fromhex('894634'))
    for target in (destroy,notify,subscribe):
        owners[target[1]].update(list_offset=48,scene_offset=52)
    cells=tuple(slot(pe,entry+15) for pe,entry in zip(images,subscribe))
    list_vmt=tuple(slot(pe,at) for pe,at in zip(images,cells))
    desc=abi(*list_vmt)
    require(desc['chain'][0]==('TList',16),'Different subscriber collection type')
    support[cells]=dict(desc,kind='TList_subscriber_factory')
    free_c,=mapped[1,'classes.tcomponent.freenotification']
    if paired_fields(v,c,n,free_c,0x42E490,81):
        require((call(c,free_c+67),call(n,0x42E490+67))==(free_c,0x42E490),
                'Different reciprocal TComponent notification binding')
        support[free_c,0x42E490]=dict(kind='paired_TComponent_FreeNotification',
                                   full_extent=81,recursive_operand=68)

    custom,custom_class=klass('TGLCustomCadencedComponent','TOSWCustomCadencedComponent')
    cset=at('glcadencer.tglcustomcadencedcomponent.setcadencer',0x50B7A4)
    derived,=classes['toswcadencedcomponent']
    require(derived['parent']==custom[1] and derived['size']==custom_class['size']==52,
            'Different native concrete cadence component inheritance')
    prop(derived,'Cadencer',48,'set',cset[1])
    encoded(cset,6,bytes.fromhex('8b4330'))
    encoded(cset,26,bytes.fromhex('894330'))
    owners[cset[1]]=dict(kind='derived_Cadencer_property_setter',vmt=custom,
                         native_concrete_vmt=derived['vmt'],field=48)
    dtor=at('glcadencer.tglcustomcadencedcomponent.destroy',0x50B748)
    notification=at('glcadencer.tglcustomcadencedcomponent.notification',0x50B778)
    for target,off in ((dtor,-4),(notification,16)):
        vmt_owner(target,custom,off)
    direct(dtor,15,cset,'cadence destructor unregisters itself')
    direct(notification,23,cset,'cadence notification clears typed component')
    for label,scope,off,cls in (('custom',notification,34,custom),
            ('fire',at('glfirefx.tglfirefxmanager.notification',0x8858F0,'glfirefx.tglfirefxmanager.notification'),50,fire_v)):
        vmt_owner(scope,cls,16)
        ancestor=tuple(slot(pe,slot(pe,vmt-36)) for pe,vmt in zip(images,cls))
        inherited=tuple(slot(pe,vmt+16) for pe,vmt in zip(images,ancestor))
        direct(scope,off,inherited,'inherited Notification for '+label)
        owners[scope[1]]['inherited_notification_VMT']=ancestor
        if label=='fire':
            prop(fire_class,'Renderer',124,'set',0x88550C)
            require('AComponent=FReference then Reference:=nil;' in ' '.join(fire.split()),
                    'Different inherited source renderer ownership hook')
            encoded(scope,30,bytes.fromhex('3b7e7c'))
            direct(scope,39,at('glfirefx.tglfirefxmanager.setreference',0x88550C),'remove renderer')
    return support,owners
