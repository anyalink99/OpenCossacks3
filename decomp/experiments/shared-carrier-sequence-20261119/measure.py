"""Measure separate and grouped ordinary VCL CLI calls against frozen archive proofs."""
from collections import Counter
import hashlib
import json
import os
from pathlib import Path
import runpy
import shutil
from statistics import median
import subprocess
import sys
from tempfile import TemporaryDirectory
from time import perf_counter

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
ARCHIVE = HERE.parent / 'heldout-carriers-20261119/prediction.json'
CARRIER = ROOT / '.local/paired19/12'
RECEIPT = '853241ed969c3040c5854b113708e3845cd7fd8947a9445a19860055cf9d5458'
PRODUCT = Path('pascal-vcl-142/build/VCLProbe142')
RANKS = (26, 39)
MODES = {'single': [(26,)], 'separate': [(26,), (39,)], 'grouped': [RANKS]}


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def worker(output, trace, args):
    # The clock is shared across Windows processes. Record completion after the real strict proof returns.
    sys.path.insert(0, str(ROOT/'tools'))
    import recovery_prebind as prebind
    from unittest.mock import patch
    proved = []
    opens = Counter()
    if trace:
        paths = {'exe': ROOT/'decomp/game/cossacks.exe', 'index': ROOT/'decomp/reference/native_ranges.json',
                 'dll': CARRIER/PRODUCT.with_suffix('.dll'), 'map': CARRIER/PRODUCT.with_suffix('.map')}
        names = {os.path.normcase(str(p)): key for key,p in paths.items()}
        def opened(event, args):
            if event == 'open' and isinstance(args[0],str):
                key = names.get(os.path.normcase(os.path.abspath(args[0])))
                if key:
                    opens[key] += 1
        sys.addaudithook(opened)
    original = prebind.Carrier.prove
    def record(carrier, body, pairs):
        result = original(carrier,body,pairs)
        proved.append((body['symbol'],perf_counter()))
        return result
    sys.argv = [str(ROOT/'tools/recovery.py'), *args]
    try:
        with patch.object(prebind.Carrier, 'prove', record):
            runpy.run_path(sys.argv[0],run_name='__main__')
    finally:
        output.write_text(json.dumps(dict(opens=opens,proved=proved)))


def command(ranks, forecast=ARCHIVE, carrier=CARRIER, receipt=RECEIPT):
    args = ['prepare-bindings','--last-dependency','--forecast',str(forecast),
            '--carrier',str(carrier),'--receipt',receipt]
    for rank in ranks:
        args.extend(['--rank',str(rank)])
    return args


def sequence(mode, tmp, proofs, trace=False):
    calls = []
    reached = []
    seen = set()
    opens = Counter()
    prep = 0
    started = perf_counter()
    for ranks in MODES[mode]:
        out = tmp/'clock.json'
        result = subprocess.run([sys.executable,__file__,'worker',str(out),str(int(trace)),*command(ranks)],
                                cwd=ROOT,capture_output=True,check=True)
        report = json.loads(result.stdout)
        clock = read(out)
        rows = report['queue']['attempts']
        expected = {n:r['proof'] for n,r in proofs.items() if r['rank'] in ranks}
        assert {r['symbol']:r['proof_sha256'] for r in rows} == expected
        assert len(rows) == len(expected) and {name for name,_ in clock['proved']} == expected.keys()
        assert set(report['verdicts'].values()) == {'full_pascal_exact'} and report['source_credit'] == 0
        seen.update(expected)
        reached.extend(t-started for _,t in clock['proved'])
        opens.update(clock['opens'])
        prep += sum(report['timings']['carrier'].values())
        calls.append(dict(ranks=ranks,timings=report['timings'],proofs=expected))
    elapsed = perf_counter()-started
    size = sum(proofs[n]['size'] for n in seen)
    return dict(mode=mode,calls=calls,opens=opens,carrier_seconds=prep,first=min(reached),last=max(reached),
                wall=elapsed,attempts=len(reached),size=size,bytes_hour=size*3600/elapsed)


def plain(args):
    result = subprocess.run([sys.executable,str(ROOT/'tools/recovery.py'),*args],cwd=ROOT,capture_output=True)
    return result.returncode,json.loads(result.stdout or result.stderr)


def controls(tmp):
    prev = HERE.parent/'last-dependency-20261119'
    proofs = read(prev/'queue-results.json')['proofs']
    families = []
    for family in read(ARCHIVE)['families']:
        bodies = [b for b in family['bodies'] if b['symbol'] in proofs]
        if bodies:
            families.append(dict(rank=family['rank'],bodies=bodies))
    symbol = 'Dialogs.TFindDialog.MessageHook'
    target, = [b for f in families for b in f['bodies'] if b['symbol']==symbol]
    operand, = [d for d in target['bindings'] if d['compiled']==0x4c48f0]
    operand['native'] += 4
    path = tmp/'changed.json'
    path.write_text(json.dumps(dict(families=families)))
    code,report = plain(command([f['rank'] for f in families],path))
    assert code==2 and report['queue']['remaining']=={symbol:[[operand['compiled'],operand['native']]]}
    hashes = {a['symbol']:a['proof_sha256'] for a in report['queue']['attempts']}
    assert hashes == {n:r['core'] for n,r in proofs.items() if n!=symbol}
    code,refused = plain(command(RANKS,receipt='0'*64))
    assert code==2 and refused['message']=='Producer receipt differs'

    # Keep the archived carrier untouched. The only adapted field in the test receipt is the copy's path.
    copied = tmp/'carrier'
    shutil.copytree(CARRIER,copied)
    assert sha(copied/'producer.json') == RECEIPT
    receipt = read(copied/'producer.json')
    receipt['context']['working_directory'] = str(copied/'pascal-vcl-142')
    (copied/'producer.json').write_text(json.dumps(receipt))
    args = command(RANKS,carrier=copied,receipt=sha(copied/'producer.json'))
    code,good = plain(args)
    assert code==0
    refs = read(HERE.parent/'linked-family-replay-20261119/diagnostics.json')['rows']
    assert {r['symbol']:r['proof_sha256'] for r in good['queue']['attempts']} == {
            r['symbol']:r['proof'] for r in refs if r['rank'] in RANKS}
    with (copied/PRODUCT.with_suffix('.map')).open('ab') as stream:
        stream.write(b'\r\n')
    code,bad = plain(args)
    assert code==2 and bad['message']=='Changed DLL/MAP/DCU'
    return dict(held=symbol,unchanged_siblings=len(hashes),wrong_receipt=refused['message'],
                clean_copy=len(good['queue']['attempts']),changed_map=bad['message'])


def run():
    proofs = {r['symbol']:r for r in read(HERE.parent/'linked-family-replay-20261119/diagnostics.json')['rows']
              if r['rank'] in RANKS}
    with TemporaryDirectory(dir=ROOT/'.local') as directory:
        tmp = Path(directory)
        traces = [sequence(mode,tmp,proofs,trace=True) for mode in MODES]
        for t in traces:
            print('opens',t['mode'],t['opens'],flush=True)
        samples = []
        modes = list(MODES)
        for rep in range(5):
            for mode in modes[rep%3:]+modes[:rep%3]:
                samples.append(sequence(mode,tmp,proofs))
            print('completed round',rep+1,flush=True)
        negatives = controls(tmp)
    summary = {}
    for mode in MODES:
        group = [s for s in samples if s['mode']==mode]
        summary[mode] = {k:median(s[k] for s in group) for k in
                         ('first','last','wall','attempts','size','bytes_hour','carrier_seconds')}
        summary[mode]['wall_range'] = [min(s['wall'] for s in group),max(s['wall'] for s in group)]
    return dict(forecast_sha256=sha(ARCHIVE),receipt=RECEIPT,summary=summary,traces=traces,
                samples=samples,controls=negatives)


def direct(result):
    """Measure the same sequences without importing the tracing worker in the CLI processes."""
    assert result['forecast_sha256']==sha(ARCHIVE) and result['receipt']==sha(CARRIER/'producer.json')
    expected = {r['symbol']:r for r in read(HERE.parent/'linked-family-replay-20261119/diagnostics.json')['rows']
                if r['rank'] in RANKS}
    samples = []
    modes = list(MODES)
    for rep in range(5):
        for mode in modes[rep%3:]+modes[:rep%3]:
            reports = []
            start = perf_counter()
            for ranks in MODES[mode]:
                proc = subprocess.run([sys.executable,str(ROOT/'tools/recovery.py'),*command(ranks)],
                                      cwd=ROOT,capture_output=True,check=True)
                reports.append(proc.stdout)
            elapsed = perf_counter()-start
            ranks = {r for call in MODES[mode] for r in call}
            rows = [a for raw in reports for a in json.loads(raw)['queue']['attempts']]
            wanted = {n:r['proof'] for n,r in expected.items() if r['rank'] in ranks}
            assert len(rows)==len(wanted) and {r['symbol']:r['proof_sha256'] for r in rows}==wanted
            size = sum(expected[n]['size'] for n in wanted)
            samples.append(dict(mode=mode,wall=elapsed,bytes_hour=size*3600/elapsed))
        print('direct CLI round',rep+1,flush=True)
    result['direct_samples'] = samples
    for mode in modes:
        group = [s for s in samples if s['mode']==mode]
        result['summary'][mode]['direct_wall'] = median(s['wall'] for s in group)
        result['summary'][mode]['direct_bytes_hour'] = median(s['bytes_hour'] for s in group)
        result['summary'][mode]['direct_range'] = [min(s['wall'] for s in group), max(s['wall'] for s in group)]
    return result


if __name__=='__main__':
    if sys.argv[1:2]==['worker']:
        worker(Path(sys.argv[2]),bool(int(sys.argv[3])),sys.argv[4:])
    else:
        path = HERE/'results.json'
        result = read(path) if sys.argv[1:]==['--direct'] else run()
        path.write_text(json.dumps(direct(result),indent=2)+'\n', encoding='utf-8')
