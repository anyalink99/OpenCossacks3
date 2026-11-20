"""Resolve remaining native gaps, continuations and typed inline data."""
import argparse
from bisect import bisect_right
from collections import Counter, defaultdict
import importlib.util
import json
from pathlib import Path
import re

from audit_open import disjoint_data
from audit_refinement import inputs, library_domains
from audit_residual import write_evidence
from audit_unknown import incoming
from bounded_signatures import literal_reference
from build import EXP, ROOT, SCHEMA
from native_domains import native_domains, vector_domains
from open_cfg import (infer_shape_roles, merge_spans, method_pointer_targets,
                      next_linker_entry, provisional_calls, runtime_aliases, witness_roots)
from open_layout import linked_alignment, literal_targets
from refinement_domains import curated_domains, numeric_domains
from refinement_layout import (bounded_data_witnesses, closed_layout, decoded_operands,
                               fillchar_dispatches, initialized_string_objects)
from residual_cfg import bounded_calls, cfg_extent, native_finally_handlers
from residual_image import Image
from residual_layout import call_target, import_thunk, unit_startup_table
from residual_structures import class_tables, type_info
from residual_units import class_context
from verify_terrain_borders import require, sha


HERE = Path(__file__).resolve().parent
UNKNOWN = SCHEMA['unknown'][0]
KEYS = {label: key for key, (label, _) in SCHEMA.items()}
NON_DOMAINS = {'unknown', 'api', 'data', 'strings', 'pe_services'}
EXTRA_CLASSES = {'TDSPasTokenizer': 'script_compiler', 'TDSPasToken': 'script_compiler'}


def load_inputs(image, ranges, physical):
    metadata, idr, report, _ = inputs(image, ranges, physical, 'residual-refinement-native.json')

    def load(path):
        raw = (ROOT / path).read_bytes()
        report['input_sha256'][path] = sha(raw)
        return json.loads(raw)

    index = load('decomp/reference/native_index_v2.json')['rows']
    fingerprints = load('decomp/reference/compiler_fingerprints.json')
    require(fingerprints['input_sha256'] == image.digest, 'Mismatched compiler fingerprints')
    forms = 'decomp/reference/delphi7/Source/Vcl/Forms.pas'
    body = (ROOT / forms).read_bytes()
    require(b'function TApplication.MessageBox(const Text, Caption: PChar; Flags: Longint): Integer;' in body,
            'Mismatched Delphi PChar method declaration')
    report['input_sha256'][forms] = sha(body)
    refs = {}
    for name in ('residual-followup-native.json', 'residual-bounded-native.json', 'residual-open-native.json'):
        refs[name] = load((HERE / name).relative_to(ROOT).as_posix())
    refs['jpeg'] = load('decomp/experiments/jpeg-6b/proof.json')
    installed = {row['va']: row for row in json.loads((physical / 'owners.json').read_bytes()) if 'va' in row}
    return metadata, idr, index, installed, fingerprints, refs, report


def predecessors(image, known, excluded):
    """Find bounded roots abutting a still-unclassified interval."""
    roots = {}
    for lo, hi, owner in image.code:
        if owner in excluded or image.row(lo)[4] != 'CODE' or not image.span(owner):
            continue
        if (gap := image.gap(hi)) and gap[2] == 'CODE':
            roots[owner] = known.get(owner, ''), 'Checked continuation of bounded owner'
    return roots


def compatible_runs(image, root, shape, prefix):
    """Validate the same owner across already accepted pieces and new bytes."""
    index = bisect_right(image.row_starts, root) - 1
    rows = image.rows
    pending = False
    for lo, hi in shape['instruction_runs']:
        while index < len(rows) and rows[index][1] <= lo:
            index += 1
        at = lo
        while at < hi:
            a, b, _, owner, section, category, _ = rows[index]
            if not a <= at < b or section != 'CODE':
                return False
            if owner is not None and owner != root:
                return False
            if owner is None and category != UNKNOWN and not (prefix and at < prefix[0] and b <= prefix[0]):
                return False
            if owner is None and category == UNKNOWN:
                pending = True
            at = b
            if at < hi:
                index += 1
    return pending


def exact_roots(image, idr, evidence, current, api, code_end):
    roots = {}
    if ((span := image.span(0x778674)) and idr.get(span[2], ('',))[0] == 'XTerrainBorders'
            and idr.get(0x542934) == ('OSWGraph', 'TOSWHeightField', 'SetOnGetHeight')):
        code = image.instructions(*span[:2])
        for index, ins in enumerate(code[2:], 2):
            if call_target(ins) != 0x542934:
                continue
            pointer, receiver = code[index - 2:index]
            if (pointer.mnemonic == 'push' and pointer.imm_size == 4
                    and receiver.mnemonic == 'mov' and receiver.op_str.startswith('eax, dword ptr [ebx + ')
                    and (va := image.relocations.get(pointer.address + pointer.imm_offset)) and image.gap(va)
                    and image.read(va, 3) == b'\x55\x8b\xec'):
                roots[va] = ('world_navigation', f'Terrain border height callback passed at {pointer.address:#x}')
    roots.update(ole_fallback_roots(image))
    if image.relocations.get(0x40AAD3) == 0x409EFC and image.relocations.get(0x40AACF) == 0x8FF898:
        roots[0x409EFC] = ('rtl_vcl', 'FastMM TMemoryManager.ReallocMem callback at 0x40aad3')
    if (image.relocations.get(0x8F1A19) == 0x8F0B48
            and any(lo == 0x8F0B48 for lo, _, _, _ in unit_startup_table(image, idr))
            and idr.get(0x407D98) == ('_Unit1', '@InitExe')
            and image.read(0x8F1A08, 3) == b'\x55\x8b\xec'
            and image.read(0x8F1A18, 5) == b'\xb8\x48\x0b\x8f\x00'
            and call_target(next(image.decoder.disasm(image.read(0x8F1A1D, 5), 0x8F1A1D))) == 0x407D98):
        roots[0x8F1A08] = ('rtl_vcl', 'Process entry passes the verified Delphi unit startup table to System.@InitExe')
    span = image.span(0x417930)
    if span and span[2] == 0x417930:
        code = image.instructions(*span[:2])
        for va, fact in runtime_aliases(image, idr, code).items():
            if image.gap(va):
                roots[va] = fact
    for va, fact in roots.items():
        if image.base + 0x1000 <= va < code_end and image.gap(va):
            evidence[va].add(fact)
    for va, fact in predecessors(image, current, api).items():
        evidence[va].add(fact)
    return {va for va, (_, basis) in roots.items() if basis == 'RTL CPU dispatch variant for system.@FillChar'}


def ole_fallback_roots(image):
    """Recover static fallbacks passed by the verified OleAut32 loader."""
    resolver = image.span(0x4188A8)
    loader = image.span(0x4188D4)
    if not resolver or not loader or resolver[0] != 0x4188A8 or loader[0] != 0x4188D4:
        return {}
    body = image.instructions(*resolver[:2])
    roles = {(ins.mnemonic, ins.op_str) for ins in body}
    if (not {('mov', 'ebx, edx'), ('mov', 'edx, ebx'), ('mov', 'eax, edx'),
             ('test', 'edx, edx'), ('jne', '0x4188ce')} <= roles
            or not any(call_target(ins) == 0x4082BC for ins in body)
            or import_thunk(image, 0x4082BC) != ('kernel32.dll', 'GetProcAddress')):
        return {}
    code = image.instructions(*loader[:2])
    if not any((literal := literal_reference(image, ins)) and literal[2] == 'oleaut32.dll' for ins in code):
        return {}
    roots = {}
    for index, ins in enumerate(code[2:], 2):
        if call_target(ins) != 0x4188A8:
            continue
        target, export = code[index - 2:index]
        name = literal_reference(image, export)
        if (target.mnemonic != 'mov' or not target.op_str.startswith('edx, ') or target.imm_size != 4
                or not name or not name[2].startswith('Var') or not export.op_str.startswith('eax, ')):
            continue
        va = image.relocations.get(target.address + target.imm_offset)
        if va and image.gap(va):
            roots[va] = ('rtl_vcl', f'OleAut32 {name[2]} fallback passed at {target.address:#x}')
    return roots


def rooted_shapes(shapes, links, independent):
    rooted = independent & shapes.keys()
    front = set(rooted)
    while front:
        next_roots = {to for at in front for to in links.get(at, {}) if to in shapes} - rooted
        rooted.update(next_roots)
        front = next_roots
    return {va: shape for va, shape in shapes.items() if va in rooted}


def shape_layout(image, shapes, decoded, entries, literals):
    result = {(a, b, f'Guarded Delphi jump table from {va:#x}', 'switch_table')
              for va, shape in shapes.items() for a, b in shape['switch_tables']}
    runs = merge_spans([(a, b) for shape in shapes.values() for a, b in shape['instruction_runs']])
    starts = [lo for lo, _ in runs]
    for va in sorted(shapes):
        for lo, hi, label, kind in decoded_operands(image, decoded[va], entries, literals):
            index = bisect_right(starts, hi - 1) - 1
            if index < 0 or runs[index][1] <= lo:
                result.add((lo, hi, label, kind))
    return result


def jpeg_entries(image, idr, proof):
    """Named C targets independently matched during byte replay of the objects."""
    text = proof['native']['layout']['_TEXT']
    lo, size = text['address'], text['size']
    require(proof['native_sha256'] == image.digest and sha(image.read(lo, size)) == text['sha256'],
            'Replayed JPEG text differs')
    canonical = lambda symbol: re.sub(r'[^a-z0-9]', '', symbol.lower())
    names = {canonical(name) for name in proof['native']['named_symbol_matches']}
    return {va for va, parts in idr.items() if lo <= va < lo + size
            and parts[0].lower() == 'jpeg' and len(parts) == 2 and canonical(parts[1]) in names}


def build_shapes(image, metadata, idr, index, installed, fingerprints, refs):
    spec = importlib.util.spec_from_file_location('prior', EXP / 'exe-inventory-20261116/inventory.py')
    prior = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(prior)
    runtime = {row['symbol'].lower(): row['addresses'][0]
               for version in fingerprints['versions'] if version['version'] == 7
               for row in version['matches'] if len(row['addresses']) == 1}
    catch = tuple(runtime['system.' + name] for name in ('@handleanyexception', '@doneexcept', '@handleonexception'))
    construct = tuple(runtime['system.' + name] for name in ('@classcreate', '@afterconstruction'))
    handlers = native_finally_handlers(image.pe)
    early_finally_exit = 0x404E00 if idr.get(0x404E00) == ('system', '@TryFinallyExit') else None
    types = list(type_info(image, metadata, methods=True))
    code_section = next(sec for sec in image.pe.sections if sec.Name.rstrip(b'\0') == b'CODE')
    code_end = image.base + code_section.VirtualAddress + code_section.SizeOfRawData
    offsets = image.base + code_section.VirtualAddress - code_section.PointerToRawData
    prefixes = {lo + offsets: (hi + offsets, key)
                for lo, hi, key, _, kind in refs['residual-followup-native.json']['data'] if kind == 'native_entry_block'}
    roles = {idr[va][0]: (key, basis) for va, key, basis in refs['residual-bounded-native.json']['owners']
             if va in idr and (basis.startswith(('System.SetMemoryManager', 'OpenAL export', 'Ogg/Vorbis',
                                                'OpenGL texture combiner', 'ZLib compression', 'DS x86 assembler register'))
                               or 'linked to _Unit' in basis or 'allocation at' in basis)}
    current = {va: KEYS[key] for lo, _, _, va, section, key, _ in image.rows
               if lo == va and section == 'CODE' and KEYS[key] not in NON_DOMAINS}
    evidence, named_role = witness_roots(image, metadata, idr, prior, types, installed, roles, prefixes, ())
    _, classes, _, overrides = class_context(image, metadata, types)
    for va, slots in overrides.items():
        for vmt, slot in sorted(slots):
            name = classes[vmt]['name']
            if name in EXTRA_CLASSES:
                evidence[va].add((EXTRA_CLASSES[name], f'{name} VMT override at {slot:#x}'))
    api = {va for lo, _, _, va, section, key, _ in image.rows if lo == va and key == SCHEMA['api'][0]}
    fillchar_roots = exact_roots(image, idr, evidence, current, api, code_end)
    dispatches = dict(fillchar_dispatches(image, fillchar_roots))
    independent = set(evidence)
    replayed_entries = jpeg_entries(image, idr, refs['jpeg'])
    established = {va for lo, _, va in image.code if lo == va} | replayed_entries
    entries = (set(idr) | established | set(prefixes) | {row['va'] for row in index}
               | {row['address'] for row in metadata['entrypoints']})
    data = [(lo, hi) for lo, hi, _, owner, section, key, kind in image.rows
            if section == 'CODE' and owner is None and (key in (SCHEMA['data'][0], SCHEMA['strings'][0])
                or kind == 'vmt_metadata') and lo not in prefixes]
    for lo, hi, label, kind in (*types, *class_tables(image, metadata)):
        if image.row(lo) and image.row(lo)[4] == 'CODE':
            data.append((lo, hi))
    literals = literal_targets(image)
    learned = set(bounded_data_witnesses(image, entries | evidence.keys(), literals))
    learned.update(initialized_string_objects(image, entries | evidence.keys(), literals))
    data = merge_spans(data)
    closed, decoded, rejected = {}, {}, {}
    max_rounds = 10
    analysis_cache = {}
    stops = {}
    bounds = {}
    branch_conflicts = {}
    for round_num in range(1, max_rounds + 1):
        all_entries = entries | evidence.keys()
        barriers = sorted(all_entries)
        noncode = merge_spans(data + [(a, b) for a, b, _, _ in learned])
        protected = {at for lo, hi in noncode for at in range(lo, hi)}
        can_call = provisional_calls(image, protected, prefixes)
        hole = closed_layout(image, noncode, all_entries)
        known_calls = (independent | established | closed.keys()) - protected
        known_calls |= replayed_entries
        terminal_calls = {va for va, parts in idr.items() if parts in (
            ('system', '@Halt0'), ('system', '@Halt'), ('system', 'Halt')) and va in established}
        terminal_calls.update(va for va in established if idr.get(va) == ('Windows', 'kernel32', 'ExitProcess')
                              and import_thunk(image, va) == ('kernel32.dll', 'ExitProcess'))
        shapes, attempts, rejected = {}, {}, {}
        for va in sorted(evidence):
            if va in protected or va in api or (va not in established and va not in prefixes and not image.gap(va)):
                continue
            row = image.row(va)
            if row is None or row[4] != 'CODE':
                continue
            q = bisect_right(barriers, va)
            upper = min(code_end, va + 65536, barriers[q] if q < len(barriers) else code_end)
            bounds[va] = upper
            if not any(image.gap(at) for at in (va, row[1])) and va not in prefixes and va not in established:
                continue
            spec_key = (va, upper)
            if spec_key not in analysis_cache:
                walked = {}
                shape, why = cfg_extent(image, va, upper, all_entries, known_calls, protected, handlers,
                                        extended=True, catch_runtime=catch, constructor_runtime=construct,
                                        call_witness=can_call, layout=hole, walk_facts=walked,
                                        computed_dispatches=dispatches, terminal_calls=terminal_calls,
                                        early_finally_exit=early_finally_exit)
                if why and walked:
                    op = walked[next(reversed(walked))]
                    stops[va] = (op.address, op.mnemonic, op.op_str)
                if shape and compatible_runs(image, va, shape, prefixes.get(va)):
                    analysis_cache[spec_key] = shape
            else:
                shape, why = analysis_cache[spec_key], None
            if shape is None:
                rejected[va] = why
                continue
            if not compatible_runs(image, va, shape, prefixes.get(va)):
                continue
            named_slots = set(shape['finally_slots'])
            if any(site not in named_slots for lo, hi in shape['instruction_runs']
                   for at in range(max(va + 1, lo), hi) for site in image.references.get(at, ())):
                rejected[va] = 'independent_pointer_into_body'
                continue
            if (not all(at in protected for lo, hi, _ in shape['layout_holes'] for at in range(lo, hi))
                    and any(at in image.references for lo, hi, _ in shape['layout_holes']
                            for at in range(lo, hi) if at not in protected)):
                rejected[va] = 'independent_pointer_into_layout_gap'
                continue
            code = [ins for lo, hi in shape['instruction_runs'] for ins in image.instructions(lo, hi)]
            if len(code) != shape['instructions']:
                rejected[va] = 'inconsistent_instruction_boundaries'
                continue
            shapes[va] = shape
            attempts[va] = code
        links = defaultdict(dict)
        for va, shape in sorted(shapes.items()):
            for callee in shape['direct']:
                if callee not in established and can_call(callee):
                    links[va][callee] = f'Direct call from CFG at {va:#x}'
            for callee, site in method_pointer_targets(image, attempts[va], idr):
                if callee not in established and can_call(callee):
                    links[va][callee] = f'Relocated TMethod from CFG at {site:#x}'
            if (shape['end'] - 1 in shape['exits'] and image.read(shape['end'] - 1, 1) == b'\xc3'
                    and (candidate := next_linker_entry(image, shape['end'], idr, named_role))):
                links[va][candidate] = f'Exact IDR entry after CFG at {va:#x}'
        # Validate related shapes together. When an outside edge removes a
        # candidate, discard its instruction and data witnesses before checking
        # the remaining shapes again. Unseeded cycles cannot prove an entry.
        structural = rooted_shapes(shapes, links, independent)
        closed = structural
        branch_conflicts = {}
        existing_code = [(a, b) for a, b, _ in image.code]
        while True:
            new_records = shape_layout(image, closed, attempts, all_entries, literals)
            false_data = merge_spans(noncode + [(a, b) for a, b, _, _ in new_records])
            conflicts, dismissed = incoming(image.pe, closed, image.relocations, existing_code, false_data)
            if not conflicts:
                break
            branch_conflicts.update(conflicts)
            rejected.update({va: 'possible_external_branch_into_interior' for va in conflicts})
            survivors = {va: shape for va, shape in closed.items() if va not in conflicts}
            closed = rooted_shapes(survivors, links, independent)
        decoded = {va: attempts[va] for va in closed}
        frontier = {callee: basis for va in sorted(structural)
                    for callee, basis in links[va].items() if callee not in evidence}
        added_records = new_records - learned
        if round_num == max_rounds or (not frontier and not added_records):
            break
        learned.update(added_records)
        for at, note in sorted(frontier.items()):
            evidence[at].add(('', note))
        if added_records:
            analysis_cache.clear()
    graph = dict(rounds=round_num, closed=len(closed), deferred=Counter(rejected.values()),
                 dismissed_raw_edges=dismissed)
    return (closed, decoded, evidence, named_role, current, prefixes, learned | new_records,
            graph, rejected, data, branch_conflicts, stops, bounds)


def managed_finalizer(image, idr, roots, code):
    witness = next((basis for _, basis in sorted(roots)
                    if basis.startswith('Delphi startup table: ') and ' finalization at ' in basis), None)
    if witness is None:
        return
    cleanup = {'@LStrClr', '@LStrArrayClr', '@WStrClr', '@WStrArrayClr', '@DynArrayClear',
               '@IntfClear', '@FinalizeArray'}
    calls = {call_target(ins) for ins in code if ins.mnemonic == 'call'}
    if (calls and None not in calls and all(va == 0x406270 or (
            (parts := idr.get(va, ())) and parts[0] == 'system' and parts[-1] in cleanup) for va in calls)
            and any(image.relocations.get(ins.address + ins.disp_offset) for ins in code if ins.disp_size == 4)):
        return 'rtl_vcl', f'Managed global cleanup from {witness}'


def assign_roles(image, idr, shape_result, report):
    closed, decoded, evidence, named_role, current, prefixes, *_ = shape_result
    linked = defaultdict(dict)
    for target, calls in bounded_calls(image).items():
        linked[target].update((owner, site) for site, owner in calls)
    for va, code in decoded.items():
        for ins in code:
            if (target := call_target(ins)) in closed:
                linked[target][va] = ins.address
    lexical = native_domains(image, idr, decoded, current)
    custom = curated_domains(image, decoded, linked)
    inferred = infer_shape_roles(image, idr, closed, evidence, current)
    vector = vector_domains(image, idr, decoded, current)
    numeric = numeric_domains(image, idr, decoded, current, custom)
    unclassified = {va: shape['instruction_runs'] for va, shape in closed.items()
                    if va not in current and va not in custom and not named_role(va)}
    dcu = library_domains(image, unclassified, report)
    result, missing = {}, {}
    for va in closed:
        facts = sorted((key, label) for key, label in evidence[va] if key and key not in NON_DOMAINS)
        if va in current:
            result[va] = (current[va], 'Verified continuation of previously classified body')
            continue
        if va in custom:
            result[va] = custom[va]
            continue
        guesses = [rules[va] for rules in (lexical, vector, numeric, inferred, dcu) if va in rules]
        if name := named_role(va):
            if name[0] not in NON_DOMAINS:
                facts.append(name)
        all_facts = facts + guesses
        if not all_facts and (cleanup := managed_finalizer(image, idr, evidence[va], decoded[va])):
            all_facts = [cleanup]
        if len({key for key, _ in all_facts}) == 1:
            result[va] = all_facts[0]
        else:
            missing[va] = list(dict.fromkeys(all_facts))
    return result, missing


def emit(image, idr, shape_result, roles):
    closed, _, evidence, _, current, prefixes, structures, _, _, existing_data, *_ = shape_result
    code, continuations, body_bytes = [], 0, Counter()
    old_unknown = Counter()
    for lo, hi, _, va, section, category, _ in image.rows:
        if va in roles and section == 'CODE' and category == UNKNOWN:
            old_unknown[va] += hi - lo
    owners = []
    for va, (category, basis) in sorted(roles.items()):
        shape = closed[va]
        symbol = '.'.join(idr.get(va, ())) or basis
        if old_unknown[va] and image.row(va)[3] == va and image.row(va)[5] == UNKNOWN:
            owners.append((va, category, basis))
            body_bytes[category] += old_unknown[va]
        for lo, hi in shape['instruction_runs']:
            parts = list(image.project(lo, hi, category, symbol, 'native_cfg_body'))
            for a, b, _, _, _ in parts:
                at = lo + a - image.offset(lo)
                data = image.blob[a:b]
                code.append(dict(start=at, end=at + len(data), offset=a, sha256=sha(data),
                                 category=category, symbol=symbol, basis=basis, owner=va))
                body_bytes[category] += len(data)
                if va in prefixes or va in current:
                    continuations += len(data)
    fixed = [(row['offset'], row['offset'] + row['end'] - row['start']) for row in code]
    alignment = [(lo, hi, 'Inert compiler alignment inside verified CFG', 'alignment_padding')
                 for va, shape in closed.items() if va in roles
                 for lo, hi, _ in shape['layout_holes']]
    noncode = merge_spans(existing_data + [(a, b) for a, b, _, _ in structures])
    alignment.extend(linked_alignment(image, sorted(structures), closed,
                                      set(evidence) | set(current), noncode))
    data = disjoint_data(image, [('data', sorted(structures)), ('data', alignment)], fixed)
    return owners, sorted(code, key=lambda row: row['start']), data, body_bytes, continuations, sum(
        old_unknown[va] for va, _, _ in owners)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('ranges', type=Path)
    parser.add_argument('physical', type=Path)
    parser.add_argument('output', type=Path)
    parser.add_argument('--map-evidence', type=Path)
    args = parser.parse_args()
    image = Image(args.ranges)
    metadata, idr, index, installed, fingerprints, refs, report = load_inputs(image, args.ranges, args.physical)
    shape_result = build_shapes(image, metadata, idr, index, installed, fingerprints, refs)
    roles, missing = assign_roles(image, idr, shape_result, report)
    owners, code, data, categories, continuations, bounded_bytes = emit(image, idr, shape_result, roles)
    categories['data'] += sum(hi - lo for lo, hi, _, _, _ in data)
    closed = shape_result[0]
    report.update(categories=categories, total=sum(categories.values()), continuation_bytes=continuations,
                  already_bounded_bytes=bounded_bytes, bodies=len(roles), slices=len(code), graph=shape_result[7])
    report_details = dict(report, accepted={va: closed[va] for va in roles},
                          missing={va: dict(closed[va], clues=notes) for va, notes in missing.items()},
                          refused=shape_result[8], raw_branch_conflicts=shape_result[10],
                          last_decoded=shape_result[11], scan_bounds=shape_result[12])
    args.output.write_text(json.dumps(report_details, indent=2) + '\n', encoding='utf-8', newline='\n')
    if args.map_evidence:
        write_evidence(args.map_evidence, report, owners, code, data, [])
    print(json.dumps(dict(report, input_sha256=None)))


if __name__ == '__main__':
    main()
