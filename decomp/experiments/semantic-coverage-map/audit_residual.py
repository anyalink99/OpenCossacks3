"""Produce the offline second-pass attribution of the remaining Unknown bytes."""
import argparse
from collections import Counter
import importlib.util
import json
from pathlib import Path

from build import EXP, ROOT, SCHEMA
from residual_bind import bind_layout
from residual_cfg import discover_code
from residual_image import Image
from residual_layout import alignment, dynamic_names, unit_startup_table
from residual_structures import class_tables, type_info
from residual_units import exact_idr, owner_attribution
from verify_terrain_borders import IMAGE, require, sha


def write_evidence(path, inputs, owners, bodies, data, padding):
    code = [[row['start'], row['end'], row['offset'], row['sha256'], row['category'],
             row['symbol'], row['basis']] + ([row['owner']] if 'owner' in row else []) for row in bodies]
    spans = sorted([(row[2], row[2] + row[1] - row[0]) for row in code] +
                   [row[:2] for row in data] + padding)
    require(all(a[1] <= b[0] for a, b in zip(spans, spans[1:])), 'Overlapping residual evidence')
    pieces = [json.dumps(inputs, indent=2)[:-2]]
    for name, rows in [('owners', owners), ('code', code), ('data', data), ('padding', padding)]:
        pieces.append(',\n  ' + json.dumps(name) + ': [\n')
        pieces.append(',\n'.join('    ' + json.dumps(row) for row in rows))
        pieces.append('\n  ]')
    path.write_text(''.join(pieces) + '\n}\n', encoding='utf-8', newline='\n')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('ranges', type=Path, help='ranges.csv before this residual audit')
    parser.add_argument('physical', type=Path, help='Current physical inventory directory')
    parser.add_argument('output', type=Path, help='Detailed audit report')
    parser.add_argument('--map-evidence', type=Path)
    args = parser.parse_args()
    paths = {}

    def read(path):
        data = (ROOT / path).read_bytes()
        paths[path] = sha(data)
        return data

    image = Image(args.ranges)
    metadata = json.loads(read('decomp/reference/delphi_metadata.json'))
    library = json.loads(read('decomp/reference/library_matches.json'))
    ledger = json.loads(read('recovery/accepted.json'))
    catalogue = json.loads(read('decomp/reference/native_index_v2.json'))['rows']
    require(image.digest == metadata['input_sha256'] == library['input_sha256'] == ledger['binary_sha256'],
            'Mismatched baseline evidence')
    paths[IMAGE] = image.digest
    idr = exact_idr(read('derived/cossacks_idr.map').decode('utf-8', errors='replace'))
    for path in ('decomp/reference/delphi7/Source/Rtl/Common/TypInfo.pas',
                 'decomp/reference/delphi7/Source/Rtl/Sys/System.pas',
                 'decomp/toolchain/c3/recovery_seh.py', 'decomp/toolchain/c3/seh_supplement.py',
                 'decomp/experiments/exe-inventory-20261116/inventory.py'):
        read(path)
    physical = json.loads((args.physical / 'summary.json').read_bytes())
    require(physical['binary_sha256'] == image.digest and
            physical['input_sha256']['recovery/accepted.json'] == paths['recovery/accepted.json'],
            'Physical inventory is for another input')
    installed_raw = (args.physical / 'owners.json').read_bytes()
    installed = {row['va']: row for row in json.loads(installed_raw) if 'va' in row}
    source_fingerprints = dict(input_sha256=paths, source_map_csv_sha256=sha(args.ranges.read_bytes()),
                               physical_owners_sha256=sha(installed_raw))
    spec = importlib.util.spec_from_file_location('prior', EXP / 'exe-inventory-20261116/inventory.py')
    prior = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(prior)

    types = list(type_info(image, metadata))
    structures = types + list(class_tables(image, metadata)) + list(dynamic_names(image))
    structures.extend(unit_startup_table(image, idr))
    entries = set(idr) | {row['address'] for row in metadata['entrypoints']} | {r['va'] for r in catalogue}
    owners, aliases, _ = owner_attribution(image, idr, metadata, types, prior, installed, library)
    wrapper = bind_layout(image)
    bodies, graph, _ = discover_code(image, metadata, idr, prior, types, structures, wrapper)
    for a, b, owner in image.code:
        row = image.row(a)
        if row[4] == '.bind' and row[5] == SCHEMA['unknown'][0] and wrapper[2][0] <= a < b <= wrapper[2][1]:
            owners.append((owner, 'pe_services', 'PE bootstrap function'))

    chosen_data = set()
    for a, b, label, kind in structures:
        chosen_data.update(image.project(a, b, 'data', label, kind))
    for a, b, label, kind in wrapper:
        chosen_data.update(image.project(a, b, 'pe_services', label, kind))
    fill = []
    for a, b, label, kind in alignment(image, entries):
        fill.extend((lo, hi) for lo, hi, *_ in image.project(a, b, 'data', label, kind))
    data = sorted(chosen_data)
    owners = sorted(set(owners))
    require(len(owners) == len({row[0] for row in owners}), 'Conflicting bounded owner attribution')
    by_category = Counter()
    breakdown = Counter()
    owner_categories = {va: key for va, key, _ in owners}
    for a, b, _, owner, _, key, _ in image.rows:
        if owner in owner_categories and key == SCHEMA['unknown'][0]:
            by_category[owner_categories[owner]] += b - a
            breakdown['bounded_body'] += b - a
    for row in bodies:
        size = row['end'] - row['start']
        by_category[row['category']] += size
        breakdown['new_cfg'] += size
    for a, b, key, _, kind in data:
        by_category[key] += b - a
        breakdown[kind] += b - a
    by_category['data'] += sum(b - a for a, b in fill)
    breakdown['alignment_padding'] = sum(b - a for a, b in fill)
    total = sum(by_category.values())
    summary = dict(source_fingerprints, owner_count=len(owners), code_count=len(bodies),
                   total=total, breakdown=breakdown, categories=by_category, graph=graph)
    args.output.write_text(json.dumps(dict(summary, aliases=aliases, bodies=bodies, wrapper=wrapper),
                                      indent=2) + '\n', encoding='utf-8', newline='\n')
    if args.map_evidence:
        write_evidence(args.map_evidence, summary, owners, bodies, data, fill)
    graph_summary = {key: value for key, value in graph.items() if key != 'sample_conflicts'}
    print(json.dumps(dict(owners=len(owners), bodies=len(bodies), bytes=total,
                          breakdown=breakdown, categories=by_category, graph=graph_summary)))


if __name__ == '__main__':
    main()
