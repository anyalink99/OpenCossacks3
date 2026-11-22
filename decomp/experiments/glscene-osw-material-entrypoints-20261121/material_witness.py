"""Bound OSW material ownership through named callers, VMTs and source fields."""
from address_link import image_bytes
from runtime_slots import call,slot


def facts(v,c,n,mapped,native_by_name,source,class_rows,class_pair,class_chain,require):
    images=(c,n)
    slots, owners={},{}
    script=source['gltexture']

    def at(label,va,alias=None):
        ca, = mapped[1,'gltexture.'+label]
        if alias:
            require(native_by_name['gltexture.'+alias]=={va}, 'Different native material root '+alias)
        return ca,va

    def pair(scope, offsets, target, role):
        if isinstance(offsets,int):
            offsets=(offsets,offsets)
        require(tuple(call(pe,p+off) for pe,p,off in zip(images,scope,offsets))==target,
                'Different material call '+role)
        result=dict(kind='typed_material_call',callers=scope,offsets=offsets,role=role)
        slots[target]=result
        return result

    def paired_bytes(scope, offset, encoded):
        require(all(image_bytes(pe,p+offset,len(encoded))==encoded for pe,p in zip(images,scope)),
                'Different concrete material field operand at '+str(offset))

    def check_class(left,right,offset):
        ca, = v.s.base.meta.vmts(c,left)
        klass, = class_rows[right.casefold()]
        old,new=class_chain(v,c,ca),class_chain(v,n,klass['vmt'])
        require(old[0][0]==left and new[0]==(right,klass['size'])
                and old[0][1]>=offset and new[0][1]>=offset
                and [name.casefold().replace('osw','gl') for name,_ in old]
                ==[name.casefold().replace('osw','gl') for name,_ in new], 'Different material class or accessed extent')
        return ca,klass

    def property_field(klass,name,offset):
        prop, = [r for r in klass['properties'] if r['name']==name]
        require(prop['get']==dict(kind='Field',value=offset),'Different native published field '+name)
        return prop

    ctor=at('tgllibmaterial.create',0x4EFDE0,'tgllibmaterial.create')
    named_hash=at('tgllibmaterial.computenamehashkey',0x4F076C)
    set_name=at('tgllibmaterial.setname',0x4F0798,'tgllibmaterial.setname')
    make_name=at('tgllibmaterials.makeuniquename',0x4F0C3C)
    get_material=at('tgllibmaterials.getlibmaterialbyname',0x4F0D48)
    cv,material=check_class('TGLLibMaterial','TOSWLibMaterial',113)
    prop=property_field(material,'Name',16)
    require(prop['set']==dict(kind='Static',value=set_name[1])
            and 'FNameHashKey:=ComputeNameHashKey(FName);' in script,
            'Different published setter and private hash source')
    paired_bytes(ctor,63,bytes.fromhex('89470c'))
    paired_bytes(ctor,92,bytes.fromhex('8b5710'))
    paired_bytes(ctor,102,bytes.fromhex('894714'))
    paired_bytes(set_name,128,bytes.fromhex('894314'))
    pair(ctor,97,named_hash,'initial Name hash of string field')
    owners[named_hash[1]]=pair(set_name,123,named_hash,'static Name hash used by setter')
    pair(ctor,76,make_name,'unique construction name')
    owners[make_name[1]]=pair(set_name,78,make_name,'unique replacement name')
    pair(set_name,61,get_material,'name lookup before rename')
    pair(make_name,80,get_material,'name lookup while retrying unique name')
    owners[set_name[1]]=dict(kind='published_material_Name_setter',class_vmt=[cv,material['vmt']],
                             name_offset=16,hash_offset=20,native_property=prop)

    set_shader=at('tgllibmaterial.setshader',0x4F08C4,'tgllibmaterial.setshader')
    set_two=at('tgllibmaterial.settexture2name',0x4F0888,'tgllibmaterial.settexture2name')
    notify=at('tgllibmaterial.notifyusers',0x4F054C)
    notify_tex=at('tgllibmaterial.notifyusersoftexmapchange',0x4F0620)
    require('if notifying then Exit;' in script and 'userList:=TList.Create;' in script
            and 'TGLLibMaterial(userList[i]).NotifyUsers;' in script,
            'Different source material list and recursion guard')
    pair(set_two,49,notify,'notify users after second texture name')
    owners[notify[1]]=pair(set_shader,42,notify,'notify users after assigning shader')
    disabled=at('tgltexture.setdisabled',0x4EC124,'tgltexture.setdisabled')
    material_tex=at('tglmaterial.notifytexmapchange',0x4EFCD4)
    pair(disabled,79,material_tex,'update material coordinates after disabling texture')
    owners[notify_tex[1]]=pair(material_tex,(60,59),notify_tex,'propagate tex mapping notification')
    for scope,last in ((notify,194),(notify_tex,259)):
        paired_bytes(scope,13,bytes.fromhex('80787000'))
        paired_bytes(scope,26,bytes.fromhex('c6407001'))
        paired_bytes(scope,47,bytes.fromhex('8b400c'))
        paired_bytes(scope,last,bytes.fromhex('c6407000'))
        owners[scope[1]].update(recursion_flag=112,list_offset=12,class_vmt=[cv,material['vmt']])
    for off,left,right in ((84,'TGLMaterial','TOSWMaterial'),(124,'TGLLibMaterial','TOSWLibMaterial')):
        lvm,rclass=check_class(left,right,4)
        cells=tuple(slot(pe,p+off) for pe,p in zip(images,notify_tex))
        require(tuple(slot(pe,a) for pe,a in zip(images,cells))==(lvm,rclass['vmt']),
                'Different class identity referenced by material IsClass')
        paired_bytes(notify_tex,off-2,b'\x8b\x15')
        slots[cells]=dict(kind='typed_IsClass_operand',compiled_vmt=lvm,native_vmt=rclass['vmt'],operand=off)

    shader=at('tglshader.notifychange',0x4EB654)
    shaderv,shader_class=check_class('TGLShader','TOSWShader',56)
    require((slot(c,shaderv+52),slot(n,shader_class['vmt']+52))==shader,
            'Different shader NotifyChange dispatch')
    owners[shader[1]]=dict(kind='shader_notify_VMT',slot=52,vmt=[shaderv,shader_class['vmt']])
    finalize=at('tglshader.finalizeshader',0x4EB6C8)
    destroy_shader=at('tglshader.destroy',0x4EB5E4,'tglshader.destroy')
    pair(destroy_shader,23,finalize,'shader destruction finalization')
    pair(shader,45,finalize,'shader change finalization')

    paths=at('tglmateriallibrary.settexturepaths',0x4F0FAC,'tglmateriallibrary.settexturepaths')
    add=at('addcurrent',0x4F0EF8)
    destroy=at('tglmateriallibrary.destroy',0x4F0E3C,'tglmateriallibrary.destroy')
    pathv,path_class=check_class('TGLMaterialLibrary','TOSWMaterialLibrary',76)
    require(property_field(path_class,'TexturePaths',56)['set']==dict(kind='Static',value=paths[1]),
            'Different native TexturePaths property setter')
    property_field(path_class,'Materials',52)
    paired_bytes(destroy,11,bytes.fromhex('8b4648'))
    paired_bytes(paths,16,bytes.fromhex('8b4048'))
    paired_bytes(paths,29,bytes.fromhex('895048'))
    paired_bytes(paths,67,bytes.fromhex('894248'))
    require('FTexturePathList.Free;' in script and 'FTexturePathList:=TStringList.Create;' in script
            and 'procedure AddCurrent;' in script and 'FTexturePathList.Add(buf);' in script,
            'Different Pascal owning texture path list and nested parser')
    owners[paths[1]]=dict(kind='published_texture_path_setter',vmt=[pathv,path_class['vmt']],
                          managed_paths_offset=56,owned_string_list_offset=72)
    require((slot(c,pathv-4),slot(n,path_class['vmt']-4))==destroy,
            'Different material library destructor slot')
    owners[destroy[1]]=dict(kind='typed_texture_paths_destructor',vmt=[pathv,path_class['vmt']],slot=-4,
                             material_list=52,texture_list=72)
    pair(paths,110,add,'nested AddCurrent in the parse loop')
    owners[add[1]]=pair(paths,141,add,'nested AddCurrent at final string position')
    return slots,owners
