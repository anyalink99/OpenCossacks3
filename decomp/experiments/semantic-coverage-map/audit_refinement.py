"""Refine the remaining bounded native CODE with independent witnesses."""
import argparse
from collections import Counter, defaultdict
import json
from pathlib import Path

import capstone

from audit_residual import write_evidence
from bounded_receivers import routed_fields
from build import ROOT, SCHEMA, api_bindings
from dcu_domains import LIB, DcuLibrary, bounded_dcus
from refinement_domains import (NUMERIC_UNITS, RECEIVER_ROLES, api_context_domains, curated_domains,
                                import_domains, numeric_domains, receiver_domains, resource_accessors)
from residual_image import Image
from residual_structures import type_info
from residual_units import class_context, exact_idr
from verify_terrain_borders import IMAGE, require, sha


HERE = Path(__file__).resolve().parent


def inputs(image, ranges, physical, previous):
    loaded = {IMAGE: image.digest}

    def load(path):
        raw = (ROOT / path).read_bytes()
        loaded[path] = sha(raw)
        return raw

    metadata = json.loads(load('decomp/reference/delphi_metadata.json'))
    idr = exact_idr(load('derived/cossacks_idr.map').decode('utf-8', errors='replace'))
    parent_report = json.loads(load((HERE / previous).relative_to(ROOT).as_posix()))
    owners = (physical / 'owners.json').read_bytes()
    inventory = json.loads((physical / 'summary.json').read_bytes())
    require(metadata['input_sha256'] == image.digest == inventory['binary_sha256']
            and parent_report['physical_owners_sha256'] == sha(owners)
            and parent_report['input_sha256'][IMAGE] == image.digest,
            'Mismatched refinement inputs')
    report = dict(input_sha256=loaded, source_map_csv_sha256=sha(ranges.read_bytes()),
                  physical_owners_sha256=sha(owners))
    return metadata, idr, report, inventory


def bounded_input(image, idr, classes, overrides):
    labels = {label: key for key, (label, _) in SCHEMA.items()}
    current, spans, unknown = {}, defaultdict(list), Counter()
    for lo, hi, _, va, section, category, _ in image.rows:
        if va is None or section != 'CODE':
            continue
        if va == lo:
            current[va] = labels[category]
        if category == SCHEMA['unknown'][0]:
            unknown[va] += hi - lo
    witnesses = {va for va, parts in idr.items() if parts[0] in NUMERIC_UNITS
                 or (len(parts) == 3 and parts[1] in RECEIVER_ROLES)}
    witnesses.update(va for va, slots in overrides.items()
                     if any(classes[vmt]['name'] in RECEIVER_ROLES for vmt, _ in slots))
    incoming = defaultdict(dict)
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    for lo, hi, va in image.code:
        if image.row(lo)[4] != 'CODE':
            continue
        if va in unknown or va in witnesses:
            spans[va].append((lo, hi))
        program = list(decoder.disasm_lite(image.read(lo, hi - lo), lo))
        if sum(size for _, size, _, _ in program) != hi - lo:
            continue
        for at, _, mnemonic, operand in program:
            if mnemonic == 'call' and operand.startswith('0x') and (target := int(operand, 16)) in unknown:
                incoming[target].setdefault(va, at)
    bodies = {va: [ins for lo, hi in ranges for ins in image.instructions(lo, hi)]
              for va, ranges in spans.items()}
    return bodies, {va: spans[va] for va in unknown}, current, unknown, incoming


def library_domains(image, spans, report):
    entries = [(path.name, path.read_bytes()) for path in sorted((ROOT / LIB).glob('*.dcu'))]
    require(bool(entries), 'Missing Delphi 7 DCUs')
    library = DcuLibrary(entries)
    report['dcu_library_sha256'] = sha(library.archive)
    by_module = dict(entries)
    result = {}
    for va, matches in bounded_dcus(image, spans, library).items():
        modules = {module for _, _, records in matches for module, _, _ in records}
        if len(modules) != 1:
            continue
        matched_size = sum(end - start for start, end, _ in matches)
        body_size = sum(end - start for start, end in spans[va])
        if matched_size * 4 < body_size * 3:
            continue
        module = next(iter(modules))
        report['input_sha256'][f'{LIB}/{module}'] = sha(by_module[module])
        span_start, _, items = matches[0]
        _, offset, _ = items[0]
        unit = module.lower()
        if unit == 'jpeg.dcu':
            key = 'render_assets'
        elif unit.startswith(('id', 'wininet', 'winsock')):
            key = 'network'
        else:
            key = 'rtl_vcl'
        result[va] = key, (
            f'Delphi 7 {module} code at +{offset:#x} matches {span_start:#x}; '
            f'{matched_size}/{body_size} bytes in matched instruction slices'
        )
    return result


def installed_values(owners, unknown):
    """Use the already accepted source and its exact public symbol."""
    value_roles = {
        'PlayerControlModeName': 'gameplay', 'MovementModeName': 'gameplay',
        'AnimationModeName': 'render_assets', 'AnimationCyclesModeName': 'render_assets',
        'VerticalAlignmentName': 'game_ui_tools', 'HorizontalAlignmentName': 'game_ui_tools',
        'PickingModeName': 'game_ui_tools',
    }
    result = {}
    for function in owners:
        va, name = function.get('va'), function.get('name')
        if function.get('kind') != 'installed_pascal' or va not in unknown:
            continue
        folder = function.get('source_directory')
        if folder == 'pascal-script-values' and name in value_roles:
            result[va] = (value_roles[name], f'Installed Pascal {name} in {folder}')
        if folder == 'pascal-fast-script-98af' and name == 'Increment' and va == 0x419898:
            result[va] = ('rtl_vcl', f'Installed Delphi Variant {name} in {folder}')
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('ranges', type=Path)
    parser.add_argument('physical', type=Path)
    parser.add_argument('output', type=Path)
    parser.add_argument('--map-evidence', type=Path)
    args = parser.parse_args()
    image = Image(args.ranges)
    metadata, idr, report, inventory = inputs(image, args.ranges, args.physical, 'residual-open-native.json')
    types = list(type_info(image, metadata, methods=True))
    _, classes, _, overrides = class_context(image, metadata, types)
    fields = routed_fields(image, classes, types)
    bodies, spans, current, unknown, incoming = bounded_input(image, idr, classes, overrides)
    bindings, _, _, sites, _ = api_bindings(inventory['sections'], image.blob)
    verified_api = {va: names for va, names in bindings.items() if va in sites}
    installed = json.loads((args.physical / 'owners.json').read_bytes())
    proofs = {
        'exact_dcu': library_domains(image, spans, report),
        'exact_import': import_domains(image, bodies),
        'body_signature': curated_domains(image, bodies, incoming),
        'class_receiver': receiver_domains(image, idr, classes, overrides, fields, bodies, current),
        'registered_api_backend': api_context_domains(bodies, incoming, verified_api, idr),
        'published_field': resource_accessors(idr, bodies, fields),
        'installed_symbol': installed_values(installed, unknown),
    }
    proofs['numeric_dependency'] = numeric_domains(image, idr, bodies, current, proofs['body_signature'])
    grounds = defaultdict(list)
    for method, answers in proofs.items():
        for va, (key, basis) in answers.items():
            if va in unknown:
                grounds[va].append((key, basis, method))
    categories, methods = Counter(), Counter()
    owners, conflicts, details = [], [], []
    for va, items in sorted(grounds.items()):
        if len({key for key, _, _ in items}) > 1:
            conflicts.append((va, unknown[va], items))
            continue
        key, basis, method = items[0]
        owners.append((va, key, basis))
        methods[method] += unknown[va]
        categories[key] += unknown[va]
        details.append((va, unknown[va], items))
    report.update(total=sum(categories.values()), categories=categories, methods=methods,
                  bounded_unknown=sum(unknown.values()), owner_count=len(owners))
    if args.map_evidence:
        write_evidence(args.map_evidence, report, owners, [], [], [])
    args.output.write_text(json.dumps(dict(report, attributed=details, conflicts=conflicts), indent=2) + '\n',
                           encoding='utf-8', newline='\n')
    print(json.dumps(dict(report, input_sha256=None)))


if __name__ == '__main__':
    main()
