"""Bind the actual EAbort VMT retained by the AppEvnts Pascal carrier."""
from pathlib import Path

from address_link import address_fields, relocation_types
from trial import read, require, v


METADATA = v.D / 'reference/delphi_metadata.json'
INPUTS = (Path(__file__).resolve(), METADATA)
SOURCE = v.D / 'recovered/pascal-vcl-142/AppEvnts.pas'
SYMBOL = 'appevnts.tcustomapplicationevents.doexception'


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    source = SOURCE.read_text(encoding='latin1')
    require('if not (E is EAbort) and Assigned(FOnException) then' in source and 'FOnException(Sender, E)' in source,
            'Pascal exception filter differs')
    cv, nv = v.s.class_identity(compiled, native, 'EAbort')
    meta = read(METADATA)
    require(meta['input_sha256'] == v.sha(native.__data__), 'Native EAbort metadata input differs')
    owner, = [row for row in meta['classes'] if row['name'] == 'EAbort' and row['vmt'] == nv]
    require(owner['parent_name'] == 'Exception' and nv - 76 == 0x40AFA0, 'Native EAbort owner changed')
    ca, = mapped[1, SYMBOL]
    va, = idr[SYMBOL]
    evidence = []
    for image, at, vmt in ((compiled, ca, cv), (native, va, nv)):
        code = v.image_bytes(image, at, 47)
        field, = [item for item in address_fields(v.decode(code, at), at, image) if item.offset == 0x0D]
        cell = vmt - 76
        relocs = relocation_types(image)
        require(field.kind == 'image_memory' and field.read_width == 4 and field.target == cell and
                relocs.get(at + field.offset) == relocs.get(cell) == 3 and v.s.ptr(image, cell) == vmt and
                v.s.ptr(image, vmt - 40) == owner['size'], 'EAbort comparison accesses a different VMT')
        evidence.append(dict(start=at, cell=cell, vmt=vmt, size=owner['size']))
    yield cv - 76, nv - 76, dict(kind='Declared EAbort exception class comparison', evidence=evidence)
