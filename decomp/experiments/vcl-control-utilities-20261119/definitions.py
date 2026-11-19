"""Bind resource strings, ListView direction keys, and glyph cache from typed uses."""
import re
import struct

from address_link import relocation_types, resource_string_identity
from trial import read, require, v


CONSTS = v.D / 'reference/delphi7/Source/Vcl/Consts.pas'


def utilities(compiled, native, mapped, idr):
    images = compiled, native
    highlow = [relocation_types(pe) for pe in images]
    consts = CONSTS.read_text(encoding='latin1')
    sources = v.D / 'recovered' / v.UNIT
    module, = mapped[2, 'sysinit.hinstance']
    for name, c_at, n_at in (('SNoTimers', 0x4C59EC, 0x8FCD58), ('SOutOfResources', 0x4C559C, 0x8FBC9C)):
        expected, = re.findall(r'^\s*' + name + r"\s*=\s*'([^']+)';", consts, re.M)
        terms = []
        for pe, cell, relocs, resource_module in zip(images, (c_at, n_at), highlow, (module, 0x8FD668)):
            require(relocs.get(cell) == 3, 'Windows resource reference is not relocated')
            descriptor = v.s.ptr(pe, cell)
            owner, texts = resource_string_identity(pe, descriptor)
            require(owner == resource_module and texts == {0: expected}, 'Windows resource text or module differs')
            terms.append(dict(cell=cell, descriptor=descriptor, module=owner, texts=texts))
        yield c_at, n_at, dict(kind='Pinned native resource string identity', symbol=name, references=terms)

    cv, nv = v.s.class_identity(compiled, native, 'EOutOfResources')
    metadata = read(v.D / 'reference/delphi_metadata.json')
    require(metadata['input_sha256'] == v.sha(native.__data__), 'Native class metadata differs')
    exception, = [row for row in metadata['classes'] if row['name'] == 'EOutOfResources' and row['vmt'] == nv]
    for pe, vm, relocs in zip(images, (cv, nv), highlow):
        require(relocs.get(vm - 76) == 3 and v.s.ptr(pe, vm - 76) == vm
                and v.s.ptr(pe, vm - 40) == exception['size'] == 16, 'Resource exception class differs')
    yield cv - 76, nv - 76, dict(kind='EOutOfResources named class metadata', vmts=[cv, nv], size=16)

    ctrls = (sources / 'ComCtrls.pas').read_text(encoding='latin1')
    require(re.search(r'Directions: array\[TSearchDirection\] of Integer\s*=\s*\(VK_LEFT,\s*VK_RIGHT,\s*VK_UP,\s*VK_DOWN,\s*0\);', ctrls)
            and 'vkDirection := Directions[Direction];' in ctrls, 'ListView Directions declaration differs')
    direction_values = [0x25, 0x27, 0x26, 0x28, 0]
    for pe, at, relocs in zip(images, (0x4C4D94, 0x8F3990), highlow):
        require(v.image_bytes(pe, at, 20) == struct.pack('<5I', *direction_values)
                and not any(at + offset in relocs for offset in range(20)), 'Complete ListView direction table differs')
    yield 0x4C4D94, 0x8F3990, dict(kind='Five complete ListView direction DWORDs', values=direction_values, size=20)

    buttons = (sources / 'Buttons.pas').read_text(encoding='latin1')
    require('if GlyphCache = nil then GlyphCache := TGlyphCache.Create;' in buttons
            and 'GlyphCache.ReturnList(FGlyphList);' in buttons, 'Glyph cache source use differs')
    cv, nv = v.s.class_identity(compiled, native, 'TGlyphCache')
    cache, = mapped[2, 'buttons.glyphcache']
    observations = []
    for pe, relocs, vmt, lookup in zip(images, highlow, (cv, nv), (lambda key: mapped[1, key], lambda key: idr[key])):
        constructor, = lookup('buttons.tbuttonglyph.create')
        allocate, = lookup('buttons.tglyphcache.create')
        data = v.image_bytes(pe, constructor + 0x59, 26)
        require(data[:2] == bytes.fromhex('833d') and data[6:12] == bytes.fromhex('007511b201a1')
                and data[16] == 0xE8 and data[21] == 0xA3
                and constructor + 0x6E + int.from_bytes(data[17:21], 'little', signed=True) == allocate,
                'TGlyphCache constructor guard or call differs')
        locations = [constructor + offset for offset in (0x5B, 0x65, 0x6F)]
        require(all(relocs.get(at) == 3 for at in locations), 'Missing glyph allocation relocation')
        test, vmt_cell, store = [v.s.ptr(pe, at) for at in locations]
        require(test == store and relocs.get(vmt_cell) == 3 and v.s.ptr(pe, vmt_cell) == vmt,
                'Glyph cache check and store do not share a typed cell')
        section = pe.get_section_by_rva(store - pe.OPTIONAL_HEADER.ImageBase)
        require(section and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000,
                'Glyph cache cell must be writable')
        observations.append(dict(creation=constructor, allocation=allocate, cell=store, vmt=vmt))
    require(observations[0]['cell'] == cache and observations[1]['cell'] == 0x8F3854, 'Glyph cache MAP or VA differs')
    yield cache, 0x8F3854, dict(kind='Independent lazy TGlyphCache allocation and store', uses=observations)
