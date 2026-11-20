"""Check additional residual CODE evidence against the first offline audit."""
import argparse
from bisect import bisect_right
from collections import Counter
import importlib.util
import json
from pathlib import Path

from audit_residual import write_evidence
from build import EXP, ROOT, SCHEMA
from residual_bind import bind_layout
from residual_cfg import bounded_calls, discover_code
from residual_image import Image
from residual_layout import alignment, steam_loader_owners, unit_startup_entries, winsock_records
from residual_operands import data_operands, union_data
from residual_structures import class_tables, published_entries, type_info
from residual_units import exact_idr, owner_attribution
from verify_terrain_borders import IMAGE, require, sha


def add_records(image, confirmed, proposed):
    """Keep the established structure when multiple verified views overlap."""
    starts = [row[0] for row in confirmed]
    extra = set()
    for a, b, label, kind in proposed:
        for row in image.project(a, b, 'data', label, kind):
            lo, hi = row[:2]
            i = bisect_right(starts, lo) - 1
            if ((i >= 0 and confirmed[i][1] > lo)
                    or (i + 1 < len(confirmed) and confirmed[i + 1][0] < hi)):
                continue
            extra.add(row)
    return sorted(confirmed + list(extra))


def library_extents(image, jpeg, zlib):
    """Reuse the independently byte-replayed C object segment identities."""
    require(jpeg['native_sha256'] == zlib['binary_sha256'] == image.digest,
            'C object witness belongs to another executable')
    by_owner = {}
    for lo, hi, owner in image.code:
        by_owner.setdefault(owner, []).append((lo, hi))
    intervals = []
    names = []
    owners = []
    for label, category, layout in (
            ('JPEG 6b C objects', 'render_assets', jpeg['native']['layout']),
            ('zlib 1.0.4 C objects', 'persistence', zlib['native'])):
        for kind in ('_TEXT', '_DATA'):
            spec = layout[kind]
            start, end = spec['address'], spec['address'] + spec['size']
            require(sha(image.read(start, spec['size'])) == spec['sha256'], label + ' replay interval differs')
            if kind == '_TEXT':
                intervals.append((start, end, label, 'c_library_text'))
                for lo, hi, key, title, tag in image.project(start, end, category, label, 'c_library_text'):
                    names.append((lo, hi, key, title, tag))
                for owner, spans in by_owner.items():
                    if not all(start <= a < b <= end for a, b in spans):
                        continue
                    if any(image.row(a)[5] == SCHEMA['unknown'][0] for a, _ in spans):
                        owners.append((owner, category, 'Byte-replayed ' + label))
    return intervals, sorted(names), owners


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('ranges', type=Path)
    parser.add_argument('physical', type=Path)
    parser.add_argument('output', type=Path)
    parser.add_argument('--map-evidence', type=Path)
    args = parser.parse_args()
    paths = {}

    def read(path):
        raw = (ROOT / path).read_bytes()
        paths[path] = sha(raw)
        return raw

    image = Image(args.ranges)
    paths[IMAGE] = image.digest
    metadata = json.loads(read('decomp/reference/delphi_metadata.json'))
    catalogue = json.loads(read('decomp/reference/native_index_v2.json'))['rows']
    library = json.loads(read('decomp/reference/library_matches.json'))
    fingerprints = json.loads(read('decomp/reference/compiler_fingerprints.json'))
    reference = json.loads(read('decomp/experiments/semantic-coverage-map/residual-native.json'))
    jpeg = json.loads(read('decomp/experiments/jpeg-6b/proof.json'))
    zlib = json.loads(read('decomp/experiments/zlib-104/exact-c-core-proof.json'))
    require(all(report['input_sha256'] == image.digest for report in (metadata, library, fingerprints))
            and reference['input_sha256'][IMAGE] == image.digest, 'Mismatched follow-up inputs')
    idr = exact_idr(read('derived/cossacks_idr.map').decode('utf-8', errors='replace'))
    raw_owners = (args.physical / 'owners.json').read_bytes()
    physical = json.loads((args.physical / 'summary.json').read_bytes())
    require(physical['binary_sha256'] == image.digest
            and sha(raw_owners) == reference['physical_owners_sha256'], 'Mismatched physical owners')
    installed = {row['va']: row for row in json.loads(raw_owners) if 'va' in row}
    for path in ('decomp/reference/delphi7/Source/Rtl/Common/TypInfo.pas',
                 'decomp/reference/delphi7/Source/Rtl/Sys/System.pas',
                 'decomp/experiments/exe-inventory-20261116/inventory.py'):
        read(path)
    spec = importlib.util.spec_from_file_location('prior', EXP / 'exe-inventory-20261116/inventory.py')
    prior = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(prior)
    runtime = {row['symbol'].lower(): row['addresses'][0]
               for version in fingerprints['versions'] if version['version'] == 7
               for row in version['matches'] if len(row['addresses']) == 1}
    exception = (runtime['system.@handleanyexception'], runtime['system.@doneexcept'])

    typed = list(type_info(image, metadata, methods=True))
    known = typed + list(class_tables(image, metadata))
    entries = set(idr) | {r['address'] for r in metadata['entrypoints']} | {r['va'] for r in catalogue}
    entries.update(bounded_calls(image))
    published = list(published_entries(image, metadata))
    entries.update(address for address, _, _, _ in published)
    thunks, names = winsock_records(image)
    entries.update(start for start, _, _, _ in thunks)
    require(len(thunks) == 112 and len(names) == 112, 'Winsock table no longer matches')
    known.extend(names)
    operands = union_data(data_operands(image, entries))
    data = add_records(image, [], known)
    data = add_records(image, data, operands)
    library_spans, library_data, library_owners = library_extents(image, jpeg, zlib)
    occupied = [(a, b) for a, b, *_ in data]
    for lo, hi, *rest in library_data:
        # The object interval bounds the module. Independently decoded scalar
        # data inside it keeps its more specific physical classification.
        for a, b in occupied:
            if a >= hi:
                break
            if b > lo:
                if a > lo:
                    data.append((lo, a, *rest))
                lo = max(lo, b)
        if lo < hi:
            data.append((lo, hi, *rest))
    data.sort()
    # Reproject the certified file data as virtual intervals for graph barriers.
    code = next(sec for sec in image.pe.sections if sec.Name.rstrip(b'\0') == b'CODE')
    bias = image.base + code.VirtualAddress - code.PointerToRawData
    barriers = known + library_spans + [(a + bias, b + bias, name, kind) for a, b, _, name, kind in data]
    barriers.extend((a, b, name, 'verified_thunk') for a, b, name, _ in thunks)
    owners, aliases, _ = owner_attribution(image, idr, metadata, typed, prior, installed, library, extra=True)
    steam_owners = steam_loader_owners(image)
    require(len(steam_owners) == 3, 'Steam loader exports and teardown no longer match')
    witnessed_owners = library_owners + steam_owners
    witnessed_addresses = {va for va, _, _ in witnessed_owners}
    owners = sorted(witnessed_owners + [record for record in owners if record[0] not in witnessed_addresses])
    bodies, graph, entry_blocks = discover_code(
        image, metadata, idr, prior, typed, barriers, bind_layout(image), extended=True,
        catch_runtime=exception, more_entries=entries, unit_routines=unit_startup_entries(image, idr),
        installed=installed, additional_call_targets=(start for start, _, _, _ in thunks),
        published_methods=published)
    deferred_entries = graph.pop('deferred_entries')
    for start, end, category, symbol, kind in entry_blocks:
        data.extend(image.project(start, end, category, symbol, kind))
    data.sort()
    for start, end, name, witness in thunks:
        bodies.append(dict(start=start, end=end, offset=image.offset(start), category='network',
                           symbol=name, basis=f'Winsock export table at {witness:#x}',
                           sha256=sha(image.read(start, end - start))))
    bodies.sort(key=lambda row: row['start'])

    padding = []
    blocked = sorted([(row[0], row[1]) for row in data] +
                     [(row['offset'], row['offset'] + row['end'] - row['start']) for row in bodies])
    starts = [row[0] for row in blocked]
    for lo, hi, name, kind in alignment(image, entries, known):
        for start, end, *_ in image.project(lo, hi, 'data', name, kind):
            i = bisect_right(starts, start) - 1
            if ((i < 0 or blocked[i][1] <= start)
                    and (i + 1 >= len(blocked) or blocked[i + 1][0] >= end)):
                if name == 'Four-byte function alignment':
                    padding.append((start, end))
                else:
                    data.append((start, end, 'data', name, kind))
    data.sort()
    totals = Counter()
    breakout = Counter()
    assigned = {va: category for va, category, _ in owners}
    for a, b, _, va, _, category, _ in image.rows:
        if va in assigned and category == SCHEMA['unknown'][0]:
            totals[assigned[va]] += b - a
            breakout['bounded_body'] += b - a
    for row in bodies:
        size = row['end'] - row['start']
        totals[row['category']] += size
        breakout['new_cfg'] += size
    for a, b, category, _, kind in data:
        totals[category] += b - a
        breakout[kind] += b - a
    fill = sum(b - a for a, b in padding)
    totals['data'] += fill
    breakout['alignment_padding'] += fill
    summary = dict(input_sha256=paths, source_map_csv_sha256=sha(args.ranges.read_bytes()),
                   physical_owners_sha256=sha(raw_owners), total=sum(totals.values()), categories=totals,
                   breakdown=breakout, owner_count=len(owners), code_count=len(bodies),
                   entry_block_count=len(entry_blocks), graph=graph)
    args.output.write_text(json.dumps(dict(summary, aliases=aliases, bodies=bodies,
                                           deferred_entries=deferred_entries),
                                      indent=2) + '\n', encoding='utf-8', newline='\n')
    if args.map_evidence:
        write_evidence(args.map_evidence, summary, owners, bodies, data, padding)
    print(json.dumps(dict(summary, graph={k: v for k, v in graph.items() if k != 'sample_conflicts'})))


if __name__ == '__main__':
    main()
