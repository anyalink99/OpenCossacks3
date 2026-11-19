"""Identify the complete named-color table and the internal drag ownership flag."""
import re
import struct

from address_link import relocation_types
from trial import require, v


CLASSES = v.D / 'recovered/pascal-fast-rtl-123/Classes.pas'
DRAG_WRITES = ((41, 0), (120, 1), (191, 1))


def drag_and_colors(compiled, native, mapped, idr):
    images = compiled, native
    highlow = [relocation_types(image) for image in images]
    sources = v.D / 'recovered' / v.UNIT
    graphics = (sources / 'Graphics.pas').read_text(encoding='latin1')
    classes = CLASSES.read_text(encoding='latin1')
    require(re.search(r'TIdentMapEntry\s*=\s*record\s+Value: Integer;\s+Name: String;\s+end;', classes),
            'Named-color element ABI changed')
    source, = re.findall(r'Colors: array\[0\.\.51\] of TIdentMapEntry\s*=\s*\((.*?)\);', graphics, re.S)
    names = re.findall(r"\(Value:\s*(\w+);\s*Name:\s*'([^']+)'\)", source)
    require(len(names) == 52 and len(set(names)) == 52 and all(symbol == name for symbol, name in names),
            'Named-color source declaration differs')
    c_colors, = mapped[2, 'graphics.colors']
    n_colors = 0x8F3240
    observations = []
    for image, table, relocations in zip(images, (c_colors, n_colors), highlow):
        values = []
        addresses = []
        for index, (symbol, name) in enumerate(names):
            offset = table + 8 * index
            require(relocations.get(offset + 4) == 3 and offset not in relocations, 'Named-color record relocation differs')
            address = v.s.ptr(image, offset + 4)
            wanted = struct.pack('<iI', -1, len(name)) + name.encode('ascii') + b'\0'
            require(v.image_bytes(image, address - 8, len(wanted)) == wanted,
                    'Named-color record name differs: ' + symbol)
            values.append(v.s.ptr(image, offset))
            addresses.append(address)
        observations.append(dict(table=table, values=values, strings=addresses))
    require(observations[0]['values'] == observations[1]['values'], 'Named-color values differ')
    yield c_colors, n_colors, dict(kind='Full 52-entry Delphi named-color table', size=416, names=names,
                                   tables=observations)

    controls = (sources / 'Controls.pas').read_text(encoding='latin1')
    require(re.search(r'\bDragInternalObject:\s*Boolean;', controls) and
            'if DragInternalObject and not IsDockOp then' in controls, 'Drag ownership flag source differs')
    body = controls.split('procedure DragInitControl(', 1)[1].partition('    DragInit(DragObject, Immediate, Threshold);')[0]
    require(re.findall(r'DragInternalObject\s*:=\s*(True|False);', body) == ['False', 'True', 'True'],
            'Drag initialization source writes differ')
    c_at, = mapped[1, 'controls.draginitcontrol']
    n_at, = idr['controls.draginitcontrol']
    cells = []
    for image, owner, relocations in zip(images, (c_at, n_at), highlow):
        last, _ = DRAG_WRITES[-1]
        prefix = v.image_bytes(image, owner, last + 7)
        decoded = {row.address - owner: row for row in v.decode(prefix, owner)}
        targets = set()
        for offset, value in DRAG_WRITES:
            ins = decoded[offset]
            require(ins.bytes[:2] == b'\xc6\x05' and ins.size == 7 and ins.bytes[-1] == value
                    and relocations.get(ins.address + 2) == 3, 'Drag owner flag store changed')
            targets.add(v.s.ptr(image, ins.address + 2))
        cell, = targets
        section = image.get_section_by_rva(cell - image.OPTIONAL_HEADER.ImageBase)
        require(section and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000,
                'Drag owner flag must be writable')
        cells.append(cell)
    require(mapped[2, 'controls.draginternalobject'] == {cells[0]}, 'Drag ownership flag MAP differs')
    yield cells[0], cells[1], dict(kind='Three independent DragInitControl Boolean writes',
                                  callers=[c_at, n_at], targets=cells, offsets_and_values=DRAG_WRITES)

    for name, size in (('TDragControlObject', 64), ('TDragDockObject', 112)):
        cv, nv = v.s.class_identity(compiled, native, name)
        evidence = v.scene.class_cell(compiled, cv - 76, native, nv - 76)
        require(evidence and evidence['compiled_class']['name'] == evidence['native_class']['name'] == name
                and evidence['compiled_class']['instance_size'] == evidence['native_class']['instance_size'] == size,
                'Drag class ABI differs: ' + name)
        yield cv - 76, nv - 76, evidence
