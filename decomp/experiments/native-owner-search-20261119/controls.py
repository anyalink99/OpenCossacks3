"""Compare complete owner sets and exercise on-disk range changes with the real strict proof."""
from bisect import bisect_left
from collections import Counter
from contextlib import ExitStack, redirect_stdout
from hashlib import sha256
from io import StringIO
import json
import os
from pathlib import Path
from statistics import median
from tempfile import TemporaryDirectory
from time import perf_counter
from unittest.mock import patch

from measure import HERE, INDEX, ROOT, references, shared
from recovery_native_ranges import NativeInputRoot, NativeOwners
import recovery_prebind as pre


def linear(index, start, end):
    return {key for key, row in index['ranges'].items()
            if any(c['start'] < end and c['end'] > start for c in row['chunks'])}


def check_view(index, lookup, start, end, expected):
    rows = lookup.for_strict(start, end)['ranges']
    own = str(start)
    assert rows.keys() == expected | ({own} if own in index['ranges'] else set())
    assert all(row is index['ranges'][key] for key, row in rows.items())


def boundaries(index, targets):
    # Unordered rows, touching and identical chunks, nesting, separate chunks and an empty owner.
    fixture = {80: [(2,20)], 2: [(2,4),(13,16)], 9: [(4,9)], 3: [(4,9)], 20: [(20,25)], 5: []}
    small = {'ranges': {str(k): {'chunks':[dict(start=a,end=b) for a,b in chunks]}
                        for k,chunks in fixture.items()}}
    lookup = NativeOwners(small)
    count = 0
    for start in range(27):
        for end in range(start+1,28):
            check_view(small,lookup,start,end,linear(small,start,end))
            count += 1
    lookup = NativeOwners(index)
    for row in targets:
        start, end = row['va'], row['va'] + row['size']
        check_view(index,lookup,start,end,linear(index,start,end))

    # Independent sweep oracle. At the left endpoint it keeps a count per owner, then
    # adds owners starting strictly inside the query. Touching ends are removed first.
    starts = sorted((c['start'],key) for key,row in index['ranges'].items() for c in row['chunks'])
    ends = sorted((c['end'],key) for key,row in index['ranges'].items() for c in row['chunks'])
    queries = {(c['start'],c['end']) for row in index['ranges'].values() for c in row['chunks']}
    assert all(start < end for start,end in queries)
    for endpt, _ in starts + ends:
        queries.update(((endpt-1,endpt),(endpt,endpt+1)))
    positions = [lo for lo,_ in starts]
    active = Counter()
    i = j = 0
    for lo,hi in sorted(queries):
        while i < len(starts) and starts[i][0] <= lo:
            active[starts[i][1]] += 1
            i += 1
        while j < len(ends) and ends[j][0] <= lo:
            owner = ends[j][1]
            active[owner] -= 1
            if not active[owner]:
                del active[owner]
            j += 1
        expected = set(active)
        expected.update(owner for _,owner in starts[i:bisect_left(positions,hi)])
        check_view(index,lookup,lo,hi,expected)
    return dict(synthetic_queries=count,archive_bodies_linear=len(targets),archive_sweep_queries=len(queries),
                chunks=len(starts),owners=len(index['ranges']))


def time_parts(targets):
    samples = []
    for rep in range(7):
        start = perf_counter()
        raw = INDEX.read_bytes()
        read = perf_counter()
        digest = sha256(raw).hexdigest()
        hashed = perf_counter()
        index = json.loads(raw.decode('utf-8'))
        parsed = perf_counter()
        lookup = NativeOwners(index)
        built = perf_counter()
        times = dict(read=read-start, sha256=hashed-read, decode_and_parse=parsed-hashed, build=built-parsed)
        for name,selected in [('one',[r for r in targets if r['rank']==26]),
                              ('two',[r for r in targets if r['rank'] in shared.RANKS]),
                              ('six',targets[:6]),('twelve',targets[:12]),('queue',targets)]:
            def conflicts(view, va, size):
                return any(c['start']<va+size and c['end']>va for k,row in view['ranges'].items()
                           if int(k)!=va for c in row['chunks'])
            for mode in (('scan','indexed') if rep%2==0 else ('indexed','scan')):
                start = perf_counter()
                result = []
                for r in selected:
                    va, size = r['va'], r['size']
                    view = index if mode=='scan' else lookup.for_strict(va,va+size)
                    result.append(conflicts(view,va,size))
                times[name+'_'+mode] = perf_counter()-start
                assert result == [False]*len(selected)
        samples.append(times)
        del index, lookup
    return dict(digest=digest, bytes=len(raw), samples=samples,
                medians={k:median(row[k] for row in samples) for k in samples[0]})


class ScratchRoot:
    def __init__(self, root, index):
        self.root, self.index = root, index

    def __truediv__(self, name):
        return self.index if name=='reference/native_ranges.json' else self.root/name


def mutation_controls(tmp, expected):
    from recovery import main
    captured = {}
    original = pre.Carrier.prove
    def record(carrier,body,pairs):
        result = original(carrier,body,pairs)
        captured[body['symbol']] = body, dict(pairs)
        return result
    with patch.object(pre.Carrier,'prove',record), redirect_stdout(StringIO()):
        assert main(shared.command(shared.RANKS)) == 0
    target,sibling = sorted(captured, key=lambda n: captured[n][0]['size'])
    va = captured[target][0]['va']
    end = va + captured[target][0]['size']
    raw = INDEX.read_bytes()
    index = json.loads(raw)
    stamp = INDEX.stat()
    scratch = tmp/'ranges.json'
    real_load = pre.v.load
    pins = []
    def loader(name,path):
        reader = real_load(name,path)
        if name == '_prebind_native_inputs':
            reader.ROOT = ScratchRoot(reader.ROOT,scratch)
            inputs = reader.inputs
            def trace():
                result = inputs()
                pins.append(result[-1]['index_sha256'])
                return result
            reader.inputs = trace
        return reader
    # Replace the file after parsing and before hashing; a new snapshot must observe the replacement.
    scratch.write_bytes(b'{"ranges":{}}')
    root = ScratchRoot(ROOT,scratch)
    snapshot = NativeInputRoot(root)/'reference/native_ranges.json'
    first = snapshot.read_text('utf-8').encode()
    scratch.write_bytes(b'{"ranges":{"5":{"chunks":[]}}}')
    fresh = NativeInputRoot(root)/'reference/native_ranges.json'
    assert snapshot.read_bytes() == first and fresh.read_bytes() == scratch.read_bytes()
    outputs = {}
    own = index['ranges'][str(va)]
    original_chunks = own['chunks']
    other = str(va+1)
    assert other not in index['ranges']
    variations = [
        ('intact',original_chunks,None,None),
        ('shorter',[dict(start=va,end=end-1)],None,'Native extent differs'),
        ('removed_chunk',[],None,'Native extent differs'),
        ('moved',[dict(start=end,end=end+1)],None,'Native extent differs'),
        ('extra_own_chunk',original_chunks+[dict(start=end,end=end+1)],None,'Native extent differs'),
        ('nested_owner',original_chunks,[dict(start=va+1,end=end-1)],'Overlapping native owner'),
        ('containing_owner',original_chunks,[dict(start=va-1,end=end+1)],'Overlapping native owner'),
        ('multi_chunk_competitor',original_chunks,[dict(start=0,end=1),dict(start=end-1,end=end)],'Overlapping native owner'),
        ('adjacent',original_chunks,[dict(start=va-1,end=va),dict(start=end,end=end+1)],None),
        ('missing_row',None,None,str(KeyError(str(va)))),
        ('restored',original_chunks,None,None)]
    for label,chunks,competitor,error in variations:
        if chunks is None:
            del index['ranges'][str(va)]
        else:
            own['chunks'] = chunks
            index['ranges'][str(va)] = own
        if competitor:
            index['ranges'][other] = {'chunks':competitor}
        else:
            index['ranges'].pop(other,None)
        if label in ('intact','restored'):
            scratch.write_bytes(raw)
        elif label == 'shorter':
            entry = (json.dumps({str(va):{'chunks':original_chunks}},separators=(',',':'))[1:-1]).encode()
            changed = entry.replace(str(end).encode(),str(end-1).encode())
            assert raw.count(entry)==1 and len(changed)==len(entry)
            scratch.write_bytes(raw.replace(entry,changed))
            os.utime(scratch,ns=(stamp.st_atime_ns,stamp.st_mtime_ns))
            assert scratch.stat().st_mtime_ns==stamp.st_mtime_ns and scratch.stat().st_size==stamp.st_size
        else:
            scratch.write_text(json.dumps(index,separators=(',',':')),encoding='utf-8')
        digest = shared.sha(scratch)
        with patch.object(pre.v,'load',loader):
            carrier = pre.Carrier(shared.CARRIER,shared.RECEIPT)
        assert pins[-1] == digest
        values = {}
        for mode in ('scan','indexed'):
            if mode == 'indexed':
                carrier.native_owners = NativeOwners(carrier.index)
            values[mode] = {}
            for name,(body,pairs) in captured.items():
                try:
                    proof = carrier.prove(body,pairs)
                except (AssertionError,KeyError,ValueError) as exc:
                    value = str(exc)
                else:
                    value = sha256(json.dumps(proof,sort_keys=True,separators=(',',':')).encode()).hexdigest()
                wanted = expected[name]
                if name == target and error:
                    wanted = error
                elif competitor and int(other) != body['va'] and any(
                        c['start'] < body['va']+body['size'] and c['end'] > body['va'] for c in competitor):
                    wanted = 'Overlapping native owner'
                assert value == wanted, (label,mode,name,value,wanted)
                values[mode][name] = value
        outputs[label] = dict(sha256=digest, results=values)
    assert len(set(pins)) == len(variations)-1
    return dict(target=target,sibling=sibling,snapshot_replacement=True,shorter_same_size_and_mtime=True,
                cases=outputs)


def open_counts():
    from recovery_pe_index import load_indexed_pe
    counts = {}
    for mode in ('before','after'):
        reader = pre.v.load('_owner_read_control',Path(pre.v.s.base.p.__file__))
        reader.load_pe = load_indexed_pe
        manifest = reader.ROOT/'recovered/project.json'
        full = reader.read
        reader.read = lambda path: None if path==manifest else full(path)
        if mode == 'after':
            reader.ROOT = NativeInputRoot(reader.ROOT)
        opens = []
        real = Path.open
        def track(path,*args,**kwargs):
            if path == INDEX:
                opens.append(args[0] if args else kwargs.get('mode','r'))
            return real(path,*args,**kwargs)
        with patch.object(Path,'open',track):
            _,data,_,pins = reader.inputs()
        if mode == 'before':
            original, original_pins = data, pins
        else:
            assert pins == original_pins and data == original
        counts[mode] = opens
    assert counts == {'before':['r','rb'],'after':['rb']}, counts
    return counts


def queue_plan_profile(expected):
    from recovery import main
    from recovery_family_evidence import FamilyEvidence
    # Time the original providers within the initial plan only. discover() is a generator.
    elapsed, calls = Counter(), Counter()
    def instrument(obj,name,stack):
        original = getattr(obj,name)
        def timed(*args,**kwargs):
            start = perf_counter()
            try:
                result = original(*args,**kwargs)
                return list(result) if name=='discover' else result
            finally:
                elapsed[name] += perf_counter()-start
                calls[name] += 1
        stack.enter_context(patch.object(obj,name,timed))
    output = StringIO()
    with ExitStack() as stack, redirect_stdout(output):
        for name in ('boundary_evidence','extra','additional','enum_table','opportunities'):
            instrument(pre,name,stack)
        instrument(FamilyEvidence,'discover',stack)
        assert main(shared.command([])) == 2
    report = json.loads(output.getvalue())
    assert {a['symbol']:a['proof_sha256'] for a in report['queue']['attempts']} == expected
    return dict(initial_plan=report['timings']['initial_plan'],seconds=elapsed,calls=calls)


if __name__ == '__main__':
    rows, expected = references()
    targets = [r for r in rows if r['symbol'] in expected]
    results = dict(profile=time_parts(targets), boundaries=boundaries(shared.read(INDEX),targets),
                   opens=open_counts())
    with TemporaryDirectory(dir=ROOT/'.local') as directory:
        results['changes'] = mutation_controls(Path(directory),expected)
    results['queue_plan_profile'] = queue_plan_profile(expected)
    (HERE/'controls.json').write_text(json.dumps(results,indent=2)+'\n',encoding='utf-8')
