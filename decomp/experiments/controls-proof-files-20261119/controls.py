"""Trace the original row predicate and exercise changes between the two Controls calls."""
from collections import Counter, defaultdict
from contextlib import redirect_stdout
import gc
import io
import json
import os
from pathlib import Path
import re
import runpy
from statistics import median
from tempfile import TemporaryDirectory
from time import perf_counter
import tracemalloc
from types import FunctionType, GeneratorType
from unittest.mock import patch

from measure import HERE, bench
import recovery_prebind as pre
from recovery_pe_index import load_indexed_pe

old = runpy.run_path(str(HERE.parent/'controls-witness-replay-20261119/controls.py'))
archives = ('official-vcl-121','official-vcl-107')
paths = {name:pre.EXP/name/'proof.json' for name in archives}
digest = old['digest']


def factory(mode):
    check = pre.with_metadata_snapshot(pre.frozen_controls_extra)
    return pre.with_proof_snapshots(check) if mode=='after' else check


def trace(mode,c,bodies):
    read_bytes, loads = Path.read_bytes, json.loads
    recent = [None,None]
    files = defaultdict(Counter)
    selected = defaultdict(list)
    classes = Counter()
    def read(path):
        start = perf_counter()
        raw = read_bytes(path)
        elapsed = perf_counter()-start
        recent[:] = raw,path
        if path.name=='proof.json':
            files[path]['read_s'] += elapsed
            files[path]['reads'] += 1
        return raw

    def decode(data,*args,**kwargs):
        start = perf_counter()
        result = loads(data,*args,**kwargs)
        elapsed = perf_counter()-start
        raw,path = recent
        if data is raw and path.name=='proof.json':
            files[path]['decode_s'] += elapsed
            files[path]['decodes'] += 1
        return result

    def observed_any(iterator):
        # Only the pinned frozen-body predicate contains this hash field. On a match,
        # any() leaves its generator suspended on the actual selected row.
        if not isinstance(iterator,GeneratorType):
            return any(iterator)
        constants = iterator.gi_code.co_consts
        if 'native_class_reference_cell' in constants:
            start = perf_counter()
            result = any(iterator)
            classes['seconds'] += perf_counter()-start
            classes['calls'] += 1
            return result
        if 'native_sha256' not in constants:
            return any(iterator)
        boundary = iterator.gi_frame.f_locals['r']
        path = pre.v.ROOT/boundary['file']
        start = perf_counter()
        found = any(iterator)
        elapsed = perf_counter()-start
        files[path]['search_s'] += elapsed
        files[path]['searches'] += 1
        if path in paths.values():
            assert found
            row = iterator.gi_frame.f_locals['row']
            selected[path.parent.name].append(dict(rank=rank,symbol=row['symbol'],va=row['va'],
                size=row['size'],native_sha256=row['native_sha256'],row_sha256=digest(row)))
        return found

    groups = {}
    with patch.object(Path,'read_bytes',read),patch.object(json,'loads',decode):
        check = factory(mode)
        check = FunctionType(check.__code__,dict(check.__globals__,any=observed_any))
        for rank in (2,18):
            result = old['check_group'](check,rank,bodies,c.images,c.mapped,c.idr,c.index)
            assert 'bindings' in result
            groups[rank] = digest(result)
    return dict(files={p.relative_to(pre.ROOT).as_posix():dict(r) for p,r in files.items()},
                classes=dict(classes),selected=dict(selected),group_sha256=groups)


def profile(c,bodies):
    samples = {'before':[],'after':[]}
    reference = None
    for rep in range(5):
        for mode in (list(samples) if rep%2==0 else reversed(samples)):
            pre.v.HISTORICAL.clear()
            result = trace(mode,c,bodies)
            rows = result.pop('selected')
            if reference is None:
                reference = rows
            assert rows==reference
            samples[mode].append(result)
    summary = {}
    for mode,values in samples.items():
        summary[mode] = {}
        for path in values[0]['files']:
            summary[mode][path] = {k:median(s['files'][path][k] for s in values)
                                   for k in values[0]['files'][path]}
        for name,n in zip(archives,(8,26)):
            row = summary[mode][paths[name].relative_to(pre.ROOT).as_posix()]
            assert row['reads']==row['searches']==len(reference[name])==n
            assert row['decodes']==(n if mode=='before' else 1)
    assert all(s['group_sha256']==samples['before'][0]['group_sha256'] for group in samples.values() for s in group)
    return dict(medians=summary,selected=reference,samples=samples)


def file_controls(name,target,c,bodies,tmp):
    path = paths[name]
    raw = path.read_bytes()
    doc = json.loads(raw)
    rows = doc['functions']
    row, = [r for r in rows if (r.get('symbol'),r.get('va'))==(target['symbol'],target['va'])]
    assert digest(row)==target['row_sha256']
    idx = rows.index(row)
    def replace(replacements):
        return json.dumps(dict(doc,functions=rows[:idx]+replacements+rows[idx+1:])).encode()

    wrong_hash = '0'*64
    bad_row = dict(row,native_sha256=wrong_hash)
    pattern = rb'("native_sha256"\s*:\s*")'+row['native_sha256'].encode()+b'"'
    bad,count = re.subn(pattern,lambda m:m[1]+wrong_hash.encode()+b'"',raw)
    assert count==1 and len(raw)==len(bad)
    no_match = 'No matching frozen body'
    cases = [
        ('intact',raw,None),('same_size_hash',bad,no_match),
        ('wrong_symbol',replace([dict(row,symbol=row['symbol']+'.changed')]),no_match),
        ('wrong_va',replace([dict(row,va=row['va']+1)]),no_match),
        ('wrong_size',replace([dict(row,size=row['size']+1)]),no_match),
        ('removed',replace([]),no_match),
        ('later_valid_duplicate',replace([bad_row,row]),None),
        ('other_archive',next(p for p in paths.values() if p!=path).read_bytes(),no_match),
        ('truncated',raw[:-100],'JSONDecodeError'),('restored',raw,None)]
    dest = tmp/(name+'.json')
    stamp = path.stat()
    real_read = Path.read_bytes
    runs = {}
    for mode in ('before','after'):
        check = factory(mode)
        def one(rank):
            try:
                result = check(dict(rank=rank,bodies=bodies),c.images,c.mapped,c.idr,c.index)
            except (ValueError,KeyError,AssertionError) as error:
                return dict(error=type(error).__name__,message=str(error))
            return dict(count=len(result),bindings_sha256=digest(result))
        def redirected(p):
            return real_read(dest if p==path else p)
        with patch.object(Path,'read_bytes',redirected):
            dest.write_bytes(raw)
            first = one(2)
            assert first['count']==78
            runs[mode] = {}
            for case,data,error in cases:
                dest.write_bytes(data)
                if case=='same_size_hash':
                    os.utime(dest,ns=(stamp.st_atime_ns,stamp.st_mtime_ns))
                    assert (dest.stat().st_size,dest.stat().st_mtime_ns)==(stamp.st_size,stamp.st_mtime_ns)
                result = one(18)
                if error=='JSONDecodeError':
                    assert result.get('error')==error
                elif error:
                    assert result.get('message')==error,(name,case,result)
                else:
                    assert result['count']==81
                    if case!='intact':
                        assert result==runs[mode]['intact']
                runs[mode][case] = result
    assert runs['before']==runs['after']
    return dict(symbol=row['symbol'],va=row['va'],original_row_sha256=digest(row),results=runs['after'])


def queue_failure(corrupt_path):
    from recovery import main
    real_extra, read = pre.extra, Path.read_bytes
    def change_second(family,*args,**kwargs):
        if family['rank']!=18:
            return real_extra(family,*args,**kwargs)
        def substitute(path):
            return b'{"functions":[]}' if path==corrupt_path else read(path)
        with patch.object(Path,'read_bytes',substitute):
            return real_extra(family,*args,**kwargs)
    results = []
    for inject in (lambda fn:fn,pre.with_proof_snapshots):
        output = io.StringIO()
        with patch.object(pre,'with_proof_snapshots',inject),patch.object(pre,'extra',change_second),redirect_stdout(output):
            assert main(bench.shared.command([]))==2
        results.append(old['without_times'](json.loads(output.getvalue())))
    report,after = results
    assert report==after and report['unresolved_providers']==[
        {'provider':'Controls group 18','error':'No matching frozen body'}]
    hashes = bench.references()[1]
    attempts = report['queue']['attempts']
    assert all(a['proof_sha256']==hashes[a['symbol']] for a in attempts)
    return dict(matches=len(attempts),waiting=len(report['queue']['remaining']),ineligible=len(report['ineligible']),
                gaps=report['unresolved_providers'],plan_sha256=digest(report))


def native_body_control(c,target):
    va = target['va']
    compiled, = c.mapped[1,target['symbol'].casefold()]
    # Isolate this file-backed boundary so an unrelated whole-image metadata guard
    # cannot reject the altered image before the archived row predicate is exercised.
    bodies = [{'bindings':[dict(compiled=compiled,native=va)]}]
    dll,native = c.images
    data = bytearray(native.__data__)
    offset = native.get_offset_from_rva(va-native.OPTIONAL_HEADER.ImageBase)
    data[offset] ^= 1
    changed = load_indexed_pe(bytes(data))
    sequences = []
    for mode in ('before','after'):
        check = factory(mode)
        runs = [old['check_group'](check,0,bodies,(dll,image),c.mapped,c.idr,c.index)
                for image in (native,changed,native)]
        assert runs[0]==runs[2] and str(compiled) in runs[0]['bindings']
        assert runs[1]=={'error':'No matching frozen body'}
        sequences.append(runs)
    assert sequences[0]==sequences[1]
    return dict(symbol=target['symbol'],matched_restored=True,error=sequences[0][1]['error'])


def small_reads(c):
    from recovery_family_evidence import FamilyEvidence
    families = bench.shared.read(bench.shared.ARCHIVE)['families']
    read = Path.read_bytes
    results = {}
    for name,ranks in list(bench.SCENARIOS.items())[:2]:
        counts = dict.fromkeys(archives,0)
        def observe(path):
            if path in paths.values():
                counts[path.parent.name] += 1
            return read(path)
        with patch.object(Path,'read_bytes',observe):
            c.plan(pre.bodies_of([f for f in families if f['rank'] in ranks]),FamilyEvidence(c))
        results[name] = counts
    return results


def retained_memory():
    # Isolate live Python allocations after reading each document once. CLI time is
    # measured separately without tracing. This is not whole-process peak RSS.
    results = {}
    for mode in ('before','after'):
        reader = factory(mode).__globals__['read']
        gc.collect()
        tracemalloc.start()
        try:
            for path in paths.values():
                reader(path)
            gc.collect()
            results[mode] = tracemalloc.get_traced_memory()[0]
        finally:
            tracemalloc.stop()
    return results


if __name__ == '__main__':
    c = pre.Carrier(bench.shared.CARRIER,bench.shared.RECEIPT)
    bodies = pre.bodies_of(bench.shared.read(bench.shared.ARCHIVE)['families'])
    timings = profile(c,bodies)
    with TemporaryDirectory(dir=pre.ROOT/'.local') as directory:
        tmp = Path(directory)
        changes = {name:file_controls(name,timings['selected'][name][0],c,bodies,tmp) for name in archives}
        results = dict(profile=timings,changes=changes,cli=old['cli_equivalence'](tmp),small_reads=small_reads(c),
                       retained_python_bytes=retained_memory(),
                       native_bytes={n:native_body_control(c,timings['selected'][n][0]) for n in archives},
                       queue_substitutions={name:queue_failure(paths[name]) for name in archives})
    (HERE/'controls.json').write_text(json.dumps(results,indent=2)+'\n',encoding='utf-8')
