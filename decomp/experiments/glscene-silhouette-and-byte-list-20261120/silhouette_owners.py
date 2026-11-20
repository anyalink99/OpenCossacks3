"""Validate silhouette object and typed geometry/list dependencies in both images."""
from pathlib import Path
import re

from address_link import address_fields, closed_cfg, relocation_types
from dispatch_tables import TABLE_INPUTS, verify_dispatch
from trial import read, require, v

HERE = Path(__file__).resolve().parent
EXP = v.D/'experiments'
SOURCE = v.D/'recovered/pascal-glscene-scene/svn-2004-06-30-GLObjects'
LIFE = EXP/'glscene-lifecycle-20261025/pass06/report.json'
SCENE = EXP/'glscene-scene-batch-20261025/pass08/report.json'
MATH = EXP/'geometry-more-20261117/proof.json'
ASSIGN = EXP/'geometry-math-56/proof.json'
CLEAR = EXP/'fast-library-100/proof.json'
INPUTS = (HERE/'silhouette_owners.py', *TABLE_INPUTS, LIFE, SCENE, MATH, ASSIGN, CLEAR,
          *(SOURCE/f'{u}.pas' for u in ('GLSilhouette','VectorGeometry','VectorLists')))


def slot(pe,at):
    require(relocation_types(pe).get(at)==3,'Expected relocated Delphi class or callback cell')
    return v.s.ptr(pe,at)


def call(pe,at):
    raw=v.image_bytes(pe,at,5)
    require(raw[0]==0xE8,'Expected a direct Delphi dependency')
    return at+5+int.from_bytes(raw[1:],'little',signed=True)


def shape(pe,at,size,handler):
    raw=bytearray(v.image_bytes(pe,at,size))
    instructions=v.decode(raw,at)
    fields=address_fields(instructions,at,pe)
    closed_cfg(instructions,at,fields,(handler,))
    for f in fields:
        raw[f.offset:f.offset+f.width]=bytes(f.width)
    return bytes(raw),[(f.offset,f.width,f.kind,f.target-at if at<=f.target<at+size else None) for f in fields]


def silhouette_bindings(compiled,native,mapped,rows):
    yield from verify_dispatch(compiled,native,mapped,rows)
    images=compiled,native
    hc,=mapped[1,'system.@handlefinally']
    handlers=hc,0x404D1C
    geometry=(SOURCE/'VectorGeometry.pas').read_text(encoding='latin1')
    vectors=(SOURCE/'VectorLists.pas').read_text(encoding='latin1')
    source=(SOURCE/'GLSilhouette.pas').read_text(encoding='latin1')

    for symbol,ca,va,path in (
        ('GLSilhouette.TGLSilhouette.Create',0x46079C,0x4C5BF0,LIFE),
        ('GLSilhouette.TGLSilhouette.Flush',0x460840,0x4C5C94,SCENE),
        ('VectorLists.TBaseList.Flush',0x426AB4,0x4A96B8,SCENE),
        ('VectorGeometry.CalcPlaneNormal',0x4236B0,0x4A5654,MATH),
        ('VectorLists.TByteList.Put',0x42743C,0x4AA8B4,SCENE),
        ('GLSilhouette.TConnectivity.ReuseOrFindVertexID',0x460C6C,0x4C60C0,SCENE),
        ('VectorLists.TIntegerList.Get',0x427298,0x4AA618,SCENE),
    ):
        previous,=[r for r in read(path)['functions'] if r['va']==va]
        size=previous['size']
        old=previous.get('native_sha256',previous.get('baseline_sha256'))
        if old is None:
            old=v.sha(bytes.fromhex(previous['native_hex']))
        require(mapped[1,symbol.casefold()]=={ca} and old==v.sha(v.image_bytes(native,va,size))
                and shape(compiled,ca,size,hc)==shape(native,va,size,0x404D1C),
                'Different existing geometry or list owner: '+symbol+' '+str(mapped[1,symbol.casefold()])+' '+str(old))
        yield ca,va,dict(kind='Frozen same-layout silhouette or typed list dependency',
                         symbol=symbol,witness=path.relative_to(v.D).as_posix(),size=size)

    cell=0x46065C,0x4C5AB0
    class_names='TGLSilhouette','TOSWSilhouette'
    require(re.search(r'\bTGLSilhouette = class\s',source),'Different Pascal silhouette class')
    for pe,at,name in zip(images,cell,class_names):
        vmt,=v.s.base.meta.vmts(pe,name)
        require(slot(pe,at)==vmt and at==vmt-76 and v.s.ptr(pe,vmt-40)==44 and
                v.image_bytes(pe,slot(pe,vmt-44),len(name)+1)==bytes((len(name),))+name.encode(),
                'Different equivalent 44-byte silhouette class or VMT reference')
    yield *cell,dict(kind='Paired 44-byte silhouette class, reached by previously verified constructor',
                      names=class_names,constructor=0x4C5BF0)

    project=0x421FD0,0x4A2A20
    require(project[0] in mapped[1,'vectorgeometry.pointproject']
            and 'PointProject(const p, origin, direction : TAffineVector) : Single;' in geometry,
            'Different affine projection ABI')
    data=[v.image_bytes(pe,at,29) for pe,at in zip(images,project)]
    proof=v.prove_body(data[0],project[0],compiled,data[1],project[1],native,{})
    require(not proof and data[0]==data[1],'Different typed affine projection body')
    yield *project,dict(kind='Exact matched affine projection retained from native code',
                         size=29,native_sha256=v.sha(data[1]))

    vmts=v.s.class_identity(compiled,native,'TIntegerList')
    for pe,at,target in zip(images,(vmts[0]+0x1C,vmts[1]+0x40),(0x4272A8,0x4AA66C)):
        require(slot(pe,at)==target,'Different TIntegerList SetCapacity virtual call identity')
    require(mapped[1,'vectorlists.tintegerlist.setcapacity']=={0x4272A8},
            'Different named TIntegerList growth method')
    for pair,size,offset,args in (((0x427218,0x4AA598),54,0x1A,'i1, i2'),
                                  ((0x427250,0x4AA5D0),70,0x1E,'i1, i2, i3')):
        symbol='VectorLists.TIntegerList.Add'
        require(pair[0] in mapped[1,symbol.casefold()] and
                f'procedure TIntegerList.Add(const {args} : Integer);' in vectors,
                'Different typed Integer list append overload')
        data=[v.image_bytes(pe,at,size) for pe,at in zip(images,pair)]
        require(data[0][offset-2:offset+1]==bytes.fromhex('ff511c') and
                data[1][offset-2:offset+1]==bytes.fromhex('ff5140') and
                data[0][:offset]==data[1][:offset] and data[0][offset+1:]==data[1][offset+1:],
                'Different complete append ABI or its expected SetCapacity dispatch slot')
        for pe,at,handler in zip(images,pair,handlers):
            shape(pe,at,size,handler)
        yield *pair,dict(kind='Full paired typed integer appender with verified equivalent growth slot',
                         symbol=symbol,arguments=args,size=size,slots=[0x1C,0x40])

    parent=0x426954,0x4A94CC
    clear=0x426AC0,0x4A96C4
    vmts=v.s.class_identity(compiled,native,'TBaseList')
    require(tuple(slot(pe,at+8) for pe,at in zip(images,vmts))==parent,
            'Different inherited byte-list Assign slot')
    require(mapped[1,'vectorlists.tbaselist.assign']=={parent[0]} and
            mapped[1,'vectorlists.tbaselist.clear']=={clear[0]},'Different paired base list ABI')
    for path,pair in ((ASSIGN,parent),(CLEAR,clear)):
        previous,=[r for r in read(path)['functions'] if r['va']==pair[1]]
        require(v.sha(v.image_bytes(native,pair[1],previous['size']))==previous['native_sha256'],
                'Different admitted vector-list dependency')
        if pair==clear:
            for pe,at,branch,zero in zip(images,clear,(0x12,0x18),(0x426A3C,0x4A95B4)):
                require(v.image_bytes(pe,at,11)==bytes.fromhex('538bd885db74')+bytes((branch,))+
                        bytes.fromhex('33d28bc3') and call(pe,at+11)==zero,
                        'Different retained nil guard or SetCount(0) argument')
        yield *pair,dict(kind='Paired inheritance or zero-count Clear role',
                         proof=path.relative_to(v.D).as_posix())

    byte=next(r for r in rows if r['cls']=='TByteList')
    pair=byte['compiled_vmt']-76,byte['vmt']-76
    require(tuple(slot(pe,at) for pe,at in zip(images,pair))==
            (byte['compiled_vmt'],byte['vmt']), 'Different relocated TByteList type test')
    yield *pair,dict(kind='Paired TByteList type test VMT cell')
