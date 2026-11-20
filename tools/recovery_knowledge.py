"""Query portable recovery observations. All results are advisory and scoped to the listed inputs."""
import argparse
from collections import defaultdict
import json
from pathlib import Path
import re
from tempfile import TemporaryDirectory
import subprocess
import sys

from candidate_evidence import LEDGER, address, digest, relative_file

ROOT = Path(__file__).resolve().parents[1]
BANK = 'recovery/knowledge.json'
REFUSAL = re.compile(r'unresolved_address_identity: ([0-9a-f]+) -> ([0-9a-f]+) \((\w+)\)', re.I)


def read(root, path, expected=None):
    raw = relative_file(root, path).read_bytes()
    if expected is not None and digest(raw) != expected:
        raise ValueError('Evidence hash mismatch: ' + path)
    return json.loads(raw)


def archived_similarities(root, symbol, limit, *, query_va=None, image=None):
    bank = read(root, BANK)
    rows = []
    for spec in bank.get('bsim_archives', []):
        report = read(root, spec['path'], spec['sha256'])
        if report['schema'] != 'bsim-archive-v1':
            raise ValueError('Unsupported BSim archive report: ' + spec['path'])
        ref_image, query_image = report['archive_images']
        ref_map, query_map = report['archive_maps']
        for i, pair in enumerate(report['pairs']):
            matches = (query_image == image and address(pair['query_dll_va']) == query_va if query_va is not None
                       else symbol.casefold() in pair['label'].casefold())
            if matches:
                rows.append(dict(symbol=pair['label'], dll_va=pair['query_dll_va'],
                                 query_sha256=query_image, query_map_sha256=query_map,
                                 reference_sha256=ref_image, reference_map_sha256=ref_map,
                                 matches=pair['matches'], evidence=f"{spec['path']}#/pairs/{i}"))
    return dict(scope='archive DLLs', source_credit=0, total=len(rows), rows=rows[:limit])


def archived_analogs(root, query_va, image, limit):
    bank = read(root, BANK)
    exact = []
    for spec in bank.get('exact_signature_archives', []):
        report = read(root, spec['path'], spec['sha256'])
        if report['schema'] != 'exact-signature-archive-v1':
            raise ValueError('Unsupported exact signature report: ' + spec['path'])
        ref_image, query_image = report['archive_images']
        ref_map, query_map = report['archive_maps']
        if query_image == image:
            for i, pair in enumerate(report['pairs']):
                if address(pair['query_dll_va']) != query_va:
                    continue
                exact.append(dict(symbol=pair['label'], dll_va=pair['query_dll_va'],
                                  query_sha256=query_image, query_map_sha256=query_map,
                                  reference_sha256=ref_image, reference_map_sha256=ref_map,
                                  matches=pair['matches'], evidence=f"{spec['path']}#/pairs/{i}"))
    if len(exact) == 1 and len(exact[0]['matches']) == 1:
        method = 'exact_signature'
        rows = exact
    else:
        rows = archived_similarities(root, '', limit, query_va=query_va, image=image)['rows']
        method = 'bsim' if rows else 'exact_ambiguous' if any(r['matches'] for r in exact) else 'unobserved'
    return dict(method=method, scope='archive DLLs', source_credit=0, image_sha256=image,
                dll_va=hex(query_va), rows=rows[:limit], exact_observations=exact[:limit])


def lessons(bank, reason, difference=None):
    reason = reason.partition(':')[0]
    return [item for item in bank['lessons'] if item['reason'] == reason and
            ('difference' not in item or difference == item['difference'])]


def fingerprint(row):
    """Conservative equality at the same address, including every recorded patch and graph field."""
    if not isinstance(row.get('graph'), dict):
        return None
    if not all(k in row for k in ('compiled_va', 'native', 'code')) or 'fields' not in row['graph']:
        return None
    code = bytes.fromhex(row['code'])
    native = bytes.fromhex(row['native'])
    if not code or not native:
        return None
    for raw, key in ((code, 'compiled_sha256'), (native, 'native_sha256')):
        if key in row and digest(raw) != row[key]:
            raise ValueError('Body hash mismatch at ' + str(row['va']))
    values = [row['compiled_va'], code.hex(), native.hex(), row['graph']['fields'], row.get('patches'), row.get('error')]
    return digest(json.dumps(values, sort_keys=True).encode())


class Knowledge:
    def __init__(self, root=ROOT, reports=(), ledger=None, drafts=()):
        self.root = Path(root).resolve()
        self.bank = read(self.root, BANK)
        self.ledger = read(self.root, LEDGER) if ledger is None else ledger
        self.target = self.bank['binary_sha256']
        if self.bank['schema'] != 1 or self.ledger['binary_sha256'] != self.target:
            raise ValueError('Knowledge bank schema or target differs from ledger')
        self.accepted = {row['va']: row for row in self.ledger['functions']}
        self.examples = {}
        self.symbols = defaultdict(set)
        self.calls = defaultdict(set)
        self.shapes = {}
        self.users = defaultdict(dict)
        self.variants = defaultdict(list)
        self.drafts = {}
        self.facts = defaultdict(set)
        self.reports = list(dict.fromkeys([*self.bank['reports'], *reports]))
        for report in self.reports:
            self.add_report(report)
        for spec in self.bank['refusals']:
            for i, row in enumerate(read(self.root, spec['path'], spec['sha256'])):
                hits = row.get('hits', [])
                if len(hits) == 1:
                    self.add_refusal(row, hits[0]['va'], f"{spec['path']}#/{i}", hits[0].get('refs', []))
        for spec in self.bank['drafts']:
            report = read(self.root, spec['report'], spec['sha256'])
            paths = {spec['producer']: spec['producer_sha256']}
            paths.update({spec['directory'] + '/' + p: h for p, h in report['sources'].items()})
            for path, expected in paths.items():
                if not expected or digest(relative_file(self.root, path).read_bytes()) != expected:
                    raise ValueError('Draft input hash mismatch: ' + path)
            va = address(report['va'])
            self.drafts.setdefault(va, []).append(dict(report=spec['report'], inputs=paths, needed=report['remaining']))
            for fact in spec.get('facts', []):
                self.facts[fact].add(va)
        for name in dict.fromkeys([*self.bank.get('draft_bundles', []), *drafts]):
            bundle = read(self.root, name)
            if bundle['schema'] != 'pascal-draft-v1' or bundle['pins']['binary_sha256'] != self.target:
                raise ValueError('Draft bundle schema or target differs: ' + name)
            parent = Path(name).parent
            paths = {bundle['producer']: bundle['producer_sha256']}
            paths.update({(parent / 'sources' / p).as_posix(): h for p, h in bundle['sources'].items()})
            for path, expected in paths.items():
                if digest(relative_file(self.root, path).read_bytes()) != expected:
                    raise ValueError('Draft input hash mismatch: ' + path)
            row = bundle['deferred'][0]
            va = address(row['va'])
            self.add_refusal(row, va, name + '#/deferred/0')
            self.drafts.setdefault(va, []).append(dict(report=name, inputs=paths, needed=bundle['needed']))
            for fact in bundle.get('facts', []):
                self.facts[fact].add(va)

    def add_refusal(self, row, va, reference, native_refs=None):
        error = row.get('error')
        match = REFUSAL.fullmatch(error) if isinstance(error, str) else None
        if not match:
            return
        target = int(match[2], 16)
        if native_refs is not None and not any(ref.get('target') == target for ref in native_refs):
            return
        va = address(va)
        for ref in native_refs or []:
            if ref.get('kind') == 'direct_call':
                self.calls[va].add(ref['target'])
        symbol = row.get('symbol', '')
        self.symbols[va].add(symbol)
        self.users[target].setdefault(va, set()).add((symbol, reference))

    def add_report(self, path):
        data = read(self.root, path)
        if data.get('pins', {}).get('binary_sha256') != self.target:
            raise ValueError('Missing or conflicting report binary identity: ' + path)
        deferred = data.get('deferred', [])
        if isinstance(deferred, dict):
            deferred = deferred['deferred']
            prefix = '/deferred/deferred'
        else:
            prefix = '/deferred'
        for group, rows in (('/functions', data.get('functions', [])), (prefix, deferred)):
            for i, row in enumerate(rows):
                if 'va' not in row:
                    continue
                va = address(row['va'])
                reference = f'{path}#{group}/{i}'
                symbol = row.get('symbol') or row.get('map_symbol') or ''
                self.symbols[va].add(symbol)
                self.add_refusal(row, va, reference)
                graph = row.get('native_graph', {})
                if graph.get('instructions'):
                    self.shapes[va] = tuple(size for _, size in graph['instructions'])
                for patch in row.get('patches', []):
                    if patch.get('kind') == 'relative_branch' and patch.get('evidence') == 'pinned_symbol_binding':
                        self.calls[va].add(patch['native_target'])
                if group == '/functions' and path in self.accepted.get(va, {}).get('proof_sources', []):
                    sources = data.get('sources', {})
                    unit = symbol.split('.')[0].casefold()
                    pascal = ['decomp/recovered/' + p for p in sources if Path(p).suffix.lower() == '.pas'
                              and Path(p).stem.casefold() == unit]
                    self.examples[va] = dict(va=va, symbol=symbol, proof=reference, sources=pascal)
                key = fingerprint(row)
                if key is not None and data.get('sources'):
                    sources = data['sources']
                    context = json.dumps([data['pins'], data.get('compiler_context'), sorted(sources)], sort_keys=True)
                    self.variants[va, key, context].append(dict(record=reference, sources=sources,
                                                           bindings_recorded=isinstance(row.get('patches'), list)))

    def equivalents(self):
        return [dict(va=va, fingerprint=key, records=rows) for (va, key, _), rows in self.variants.items()
                if len({json.dumps(r['sources'], sort_keys=True) for r in rows}) > 1]

    def consumers(self, target):
        return [dict(va=va, local_accepted=va in self.accepted,
                     evidence=[dict(symbol=s, record=r) for s, r in sorted(refs)])
                for va, refs in sorted(self.users.get(target, {}).items())]

    def ranking(self):
        result = []
        for target, users in self.users.items():
            pending = [va for va in users if va not in self.accepted]
            if not pending:
                continue
            units = {s.partition('.')[0] for va in pending for s, _ in users[va] if '.' in s}
            result.append(dict(target=target, target_hex=f'{target:08X}', open_consumers=len(pending), units=sorted(units),
                               target_in_local_ledger=target in self.accepted))
        return sorted(result, key=lambda r: (-len(r['units']), -r['open_consumers'], r['target']))

    def layers(self):
        base = 'decomp/recovered/'
        index = read(self.root, base + 'project-manifest.json')
        for ref in [index['pascal'], *index['pascal_layers']]:
            yield ref['path'], read(self.root, base + ref['path'], ref['sha256'])

    def installed_examples(self):
        for path, layer in self.layers():
            sources = {Path(s['path']).stem.casefold(): 'decomp/recovered/' + s['path']
                       for s in layer.get('sources', []) if s['path'].casefold().endswith('.pas')}
            for i, row in enumerate(layer.get('functions', [])):
                va = row.get('va')
                if va not in self.accepted or not any(p.startswith('recovered/project.json:')
                    for p in self.accepted[va]['proof_sources']):
                    continue
                unit = row.get('unit', '')
                symbol = row.get('map_symbol') or '.'.join(filter(None, (unit, row.get('name'))))
                if not symbol:
                    continue
                self.symbols[va].add(symbol)
                proof = row.get('link_proof') or {}
                if proof.get('instruction_sizes'):
                    self.shapes[va] = tuple(proof['instruction_sizes'])
                for patch in proof.get('patches', []):
                    if patch.get('kind') == 'relative_branch' and patch.get('evidence') == 'pinned_symbol_binding':
                        self.calls[va].add(patch['native_target'])
                self.examples.setdefault(va, dict(va=va, symbol=symbol,
                    proof=f'decomp/recovered/{path}#/functions/{i}',
                    sources=[sources[unit.casefold()]] if unit.casefold() in sources else []))

    def candidate(self, va, names=()):
        names = set(names) | self.symbols.get(va, set())
        analogs = []
        for other, example in self.examples.items():
            if va == other:
                continue
            owner, _, method = example['symbol'].casefold().rpartition('.')
            reasons = set()
            for name in names:
                parent, _, leaf = name.casefold().rpartition('.')
                if '.' in owner and parent and parent.split('.')[-1] == owner.split('.')[-1]:
                    reasons.add('same declaring class name')
                if leaf and method == leaf:
                    reasons.add('same method name')
            common = self.calls.get(va, set()) & self.calls.get(other, set())
            if common:
                reasons.add('shared native targets: ' + ', '.join(hex(t) for t in sorted(common)))
            if reasons and self.shapes.get(va) and self.shapes[va] == self.shapes.get(other):
                reasons.add('same sequence of native instruction lengths')
            if reasons:
                analogs.append(dict(example, basis=sorted(reasons)))
        analogs.sort(key=lambda r: (-len(r['basis']), 'same declaring class name' not in r['basis'],
                                   abs(r['va'] - va), r['va']))
        return dict(analogs=analogs[:3], drafts=self.drafts.get(va, []),
                    waiting_on=sorted(k for k, callers in self.facts.items() if va in callers), dependencies=[
            dict(target=t, target_in_local_ledger=t in self.accepted, other_consumers=len(users)-1, evidence=sorted(users[va]))
            for t, users in self.users.items() if va in users])

    def impact(self, path):
        """Inspect direct source consumers from every hash-checked installed Pascal layer."""
        relative_file(self.root, path)
        base = 'decomp/recovered/'
        if not path.startswith(base):
            raise ValueError('Expected a repository-relative installed source under ' + base)
        result = []
        for layer_path, layer in self.layers():
            if not any(base + s['path'] == path for s in layer.get('sources', [])):
                continue
            vas = sorted({f['va'] for f in layer.get('functions', []) if f['va'] in self.accepted})
            verifiers = self.ledger.get('experiment_verifiers', {})
            routes = {va: {verifiers[p] for p in self.accepted[va]['proof_sources'] if p in verifiers}
                      for va in vas}
            result.append(dict(layer=layer_path, accepted_vas=vas,
                               missing_verifier=[va for va in vas if not routes[va]],
                               verifiers=sorted({v for choices in routes.values() for v in choices})))
        return result

    def verify_impact(self, path, rows):
        scripts = sorted({v for row in rows for v in row['verifiers']})
        if not scripts or any(row['missing_verifier'] for row in rows):
            raise ValueError('No complete verifier mapping for these recorded direct source consumers')
        watched = [path, LEDGER, 'decomp/recovered/project-manifest.json', *scripts]
        before = {p: digest(relative_file(self.root, p).read_bytes()) for p in watched}
        for name in scripts:
            script = relative_file(self.root, name)
            if script.suffix != '.py' or not script.is_relative_to(self.root / 'decomp/experiments'):
                raise ValueError('Unexpected registered verifier path: ' + name)
            subprocess.run([sys.executable, str(script)], cwd=self.root, check=True)
        if any(digest(relative_file(self.root, p).read_bytes()) != h for p, h in before.items()) or self.impact(path) != rows:
            raise ValueError('Inputs changed during direct-consumer verification')
        return scripts


def pack_draft(root, report, va, source_dir, producer, needed, destination, target, facts=()):
    """Preserve explicitly declared Pascal inputs with their directories and one original refusal."""
    original = read(root, report)
    rows = original.get('deferred', [])
    if isinstance(rows, dict):
        rows = rows.get('deferred', [])
    matches = [r for r in rows if 'va' in r and address(r['va']) == va]
    if len(matches) != 1 or original.get('pins', {}).get('binary_sha256') != target:
        raise ValueError('Expected one refusal for VA and pinned native image')
    output = relative_file(root, destination)
    if not any(output.is_relative_to(root / parent) for parent in ('.local', 'decomp/experiments')):
        raise ValueError('Choose a new directory under .local or decomp/experiments')
    if output.exists() or not needed.strip():
        raise ValueError('Draft requires a new destination and a concrete missing fact')
    source_root = relative_file(root, source_dir)
    producer_path = relative_file(root, producer)
    base = subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=root, text=True).strip()
    subprocess.run(['git', 'cat-file', '-e', base + ':' + producer], cwd=root, check=True)
    subprocess.run(['git', 'diff', '--quiet', base, '--', producer], cwd=root, check=True)
    sources = original.get('sources', {})
    if not sources or not any(Path(p).suffix.lower() in ('.pas', '.dpr') for p in sources):
        raise ValueError('No declared Pascal inputs')
    output.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=output.parent) as tmp:
        stage = Path(tmp) / 'draft'
        for p, expected in sources.items():
            if Path(p).suffix.lower() not in ('.pas', '.dpr', '.inc'):
                raise ValueError('Source draft cannot package this declared input: ' + p)
            source = relative_file(source_root, p)
            raw = source.read_bytes()
            if digest(raw) != expected:
                raise ValueError('Draft source hash mismatch: ' + p)
            copy = stage / 'sources' / p
            copy.parent.mkdir(parents=True, exist_ok=True)
            copy.write_bytes(raw)
        bundle = dict(schema='pascal-draft-v1', source_credit=0, pins=original['pins'],
                      sources=sources, producer=producer, producer_sha256=digest(producer_path.read_bytes()),
                      producer_commit=base, needed=needed, facts=sorted(set(facts)), deferred=matches,
                      compiler_context=original.get('compiler_context'), original_report_sha256=digest(relative_file(root, report).read_bytes()))
        (stage / 'draft.json').write_text(json.dumps(bundle, indent=2) + '\n', encoding='utf-8')
        stage.rename(output)
    return (output / 'draft.json').relative_to(root).as_posix()


def diagnose(root, path, va, bank):
    from proof_diagnostics import archive_side, compare_sides, decode_side, explain
    legacy = next((d for d in bank['drafts'] if d['report'] == path), None)
    if legacy:
        data = read(root, path, legacy['sha256'])
        if address(data['va']) != va:
            raise ValueError('Selected VA differs from saved draft')
        reason = data['attempts'][-1]['reason'].split()[0]
        row = dict(data, code=data['compiled'])
        pins = dict(binary_sha256=bank['binary_sha256'])
        gaps = ['Native identity associated by the pinned registry. Compiler context and full CFG unavailable.']
        compiled, left = decode_side(archive_side(row, False, pins), 'compiled', gaps)
        native, right = decode_side(archive_side(row, True, pins), 'native', gaps)
        diff = compare_sides(compiled, native, left, right, [])
        first = diff[0] if diff else None
        return dict(original=dict(category='deferred', va=va, error=reason), diagnostic_status='partial',
                    source_credit=0, verdict_policy='Saved refusal only.', gaps=gaps,
                    sides=dict(compiled=compiled, native=native), differences=diff, first_difference=first,
                    recorded_reason_guidance=data['remaining'], next_fact=data['remaining'],
                    lessons=lessons(bank, reason, first['kind'] if first else None))
    report = explain(root, path, va)
    native = (report.get('sides') or {}).get('native') or {}
    report['lessons'] = []
    data = read(root, path)
    recorded_target = data.get('pins', {}).get('binary_sha256') if isinstance(data, dict) else None
    if report['diagnostic_status'] != 'blocked' and (native.get('module', {}).get('sha256') or recorded_target) == bank['binary_sha256']:
        first = report.get('first_difference') or {}
        report['lessons'] = lessons(bank, report['original'].get('error', ''), first.get('kind'))
    return report


def main(argv=None, root=ROOT):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--report', action='append', default=[], help='Additional pinned proof or draft report')
    parser.add_argument('--draft', action='append', default=[], help='Additional portable draft.json')
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--dependency', type=address)
    mode.add_argument('--waiting-on', metavar='FACT', help='Find saved drafts waiting on this named fact')
    mode.add_argument('--changed', help='Installed source path; list direct consumers and their verifiers')
    mode.add_argument('--equivalents', action='store_true')
    mode.add_argument('--candidate', nargs='+', type=address, help='Catalog VAs in hex, with accepted analogs and draft inputs')
    mode.add_argument('--diagnose', metavar='REPORT', help='Explain a report and match the first difference to lessons')
    mode.add_argument('--bsim-archive', metavar='SYMBOL', help='Find advisory matches for archived DLL symbols')
    mode.add_argument('--archive-va', type=address, metavar='VA', help='Find saved exact or BSim matches by archived DLL address')
    parser.add_argument('--image-sha256', help='SHA256 of the query DLL for --archive-va')
    mode.add_argument('--pack', metavar='REPORT', help='Export a pinned failed report and its declared sources')
    parser.add_argument('--va', type=address, help='Native VA in hex for --diagnose or --pack')
    parser.add_argument('--source-dir')
    parser.add_argument('--producer')
    parser.add_argument('--needed')
    parser.add_argument('--fact', action='append', default=[], help='Shared layout, ABI or other dependency key for --pack')
    parser.add_argument('--out')
    parser.add_argument('--json', action='store_true', help='Return the full catalog or diagnostic packet')
    parser.add_argument('--verify', action='store_true', help='With --changed, run registered direct-consumer verifiers once each')
    parser.add_argument('--limit', type=int, default=10)
    args = parser.parse_args(argv)
    if args.limit < 1:
        parser.error('--limit must be positive')
    if args.archive_va is not None:
        if not re.fullmatch(r'[0-9a-f]{64}', (args.image_sha256 or '').lower()):
            parser.error('--archive-va requires the query DLL SHA256')
    elif args.image_sha256 is not None:
        parser.error('--image-sha256 requires --archive-va')
    if bool(args.diagnose or args.pack) != (args.va is not None):
        parser.error('--diagnose and --pack require --va')
    pack_inputs = (args.source_dir, args.producer, args.needed, args.out)
    if (args.pack and not all(pack_inputs)) or (not args.pack and (any(pack_inputs) or args.fact)):
        parser.error('--pack requires --source-dir, --producer, --needed and --out together')
    if args.verify and not args.changed:
        parser.error('--verify requires --changed')
    if args.bsim_archive is not None:
        print(json.dumps(archived_similarities(root, args.bsim_archive, args.limit), indent=2))
        return 0
    if args.archive_va is not None:
        print(json.dumps(archived_analogs(root, args.archive_va, args.image_sha256.lower(), args.limit), indent=2))
        return 0
    bank = Knowledge(root, args.report, drafts=args.draft)
    if args.pack:
        print(pack_draft(bank.root, args.pack, args.va, *pack_inputs, bank.target, args.fact))
        return 0
    if args.candidate is not None:
        from candidate_evidence import Packet, summary_text
        packet = Packet(root)
        bank.installed_examples()
        packet.add_attempts(args.report)
        results = []
        for va in dict.fromkeys(args.candidate):
            result = packet.query(va=va)
            row = result['records'][0]
            row['knowledge'] = bank.candidate(va, row['names'])
            if args.json:
                results.append(result)
            else:
                print(summary_text(result))
                print(json.dumps(row['knowledge'], indent=2))
        if args.json:
            print(json.dumps(results, indent=2))
        return 0
    if args.diagnose:
        from proof_diagnostics import text_report
        result = diagnose(root, args.diagnose, args.va, bank.bank)
        if args.json:
            print(json.dumps(result, indent=2))
        else:
            print(text_report(result))
            for lesson in result['lessons']:
                print('Example:', lesson['observation'], lesson['inspect'], lesson['evidence'])
        return 2 if result['diagnostic_status'] == 'blocked' else 0
    if args.dependency is not None:
        rows = bank.consumers(args.dependency)
    elif args.waiting_on:
        rows = [dict(va=va, drafts=bank.drafts[va], local_accepted=va in bank.accepted)
                for va in sorted(bank.facts.get(args.waiting_on, set()))]
    elif args.changed:
        rows = bank.impact(args.changed)
        if args.verify:
            print('Verified direct consumer scripts:', ', '.join(bank.verify_impact(args.changed, rows)))
    elif args.equivalents:
        rows = bank.equivalents()
    else:
        rows = bank.ranking()
    print(json.dumps(dict(source_credit=0, total=len(rows), rows=rows[:args.limit],
                          registry=BANK, proof_reports=bank.reports), indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
