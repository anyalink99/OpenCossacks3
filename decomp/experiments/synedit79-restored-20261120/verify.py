"""Recheck the recovered SynEdit carrier with the normal compiler and strict replay."""
from hashlib import sha256
import json
from pathlib import Path
import sys

import build
from address_link import decode, replay_link


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PROJECT = ROOT / 'decomp/recovered'
MODULE = 'synedit79-restored-20261120'
TARGETS = {0x8BBE50, 0x8BCFA4, 0x8BD168, 0x8B3274, 0x8A95A4, 0x8BCFD4, 0x8BD038, 0x8AC8B0}


def digest(raw):
    return sha256(raw).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def selected_proof(report, compiled, native, index, names, manifest):
    functions = []
    for body in report['functions']:
        start = body['va']
        if start not in TARGETS:
            continue
        end = start + body['size']
        for owner, record in index['ranges'].items():
            if int(owner) == start:
                continue
            if any(start < chunk['end'] and chunk['start'] < end for chunk in record['chunks']):
                raise ValueError(f'Foreign native owner overlaps {start:08X}')
        for layer in [manifest['pascal'], *manifest['pascal_layers']]:
            if layer.get('module') == MODULE:
                continue
            if any(start < row['va'] + row['size'] and row['va'] < end for row in layer['functions']):
                raise ValueError(f'Installed Pascal or stock DCU overlaps {start:08X}')

        code = bytes.fromhex(body['code'])
        expected = bytes.fromhex(body['native'])
        if body['profile'] != 'ordinary' or len(code) != body['size']:
            raise ValueError(f'Unexpected proof profile for {start:08X}')
        proof = dict(schema=1, native_va=start, compiled_va=body['compiled_va'], size=len(code),
                     compiled_sha256=digest(code), native_sha256=digest(expected),
                     instruction_sizes=[ins.size for ins in decode(code, body['compiled_va'])],
                     patches=body['patches'], compiled_finally_handlers=(
                         [names['System.@HandleFinally']] if body['graph'].get('frames') else []))
        if replay_link(code, body['compiled_va'], compiled, start, proof) != expected:
            raise ValueError(f'Replay differs for {start:08X}')
        chunks = index['ranges'][str(start)]['chunks']
        indexed = sum(max(0, min(end, chunk['end']) - max(start, chunk['start'])) for chunk in chunks)
        offset = native.get_offset_from_rva(start - manifest['image_base'])
        functions.append(dict(body, name=body['symbol'].split('.', 1)[1], map_symbol=body['symbol'],
                              indexed_bytes=indexed, outside_index_bytes=body['size'] - indexed,
                              status='full_pascal_exact', native_chunks=[dict(start=start, end=end)],
                              file_offset=offset, link_proof=proof))
    if {row['va'] for row in functions} != TARGETS or len(functions) != len(TARGETS):
        raise ValueError('The restored set differs')
    spans = sorted((row['va'], row['va'] + row['size']) for row in functions)
    if any(end > next_start for (_, end), (next_start, _) in zip(spans, spans[1:])):
        raise ValueError('Restored source intervals overlap')
    accepted = read(ROOT / 'recovery/accepted.json')['functions']
    current_report = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    own_sources = {current_report}
    for number, layer in enumerate([manifest['pascal'], *manifest['pascal_layers']]):
        if layer.get('module') == MODULE:
            own_sources.add(f'recovered/project.json:set{number}')
    expected_ranges = {row['va']: [[row['va'], row['va'] + row['size']]] for row in functions}
    for old in accepted:
        if any(a < hi and lo < b for a, b in spans for lo, hi in old['ranges']):
            if (old['ranges'] != expected_ranges.get(old['va']) or
                    set(old['proof_sources']) != own_sources):
                raise ValueError(f"Accepted interval overlaps {old['va']:08X}")
    full = sum(row['size'] for row in functions)
    indexed = sum(row['indexed_bytes'] for row in functions)
    return dict(report, module=MODULE, schema=1, functions=functions,
                accepted_count=len(functions), full_native_bytes=full, indexed_bytes=indexed,
                outside_index_bytes=full - indexed, source_edit_completed=False, runtime_tested=False)


def verify_layer(report, layer):
    entries = {row['va']: row for row in layer['functions']}
    if set(entries) != TARGETS:
        raise ValueError('Installed SynEdit entries differ')
    for body in report['functions']:
        row = entries[body['va']]
        if (row['size'], row['file_offset'], row['map_symbol'], row['link_proof']) != (
            body['size'], body['file_offset'], body['map_symbol'], body['link_proof'],
        ):
            raise ValueError(f"Installed SynEdit proof differs at {row['va']:08X}")


def main():
    saved = read(HERE / 'proof.json')
    manifest = read(PROJECT / 'project.json')
    report, compiled, native, index, names, _, output, _ = build.run()
    generated = selected_proof(report, compiled, native, index, names, manifest)
    if json.loads(json.dumps(generated)) != saved:
        raise ValueError('Fresh SynEdit evidence differs: ' + str(output))
    layer, = (row for row in manifest['pascal_layers'] if row.get('module') == MODULE)
    verify_layer(generated, layer)
    print(f"{generated['accepted_count']} SynEdit bodies on {generated['full_native_bytes']} bytes verified")


if __name__ == '__main__':
    main()
