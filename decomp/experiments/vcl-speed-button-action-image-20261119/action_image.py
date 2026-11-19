"""Bind the complete nested glyph copy and its typed VCL dependencies."""
from pathlib import Path

from address_link import address_fields
from trial import read, require, v


ROOT = v.D / 'reference/delphi7/Source'
CLASSES = ROOT / 'Rtl/Common/Classes.pas'
IMAGES = ROOT / 'Vcl/ImgList.pas'
METADATA = v.D / 'reference/delphi_metadata.json'
SOURCE = 'pascal-vcl-142/Buttons.pas'
INPUTS = Path(__file__).resolve(), CLASSES, IMAGES, METADATA
PARENT = 'Buttons.TSpeedButton.ActionChange'
NESTED = PARENT + '.CopyImage'
NATIVE_PARENT, NATIVE_NESTED, NESTED_SIZE = 0x448EB4, 0x448E24, 143


def callback_consumer(compiled, native, mapped, index):
    owner, = mapped[1, PARENT.casefold()]
    fields = []
    for image, at in ((compiled, owner), (native, NATIVE_PARENT)):
        body = v.image_bytes(image, at, 157)
        fields.append({item.offset: item for item in address_fields(v.decode(body, at), at, image)})
    entry, = [item for item in fields[1].values() if item.target == NATIVE_NESTED and item.kind == 'relative_branch']
    match = fields[0][entry.offset]
    ca = match.target
    require(match.kind == 'relative_branch' and ca + NESTED_SIZE <= owner and
            index['ranges'][str(NATIVE_NESTED)]['chunks'] == [dict(start=NATIVE_NESTED, end=NATIVE_NESTED + NESTED_SIZE)],
            'CopyImage is not a separately bounded direct branch')
    return {NESTED: (ca, v.image_bytes(compiled, ca, NESTED_SIZE),
                    NATIVE_NESTED, v.image_bytes(native, NATIVE_NESTED, NESTED_SIZE))}


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    cv, nv = v.s.class_identity(compiled, native, 'TCustomAction')
    action = v.scene.class_cell(compiled, cv - 76, native, nv - 76)
    require(action and action['native_class']['name'] == 'TCustomAction' and
            action['native_class']['instance_size'] == action['compiled_class']['instance_size'] == 160,
            'Action class type or extent differs')
    yield cv - 76, nv - 76, action

    source = (v.D / 'recovered' / SOURCE).read_text(encoding='latin1')
    require('property Glyph: TBitmap read GetGlyph' in source and
            'Result := TButtonGlyph(FGlyph).Glyph;' in source, 'Speed button getter declaration differs')
    meta = read(METADATA)
    require(meta['input_sha256'] == v.sha(native.__data__), 'Native class metadata input differs')
    button, = [row for row in meta['classes'] if row['name'] == 'TSpeedButton']
    glyph, = [prop for prop in button['properties'] if prop['name'] == 'Glyph']
    ca, = mapped[1, 'buttons.tspeedbutton.getglyph']
    va = glyph['get']['value']
    getter = bytes.fromhex('8b806c0100008b4004c3')
    require(va == 0x4489D4 and glyph['get']['kind'] == 'Static' and glyph['type'] == 'TBitmap' and
            v.image_bytes(compiled, ca, len(getter)) == v.image_bytes(native, va, len(getter)) == getter,
            'Native published Glyph getter is not the compiled TBitmap accessor')
    yield ca, va, dict(kind='TSpeedButton published Glyph getter with shared native entry', property=glyph)

    classes = CLASSES.read_text(encoding='latin1')
    require('Result := Types.Rect(ALeft, ATop, ARight, ABottom);' in classes, 'Four-coordinate Rect wrapper changed')
    leaf, = mapped[1, 'types.rect']
    leaf_n = 0x407E40
    primitive = bytes.fromhex('558bec538b5d0889038953048b450c89430c894b085b5dc20800')
    require(index['ranges'][str(leaf_n)]['chunks'] == [dict(start=leaf_n, end=leaf_n + len(primitive))] and
            v.image_bytes(compiled, leaf, len(primitive)) == v.image_bytes(native, leaf_n, len(primitive)) == primitive,
            'Rect helper no longer writes the complete left, top, right and bottom coordinates')
    ca, = mapped[1, 'classes.rect']
    va = 0x4236A8
    c_code, n_code = (v.image_bytes(image, at, 38) for image, at in ((compiled, ca), (native, va)))
    rect = v.prove_body(c_code, ca, compiled, n_code, va, native, {leaf: leaf_n})
    yield ca, va, dict(kind='Four-argument Classes.Rect resulting TRect', fields=['Left', 'Top', 'Right', 'Bottom'],
                      native_leaf=leaf_n, patches=rect)

    source = IMAGES.read_text(encoding='latin1')
    require('Draw(Canvas, X, Y, Index, DrawingStyle, ImageType, Enabled);' in source,
            'Image-list Draw overload forwarding changed')
    ca, c_full = sorted(mapped[1, 'imglist.tcustomimagelist.draw'])
    va, n_full = sorted(idr['imglist.tcustomimagelist.draw'])
    require((va, n_full) == (0x47ECB0, 0x47ECD4) and
            index['ranges'][str(va)]['chunks'] == [dict(start=va, end=va + 34)],
            'Unexpected image-list Draw overload bounds')
    c_code, n_code = (v.image_bytes(image, at, 34) for image, at in ((compiled, ca), (native, va)))
    draw = v.prove_body(c_code, ca, compiled, n_code, va, native, {c_full: n_full})
    yield ca, va, dict(kind='TCustomImageList.Draw with default drawing style and image type', patches=draw)


def callback_proof(compiled, native, mapped, index, pairs, map_text, home, source_check):
    ca, code, va, baseline = callback_consumer(compiled, native, mapped, index)[NESTED]
    owner = source_check.source_owner((home / SOURCE).parent, 'Buttons.CopyImage', map_text, compiled, ca, NESTED_SIZE)
    require(owner['declaration'].startswith('procedure CopyImage(ImageList: TCustomImageList; Index: Integer);'),
            'Delphi MAP does not prove CopyImage line ownership')
    chunk = dict(start=va, end=va + NESTED_SIZE)
    require(not any(c['start'] < chunk['end'] and c['end'] > va for key, r in index['ranges'].items()
                    if int(key) != va for c in r['chunks']), 'Overlapping nested CopyImage ownership')
    cc, graph = v.s.managed.bounded(compiled, ca, ca + NESTED_SIZE, None)
    nc, native_graph = v.s.managed.bounded(native, va, va + NESTED_SIZE, None)
    require(cc == code and nc == baseline, 'Incomplete CopyImage CFG')
    patches = v.prove_body(code, ca, compiled, baseline, va, native, pairs)
    result = dict(symbol=NESTED, name='TSpeedButton.ActionChange.CopyImage', va=va, compiled_va=ca,
                  size=NESTED_SIZE, indexed_bytes=NESTED_SIZE, outside_index_bytes=0, native_chunks=[chunk],
                  source=dict(owner, path=SOURCE), graph=graph, native_graph=native_graph,
                  profile='ordinary', status='full_pascal_exact', code=code.hex(), native=baseline.hex(),
                  compiled_sha256=v.sha(code), native_sha256=v.sha(baseline), patches=patches,
                  compiled_finally_handlers=[], instruction_sizes=[ins.size for ins in v.decode(code, ca)])
    require(v.replay_link(code, ca, compiled, va, v.proof(result)) == baseline, 'CopyImage replay differs')
    return result, dict(kind='Entire nested CopyImage CFG with parent static link', source=owner,
                        compiled_sha256=v.sha(code), native_sha256=v.sha(baseline))
