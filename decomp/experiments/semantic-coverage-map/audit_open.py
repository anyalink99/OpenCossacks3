"""Audit still-open native CODE and data after bounded attribution."""
import argparse
from bisect import bisect_left
from collections import Counter, defaultdict
import importlib.util
import json
from pathlib import Path

from audit_residual import write_evidence
from build import EXP, ROOT, SCHEMA
from native_domains import native_domains, vector_domains
from open_cfg import merge_spans, open_shapes, witness_roots
from open_layout import (PADDING_BASIS, bounded_literals, export_names, import_stubs,
                         linked_alignment, variant_tables)
from residual_bind import bind_layout
from residual_image import Image
from residual_structures import class_tables, type_info
from residual_units import exact_idr
from verify_terrain_borders import IMAGE, require, sha

def disjoint_data(image, groups, fixed):
    """Project only remaining bytes of verified objects in priority order."""
    claimed = sorted(fixed)
    starts = [lo for lo, _ in claimed]
    result = []
    for category, records in groups:
        for lo, hi, name, kind in sorted(set(records)):
            for record in image.project(lo, hi, category, name, kind):
                begin, end = record[:2]
                i = bisect_left(starts, begin)
                if ((i and claimed[i - 1][1] > begin)
                        or (i < len(claimed) and claimed[i][0] < end)):
                    continue
                claimed.insert(i, (begin, end))
                starts.insert(i, begin)
                result.append(record)
    return sorted(result)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('ranges', type=Path)
    parser.add_argument('physical', type=Path)
    parser.add_argument('output', type=Path)
    parser.add_argument('--map-evidence', type=Path)
    args = parser.parse_args()
    image = Image(args.ranges)
    paths = {IMAGE: image.digest}

    def load(path):
        raw = (ROOT / path).read_bytes()
        paths[path] = sha(raw)
        return raw

    metadata = json.loads(load('decomp/reference/delphi_metadata.json'))
    index = json.loads(load('decomp/reference/native_index_v2.json'))['rows']
    fingerprints = json.loads(load('decomp/reference/compiler_fingerprints.json'))
    prior_report = json.loads(load('decomp/experiments/semantic-coverage-map/residual-followup-native.json'))
    bounded = json.loads(load('decomp/experiments/semantic-coverage-map/residual-bounded-native.json'))
    bounded_summary = json.loads((args.physical / 'summary.json').read_bytes())
    raw = (args.physical / 'owners.json').read_bytes()
    require(all(item['input_sha256'] == image.digest for item in (metadata, fingerprints))
            and prior_report['input_sha256'][IMAGE] == bounded['input_sha256'][IMAGE] == image.digest
            and bounded_summary['binary_sha256'] == image.digest
            and bounded['physical_owners_sha256'] == sha(raw), 'Mismatched open CODE evidence inputs')
    installed = {row['va']: row for row in json.loads(raw) if 'va' in row}
    idr = exact_idr(load('derived/cossacks_idr.map').decode('utf-8', errors='replace'))
    for path in ('decomp/reference/delphi7/Source/Rtl/Sys/System.pas',
                 'decomp/reference/delphi7/Source/Rtl/Sys/Variants.pas',
                 'decomp/reference/delphi7/Source/Rtl/Common/TypInfo.pas',
                 'decomp/experiments/exe-inventory-20261116/inventory.py'):
        load(path)
    spec = importlib.util.spec_from_file_location('prior', EXP / 'exe-inventory-20261116/inventory.py')
    prior = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(prior)

    runtime = {row['symbol'].lower(): row['addresses'][0]
               for version in fingerprints['versions'] if version['version'] == 7
               for row in version['matches'] if len(row['addresses']) == 1}
    typed = list(type_info(image, metadata, methods=True))
    roles = {idr[va][0]: (category, basis) for va, category, basis in bounded['owners']
             if va in idr and (basis.startswith(('System.SetMemoryManager', 'OpenAL export', 'Ogg/Vorbis',
                                                'OpenGL texture combiner', 'ZLib compression',
                                                'DS x86 assembler register', 'XArrowBrush.',
                                                'XLightPatterns.', 'XSedimentInterface.'))
                               or 'linked to _Unit' in basis or 'allocation at' in basis)}
    code = next(sec for sec in image.pe.sections if sec.Name.rstrip(b'\0') == b'CODE')
    bias = image.base + code.VirtualAddress - code.PointerToRawData
    prefixes = {lo + bias: (hi + bias, category) for lo, hi, category, _, kind in prior_report['data']
                if kind == 'native_entry_block'}
    require(all(image.row(lo)[5] == SCHEMA[category][0] for lo, (_, category) in prefixes.items()),
            'Input map is missing the verified entry blocks')
    memory_callback = 0x409EFC
    extra = [(memory_callback, 'rtl_vcl', 'Relocated TMemoryManager.ReallocMem callback at 0x40aad3')]
    if (image.relocations.get(0x40AAD3) != memory_callback
            or image.relocations.get(0x40AACF) != 0x8FF898 or '_Unit6' not in roles):
        extra.clear()
    evidence, role = witness_roots(image, metadata, idr, prior, typed, installed, roles, prefixes, extra)
    entries = {row['va'] for row in index} | set(idr)
    entries.update(row['address'] for row in metadata['entrypoints'])
    stubs = list(import_stubs(image, set(evidence) | entries))
    fixed_stubs = [(lo, hi) for lo, hi, _, _ in stubs]
    variants = [va for va, _, basis in bounded['owners'] if basis.startswith('Delphi Variants.')]
    structures = typed + list(class_tables(image, metadata)) + bounded_literals(image)
    structures.extend(variant_tables(image, variants))
    structures.extend(export_names(image, idr))
    old_data = [(lo, hi) for lo, hi, _, owner, section, category, kind in image.rows
                if section == 'CODE' and owner is None and
                (category == SCHEMA['data'][0] or kind == 'vmt_metadata')]
    old_data.extend((lo, hi) for lo, hi, _, kind in bind_layout(image) if kind != 'pe_wrapper_bootstrap')
    protected = merge_spans([(lo, hi) for lo, hi, _, _ in structures] +
                            [(lo, hi) for lo, hi in old_data if image.row(lo)[4] == 'CODE'])
    by_label = {label: category for category, (label, _) in SCHEMA.items()
                if category not in ('unknown', 'api', 'data', 'strings', 'pe_services')}
    native_categories = {owner: by_label[category] for lo, _, _, owner, section, category, _ in image.rows
                         if lo == owner and section == 'CODE' and category in by_label}
    bodies, graph, rejected, shapes, learned = open_shapes(
        image, evidence, role, entries, prefixes, protected, old_data, runtime, fixed_stubs, idr, native_categories)
    structures.extend(learned)
    remaining_owners = Counter()
    for lo, hi, _, owner, section, category, _ in image.rows:
        if owner is not None and section == 'CODE' and category == SCHEMA['unknown'][0]:
            remaining_owners[owner] += hi - lo
    bounded_code = defaultdict(list)
    for lo, hi, owner in image.code:
        if owner in remaining_owners:
            bounded_code[owner].extend(image.instructions(lo, hi))
    lexical = native_domains(image, idr, bounded_code, native_categories)
    numeric = vector_domains(image, idr, bounded_code, native_categories)
    owner_claims = defaultdict(list)
    for method in (lexical, numeric):
        for va, answer in method.items():
            owner_claims[va].append(answer)
    for va in remaining_owners:
        clues = sorted((key, basis) for key, basis in evidence.get(va, ()) if key)
        owner_claims[va].extend(clues)
    newly_attributed = [(va, *answers[0]) for va, answers in sorted(owner_claims.items())
                        if answers and len({key for key, _ in answers}) == 1]

    complete = []
    continuations = {}
    for row in bodies:
        lo, hi = row['start'], row['end']
        row['symbol'] = '.'.join(idr.get(lo, ())) or row['basis']
        if lo in prefixes:
            start, same = prefixes[lo]
            require(same == row['category'], 'Continuation changes a prior category')
            continuations.setdefault(same, []).append(
                (start, hi, f'Complete CFG from {lo:#x}: {row["basis"]}', 'native_body_continuation'))
        else:
            complete.append(row)
    for lo, hi, category, name in stubs:
        complete.append(dict(start=lo, end=hi, offset=image.offset(lo), category=category,
                             symbol=name, basis='Relocated PE import thunk', sha256=sha(image.read(lo, hi - lo))))
    complete.sort(key=lambda row: row['start'])
    known = structures + [(a, b, '', 'data') for a, b in old_data]
    noncode = merge_spans(old_data + [(lo, hi) for lo, hi, _, _ in structures])
    alignment = list(linked_alignment(image, known, shapes,
                                     set(evidence) | {lo for lo, _, _ in image.code}, noncode))
    fixed = [(row['offset'], row['offset'] + row['end'] - row['start']) for row in complete]
    projected = disjoint_data(image, [*sorted(continuations.items()), ('data', structures),
                                      ('data', alignment)], fixed)
    categories, breakdown = Counter(), Counter()
    for va, category, _ in newly_attributed:
        categories[category] += remaining_owners[va]
        breakdown['bounded_body'] += remaining_owners[va]
    for row in complete:
        size = row['end'] - row['start']
        categories[row['category']] += size
        kind = 'import_thunk' if row['basis'] == 'Relocated PE import thunk' else 'new_cfg'
        breakdown[kind] += size
    for lo, hi, category, _, kind in projected:
        categories[category] += hi - lo
        breakdown[kind] += hi - lo
    report = dict(input_sha256=paths, source_map_csv_sha256=sha(args.ranges.read_bytes()),
                  physical_owners_sha256=sha(raw), total=sum(categories.values()), categories=categories,
                  breakdown=breakdown, new_body_count=len(complete),
                  continuation_count=sum(map(len, continuations.values())), padding_basis=PADDING_BASIS,
                  graph=graph)
    args.output.write_text(json.dumps(dict(report, bodies=bodies, deferred_entries=rejected,
                                           bounded_attributions=newly_attributed),
                                      indent=2) + '\n', encoding='utf-8', newline='\n')
    if args.map_evidence:
        padding = [row[:2] for row in projected if row[4] == 'alignment_padding']
        records = [row for row in projected if row[4] != 'alignment_padding']
        write_evidence(args.map_evidence, report, newly_attributed, complete, records, padding)
    print(json.dumps(report))


if __name__ == '__main__':
    main()
