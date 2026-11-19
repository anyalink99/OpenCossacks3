"""Equivalence controls and per-input costs for the four-way archive replay."""
from collections import Counter
from contextlib import ExitStack, redirect_stdout
from functools import lru_cache
import gc
import io
import json
from pathlib import Path
import runpy
from statistics import median
import sys
from tempfile import TemporaryDirectory
from time import perf_counter
import tracemalloc
from types import FunctionType, SimpleNamespace
from unittest.mock import patch

from measure import HERE, ROOT, SCENARIOS, normalized, sha

previous = HERE.parent/'controls-proof-files-20261119'
bench = runpy.run_path(str(previous/'measure.py'))['bench']
with patch.dict(sys.modules,{'measure':SimpleNamespace(HERE=previous,bench=bench)}):
    prev = runpy.run_path(str(previous/'controls.py'))
import recovery_controls_witnesses as views
import recovery_prebind as pre
from recovery_family_evidence import FamilyEvidence
from recovery_pe_index import load_indexed_pe
from recovery import main

paths = {n:pre.EXP/n/'proof.json' for n in views.BOUNDARY_PROOFS}
shared = bench.shared
check_group = prev['old']['check_group']


def factory(mode,wanted):
    check = pre.with_proof_snapshots(pre.with_metadata_snapshot(pre.frozen_controls_extra))
    return check if mode=='before' else views.with_boundary_inputs(check,wanted)


def access_sequences(c):
    families = shared.read(shared.ARCHIVE)['families']
    result = {}
    for name,ranks in SCENARIOS.items():
        events = []
        read = Path.read_bytes
        def observe(path):
            if path in paths.values():
                events.append(path.parent.name)
            return read(path)
        selected = [f for f in families if not ranks or f['rank'] in ranks]
        with patch.object(Path,'read_bytes',observe):
            c.plan(pre.bodies_of(selected),FamilyEvidence(c))
        result[name] = events
    assert Counter(result['queue'])==dict(zip(views.BOUNDARY_PROOFS,(2,6,10,4)))
    return result


def file_costs(sequences):
    # Use actual file order; separate time runs from allocation tracking.
    def sample(events,mode,memory):
        timing = {n:Counter() for n in paths}
        def parser(name):
            def parse(raw):
                start = perf_counter()
                value = views.boundary_proof(raw) if mode=='compact' else json.loads(raw)
                timing[name]['build'] += perf_counter()-start
                timing[name]['parses'] += 1
                return value
            return parse if mode=='base' else lru_cache(maxsize=1)(parse)
        readers = {name:parser(name) for name in paths}
        if memory:
            gc.collect()
            tracemalloc.start()
        try:
            start = perf_counter()
            for name in events:
                tick = perf_counter()
                raw = paths[name].read_bytes()
                timing[name]['read'] += perf_counter()-tick
                readers[name](raw)
                del raw
            wall = perf_counter()-start
            if memory:
                gc.collect()
                return tracemalloc.get_traced_memory()[0]
            return dict(wall=wall,files=timing)
        finally:
            if memory:
                tracemalloc.stop()
    results = {}
    for name,events in sequences.items():
        results[name] = {}
        modes = ('base','full','compact')
        samples = {m:[] for m in modes}
        for rep in range(5):
            for mode in modes[rep%3:]+modes[:rep%3]:
                samples[mode].append(sample(events,mode,False))
        for mode,rows in samples.items():
            results[name][mode] = dict(seconds=median(r['wall'] for r in rows),
                retained=sample(events,mode,True),files={n:{k:median(r['files'][n][k] for r in rows)
                for k in ('read','build','parses')} for n in paths})
    for archive in paths:
        results['queue']['compact']['files'][archive]['retained_alone'] = sample([archive],'compact',True)
        results['queue']['full']['files'][archive]['retained_alone'] = sample([archive],'full',True)
    return results


def one_body(ca,va):
    return [dict(bindings=[dict(compiled=ca,native=va)])]


def file_checks(c,bodies,wanted,tmp):
    results = {}
    for name,path in paths.items():
        doc = json.loads(path.read_bytes())
        compact = views.boundary_proof(path.read_bytes())
        assert compact['functions']==[{k:r[k] for k in views.BODY_FIELDS if k in r} for r in doc['functions']]
        for r in c.frozen['native_boundaries']:
            if r.get('kind')!='frozen_proven_source_boundary' or pre.v.ROOT/r['file']!=path:
                continue
            if not any((ca,r['va']) in wanted for ca in c.mapped.get((1,r['symbol'].casefold()),())):
                continue
            row, = [s for s in doc['functions'] if s.get('symbol')==r['symbol'] and s['va']==r['va']]
            if sum(s.get('native_sha256')==row['native_sha256'] for s in doc['functions'])==1:
                break
        else:
            raise AssertionError('No test boundary in '+name)
        target = dict(row,row_sha256=sha(row))
        test = prev['file_controls']
        with patch.dict(test.__globals__,dict(paths=paths,factory=lambda mode:factory(mode,wanted))):
            changes = test(name,target,c,bodies,tmp)

        ca, = c.mapped[1,row['symbol'].casefold()]
        pair = {(ca,row['va'])}
        # The order of rows determines when short-circuiting observes a missing field.
        order = {}
        for mode in ('before','after'):
            check = factory(mode,pair)
            cases = []
            for field in ('symbol','va','size','native_sha256'):
                missing = {k:v for k,v in row.items() if k!=field}
                for value in ([row,missing],[missing,row],[missing]):
                    raw = json.dumps({'functions':value}).encode()
                    read = Path.read_bytes
                    with patch.object(Path,'read_bytes',lambda p:raw if p==path else read(p)):
                        res = check_group(check,0,one_body(ca,row['va']),c.images,c.mapped,c.idr,c.index)
                    cases.append(res)
            order[mode]=cases
        assert order['before']==order['after']
        assert any('error' in s for s in cases) and any('bindings' in s for s in cases)
        results[name] = dict(changes=changes,ordered_missing_field_cases=len(cases),rows=len(doc['functions']))
    return results


def class_checks(c,bodies,wanted):
    raw = pre.forms.FROZEN.read_bytes()
    full = json.loads(raw)
    rows = full['native_boundaries']
    kind = 'native_class_reference_cell'
    pairs = {(r['compiled_cell'],r['native_cell']) for r in rows if r.get('kind')==kind}
    def scan(records,ca,va):
        return any(r.get('kind')==kind and r['compiled_cell']==ca and r['native_cell']==va for r in records)
    times = []
    for _ in range(5):
        start = perf_counter()
        view = views.class_boundaries(raw,wanted)
        built = perf_counter()
        projected = view['native_boundaries']
        reference = [scan(rows,*p) for group in (2,18) for p in wanted]
        scanned = perf_counter()
        actual = [scan(projected,*p) for group in (2,18) for p in wanted]
        finished = perf_counter()
        assert reference==actual==[p in pairs for group in (2,18) for p in wanted]
        times.append(dict(decode_and_build=built-start,scan=scanned-built,projected=finished-scanned))
    verified = {}
    for mode in ('before','after'):
        check = factory(mode,wanted)
        verifier = check.__globals__['v']
        verify_cell = verifier.scene.class_cell
        calls = []
        def observe(dll,ca,native,va):
            value = verify_cell(dll,ca,native,va)
            assert value
            calls.append(dict(rank=group,compiled=ca,native=va,identity=value))
            return value
        scene = SimpleNamespace(**dict(vars(verifier.scene),class_cell=observe))
        local = SimpleNamespace(**dict(vars(verifier),scene=scene))
        traced = FunctionType(check.__code__,dict(check.__globals__,v=local))
        for group in (2,18):
            assert 'bindings' in check_group(traced,group,bodies,c.images,c.mapped,c.idr,c.index)
            reached = [(r['compiled'],r['native']) for r in calls if r['rank']==group]
            assert len(reached)==len(wanted & pairs) and set(reached)==wanted & pairs
        verified[mode]=calls
    assert verified['before']==verified['after']
    ca,va = next(iter(sorted(wanted & pairs)))
    single = {(ca,va)}
    # Use real metadata and images. Mutate the reference cell, VMT self pointer and
    # instance size independently, without touching the archived binary on disk.
    def changed(image,at):
        buf = bytearray(image.__data__)
        buf[image.get_offset_from_rva(at-image.OPTIONAL_HEADER.ImageBase)] ^= 1
        return load_indexed_pe(bytes(buf))
    dll,native = c.images
    vmt = pre.v.scene.pointer(dll,ca)
    native_vmt = pre.v.scene.pointer(native,va)
    meta_path = pre.v.D/'reference/delphi_metadata.json'
    meta = json.loads(meta_path.read_bytes())
    owner, = [r for r in meta['classes'] if r['vmt']==native_vmt]
    meta['classes'].append(owner)
    duplicates = json.dumps(meta).encode()
    cases = {}
    for label in ('intact','compiled_address','native_address','wrong_kind','duplicate',
                  'missing_native','vmt_pointer','vmt_self','class_size','duplicate_owner','native_byte','restored'):
        altered = []
        for row in rows:
            if row.get('kind')==kind and (row['compiled_cell'],row['native_cell'])==(ca,va):
                row = dict(row)
                if label=='compiled_address': row['compiled_cell']+=1
                if label=='native_address': row['native_cell']+=1
                if label=='wrong_kind': row['kind']='named_class_extent'
                if label=='missing_native': del row['native_cell']
                if label=='duplicate': altered.append(row)
            altered.append(row)
        altered_raw = json.dumps(dict(full,native_boundaries=altered)).encode()
        images = c.images
        at = {'vmt_pointer':ca,'vmt_self':vmt-76,'class_size':vmt-40}.get(label)
        if at is not None: images = changed(dll,at),native
        if label=='native_byte':
            data = bytearray(native.__data__)
            data[-1] ^= 1
            images = dll,load_indexed_pe(bytes(data))
        def read_input(p):
            if p==pre.forms.FROZEN: return altered_raw
            if label=='duplicate_owner' and p==meta_path: return duplicates
            return read(p)
        read = Path.read_bytes
        with patch.object(Path,'read_bytes',read_input):
            checks = [check_group(factory(mode,single),0,one_body(ca,va),images,c.mapped,c.idr,c.index)
                      for mode in ('before','after')]
        assert checks[0]==checks[1],label
        result = checks[1]
        if label in ('intact','duplicate','restored'): assert str(ca) in result['bindings']
        elif label in ('compiled_address','native_address','wrong_kind'):
            assert not scan(altered,ca,va)
            assert not scan(views.class_boundaries(altered_raw,single)['native_boundaries'],ca,va)
            # Some cells also have an independently verified frozen operand.
            assert all('matching VMT class' not in basis for _,basis in result['bindings'].values())
        else: assert 'error' in result,(label,result)
        cases[label] = result
    historical = {}
    for family in shared.read(pre.EXP/'controls-paired-20261119/forecast.json')['families']:
        scope = {(b['compiled'],b['native']) for body in family['bodies'] for b in body['bindings']}
        arguments = family,c.images,c.mapped,c.idr,c.index
        base = factory('before',scope)(*arguments)
        assert factory('after',scope)(*arguments)==base
        historical[family['rank']] = dict(bindings=len(base),sha256=sha(base))
    return dict(rows=len(rows),projected=len(projected),cell_pairs=len(pairs),queries=len(actual),
                hits=sum(actual),unique_hits=len(wanted & pairs),timings=times,tests=cases,historical=historical,
                class_identities=verified['after'])


def queue_failures():
    results = {}
    expected = bench.references()[1]
    for name,path in {**paths,'classes':pre.forms.FROZEN}.items():
        seen = []
        for mode in ('base','both'):
            real_extra,read = pre.extra,Path.read_bytes
            def change(family,*args):
                if family['rank']!=18:
                    return real_extra(family,*args)
                def substitute(p):
                    if p!=path: return read(p)
                    return b'{}' if name=='classes' else b'{"functions":[]}'
                with patch.object(Path,'read_bytes',substitute):
                    return real_extra(family,*args)
            setup = (lambda fn,_:fn) if mode=='base' else views.with_boundary_inputs
            out = io.StringIO()
            with patch.object(pre,'with_boundary_inputs',setup),patch.object(pre,'extra',change),redirect_stdout(out):
                assert main(shared.command([]))==2
            report = normalized(json.loads(out.getvalue()))
            seen.append(sha(report))
            attempts = report['queue']['attempts']
            assert all(expected[a['symbol']]==a['proof_sha256'] for a in attempts)
        assert seen[0]==seen[1] and [g['provider'] for g in report['unresolved_providers']]==['Controls group 18']
        results[name]=dict(plan=seen[0],matches=len(attempts),waiting=len(report['queue']['remaining']),
                           ineligible=len(report['ineligible']),gaps=report['unresolved_providers'])
    return results


def remaining_costs():
    import recovery_family_evidence as evidence
    stats = Counter()
    def observe(stack,module,name,generator=False):
        original = getattr(module,name)
        def timed(*args,**kwargs):
            start = perf_counter()
            try:
                value = original(*args,**kwargs)
                return list(value) if generator else value
            finally:
                stats[name] += perf_counter()-start
        stack.enter_context(patch.object(module,name,timed))
    out = io.StringIO()
    with ExitStack() as stack, redirect_stdout(out):
        observe(stack,pre,'extra')
        observe(stack,evidence,'lazy_storage')
        observe(stack,FamilyEvidence,'menu_dependencies')
        observe(stack,FamilyEvidence,'discover',True)
        assert main(shared.command([]))==2
    report = json.loads(out.getvalue())
    assert sha(normalized(report))==json.loads((previous/'controls.json').read_bytes())['cli']['queue']['plan_sha256']
    return dict(initial=dict(stats),carrier=report['timings']['carrier'],
                ledger_and_forecast=report['timings']['ledger_and_forecast'],
                providers={e['provider']:e['seconds'] for e in report['queue']['providers']})


if __name__=='__main__':
    c = pre.Carrier(shared.CARRIER,shared.RECEIPT)
    bodies = pre.bodies_of(shared.read(shared.ARCHIVE)['families'])
    wanted = {(b['compiled'],b['native']) for row in bodies for b in row['bindings']}
    jobs = sys.argv[1:] or ['costs','classes','files','failures','remaining']
    for job in jobs:
        if job=='costs':
            sequences = access_sequences(c)
            result = dict(sequences=sequences,measurements=file_costs(sequences))
        elif job=='classes': result = class_checks(c,bodies,wanted)
        elif job=='files':
            with TemporaryDirectory(dir=ROOT/'.local') as folder:
                result = file_checks(c,bodies,wanted,Path(folder))
        elif job=='failures': result = queue_failures()
        elif job=='remaining': result = remaining_costs()
        else: raise ValueError(job)
        (HERE/(job+'.json')).write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
        print(job,flush=True)
