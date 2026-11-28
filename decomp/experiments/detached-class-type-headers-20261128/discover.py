from bisect import bisect_right
from collections import Counter
import csv
import json
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
COMMON = HERE.parent / 'detached-class-property-schema-20261127'
sys.path.insert(0, str(COMMON))
from declarations import DelphiImage, EDITOR, EDITOR_SHA, NATIVE_SHA, fixture, require
sys.path.pop(0)

from physical import encoder

TYPE_SOURCE = ROOT / 'decomp/reference/delphi7/Source/Rtl/Common/TypInfo.pas'
ROLES = frozenset(('self', 'kind', 'name', 'vmt', 'parent', 'total_count', 'unit', 'own_count'))


def declarations(game, editor):
    declarations = {}
    placements = {}
    addresses = {}
    for (unit, name), source in sorted(editor.classes.items()):
        target = game.classes.get((unit, name))
        if (target is None or source['vmt'] == target['vmt']
                or any(source[f] != target[f] for f in ('parent', 'size', 'total', 'own'))
                or list(source['props']) != list(target['props'])):
            continue
        type_key = (7, name)
        if len(game.cells[type_key]) != 1 or len(editor.cells[type_key]) != 1:
            continue
        cell, = game.cells[type_key]
        other, = editor.cells[type_key]
        if cell == other:
            continue
        fields = cell + 6 + len(name)
        other_fields = other + 6 + len(name)
        parent = source['parent']
        key = f'tkClass.{name}'
        decl = {'kind': 'tkClass', 'name': name, 'unit': unit,
                'published': list(source['props'])}
        positions = {'self': cell, 'kind': cell + 4, 'name': cell + 5, 'vmt': fields,
                     'unit': fields + 10, 'own_count': fields + 11 + len(unit)}
        if parent:
            parent_type = (7, parent)
            if (len(editor.cells[parent_type]) != 1 or len(game.cells[parent_type]) != 1
                    or other_fields + 4 not in editor.reloc or fields + 4 not in game.reloc
                    or editor.u32(other_fields + 4) != editor.cells[parent_type][0]
                    or game.u32(fields + 4) != game.cells[parent_type][0]):
                continue
            decl['ancestor'] = f'tkClass.{parent}'
            positions['parent'] = fields + 4
        elif any(image.u32(address + 4) or address + 4 in image.reloc
                 for image, address in ((game, fields), (editor, other_fields))):
            continue
        else:
            positions['parent'] = fields + 4
        if not (source['detached'] or target['detached']):
            positions.clear()
        else:
            positions['total_count'] = fields + 8
        declarations[key] = decl
        placements[key] = {'cell': cell, 'vmt': target['vmt']}
        addresses[key] = positions
    return declarations, placements, addresses


def opaque_spans():
    base = ROOT / 'decomp/recovered/project-manifest/base.json'
    manifest = json.loads(base.read_bytes())
    reads = []
    for row in manifest['chunks']:
        assembly = (base.parents[1] / row['source']).read_bytes()
        for start, size in re.findall(rb'^opaque 0x[0-9a-f]+, (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', assembly, re.M):
            offset = int(start, 16)
            reads.append((offset, offset + int(size, 16)))
    reads.sort()
    return [a for a, _ in reads], reads


def availability(inventory, size):
    free = bytearray(size)
    with (inventory / 'physical-ranges.csv').open(encoding='utf-8-sig') as stream:
        for row in csv.DictReader(stream):
            if row['source_availability'] == 'no_accepted_pascal':
                a, b = int(row['file_start'], 16), int(row['file_end'], 16)
                free[a:b] = b'\1' * (b - a)
    return free


def source_fields(game, editor, kinds, inventory=None):
    types, places, addresses = declarations(game, editor)
    if inventory:
        free = availability(inventory, len(game.data))
        starts, spans = opaque_spans()
        requested = sorted((va - game.delta, key, role)
                           for key, roles in addresses.items() for role, va in roles.items())
    else:
        requested = json.loads((HERE / 'selection.json').read_bytes())
    rows = []
    needed = set()
    recorded = []
    for offset, key, role in requested:
        require(role in ROLES and addresses[key][role] == offset + game.delta, 'Changed detached RTTI field placement')
        try:
            fields = encoder.fields(types, places, kinds, [(offset, key, role)])
        except KeyError:
            if inventory:
                continue
            raise
        (_, _, _, value, _), = fields
        end = offset + len(value)
        va = offset + game.delta
        if inventory:
            i = bisect_right(starts, offset) - 1
            if i < 0 or end > spans[i][1] or not all(free[offset:end]):
                continue
            if game.data[offset:end] != value:
                continue
        require(game.data[offset:end] == value, 'Detached RTTI value differs')
        if role in ('self', 'vmt', 'parent'):
            require((va in game.reloc) == bool(int.from_bytes(value, 'little')), 'Wrong relocation for RTTI pointer')
        needed.add(key)
        ancestor = types[key].get('ancestor')
        if ancestor and role == 'parent':
            needed.add(ancestor)
        while ancestor and role == 'total_count':
            needed.add(ancestor)
            ancestor = types[ancestor].get('ancestor')
        rows.append([offset, key, role])
        recorded.append((offset + game.delta, end + game.delta, role))
    ranges = []
    for low, high, _ in recorded:
        require(not ranges or ranges[-1][1] <= low, 'Overlapping RTTI fields')
        if ranges and ranges[-1][1] == low:
            ranges[-1][1] = high
        else:
            ranges.append([low, high])
    require(ranges, 'No detached RTTI fields survived')
    outputs = {'types.json': {k: types[k] for k in needed},
               'placements.json': {k: places[k] for k in needed},
               'kinds.json': kinds, 'selection.json': rows,
               'recovery-targets.json': {'targets': [{'va': ranges[0][0], 'ranges': ranges}]}}
    counts = Counter()
    for lo, hi, role in recorded:
        counts[role] += hi - lo
    return outputs, counts


def main(editor_path, inventory):
    game = DelphiImage((ROOT / 'decomp/game/cossacks.exe').read_bytes())
    editor = DelphiImage(editor_path.read_bytes())
    require(game.digest == NATIVE_SHA and editor.digest == EDITOR_SHA, 'Changed independent Delphi image')
    fixture()
    pascal = TYPE_SOURCE.read_text(encoding='latin1')
    kind_list = re.search(r'TTypeKind\s*=\s*\(([^)]*)\);', pascal, re.S)[1]
    kinds = [name.strip() for name in kind_list.split(',')]
    outputs, counts = source_fields(game, editor, kinds, inventory)
    for name, value in outputs.items():
        output = HERE / name
        if inventory:
            output.write_text(json.dumps(value, sort_keys=True, indent=1) + '\n', encoding='utf-8', newline='\n')
        else:
            require(json.loads(output.read_bytes()) == value, f'Changed detached RTTI input {name}')
    print(json.dumps({'bytes': counts.total(), 'groups': dict(counts), 'fields': len(outputs['selection.json'])}))


if __name__ == '__main__':
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--editor', type=Path, default=EDITOR)
    parser.add_argument('--discover', type=Path)
    args = parser.parse_args()
    main(args.editor, args.discover)
