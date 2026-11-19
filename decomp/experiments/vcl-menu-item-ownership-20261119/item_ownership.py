"""Check the resource, callback and retained dependencies of menu ownership changes."""
import re
from pathlib import Path

from address_link import address_fields, relocation_types, resource_string_identity
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
CONSTS = v.D / 'reference/delphi7/Source/Vcl/Consts.pas'
MENU_SOURCE = v.D / 'recovered/pascal-fast-vcl-129/Menus.pas'
REBUILD_PROOF = BASE / 'vcl-menu-handle-rebuild-20261119/proof.json'
NOTIFICATION = BASE / 'vcl-notification-callers-20261119/definitions.py'
notifier = v.load('_menu_mutation_notification', NOTIFICATION)
INPUTS = Path(__file__).resolve(), CONSTS, REBUILD_PROOF, NOTIFICATION, notifier.NOTIFICATION_PROOF
CALLBACK = 'Menus.TMenuItem.SubItemChanged'
NATIVE_CALLBACK = 0x483804
SIZE = 87


def callback_consumers(compiled, native, mapped, index):
    c_callback, = mapped[1, CALLBACK.casefold()]
    c_insert, = mapped[1, 'menus.tmenuitem.insert']
    require(index['ranges'][str(NATIVE_CALLBACK)]['chunks'] ==
            [dict(start=NATIVE_CALLBACK, end=NATIVE_CALLBACK + SIZE)], 'Native callback range differs')
    for image, at, target in ((compiled, c_insert, c_callback), (native, 0x48358C, NATIVE_CALLBACK)):
        code = v.image_bytes(image, at, 179)
        field, = [item for item in address_fields(v.decode(code, at), at, image) if item.offset == 0x8B]
        require(field.kind == 'image_immediate' and field.target == target, 'SubItemChanged assignment differs')
    return {CALLBACK: (c_callback, v.image_bytes(compiled, c_callback, SIZE),
                       NATIVE_CALLBACK, v.image_bytes(native, NATIVE_CALLBACK, SIZE))}


def bindings(compiled, native, mapped, idr, map_text, pairs, index, bounds):
    yield notifier.notification(compiled, native, mapped, idr, map_text, pairs)

    for class_name, expected in (('TList', 0x422354), ('TMainMenu', 0x480300)):
        cv, nv = v.s.class_identity(compiled, native, class_name)
        result = v.scene.class_cell(compiled, cv - 76, native, nv - 76)
        require(result and nv - 76 == expected and
                result['compiled_class']['name'] == result['native_class']['name'] == class_name and
                result['compiled_class']['instance_size'] == result['native_class']['instance_size'],
                'Class binding differs: ' + class_name)
        yield cv - 76, nv - 76, result

    source = MENU_SOURCE.read_text(encoding='latin1')
    consts = CONSTS.read_text(encoding='latin1')
    hinstance, = mapped[2, 'sysinit.hinstance']
    for method, va, offset, name, expected in (
        ('Insert', 0x48358C, 0x11, 'SMenuReinserted', 0x8FCDA0),
        ('Delete', 0x483640, 0x1D, 'SMenuIndexError', 0x8FC174),
    ):
        body = source.split('procedure TMenuItem.' + method + '(', 1)[1].split('\nend;', 1)[0]
        require(f'Error(@{name})' in body, 'Pascal resource reference differs: ' + name)
        literal, = re.findall(r"^\s*" + name + r"\s*=\s*'([^']+)';", consts, re.M)
        ca, = mapped[1, 'menus.tmenuitem.' + method.casefold()]
        data = []
        for image, at, owner in ((compiled, ca, hinstance), (native, va, 0x8FD668)):
            operand = at + offset
            relocs = relocation_types(image)
            require(v.image_bytes(image, operand - 1, 1) == b'\xA1' and
                    v.image_bytes(image, operand + 4, 1) == b'\xE8' and relocs.get(operand) == 3,
                    'Error dispatch no longer loads a relocated descriptor')
            cell = v.s.ptr(image, operand)
            require(relocs.get(cell) == 3, 'Nonrelocatable menu resource cell')
            descriptor = v.s.ptr(image, cell)
            require(resource_string_identity(image, descriptor) == (owner, {0: literal}), 'Wrong menu resource')
            data.append(dict(cell=cell, descriptor=descriptor, owner=owner, text=literal))
        require(data[1]['cell'] == expected, 'Native menu resource moved')
        yield data[0]['cell'], data[1]['cell'], dict(kind='Complete menu resource and module owner', name=name, evidence=data)

    proof, = [row for row in read(REBUILD_PROOF)['functions'] if row['symbol'] == 'Menus.TMenuItem.RebuildHandle']
    ca, = mapped[1, proof['symbol'].casefold()]
    va, length = proof['va'], proof['size']
    require((va, length) == (0x481824, 206) and proof['status'] == 'full_pascal_exact', 'Wrong RebuildHandle proof')
    code, graph = v.s.managed.bounded(compiled, ca, bounds[ca]['upper_bound'], None)
    baseline = v.image_bytes(native, va, length)
    require(ca == proof['compiled_va'] and v.sha(code) == proof['compiled_sha256'] and
            v.sha(baseline) == proof['native_sha256'] and v.replay_link(code, ca, compiled, va, v.proof(proof)) == baseline,
            'RebuildHandle does not reproduce the accepted independent proof')
    yield ca, va, dict(kind='Accepted complete RebuildHandle replay', compiled_graph=graph,
                      compiled_sha256=v.sha(code), native_sha256=v.sha(baseline))

    require('Item.FOnChange := SubItemChanged;' in source, 'Pascal callback assignment differs')
    ca, left, va, right = callback_consumers(compiled, native, mapped, index)[CALLBACK]
    cc, cg = v.s.managed.bounded(compiled, ca, bounds[ca]['upper_bound'], None)
    nc, ng = v.s.managed.bounded(native, va, va + SIZE, None)
    require(cc == left and nc == right, 'Incomplete SubItemChanged CFG')
    patches = v.prove_body(left, ca, compiled, right, va, native, pairs)
    yield ca, va, dict(kind='Complete menu change callback bound by FOnChange assignment',
                      native_sha256=v.sha(right), compiled_sha256=v.sha(left), patches=patches,
                      compiled_graph=cg, native_graph=ng)
