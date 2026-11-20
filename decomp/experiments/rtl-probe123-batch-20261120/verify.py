"""Prove a claimed Classes/SysUtils batch with one fresh RTLProbe123 build."""

import argparse
from collections import Counter, defaultdict
import importlib.util
import json
from pathlib import Path
import re
import tempfile
from time import perf_counter

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
SHARED = EXP / 'delphi-file-dialog-20261120'
CANDIDATES = HERE / 'selection.json'
FINALLY = 0x404D1C
WITNESSES = (
    'fast-rtl-123/proof.json',
    'classes-string-list-and-filer-20261120/proof.json',
    'classes-threads-and-global-components-20261120/proof.json',
    'sysutils-exception-and-runtime-slots-20261120/proof.json',
    'sysutils-exception-resource-maps-20261120/proof.json',
    'delphi-stock-rtl-properties-20261120/proof.json',
    'delphi-stock-rtl-resources-20261120/proof.json',
    'rtl-file-and-list-overloads-20261120/proof.json',
    'rtl-managed-file-and-collections-20261120/proof.json',
)


class Refused(ValueError):
    def __init__(self, category, detail):
        self.category = category
        super().__init__(detail)


HEAD = re.compile(r'(?im)^([ \t]*)(?:(?:class)\s+)?(?:procedure|function|constructor|destructor)\s+([\w.]+)')
COMMENT = re.compile(r'\{.*?\}|\(\*.*?\*\)|//[^\n]*', re.S)
SCAFFOLD = re.compile(r"(?is)begin\s*(?:Result\s*:=\s*(?:nil|false|true|-?\d+|'');\s*)?end;\s*")


def declaration_text(body):
    depth = 0
    for end, char in enumerate(body):
        if char == '(':
            depth += 1
        elif char == ')':
            depth -= 1
        elif char == ';' and depth == 0:
            return ' '.join(body[:end+1].split()), end+1
    raise Refused('ambiguous_symbol', 'Cannot delimit full Pascal signature')


def source_index(path):
    clean = COMMENT.sub(lambda m: '\n' * m[0].count('\n'), path.read_text(encoding='latin1'))
    implementation = re.search(r'(?im)^implementation[ \t]*$', clean)
    first = clean.count('\n', 0, implementation.end()) + 1
    clean = clean[implementation.end():]
    heads = list(HEAD.finditer(clean))
    spans = defaultdict(list)
    parents = []
    for i, head in enumerate(heads):
        indent = len(head[1])
        while parents and parents[-1]['indent'] >= indent:
            parents.pop()
        end = next((m.start() for m in heads[i+1:] if len(m[1]) <= indent), len(clean))
        body = clean[head.start():end].strip()
        declaration, offset = declaration_text(body)
        parent = parents[-1]['declaration'] if parents else None
        start_line = first + clean.count('\n', 0, head.start())
        end_line = first + clean.count('\n', 0, end)
        row = dict(declaration=declaration, first_line=start_line, end_line=end_line,
                   parent=parent, indent=indent, body=body[offset:])
        spans[head[2].casefold()].append(row)
        parents.append(row)
    return path, spans


def source_owner(unit_index, refs, name, ca, size):
    path, spans = unit_index
    base = name.split('.', 1)[1]
    lines = {line for at, line in refs if ca <= at < ca+size}
    matches = []
    for row in spans.get(base, []):
        source_lines = sorted(n for n in lines if row['first_line'] <= n < row['end_line'])
        if source_lines:
            matches.append((row, source_lines))
    if len(matches) != 1:
        raise Refused('ambiguous_symbol', 'MAP does not identify one full declaration and lexical parent')
    row, source_lines = matches[0]
    body = row['body']
    if re.search(r'(?i)\b(assembler|asm|external)\b', body):
        raise Refused('source_excluded', 'Implementation includes ASM or external code')
    if not re.search(r'(?i)\bbegin\b', body):
        raise Refused('ambiguous_symbol', 'No Pascal implementation for the MAP lines')
    if SCAFFOLD.fullmatch(body.strip()):
        raise Refused('source_excluded', 'Empty or constant scaffold')
    return {key: value for key, value in row.items() if key not in ('indent', 'body')} | {
        'file': path.name, 'map_lines': source_lines}


def witness_bindings(helper, compiled, native, pins):
    """Reuse only sites from exact archival carrier/native hashes and replay."""
    v = helper.v
    proposals = defaultdict(lambda: defaultdict(list))
    for name in WITNESSES:
        path = EXP / name
        archive = helper.read(path)
        if archive.get('pins', {}).get('binary_sha256') != pins['binary_sha256']:
            continue
        for row in [*archive['functions'], *archive.get('zero_credit_dependencies', [])]:
            if (not {'va', 'compiled_va', 'size', 'compiled_sha256', 'native_sha256',
                     'patches', 'instruction_sizes', 'compiled_finally_handlers'} <= row.keys()
                    or row.get('cfg_profile')):
                continue
            ca, va, size = row['compiled_va'], row['va'], row['size']
            try:
                code, raw = v.image_bytes(compiled, ca, size), v.image_bytes(native, va, size)
                if v.sha(code) != row['compiled_sha256'] or v.sha(raw) != row['native_sha256']:
                    continue
                if v.replay_link(code, ca, compiled, va, v.proof(row)) != raw:
                    continue
            except (ValueError, KeyError):
                continue
            basis = dict(report=path.relative_to(ROOT).as_posix(), owner=va, compiled_owner=ca,
                         compiled_sha256=row['compiled_sha256'], native_sha256=row['native_sha256'])
            proposals[ca][va].append(dict(basis, operand=None, width=0))
            for p in row['patches']:
                if p['evidence'] == 'pinned_symbol_binding':
                    proposals[p['compiled_target']][p['native_target']].append(dict(basis, operand=p['offset'],
                                                                                    width=p.get('access_width')))
    return proposals


def graph(helper, image, at, top, handler, ctor_runtime, constructor, nested_finally=None):
    from address_link import LinkFailure
    from graph_link import bounded_body

    v = helper.v
    try:
        if constructor:
            return v.ctor.constructor_body(image, at, top, ctor_runtime)
        return v.s.managed.bounded(image, at, top, handler)
    except LinkFailure as first:
        if constructor:
            raise Refused('finally_boundary', str(first)) from first
        try:
            result, fields = bounded_body(image, at, top, 'recovery')
        except LinkFailure as second:
            if nested_finally is not None:
                for frames in (1, 2, 3):
                    try:
                        return nested_finally.bounded(image, at, top, handler, frames)
                    except LinkFailure:
                        continue
            category = 'finally_boundary' if any(token in str(first) for token in
                                                 ('unlink', 'handler', 'segment', 'frame', 'cleanup')) else 'code_mismatch'
            raise Refused(category, str(first) + ' | ' + str(second)) from second
        return result, dict(entry=at, end=at+len(result), upper_bound=top, fields=[vars(field) for field in fields])


def candidate_targets(helper, shared, entries, mapped, idr, compiled, native, body, cache):
    from address_link import address_fields, relocation_types

    name, ca, va, code, raw = body
    pairs, evidence = {}, {}
    for a, b, detail in shared.named_calls(helper, entries, mapped, idr, compiled, native,
                                          {name: (ca, code, va, raw)}):
        pairs[a], evidence[a] = b, dict(detail, compiled=a, native=b)
    v = helper.v
    old = {f.offset: f for f in address_fields(v.decode(code, ca), ca, compiled)}
    new = {f.offset: f for f in address_fields(v.decode(raw, va), va, native)}
    class_cells = {
        'classes.twriter.writedata': ('TComponent', 'TList'),
        'classes.writeobjectprop': ('TPersistent', 'TComponent', 'TCollection'),
    }
    if name in class_cells:
        for label in class_cells[name]:
            a, b, detail = shared.class_cell(helper, label, compiled, native)
            helper.require(relocation_types(compiled).get(a) == relocation_types(native).get(b) == 3,
                           'Different Delphi class self pointer relocation')
            pairs[a], evidence[a] = b, dict(detail, compiled=a, native=b)
    for offset in old.keys() & new.keys():
        a, b = old[offset], new[offset]
        if a.target in pairs or va <= b.target < va + len(raw):
            continue
        known = cache.get(a.target, {})
        acceptable = [proof for proof in known.get(b.target, ()) if a.relative or (proof['width'] or 0) >= a.read_width]
        if set(known) == {b.target} and acceptable:
            pairs[a.target] = b.target
            evidence[a.target] = dict(compiled=a.target, native=b.target, witness=acceptable[0])
        elif a.kind == b.kind == 'image_immediate':
            names = {q['symbol'].casefold() for q in entries if q['address'] == a.target and q['segment'] == 1}
            targets = {next(iter(idr[symbol])) for symbol in names
                       if mapped[1, symbol] == {a.target} and len(idr[symbol]) == 1}
            if targets == {b.target}:
                pairs[a.target] = b.target
                evidence[a.target] = dict(compiled=a.target, native=b.target, map_and_idr_callback=sorted(names))
            elif name == 'sysutils.getfileversion' and 0 <= a.target-ca-len(code) <= 3 and 0 <= b.target-va-len(raw) <= 3:
                literal = b'\\\x00'
                imports = (helper.import_thunks(compiled), helper.import_thunks(native))
                left, right = imports
                if not any(left(x) == right(y) == (b'version.dll', b'VerQueryValueA') for x, y in pairs.items()):
                    continue
                for image, address in ((compiled, a.target), (native, b.target)):
                    sec = image.get_section_by_rva(address-image.OPTIONAL_HEADER.ImageBase)
                    helper.require(sec is not None and not sec.Characteristics & 0x80000000
                                   and v.image_bytes(image, address, 2) == literal
                                   and not any(k in relocation_types(image) for k in (address, address+1)),
                                   'Different pinned VerQueryValue subblock path')
                pairs[a.target] = b.target
                evidence[a.target] = dict(compiled=a.target, native=b.target,
                                          literal='VerQueryValueA root subblock, backslash and NUL', bytes=literal.hex())
    return pairs, evidence


def verify(home, install, preview=None):
    from hashlib import sha256

    spec = importlib.util.spec_from_file_location('_rtl_bulk_shared', SHARED / 'verify.py')
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    h = shared.load(shared.RTL, '_rtl_bulk_native')
    v, require, read = h.v, h.require, h.read
    from address_link import LinkFailure

    native, index, manifest, pins = v.s.base.p.inputs()
    layer = h.layer_seed(manifest)
    start = perf_counter()
    if preview:
        compiled = v.load_pe(preview.with_suffix('.dll').read_bytes())
        text = preview.with_suffix('.map').read_text()
        source_root = v.D / 'recovered' / h.CARRIER
    else:
        compiled, text = shared.compile_owned(h, home, layer)
        source_root = home / h.CARRIER
    compile_time = perf_counter() - start
    start = perf_counter()
    units = ('Classes', 'SysUtils')
    entries = v.s.base.b.b.b.map_entries(text, compiled)
    mapped, idr = h.symbols(entries)
    native_maps = (*h.IDR, EXP / 'fast-classes-141/native-identities.map', EXP / 'fast-sysutils-138/native-identities.map')
    for path in native_maps:
        for name, addr in shared.IDR_LINE.findall(path.read_text()):
            idr[name.casefold()].add(int(addr, 16))
    native_starts = sorted({at for values in idr.values() for at in values})
    bounds = {at: item for unit in units for at, item in v.code_symbols(text, compiled, unit, allow_methods=True).items()}
    sources = {unit.casefold(): source_index(source_root / f'{unit}.pas') for unit in units}
    lines = {unit.casefold(): h.source_check.vcl.scene.line_table(text, compiled, unit) for unit in units}
    handler, = mapped[1, 'system.@handlefinally']
    runtimes = v.ctor.runtime_pairs(text, compiled, native, v.D)
    c_runtime, n_runtime = tuple(zip(*(runtimes[name] for name in ('System.@ClassCreate', 'System.@AfterConstruction'))))
    nested_path = EXP / 'synedit-module-20261120/finally_bounds.py'
    nested_finally = v.load('_rtl_batch_finally', nested_path)
    cache = witness_bindings(h, compiled, native, pins)
    current = [manifest['pascal'], *manifest['pascal_layers']]
    occupied = [(r['va'], r['va']+r['size']) for item in current if item.get('module') != HERE.name
                for r in item['functions']]
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    report_path = HERE / 'proof.json'
    report_rel = report_path.relative_to(ROOT).as_posix()
    pin_path = HERE / 'inputs-sha256.json'
    rows, functions, failures = [], [], []
    for candidate in read(CANDIDATES)['eligible']:
        va = candidate['va']
        chunks = index['ranges'].get(str(va), {}).get('chunks', [])
        require(chunks == candidate['chunks'], 'Candidate frozen ownership differs')
        extended = candidate.get('extent')
        diagnostic_end = candidate.get('diagnostic_end')
        end = extended['end'] if extended else diagnostic_end or max(c['end'] for c in chunks)
        size = end-va
        indexed = sum(c['end']-c['start'] for c in chunks)
        problem = []
        hits = []
        try:
            if not extended and not diagnostic_end and (not chunks or chunks[0]['start'] != va or indexed != size):
                raise Refused('finally_boundary', 'Discontinuous native claim leaves the CFG gap unowned')
            native_top = end
            if extended:
                native_top = min(at for at in native_starts if at > va)
                require(end <= native_top == extended['native_upper'] and all(va <= c['start'] <= c['end'] <= end
                                                                             for c in chunks),
                        'Independently bounded extended owner differs')
            elif diagnostic_end:
                native_top = min(at for at in native_starts if at > va)
                require(max(c['end'] for c in chunks) <= end <= native_top, 'Invalid diagnostic read bound')
            if any(lo < end and va < hi for lo, hi in occupied):
                raise Refused('ownership', 'Overlap with installed manifest')
            for owner in ledger:
                if any(lo < end and va < hi for lo, hi in owner['ranges']):
                    require(owner['va'] == va and owner['ranges'] == [[va, end]] and report_rel in owner['proof_sources'],
                            'Candidate intersects another ledger owner')
            if any(c['start'] < end and va < c['end'] for key, owner in index['ranges'].items()
                   if key != str(va) for c in owner['chunks']):
                raise Refused('ownership', 'Overlap with another indexed native owner')
            if any(va < at < end for at in native_starts):
                raise Refused('ambiguous_symbol', 'Another native IDR entry inside the selected interval')
            for name in candidate['names']:
                unit = name.partition('.')[0]
                choices = sorted(mapped[1, name])
                native_choices = sorted(idr[name])
                if not choices or va not in native_choices:
                    problem.append(('ambiguous_symbol', 'MAP or pinned IDR has no matching native entry'))
                    continue
                for ca in choices:
                    if ca not in bounds:
                        continue
                    top = bounds[ca]['upper_bound']
                    try:
                        source = source_owner(sources[unit], lines[unit], name, ca, min(size, top-ca))
                        ctor = source['declaration'].casefold().startswith('constructor ')
                        code, cg = graph(h, compiled, ca, top, handler, c_runtime, ctor, nested_finally)
                        raw, ng = graph(h, native, va, native_top, FINALLY, n_runtime, ctor, nested_finally)
                        if len(code) != size or len(raw) != size:
                            raise Refused('code_mismatch', f'Compiled/native/frozen lengths {len(code)}/{len(raw)}/{size}')
                        pairs, evidence = candidate_targets(h, shared, entries, mapped, idr, compiled, native,
                                                             (name, ca, va, code, raw), cache)
                        patches = v.prove_body(code, ca, compiled, raw, va, native, pairs, finally_handlers=(FINALLY,))
                        if diagnostic_end:
                            raise Refused('finally_boundary', 'Exact tentative CFG includes ranges outside the shared claim')
                        human_name = bounds[ca]['name']
                        symbol = source['file'].removesuffix('.pas') + '.' + human_name
                        used = {p['compiled_target'] for p in patches if p['evidence'] == 'pinned_symbol_binding'}
                        ins = [i.size for i in v.decode(code, ca)]
                        row = dict(va=va, compiled_va=ca, symbol=symbol, map_symbol=symbol, name=human_name,
                                   status='full_pascal_exact', profile='constructor' if ctor else 'ordinary',
                                   size=size, native_chunks=chunks, indexed_bytes=indexed, outside_index_bytes=size-indexed,
                                   code=code.hex(), native=raw.hex(), compiled_sha256=v.sha(code), native_sha256=v.sha(raw),
                                   graph=cg, native_graph=ng, instruction_sizes=ins, patches=patches,
                                   compiled_finally_handlers=[handler] if cg.get('frames') else [],
                                   source=dict(source, path=f'{h.CARRIER}/{source["file"]}'),
                                   bindings={at: evidence[at] for at in sorted(used)})
                        link = v.proof(row)
                        require(v.replay_link(code, ca, compiled, va, link) == raw, 'Candidate replay differs')
                        if extended:
                            require(extended['compiled_va'] == ca and extended['compiled_upper'] == top and
                                    extended['compiled_sha256'] == v.sha(code) and extended['native_sha256'] == v.sha(raw)
                                    and extended['declaration'] == source['declaration'] and
                                    extended['parent'] == source['parent'], 'Extended ABI or owner witness differs')
                            row['native_successor'] = native_top
                        elif len(choices) != 1 or len(native_choices) != 1:
                            if len(choices) != len(native_choices) or choices.index(ca) != native_choices.index(va):
                                raise Refused('ambiguous_symbol', 'Native and compiled overload owners cannot be paired')
                        install_row = dict(unit=source['file'].removesuffix('.pas'), name=human_name,
                                           va=va, size=size, indexed_bytes=indexed, instructions=len(ins),
                                           baseline_sha256=v.sha(raw), link_proof=link,
                                           file_offset=native.get_offset_from_rva(va-manifest['image_base']))
                        if len(choices) == 1:
                            install_row['map_symbol'] = symbol
                        hits.append((row, install_row))
                    except Refused as err:
                        problem.append((err.category, f'{ca:08X} {err}'))
                    except LinkFailure as err:
                        category = 'open_address' if 'address_identity' in str(err) else 'code_mismatch'
                        problem.append((category, f'{ca:08X} {err}'))
            if len(hits) != 1:
                if hits:
                    raise Refused('ambiguous_symbol', 'Multiple complete Pascal proofs match this native entry')
                category = next((x for x in ('open_address', 'code_mismatch', 'finally_boundary',
                                             'source_excluded', 'ambiguous_symbol') if any(c == x for c, _ in problem)),
                                'ambiguous_symbol')
                raise Refused(category, 'No unique exact Pascal body')
        except Refused as err:
            failures.append(dict(va=va, names=candidate['names'], category=err.category,
                                 detail=str(err), attempts=problem))
            print(f'{va:08X} {err.category} {candidate["names"][0]}', flush=True)
            continue
        row, install_row = hits[0]
        rows.append(row)
        functions.append(install_row)
        occupied.append((va, end))
        print(f'{va:08X} passed {row["symbol"]} {row["size"]} bytes', flush=True)

    proof_time = perf_counter() - start
    total = sum(row['size'] for row in rows)
    indexed_total = sum(row['indexed_bytes'] for row in rows)
    counts = dict(sorted(Counter(f['category'] for f in failures).items()))
    report = dict(module=HERE.name, accepted_count=len(rows), checked_count=len(rows)+len(failures),
                  full_native_bytes=total, indexed_bytes=indexed_total, outside_index_bytes=total-indexed_total,
                  sources={r['path']: r['sha256'] for r in layer['sources']}, functions=rows,
                  refusals=counts, failures=failures, source_edit_completed=False, runtime_tested=False,
                  pins={key: value for key, value in pins.items() if key != 'manifest_sha256'})
    layer.update(module=HERE.name, claim='Single-carrier Classes and SysUtils candidate batch.', functions=functions)
    print(json.dumps(dict(checked=report['checked_count'], passed=len(rows), bytes=total, refusals=counts,
                          compile_seconds=round(compile_time, 3), proof_seconds=round(proof_time, 3))), flush=True)
    if preview:
        return report
    tracked = (Path(__file__), CANDIDATES, SHARED / 'verify.py', nested_path, *native_maps,
               *(EXP / path for path in WITNESSES), v.D / 'reference/library_matches.json',
               *(v.D / 'recovered' / r['path'] for r in layer['sources']))
    hashes = {'decomp/' + path: digest for path, digest in h.inventory().items()}
    hashes.update({p.relative_to(ROOT).as_posix(): sha256(p.read_bytes()).hexdigest() for p in tracked})
    existing = [item for item in current if item.get('module') == HERE.name]
    if install:
        require(rows and not existing and not report_path.exists() and not pin_path.exists(), 'Nothing to install or already present')
        manifest['pascal_layers'].append(layer)
        (v.D / 'recovered/project.json').write_bytes(v.ENC(manifest))
        report_path.write_bytes(v.ENC(report))
        pin_path.write_bytes(v.ENC(hashes))
    else:
        require(existing == [layer] and report_path.read_bytes() == v.ENC(report), 'Fresh batch proof differs')
        require(read(pin_path) == hashes, 'Pinned batch input changed')
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--install', action='store_true')
    mode.add_argument('--preview', type=Path, help='Inspect an existing same-recipe DLL/MAP stem without installation')
    parser.add_argument('--work', type=Path, help='New directory for the DLL and MAP')
    args = parser.parse_args()
    if args.work or args.preview:
        verify(args.work, args.install, args.preview)
    else:
        with tempfile.TemporaryDirectory(prefix='d7rtlbulk-') as folder:
            verify(Path(folder) / 'p', args.install)


if __name__ == '__main__':
    main()
