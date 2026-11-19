"""Bind TWideStrings line breaks, file stream class, and wide buffer allocation."""
from pathlib import Path

from address_link import relocation_types
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REGISTRATION = BASE / 'tnt-unicode-registration-20261119/registration.py'
REG = v.load('_tnt_widetext_bounds', REGISTRATION)
SOURCE = v.D / 'recovered/pascal-fast-tnt-112/TntWideStrings.pas'
UTILS = SOURCE.with_name('TntWideStrUtils.pas')
RTL = BASE / 'fast-tnt-112/proof.json'
INPUTS = Path(__file__).resolve(), REGISTRATION, RTL
prove_owner = REG.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    source = SOURCE.read_text(encoding='latin1')
    require('LB := sLineBreak;' in source and 'WStrNew(PWideChar(GetTextStr))' in source and
            'TTntFileStream.Create(FileName, fmOpenRead or fmShareDenyWrite)' in source and
            'TTntFileStream.Create(FileName, fmCreate)' in source,
            'TWideStrings text or file dependencies changed')
    get_text, = mapped[1, 'tntwidestrings.twidestrings.gettextstr']
    data = []
    for image, at in ((compiled, get_text), (native, 0x8D748C)):
        _, fields = REG.code_fields(image, at, 289)
        field, = [f for f in fields.values() if f.kind == 'image_immediate' and not at <= f.target < at+289]
        require(relocation_types(image).get(at+field.offset) == 3 and
                v.image_bytes(image, field.target-4, 10) == bytes.fromhex('040000000d000a000000'),
                'Full Delphi UTF-16 CRLF literal changed')
        data.append(field.target)
    require(data[1] == 0x8D75B4, 'Original CRLF literal moved')
    yield *data, dict(kind='Full Delphi WideString sLineBreak constant', codepoints=[13, 10])

    assign, = mapped[1, 'system.@wstrasg']
    require(idr['system.@wstrasg'] == {0x405B84}, 'Native WideString assignment changed')
    alias, = mapped[1, 'system.@wstrlasg']
    left = v.image_bytes(compiled, alias, 5)
    right = v.image_bytes(native, 0x405BA8, 5)
    require(left[0] == right[0] == 0xE9, 'WideString assignment alias is not a single tail branch')
    patches = v.prove_body(left, alias, compiled, right, 0x405BA8, native, {assign: 0x405B84})
    yield alias, 0x405BA8, dict(kind='Complete Delphi @WStrLAsg tail jump to named @WStrAsg', patches=patches)

    cv, nv = v.s.class_identity(compiled, native, 'TTntFileStream')
    clazz = v.scene.class_cell(compiled, cv-76, native, nv-76)
    require(clazz and nv-76 == 0x8D4230 and
            clazz['compiled_class']['instance_size'] == clazz['native_class']['instance_size'],
            'TWideStrings file class changed')
    ctor, = mapped[1, 'tntclasses.ttntfilestream.create']
    require(idr['tntclasses.ttntfilestream.create'] == {0x8D5214}, 'Original file constructor identity changed')
    yield cv-76, nv-76, clazz
    yield ctor, 0x8D5214, dict(kind='Unique TTntFileStream.Create with same class and declared file-mode call')

    utils = UTILS.read_text(encoding='latin1')
    require(all(text in utils for text in (
        'Result := WStrEnd(Str) - Str;', 'While Result^ <> #0 do',
        'Size := WStrLen(Str) + 1;', 'Result := WStrMove(WStrAlloc(Size), Str, Size);',
    )), 'TNT wide buffer allocation declarations differ')
    end_c, = mapped[1, 'tntwidestrutils.wstrend']
    len_c, = mapped[1, 'tntwidestrutils.wstrlen']
    alloc, = mapped[1, 'tntwidestrutils.wstralloc']
    move, = mapped[1, 'tntwidestrutils.wstrmove']
    new, = mapped[1, 'tntwidestrutils.wstrnew']
    for ca, va, expected in (
        (end_c, 0x8D3F08, 'eb0383c0026683380075f7c3'),
        (len_c, 0x8D3EF0, '538bd88bc3e80e0000002bc3d1f8790383d0005bc3'),
    ):
        raw = bytes.fromhex(expected)
        require(v.image_bytes(compiled, ca, len(raw)) == v.image_bytes(native, va, len(raw)) == raw,
                'Complete UTF-16 NUL scan and character distance differ')
        v.prove_body(raw, ca, compiled, raw, va, native, {end_c: 0x8D3F08})
    accepted = read(RTL)['functions']
    bindings = {len_c: 0x8D3EF0}
    for name, ca, va in (('WStrAlloc', alloc, 0x8D3E98), ('WStrMove', move, 0x8D3EB4)):
        row, = [entry for entry in accepted if entry['va'] == va]
        require(row['symbol'] == 'TntWideStrUtils.' + name and
                v.sha(v.image_bytes(native, va, row['size'])) == row['native_sha256'],
                'Retained wide buffer dependency changed')
        bindings[ca] = va
    left = v.image_bytes(compiled, new, 42)
    right = v.image_bytes(native, 0x8D3EC4, 42)
    require(index['ranges'][str(0x8D3EC4)]['chunks'] == [dict(start=0x8D3EC4, end=0x8D3EEE)],
            'WStrNew bounded owner changed')
    patches = v.prove_body(left, new, compiled, right, 0x8D3EC4, native, bindings)
    yield new, 0x8D3EC4, dict(kind='Complete WStrNew nil case and length/allocate/copy calls',
                             patches=patches, sha256=v.sha(right))
