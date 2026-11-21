"""Bind native vector overloads, persistent list dispatch and Delphi resources."""
from address_link import image_bytes, resource_string_identity
from runtime_slots import call, slot
from json import loads
from pathlib import Path

EXP = Path(__file__).resolve().parent.parent
SPHERE = EXP/'glscene-osw-scene-objects-20261121/proof.json'
MATERIALS = EXP/'glscene-osw-material-filers-20261121/proof.json'
RETAINED = SPHERE,MATERIALS


def facts(v,c,n,mapped,native_by_name,source,classes,abi,class_chain,paired_fields,require,
          accepted,candidates,imports):
    ims = c,n
    peers,owners = {},{}

    def entry(label,at):
        left, = mapped[1,label.casefold()]
        return left,at

    def raw(roots,off,expected):
        data=bytes.fromhex(expected)
        require(all(image_bytes(pe,at+off,len(data))==data for pe,at in zip(ims,roots)),
                'Different native collection field at '+str(off))

    def pointer(roots,off):
        return tuple(slot(pe,at+off) for pe,at in zip(ims,roots))

    def cross_call(roots,off):
        return tuple(call(pe,at+off) for pe,at in zip(ims,roots))

    def cls(name):
        cv, = v.s.base.meta.vmts(c,name)
        rec, = classes[name.casefold()]
        nv = rec['vmt']
        chain=[class_chain(v,pe,at) for pe,at in zip(ims,(cv,nv))]
        require(chain[0][0][0]==chain[1][0][0]==name and chain[0][1:]==chain[1][1:],
                'Different Delphi collection type or base extent '+name)
        return cv,nv

    def vmt(pair,offsets,method,label):
        require(tuple(slot(pe,at+off) for pe,at,off in zip(ims,pair,offsets))==method,
                'Different native collection slot '+label)
        return dict(kind='paired_native_collection_VMT',vmt=pair,offsets=offsets,role=label)

    def frozen_call(path,owner,offset,target):
        data=loads(path.read_bytes())
        row, = [r for r in data['functions'] if r['va']==owner]
        require(accepted[owner]['ranges']==[[owner,owner+row['size']]] and
                row['native_sha256']==v.sha(image_bytes(n,owner,row['size'])) and
                any(p['offset']==offset and p['native_target']==target for p in row['patches']),
                'Different already-proved native call')
        return dict(kind='retained_typed_caller',report=path.relative_to(EXP.parent.parent).as_posix(),
                    owner=owner,operand=offset,native_target=target)

    text=source['persistentclasses']
    require('function CreateClone : TPersistentObject; virtual;' in text and
            'procedure WriteToFiler(writer : TVirtualWriter); virtual;' in text and
            "cUnknownArchiveVersion = ': unknown archive version ';" in text,
            'Different native persistent collection declarations')
    collection=cls('TPersistentObjectList')
    base=cls('TPersistentObject')
    abi(*base)
    write=entry('PersistentClasses.TPersistentObjectList.WriteToFiler',0x89E228)
    error=entry('PersistentClasses.TPersistentObjectList.Error',0x89DEDC)
    owners[write[1]]=dict(vmt(collection,(32,32),write,'WriteToFiler(TVirtualWriter)'),
                           list_pointer=8,count=12)
    owners[error[1]]=vmt(collection,(64,64),error,'Error')
    require('objTypes:=TList.Create;' in text and 'if (FList^[i] is TPersistentObject)' in text,
            'Different typed serialized object references')
    for off,typ in ((38,'TList'),(138,'TPersistentObject')):
        cells=pointer(write,off)
        vmts=tuple(slot(pe,at) for pe,at in zip(ims,cells))
        desc=abi(*vmts)
        require(desc['chain'][0][0]==typ,'Different filer list factory or IsClass type')
        peers[cells]=dict(desc,kind='typed_native_filer_class_operand',offset=off)

    standalone=entry('PersistentClasses.RaiseFilerException',0x89D4AC)
    owners[standalone[1]]=dict(frozen_call(MATERIALS,0x4F14E8,1107,standalone[1]),
                               signature='RaiseFilerException(TClass, Integer)')
    resload=entry('System.LoadResString',0x407AE0)
    require(native_by_name['system.loadstr']=={resload[1]},'Different native resource loader entry')
    for pe,at,off in zip(ims,resload,(49,50)):
        require(imports(pe)(call(pe,at+off))==(b'user32.dll',b'LoadStringA') and
                image_bytes(pe,at+off-14,13)==bytes.fromhex('8b4304508b038b00') +
                    image_bytes(pe,at+off-6,5),
                'Different System resource record access or LoadStringA ABI')
    peers[resload]=dict(kind='same_Delphi_LoadResString_ABI',resource='PResStringRec',ansi_result='EDX',
                        Win32=['user32.dll','LoadStringA'])
    for body,at,resource_off,cls_off,payload,kind in (
            (error,27,23,38,'Invalid list index','EListError'),
            (standalone,90,86,139,': unknown archive version ','EFilerException')):
        require(cross_call(body,at)==resload,'Different localized native exception call')
        descriptor=pointer(body,resource_off)
        records=tuple(resource_string_identity(pe,p) for pe,p in zip(ims,descriptor))
        require(all(x is not None for x in records) and
                records[0][0] in mapped[2,'sysinit.hinstance'] and records[1][0]==0x8FD668
                and records[0][1]==records[1][1]=={0:payload},
                'Different Delphi resourcestring module or text')
        peers[descriptor]=dict(kind='paired_Delphi_resourcestring',text=payload,
                               module_cells=[rec[0] for rec in records],operand=resource_off)
        exc=pointer(body,cls_off)
        vmts=tuple(slot(pe,p) for pe,p in zip(ims,exc))
        details=abi(*vmts)
        require(details['chain'][0][0]==kind,'Different Delphi exception class '+kind)
        peers[exc]=dict(details,kind='typed_Delphi_exception_class')

    version_formatter=cross_call(standalone,109)
    require(version_formatter[0] in mapped[1,'sysutils.inttostr']
            and version_formatter[1] in native_by_name['sysutils.inttostr']
            and 'RaiseFilerException(aClass : TClass; archiveVersion : Integer)' in text,
            'Different IntToStr(Integer) archive version signature')
    paired_fields(v,c,n,*version_formatter,29)
    peers[version_formatter]=dict(kind='paired_IntToStr_Integer_overload',
                                 caller=standalone,operand=110,extent=29,
                                 argument='Integer in EAX',result='AnsiString in EDX')

    list_vmt=cls('TIntegerList')
    growth=entry('VectorLists.TIntegerList.SetCapacity',0x4AA66C)
    vmt(list_vmt,(64,64),growth,'SetCapacity(Integer)')
    silhouette=entry('GLObjects.TGLSphere.GenerateSilhouette',0x8790A8)
    for native_at,off,size,signature in (
        (0x4AA598,279,54,'procedure TIntegerList.Add(const i1, i2 : Integer);'),
        (0x4AA5D0,304,70,'procedure TIntegerList.Add(const i1, i2, i3 : Integer);')):
        pair=cross_call(silhouette,off)
        require(pair[0] in mapped[1,'vectorlists.tintegerlist.add'] and pair[1]==native_at
                and signature in source['vectorlists'],
                'Different integer aggregate append overload')
        paired_fields(v,c,n,*pair,size)
        owners[native_at]=dict(frozen_call(SPHERE,silhouette[1],off+1,native_at),signature=signature,
                               receiver=list_vmt,set_capacity_slot=64,element_size=4)

    for name,va,off,impl,width,extent in (
            ('TAffineVectorList',0x4AA054,84,0x4A3140,12,157),
            ('TVectorList',0x4AA2A4,72,0x4A2FDC,16,356)):
        item=cls(name)
        abi(*item)
        lerp=entry('VectorLists.'+name+'.Lerp',va)
        owners[va]=dict(vmt(item,(off,96),lerp,'Lerp(TBaseVectorList,TBaseVectorList,Single)'),
                        item_width=width)
        cast=pointer(lerp,18)
        require(tuple(slot(pe,at) for pe,at in zip(ims,cast))==item,
                'Different interpolation input class cast '+name)
        peers[cast]=dict(kind='typed_vector_interpolation_class',vmt=item)
        target=cross_call(lerp,80)
        require(target[0] in mapped[1,'vectorgeometry.vectorarraylerp'] and target[1]==impl,
                'Different vector interpolation overload')
        paired_fields(v,c,n,*target,extent)
        peers[target]=dict(kind='paired_exact_vector_array_interpolation',caller=lerp,
                           operand=81,element_size=width,extent=extent)
    return peers,owners
