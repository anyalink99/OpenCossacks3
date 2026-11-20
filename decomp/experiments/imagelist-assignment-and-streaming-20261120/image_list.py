"""Verify retained VCL image-list RTTI and filer property name."""
from pathlib import Path

from address_link import has_relocation, relocation_types
from trial import require, v

HERE=Path(__file__).resolve().parent
SOURCE=v.D/'recovered/pascal-fast-vcl-117/ImgList.pas'
INPUTS=HERE/'image_list.py',SOURCE


def image_list_bindings(compiled,native,mapped,idr,rows):
    images=compiled,native
    source=SOURCE.read_text(encoding='latin1')
    sites={at for addresses in idr.values() for at in addresses}
    for row in rows:
        start,end=row['va'],row['va']+row['size']
        require(idr[row['original_symbol']]=={start} and not any(start<a<end for a in sites),
                'Ambiguous VCL image list native owner')
    require('Source is TCustomImageList' in source and 'Dest is TCustomImageList' in source and
            'Filer.Ancestor is TCustomImageList' in source,'Different image list assignment or filer class')
    pair=0x457748,0x47DFC4
    vmts=v.s.class_identity(compiled,native,'TCustomImageList')
    for pe,at,vmt in zip(images,pair,vmts):
        require(relocation_types(pe).get(at)==3 and v.s.ptr(pe,at)==vmt,'Different TCustomImageList VMT cell')
    yield *pair,dict(kind='Paired Delphi image list VMT and class extent')

    require("Filer.DefineBinaryProperty('Bitmap', ReadData, WriteData, DoWrite);" in source,
            'Different image list stream property')
    literal=0x458B04,0x47F380
    for pe,at in zip(images,literal):
        require(v.image_bytes(pe,at,7)==b'Bitmap\0' and not has_relocation(pe,at,7),
                'Different VCL Bitmap property name')
    yield *literal,dict(kind='Matched VCL persistent property label',name='Bitmap')
