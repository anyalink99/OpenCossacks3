"""Recheck typed render entry points and their local relocation targets."""
from address_link import image_bytes
from runtime_slots import call, slot

RETAINED = ()


def facts(v,c,n,mapped,native_by_name,source,classes,abi,class_chain,paired_fields,accepted,require,imports):
    peers, owners = {}, {}
    images = c,n

    def pair(label, va):
        ca, = mapped[1,label.casefold()]
        return ca,va

    def bytes_at(entries, offset, length):
        return tuple(image_bytes(pe,at+offset,length) for pe,at in zip(images,entries))

    def calls(entries, offsets, target):
        require(tuple(call(pe,at+off) for pe,at,off in zip(images,entries,offsets)) == target,
                'Different typed render call')
        return dict(kind='paired_typed_render_call',parents=entries,offsets=offsets)

    face = pair('GLTexture.TGLFaceProperties.Apply',0x4E9D7C)
    apply = pair('GLTexture.TGLMaterial.Apply',0x4EF554)
    require('procedure TGLFaceProperties.Apply' in source['gltexture']
            and 'rci.GLStates.SetGLPolygonMode(aFace, cPolygonMode[FPolygonMode])' in source['gltexture'],
            'Missing typed face application')
    sites = (73,158,186,241,271)
    for off in sites:
        calls(apply,(off,off),face)
    prefix = bytes_at(apply,0,15)
    require(prefix[0] == prefix[1], 'Different material receiver prefix')
    owners[face[1]] = dict(kind='paired_material_face_calls',parents=apply,sites=sites)
    palette = tuple(slot(pe,at+60) for pe,at in zip(images,face))
    polygon_names = set().union(*(value for (_, name), value in mapped.items()
                                  if name == 'gltexture.cpolygonmode'))
    require(palette[0] in polygon_names and palette[1] == 0x8F5AC0
            and bytes_at(palette,0,12) == (bytes.fromhex('021b0000011b0000001b0000'),)*2,
            'Different polygon mode enumeration table')
    peers[palette] = dict(kind='paired_polygon_mode_enumeration',modes=['GL_FILL','GL_LINE','GL_POINT'])
    for method, va, size, off in (('SetGLMaterialColors',0x88F3E8,258,47),
                                  ('SetGLPolygonMode',0x88F35C,104,69)):
        child = pair('GLState.TGLStateCache.'+method,va)
        receipt = calls(face,(off,off),child)
        require(bytes_at(face,off-5,3)==(bytes.fromhex('8b4664'),)*2
                and 'rci.GLStates.'+method in source['gltexture'], 'Different state-cache receiver')
        paired_fields(v,c,n,*child,size)
        peers[child] = receipt
        owners[va] = receipt
    lib = pair('GLTexture.TGLLibMaterial.UnApply',0x4F025C)
    unapply = pair('GLTexture.TGLMaterial.UnApply',0x4EFAFC)
    calls(unapply,(16,16),lib)
    require(bytes_at(unapply,0,16)[0]==bytes_at(unapply,0,16)[1], 'Different library material receiver')
    reset = pair('GLState.TGLStateCache.ResetGLTextureMatrix',0x88F940)
    owners[reset[1]] = calls(lib,(129,129),reset)
    require('rci.GLStates.ResetGLTextureMatrix' in source['gltexture'], 'Different reset receiver declaration')
    frequency = pair('GLCrossPlatform.QueryPerformanceFrequency',0x891638)
    init = pair('GLScene.GLScene',0x4D2D80)
    require('QueryPerformanceFrequency' in source['glscene'].split('initialization')[-1],
            'Missing platform timer initialization call')
    owners[frequency[1]] = calls(init,(89,14),frequency)
    silhouette = pair('GLSilhouette.TGLSilhouette.Destroy',0x4C5C54)
    cv, = v.s.base.meta.vmts(c,'TGLSilhouette')
    row, = classes['toswsilhouette']
    nv = row['vmt']
    chains = [class_chain(v,pe,vm) for pe,vm in zip(images,(cv,nv))]
    require(chains[0][0]==('TGLSilhouette',44) and chains[1][0]==('TOSWSilhouette',44)
            and chains[0][1:]==chains[1][1:]
            and tuple(slot(pe,vm-4) for pe,vm in zip(images,(cv,nv)))==silhouette,
            'Different silhouette instance ABI or destructor slot')
    owners[silhouette[1]] = dict(kind='paired_silhouette_destructor',vmts=(cv,nv),slot=-4,chains=chains)
    return peers, owners
