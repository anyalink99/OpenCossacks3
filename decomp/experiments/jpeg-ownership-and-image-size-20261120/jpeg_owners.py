"""Bind JPEG class, image size guard, progress geometry and retained codec calls."""
from pathlib import Path

from address_link import address_fields, relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
EXPERIMENT = v.D/'experiments/fast-script-98aa'
LEGACY = EXPERIMENT/'verify.py'
FROZEN = EXPERIMENT/'proof.json'
CLASSES = v.D/'reference/delphi7/Source/Rtl/Common/Classes.pas'
INPUTS = (HERE/'jpeg_owners.py', LEGACY, FROZEN, EXPERIMENT/'inputs-sha256.json', CLASSES)
legacy = v.load('_jpeg_image_prior',LEGACY)


def jpeg_bindings(compiled,native,entries,mapped,idr,consumers):
    names = {row['symbol']:row['address'] for row in entries}
    pairs,evidence = legacy.bindings_for_carrier(compiled,native,names)
    _, data = legacy.retained_jpeg_values(compiled,native,names,pairs)
    verified = {r['compiled_va']:r for r in (*evidence,*data) if 'compiled_va' in r}

    height, = [r for r in read(FROZEN)['functions'] if r['symbol']=='jpeg.TJPEGImage.SetHeight']
    ca,va,size = height['compiled_va'],height['va'],height['size']
    require(mapped[1,'jpeg.tjpegimage.setheight']=={ca}
            and v.sha(v.image_bytes(compiled,ca,size))==height['compiled_sha256']
            and v.sha(v.image_bytes(native,va,size))==height['native_sha256'],
            'Different frozen JPEG size-property guard')
    for a,b in ((0x405668,0x407AE0),(0x42FFEC,0x8FBAEC)):
        require(pairs[a]==b and any(p['compiled_target']==a and p['native_target']==b for p in height['patches']),
                'Different matched resource loader or JPEG image size message')
        verified[a] = dict(verified[a],paired_set_height=height['va'],set_height_sha256=height['native_sha256'])

    rect = 0x40FE28,0x4236A8
    types = 0x405A28,0x407E40
    source = CLASSES.read_text(encoding='latin1')
    require('function Rect(ALeft, ATop, ARight, ABottom: Integer): TRect;' in source
            and 'Result := Types.Rect(ALeft, ATop, ARight, ABottom);' in source
            and rect[0] in mapped[1,'classes.rect'] and rect[1] in idr['classes.bounds']
            and types[0] in mapped[1,'types.rect'] and types[1] in idr['types.rect'],
            'Different four-argument rectangle wrapper and native named alias')
    left,right = [v.image_bytes(pe,at,38) for pe,at in zip((compiled,native),rect)]
    v.prove_body(left,rect[0],compiled,right,rect[1],native,dict((types,)))
    pairs[rect[0]] = rect[1]
    verified[rect[0]] = dict(kind='Complete Classes.Rect overload to same typed Types.Rect entry',
                             compiled_sha256=v.sha(left),native_sha256=v.sha(right),extent=38)

    destructor = 0x4107B4,0x42566C
    for name in ('TPersistent','TGraphic'):
        vmts=v.s.class_identity(compiled,native,name)
        for pe,vm,at in zip((compiled,native),vmts,destructor):
            require(relocation_types(pe).get(vm-4)==3 and v.s.ptr(pe,vm-4)==at,
                    'Different inherited JPEG destructor slot')
    require(mapped[1,'classes.tpersistent.destroy']=={destructor[0]},'Different compiled parent destructor')
    pairs[destructor[0]]=destructor[1]
    verified[destructor[0]]=dict(kind='Paired TPersistent and TGraphic destructor slots',slot=-4)

    referenced = set()
    for ca,left,va,right in consumers.values():
        fields = address_fields(v.decode(left,ca),ca,compiled),address_fields(v.decode(right,va),va,native)
        referenced.update((a.target,b.target) for a,b in zip(*fields) if not ca<=a.target<ca+len(left))
    for ca,va in sorted(referenced):
        if pairs.get(ca)!=va:
            continue
        witness=verified.get(ca)
        if witness is None:
            cell=legacy.stock.scene.class_cell(compiled,ca,native,va)
            require(cell and cell['compiled_class']['name']==cell['native_class']['name']
                    and cell['compiled_class']['instance_size']==cell['native_class']['instance_size'],
                    'Unproved JPEG class reference cell')
            witness=dict(kind='Matched relocated JPEG class cell',class_cell=cell)
        yield ca,va,dict(witness,compiled=ca,native=va)
