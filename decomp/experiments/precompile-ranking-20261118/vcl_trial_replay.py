"""Read back one saved VCL carrier for a batch of refusals, then grade the locked plan."""
import argparse
from collections import Counter, defaultdict
from functools import cache
import json
from statistics import median
import sys
from time import perf_counter

from lookup_refusal import HERE, ROOT, LEDGER, read_blobs, sha
from snapshot import checked
from vcl_trial_cohort import ARCHIVE, END, MANIFEST, PATTERN, START, select
from vcl_trial_plan import predict
from address_link import address_fields, decode, image_bytes, load_pe
from library_batch import map_entries

sys.path.insert(0, str(HERE.parent / 'shared-batch-proof-20261118'))
from call_bindings import import_thunks

RUN = ROOT / '.local/shared-batch-proof/e1198ed549fb42b58bd01f2d676df905'
RECEIPT = 'd3296685ed3ac855713ff3f33babce71c64a13bd26fe4986c6435274489ad6b1'
PLAN = HERE / 'vcl-trial-plan.json'
RESULT = HERE / 'vcl-trial-results.json'


def read_pinned(path, digest):
    raw = path.read_bytes()
    checked(sha(raw) == digest, 'Input differs: ' + str(path))
    return raw


def sites(pe, entry, size, kind, target):
    instructions = decode(image_bytes(pe, entry, size), entry)
    result = {}
    for ins in instructions:
        for f in address_fields([ins], entry, pe):
            if (f.kind, f.target) == (kind, target):
                result[f.offset] = (f.width, ins.mnemonic)
    return result


def requested_cases(symbols):
    """Use any named single-hit address refusal from the same archived carrier."""
    archive = json.loads(read_blobs(START,[ARCHIVE],False)[ARCHIVE])
    cases = []
    for symbol in dict.fromkeys(symbols):
        matches = [(i,r) for i,r in enumerate(archive) if r['symbol'].casefold()==symbol.casefold()]
        if len(matches)!=1:
            raise ValueError('Missing or ambiguous refusal: '+symbol)
        index,row = matches[0]
        pattern = PATTERN.fullmatch(row['error'])
        if not pattern or len(row['hits'])!=1:
            raise ValueError('Requires one native hit and one refused target pair: '+symbol)
        cases.append(dict(row=index,symbol=row['symbol'],va=row['hits'][0]['va'],size=row['size'],
                          compiled=int(pattern[1],16),native=int(pattern[2],16),kind=pattern[3]))
    return cases


def inspect_carrier(cohort, plan, *, run=RUN, receipt_hash=RECEIPT, analyze=None, native_data=None):
    receipt = json.loads(read_pinned(run / 'run.json', receipt_hash))
    checked(receipt['pins']['binary_sha256'] == cohort['binary'], 'Receipt targets different image')
    def artifact(extension):
        (path, digest), = [(p,h) for p,h in receipt['artifacts'].items() if p.endswith(extension)]
        file = (run/path).resolve()
        file.relative_to(run.resolve())
        return read_pinned(file, digest)
    built = load_pe(artifact('.dll'))
    if native_data is None:
        native_data = read_pinned(ROOT / 'decomp/game/cossacks.exe', cohort['binary'])
    checked(sha(native_data)==cohort['binary'],'Native image changed')
    native = load_pe(native_data)
    by_address = defaultdict(set)
    map_text = artifact('.map').decode(receipt['compilation_context']['map_encoding'])
    entries = map_entries(map_text,built)
    for row in entries:
        by_address[row['address']].add(row['symbol'])
    built_import, native_import = import_thunks(built), import_thunks(native)
    def import_name(identity):
        return '!'.join(x.decode('ascii') for x in identity) if identity else None
    @cache
    def target_info(kind, ca, va):
        info = dict(compiled_map_names=sorted(by_address[ca]))
        if kind == 'relative_branch':
            info.update(compiled_import=import_name(built_import(ca)), native_import=import_name(native_import(va)))
        return info
    archived = read_blobs(START, [ARCHIVE], False)[ARCHIVE]
    checked(sha(archived)==cohort['archive_sha256'], 'Refusal archive differs')
    archive = json.loads(archived)
    checks = []
    for item in plan['cases']:
        row = archive[item['row']]
        checked((row['symbol'],row['size'],row['hits'][0]['va']) ==
                (item['symbol'],item['size'],item['va']), 'Plan differs from archive')
        entry = row['compiled_va']
        try:
            compiled = sites(built, entry, item['size'], item['kind'], item['compiled'])
            original = sites(native, item['va'], item['size'], item['kind'], item['native'])
        except ValueError as exc:
            checks.append(dict(compiled_entry=entry,body_map_names=sorted(by_address[entry]),all_sites_aligned=False,
                               body_in_map=False,decode_error=str(exc),matched_offsets=[]))
            continue
        common = sorted(offset for offset in compiled.keys() & original.keys() if compiled[offset] == original[offset])
        record = dict(compiled_entry=entry, body_map_names=sorted(by_address[entry]),
                      compiled_offsets=sorted(compiled), native_offsets=sorted(original), matched_offsets=common)
        record['body_in_map'] = item['symbol'].casefold() in {n.casefold() for n in by_address[entry]}
        record['all_sites_aligned'] = bool(common) and len(common) == len(compiled) == len(original)
        if record['body_in_map'] and record['all_sites_aligned']:
            info = target_info(item['kind'], item['compiled'], item['native'])
            record.update(info)
            if info.get('compiled_import') and info.get('native_import') and info['compiled_import'] != info['native_import']:
                record['next_check'] = 'Different imported APIs: verify the proposed body against its siblings'
            elif len(info['compiled_map_names'])==1:
                label, = info['compiled_map_names']
                record['next_check'] = f"Verify {label} against native target {item['native']:#x}"
                if item.get('before'):
                    record['map_name_in_lexical_list'] = label.split('.')[-1].casefold() in {
                        n.casefold() for n in item['before']}
            else:
                record['next_check'] = 'Disambiguate the compiled target before proposing a native name'
        checks.append(record)
    stats = target_info.cache_info()
    queries = dict(cases_queried=stats.hits+stats.misses, distinct_target_queries=stats.misses,
                   repeated_queries_reused=stats.hits)
    if analyze is not None:
        analyze(checks,entries,map_text,built,native,receipt,archive)
    return checks, queries, native


def benchmark(cohort, plan):
    """Use the same verifier on the same 18 cases; vary only the batch boundary."""
    samples = []
    for order in (('batch','single'),('single','batch'),('batch','single')):
        elapsed = {}
        outputs = {}
        for mode in order:
            start = perf_counter()
            if mode == 'batch':
                outputs[mode] = inspect_carrier(cohort,plan)[0]
            else:
                outputs[mode] = [inspect_carrier(cohort,dict(cases=[item]))[0][0] for item in plan['cases']]
            elapsed[mode] = round(perf_counter()-start,4)
        checked(outputs['batch']==outputs['single'], 'Grouping changed a body result')
        samples.append(dict(order=list(order),seconds=elapsed))
    return dict(cases=len(plan['cases']),samples=samples,median_seconds={
        m:median(s['seconds'][m] for s in samples) for m in ('single','batch')})


def grade(cohort, plan):
    carrier, queries, native = inspect_carrier(cohort, plan)
    ledger_raw = read_blobs(END, [LEDGER], False)[LEDGER]
    checked(sha(ledger_raw) == cohort['end_ledger_sha256'], 'Ledger digest differs')
    owners = {r['va']:r for r in json.loads(ledger_raw)['functions']}
    inputs = {}
    @cache
    def report(path):
        raw = read_blobs(END, [path], False)[path]
        inputs[path] = sha(raw)
        return json.loads(raw)
    def body(va):
        if va not in owners:
            return None
        for path in owners[va]['proof_sources']:
            if path.endswith('/proof.json'):
                proof = report(path)
                for f in proof.get('functions',[]):
                    if f.get('va') == va:
                        return path, proof, f
        return None
    results = []
    for case, item, check in zip(cohort['rows'], plan['cases'], carrier, strict=True):
        checked(all(case[k] == item[k] for k in ('row','symbol','va','size','kind','compiled','native')),
                'Plan differs from cohort')
        row = dict(symbol=item['symbol'], first_check=item['first_check'], predicted=item['name'], carrier=check)
        results.append(row)
        later = body(item['va'])
        if later is None:
            checked(not case['later_ledger'], 'Missing proof for a selected ledger entry')
            row['grade'] = 'open'
            continue
        path, proof, f = later
        raw = image_bytes(native, f['va'], f['size'])
        checked(f['status']=='full_pascal_exact' and sha(raw)==f['native_sha256'] and raw.hex()==f['native']
                and [f['va'], f['va']+f['size']] in owners[f['va']]['ranges'], 'Unexpected proof for '+item['symbol'])
        row.update(proof=path, accepted_symbol=f['symbol'], accepted_size=f['size'])
        patches = [p for p in f['patches'] if p['native_target']==item['native'] and p['kind']==item['kind']]
        offsets = sorted(p['offset'] for p in patches)
        row['proved_offsets'] = offsets
        if f['symbol'].casefold()!=item['symbol'].casefold() or f['size']!=item['size']:
            row['grade'] = 'different body'
            continue
        names = set()
        if item['kind']=='image_memory':
            for p in patches:
                pair = [p['compiled_target'],p['native_target']]
                names.update(item['symbol'].partition('.')[0]+'.'+n for n,v in proof.get('retained_cells',{}).items() if v==pair)
                names.update(n for n,v in proof.get('binding_evidence',{}).items()
                             if [v.get('compiled_va'),v.get('native_va')]==pair)
        else:
            callee = body(item['native'])
            if callee:
                row['callee_proof'] = callee[0]
                names.add(callee[2]['symbol'])
            for dep in f.get('dependencies',[]):
                if dep[0]==item['native']:
                    names.update(x for x in dep[1:] if isinstance(x,str) and '.' in x)
        row['proved_names'] = sorted(names)
        suggested = item['name']
        if suggested and '.' not in suggested:
            suggested = item['symbol'].partition('.')[0]+'.'+suggested
        checked(check['all_sites_aligned'] and check['body_in_map'] and offsets==check['matched_offsets'],
                'Carrier and later proof disagree on refused sites: '+item['symbol'])
        if not suggested:
            row['grade'] = 'no named prediction'
        elif names == {suggested} and {n.casefold() for n in check['compiled_map_names']}=={suggested.casefold()}:
            row['grade'] = 'confirmed name'
        elif names and suggested not in names:
            row['grade'] = 'different name'
        else:
            row['grade'] = 'operand only'
    return dict(cutoff=START, observation=END, receipt_sha256=RECEIPT, proof_hashes=dict(sorted(inputs.items())),
                grades=dict(Counter(r['grade'] for r in results)), target_queries=queries, cases=results)


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--save',action='store_true')
    parser.add_argument('--verify-plan',action='store_true',help='Also reproduce selection and predictions from Git')
    parser.add_argument('--symbol',action='append',help='Select a VCL142 refusal for --carrier-only (repeatable)')
    modes = parser.add_mutually_exclusive_group()
    modes.add_argument('--carrier-only',action='store_true',help='Show the next checks using only the saved DLL/MAP and native image')
    modes.add_argument('--benchmark',action='store_true',help='Time three paired readbacks, individual versus grouped')
    args = parser.parse_args()
    if args.symbol and not args.carrier_only:
        parser.error('--symbol requires --carrier-only')
    cohort = json.loads(MANIFEST.read_bytes())
    plan = json.loads(PLAN.read_bytes())
    if args.verify_plan:
        checked(select()==cohort and predict(cohort)==plan, 'Locked cohort or predictions changed')
    if args.carrier_only or args.benchmark:
        if args.save:
            parser.error('--save is for graded results')
        if args.benchmark:
            print(json.dumps(benchmark(cohort,plan),indent=2))
        else:
            if args.symbol:
                plan = dict(cases=requested_cases(args.symbol))
            rows, queries, _ = inspect_carrier(cohort,plan)
            print(json.dumps(dict(queries=queries,cases=[dict(symbol=i['symbol'],**r) for i,r in
                             zip(plan['cases'],rows,strict=True)]),indent=2))
        sys.exit(0)
    result = grade(cohort, plan)
    if args.save:
        RESULT.write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    else:
        checked(result==json.loads(RESULT.read_bytes()), 'Replay differs from recorded results')
    print(json.dumps(dict(grades=result['grades'],target_queries=result['target_queries']),indent=2))
