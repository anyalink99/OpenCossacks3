"""Bind menu lookup's nested callback and popup class to their native owners."""
from pathlib import Path

from address_link import relocation_types
from trial import require, v


INPUTS = (Path(__file__).resolve(),)
SOURCE = v.D / 'recovered/pascal-fast-vcl-129/Menus.pas'
WRAPPER = 'menus.tmenu.finditem'
NATIVE_WRAPPER, NATIVE_FIND, FIND_SIZE = 0x484880, 0x4847E8, 150
CALLBACK_OFFSET = 0x13


def callback_consumers(compiled, native, mapped, index):
    wrapper, = mapped[1, WRAPPER]
    images = compiled, native
    entries = []
    for image, start in zip(images, (wrapper, NATIVE_WRAPPER)):
        operand = start + CALLBACK_OFFSET
        require(v.image_bytes(image, operand - 1, 1) == b'\xB9' and relocation_types(image).get(operand) == 3,
                'Find is not passed as a relocated register callback')
        entries.append(v.s.ptr(image, operand))
    ca, va = entries
    require(va == NATIVE_FIND and ca + FIND_SIZE <= wrapper,
            'Callback overlaps its compiled wrapper or has moved in the original')
    require(index['ranges'][str(va)]['chunks'] == [dict(start=va, end=va + FIND_SIZE)],
            'Native callback range changed')
    return {'Menus.TMenu.FindItem.Find': (
        ca, v.image_bytes(compiled, ca, FIND_SIZE), va, v.image_bytes(native, va, FIND_SIZE))}


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    source = SOURCE.read_text(encoding='latin1')
    callback = '  function Find(Item: TMenuItem): Boolean;'
    wrapper = source.index('function TMenu.FindItem(')
    start = source.index(callback, wrapper)
    end = source.index('  IterateMenus(@Find, Items.FMerged, Items);', start)
    require('if Find(Item[I]) then' in source[start:end],
            'Find callback no longer recurses over the declared menu items')
    ca, left, va, right = next(iter(callback_consumers(compiled, native, mapped, index).values()))
    first = source.count('\n', 0, start) + 1
    last = source.count('\n', 0, end) + 1
    lines = v.scene.line_table(map_text, compiled, 'Menus')
    line_evidence = [(at, line) for at, line in lines if ca <= at < ca + FIND_SIZE]
    require(line_evidence and all(first <= line < last for _, line in line_evidence),
            'Delphi MAP does not assign the nested callback to Find')
    cc, cg = v.s.managed.bounded(compiled, ca, ca + FIND_SIZE, None)
    nc, ng = v.s.managed.bounded(native, va, va + FIND_SIZE, None)
    require(cc == left and nc == right, 'Incomplete recursive callback CFG')
    patches = v.prove_body(left, ca, compiled, right, va, native, pairs)
    yield ca, va, dict(kind='Complete recursive Find callback with parent-frame ownership',
                      source_lines=[first, last], line_evidence=line_evidence,
                      native_sha256=v.sha(right), compiled_sha256=v.sha(left), patches=patches,
                      compiled_graph=cg, native_graph=ng)

    cv, nv = v.s.class_identity(compiled, native, 'TPopupMenu')
    popup = v.scene.class_cell(compiled, cv - 76, native, nv - 76)
    require(popup and nv - 76 == 0x4805E4 and
            popup['compiled_class']['name'] == popup['native_class']['name'] == 'TPopupMenu' and
            popup['compiled_class']['instance_size'] == popup['native_class']['instance_size'],
            'TPopupMenu class and instance size differ')
    yield cv - 76, nv - 76, popup
