"""Independent field and dynamic slot evidence for the methods using a base layout."""
import re

from address_link import image_bytes
from runtime_slots import slot


def normalized(symbol):
    name = symbol.casefold().replace('osw', 'gl')
    name = name.replace('txcollection','tglcollection')
    prefixes = {'xcollection.':'glcollection.', 'persistentclasses.':'glpersistentclasses.',
                'applicationfileio.':'glapplicationfileio.'}
    prefix, dot, tail = name.partition('.')
    return prefixes[prefix+'.']+tail if dot and prefix+'.' in prefixes else name


def method(v, c, native, ca, va, cv, nv, cls, name, src, source, class_rows,
           class_chain, messages, require, cf, nf):
    cchain, nchain = class_chain(v,c,cv), class_chain(v,native,nv)
    require([normalized(q[0]) for q in cchain] == [normalized(q[0]) for q in nchain],
            'Unmatched class ancestry')
    klass, = [q for q in class_rows[cls.casefold()] if q['vmt']==nv]
    require(klass['size']==nchain[0][1], 'Different pinned class instance size')
    detail = dict(kind='paired_class_and_method_ABI',compiled_vmt=cv,native_vmt=nv,
                  compiled_chain=cchain,native_chain=nchain)
    support = {}
    condition = nchain[0][1]==cchain[0][1]
    if name in ('glscene.tglbehaviours.getnamepath','glscene.tglobjecteffects.getnamepath'):
        require(src['declaration'].casefold().endswith('.getnamepath : string;')
                and messages(v,c,cv)[-2]==ca and messages(v,native,nv)[-2]==va
                and [q['address'] for q in klass['dynamic_methods'] if q['index']==-2]==[va],
                'Different GetNamePath DMT entry')
        for pe, at in ((c,ca),(native,va)):
            data=image_bytes(pe,at,156)
            require(data.count(bytes.fromhex('66beffff'))==2 and data.count(bytes.fromhex('66befeff'))==1,
                    'Different GetOwner and GetNamePath selectors')
        detail.update(dynamic_owner=-2, borrowed_vmt_only=True, queried_selectors=[-1,-2])
        condition = True
    elif name == 'glparticlefx.tpfxlifecolor.getdisplayname':
        relevant={'ColorInner':(12,'TOSWColor'),'ColorOuter':(16,'TOSWColor'),'LifeTime':(20,'Single')}
        for field,(offset,typ) in relevant.items():
            prop, = [q for q in klass['properties'] if q['name']==field]
            require(prop['type']==typ and prop['get']=={'kind':'Field','value':offset},
                    'Different native LifeColor field '+field)
        colors, = class_rows['toswcolor']
        channels={}
        for offset, field in zip(range(24,40,4), ('Red','Green','Blue','Alpha')):
            prop, = [q for q in colors['properties'] if q['name']==field]
            require(prop['type']=='Single' and prop['get']=={'kind':'Field','value':offset},
                    'Different native color channel '+field)
            channels[field]=offset
            require('ColorInner.'+field in source and 'ColorOuter.'+field in source,
                    'Different original Format argument '+field)
        for pe,at in ((c,ca),(native,va)):
            require(image_bytes(pe,at+15,3)==bytes.fromhex('d94314')
                    and image_bytes(pe,at+36,3)==bytes.fromhex('8b730c')
                    and image_bytes(pe,at+123,3)==bytes.fromhex('8b7b10'),
                    'Different LifeColor field operands')
        detail.update(typed_native_fields=relevant,channels=channels,touched_prefix=24)
        condition=True
    elif name=='glparticlefx.tpfxlifecolor.destroy':
        for offset,field in ((12,'ColorInner'),(16,'ColorOuter')):
            prop, = [q for q in klass['properties'] if q['name']==field]
            require(prop['type']=='TOSWColor' and prop['get']=={'kind':'Field','value':offset},
                    'Different LifeColor destructor ownership field')
            require('F'+field+'.Free;' in source,'Different source managed color field')
        detail.update(freed_fields={'ColorInner':12,'ColorOuter':16},touched_prefix=20)
        condition=True
    elif src['declaration'].casefold().startswith('destructor '):
        source_code=source.splitlines()[src['first_line']-1:src['end_line']-1]
        body=re.sub(r'//[^\n]*','\n','\n'.join(source_code))
        if re.search(r'(?is)\bbegin\s+inherited Destroy;\s+end;',body):
            detail['inherited_only']=True
            condition=True
    require(condition, 'Unproved accessed prefix for differing class instance size')

    if src['declaration'].casefold().startswith('destructor '):
        require((slot(c,cv-4),slot(native,nv-4))==(ca,va), 'Different native destructor dispatch slot')
        detail['vmt_slot'] = -4
        parent_c,parent_n = (slot(c,slot(c,cv-36)),slot(native,slot(native,nv-36)))
        targets = slot(c,parent_c-4),slot(native,parent_n-4)
        if any((a.target,b.target)==targets and a.kind==b.kind=='relative_branch' for a,b in zip(cf,nf)):
            require('inherited Destroy' in source,'Different source base destructor invocation')
            support[targets]=dict(kind='paired_inherited_destructor_slot',
                                  compiled_parent_vmt=parent_c,native_parent_vmt=parent_n,slot=-4)
    return detail,support
