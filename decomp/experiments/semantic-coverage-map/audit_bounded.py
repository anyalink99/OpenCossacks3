"""Attribute the already bounded part of the remaining native CODE."""
import argparse
from collections import Counter, defaultdict
import json
from pathlib import Path

from audit_residual import write_evidence
from bounded_domains import class_domains, installed_domains, math_domains
from bounded_receivers import manager_methods, routed_fields
from bounded_signatures import SIGNATURE_UNITS, bounded_signatures, variant_domains
from build import ROOT, SCHEMA
from residual_image import Image
from residual_structures import type_info
from residual_units import class_context, exact_idr
from verify_terrain_borders import IMAGE, require, sha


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
    previous = json.loads(load('decomp/experiments/semantic-coverage-map/residual-followup-native.json'))
    idr = exact_idr(load('derived/cossacks_idr.map').decode('utf-8', errors='replace'))
    for path in ('decomp/reference/delphi7/Source/Rtl/Sys/System.pas',
                 'decomp/reference/delphi7/Source/Rtl/Sys/Variants.pas',
                 'decomp/reference/delphi7/Source/Rtl/Common/TypInfo.pas'):
        load(path)
    raw = (args.physical / 'owners.json').read_bytes()
    inventory = json.loads((args.physical / 'summary.json').read_bytes())
    require(metadata['input_sha256'] == previous['input_sha256'][IMAGE] == image.digest
            and previous['physical_owners_sha256'] == sha(raw)
            and inventory['binary_sha256'] == image.digest, 'Mismatched bounded attribution inputs')
    installed = {row['va']: row for row in json.loads(raw) if 'va' in row}
    typed = list(type_info(image, metadata, methods=True))
    _, classes, _, overrides = class_context(image, metadata, typed)
    fields = routed_fields(image, classes, typed)
    unknown = Counter()
    for lo, hi, _, va, section, category, _ in image.rows:
        if va is not None and section == 'CODE' and category == SCHEMA['unknown'][0]:
            unknown[va] += hi - lo
    bodies = defaultdict(list)
    inspected_units = SIGNATURE_UNITS | {'XProject', '_Unit268', '_Unit87', '_Unit102', '_Unit117'}
    for lo, hi, va in image.code:
        if va in unknown or idr.get(va, ('',))[0] in inspected_units:
            bodies[va].extend(image.instructions(lo, hi))

    by_class, units, _ = class_domains(image, idr, classes, typed, overrides, bodies)
    by_receiver = manager_methods(image, idr, classes, fields, bodies)
    by_source = installed_domains(installed)
    by_math = math_domains(image, idr, bodies, installed, by_source)
    by_signature, unit_signatures = bounded_signatures(image, idr, bodies)
    by_variant, variant_tables = variant_domains(image, idr, bodies)
    methods = (('class_identity', by_class), ('typed_receiver', by_receiver),
               ('installed_source', by_source), ('numeric_body', by_math),
               ('variant_dispatch', by_variant), ('unit_or_body_signature', by_signature))
    claimed = defaultdict(list)
    for method, assignments in methods:
        for va, (category, basis) in assignments.items():
            if va in unknown:
                claimed[va].append((category, basis, method))
    categories, breakdown = Counter(), Counter()
    accepted, detailed, conflicts = [], [], []
    for va, grounds in sorted(claimed.items()):
        if len({category for category, _, _ in grounds}) != 1:
            conflicts.append(dict(va=va, bytes=unknown[va], grounds=grounds))
            continue
        category, basis, method = grounds[0]
        size = unknown[va]
        categories[category] += size
        breakdown[method] += size
        accepted.append((va, category, basis))
        detailed.append(dict(va=va, bytes=size, symbol='.'.join(idr.get(va, ())), grounds=grounds))
    report = dict(input_sha256=paths, source_map_csv_sha256=sha(args.ranges.read_bytes()),
                  physical_owners_sha256=sha(raw), total=sum(categories.values()), categories=categories,
                  breakdown=breakdown, owner_count=len(accepted), bounded_unknown=sum(unknown.values()))
    args.output.write_text(json.dumps(dict(report, input_unit_identities=units, unit_signatures=unit_signatures,
                                           variant_tables=variant_tables,
                                           attributed=detailed, conflicts=conflicts),
                                      indent=2) + '\n', encoding='utf-8', newline='\n')
    if args.map_evidence:
        write_evidence(args.map_evidence, report, accepted, [], [], [])
    print(json.dumps(report))


if __name__ == '__main__':
    main()
