"""Compare full and projected Pascal inputs using the ordinary last-dependency CLI."""
import importlib.util
from contextlib import redirect_stdout
import io
import json
import os
from pathlib import Path
from statistics import median
import subprocess
import shutil
import sys
from tempfile import TemporaryDirectory
from time import perf_counter
from unittest.mock import patch

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('prep',HERE.parent/'carrier-preparation-20261119/measure.py')
prep = importlib.util.module_from_spec(spec)
spec.loader.exec_module(prep)
shared = prep.shared
import project_manifest as manifest
import recovery_manifest_view as projection
from recovery_prebind import v

BASE = '118a7adf'
PROJECT = v.D/'recovered'


def profile():
    path = PROJECT/manifest.LEGACY
    rows = []
    for rep in range(7):
        start = perf_counter()
        raw = path.read_bytes()
        read = perf_counter()
        digest = manifest.sha(raw)
        hashed = perf_counter()
        text = raw.decode('utf-8')
        decoded = perf_counter()
        value = json.loads(text)
        parsed = perf_counter()
        # The historical reader opened the file a second time to compute its independent SHA256.
        rows.append(dict(read=read-start,sha256=hashed-read,decode=decoded-hashed,parse=parsed-decoded))
        del raw,text,value
    parts, expanded = manifest.pascal_parts(PROJECT)
    full = json.loads(path.read_bytes())
    used = []
    class Traced(dict):
        def __getitem__(self,key):
            used.append(key)
            return super().__getitem__(key)
    settings = v.settings(Traced(full))
    assert used==['pascal'] and full['pascal']==parts and v.settings({'pascal':parts})==settings
    assert manifest.sha(manifest.canonical(full))==expanded
    return dict(samples=rows,bytes=path.stat().st_size,digest=digest,top_level=used,
                pascal_fields=sorted(parts),settings_sha256=manifest.sha(manifest.canonical(settings)))


def worker(path, cache, clock, args):
    # Only the experiment's cache location changes. The same CLI, proofs and report are used.
    original = projection.for_carrier
    def isolated(project, digest, ignored):
        return original(project,digest,cache)
    with patch.object(projection,'for_carrier',isolated):
        prep.worker(path,'time',[str(clock),*args])


def sample(path, mode, cache, expected, ranks, rep, tmp):
    clock = tmp/'clock.json'
    start = perf_counter()
    proc = subprocess.run([sys.executable,str(HERE/'measure.py'),'worker',str(path),str(cache),
                           str(clock),*shared.command(ranks)],cwd=prep.ROOT,capture_output=True,check=True)
    end = perf_counter()
    result = json.loads(proc.stdout)
    times = shared.read(clock)
    trials = result['queue']['attempts']
    wanted = {r['symbol']:r['proof'] for r in expected if r['rank'] in ranks}
    assert len(times)==len(trials)==len(wanted)
    assert {r['symbol']:r['proof_sha256'] for r in trials}==wanted
    actual = result.get('manifest_mode','full_reference')
    assert actual==mode,(actual,mode)
    size = sum(r['size'] for r in expected if r['rank'] in ranks)
    return dict(round=rep, families=len(ranks), mode=mode, attempts=len(trials), bytes=size,
                wall=end-start, first=min(times)-start, last=max(times)-start,
                preparation=sum(result['timings']['carrier'].values()), bytes_hour=size*3600/(end-start))


def real_controls():
    import recovery
    import recovery_prebind as pre
    expected = {r['symbol']:r['proof'] for r in prep.inputs() if r['rank']==26}
    with TemporaryDirectory(dir=prep.ROOT/'.local') as directory:
        tmp=Path(directory)
        project=tmp/'recovered'
        # The frozen native reader runs against these copies. Compiler, carrier and ledger stay real.
        for name in ('game/cossacks.exe','reference/native_ranges.json','reference/library_matches.json',
                     'recovered/project.json','recovered/project-manifest.json',*(
                       'toolchain/c3/'+s+'.py' for s in ('address_link','graph_link','recovery_gate',
                                                       'delphi_abi','recovery_seh','seh_supplement'))):
            dest=tmp/name
            dest.parent.mkdir(parents=True,exist_ok=True)
            shutil.copyfile(v.D/name,dest)
        index=shared.read(project/manifest.INDEX)
        layer=shared.read(PROJECT/index['pascal']['path'])
        for ref in (index['pascal'],*(layer[k] for k in manifest.SHARED)):
            dest=project/ref['path']
            dest.parent.mkdir(parents=True,exist_ok=True)
            shutil.copyfile(PROJECT/ref['path'],dest)
        load=v.load
        def clone_reader(name,path):
            reader=load(name,path)
            if name=='_prebind_native_inputs':
                reader.ROOT=tmp
            return reader
        original=projection.for_carrier
        def use_cache(project,digest,ignored):
            return original(project,digest,tmp/'cache')
        def invoke():
            out=io.StringIO()
            with redirect_stdout(out):
                assert recovery.main(shared.command([26]))==0
            report=json.loads(out.getvalue())
            assert {r['symbol']:r['proof_sha256'] for r in report['queue']['attempts']}==expected
            return report['manifest_mode']
        with patch.object(pre.v,'load',clone_reader), patch.object(projection,'for_carrier',use_cache):
            assert invoke()=='verified_cold' and invoke()=='verified_hit'
            legacy=project/manifest.LEGACY
            raw=legacy.read_bytes()
            stamp=legacy.stat()
            def change(pos,byte):
                with legacy.open('r+b') as stream:
                    stream.seek(pos)
                    stream.write(byte)
                os.utime(legacy,ns=(stamp.st_atime_ns,stamp.st_mtime_ns))
            # Valid unrelated edit (one whitespace byte) followed by a semantic edit in the compiler hash.
            change(1,b' ')
            assert invoke()=='verified_cold'
            pos=raw.index(b'"claim": "')+len(b'"claim": "')
            change(pos,b'X' if raw[pos]!=88 else b'Y')
            edit=invoke()
            assert edit=='full_manifest_differs'
            offset=raw.index(b'"compiler_sha256": "',raw.index(b'"pascal": {'))+len(b'"compiler_sha256": "')
            change(offset,b'0' if raw[offset]!=48 else b'1')
            try:
                invoke()
            except ValueError as exc:
                compiler=str(exc)
                assert 'Compiler/library input changed' in compiler
            else:
                raise AssertionError('Changed compiler hash accepted')
            legacy.write_bytes(raw)
            part=project/layer['libraries']['path']
            part.write_bytes(part.read_bytes()+b' ')
            try:
                invoke()
            except ValueError as exc:
                substituted=str(exc)
                assert 'part hash mismatch' in substituted
            else:
                raise AssertionError('Substituted library list accepted')
    return dict(unchanged='verified_hit',reformatted='verified_cold',local_edit=edit,
                compiler_refused=compiler.split(':')[0],part_refused=substituted.split(':')[0])


def remaining_costs():
    import recovery_prebind as pre
    rows=[]
    for _ in range(3):
        costs={}
        def timed(name,fn):
            def measure(*args,**kwargs):
                start=perf_counter()
                result=fn(*args,**kwargs)
                costs[name]=perf_counter()-start
                return result
            return measure
        load=v.load
        def observe(name,path):
            reader=load(name,path)
            if name=='_prebind_native_inputs':
                reader.read=timed('native_index_read_and_parse',reader.read)
            return reader
        with patch.object(v,'load',observe), patch.object(v,'settings',timed('settings',v.settings)), \
             patch.object(pre,'compilation_context',timed('compiler_context',pre.compilation_context)):
            carrier=pre.Carrier(shared.CARRIER,shared.RECEIPT)
        assert carrier.manifest_mode=='verified_hit'
        rows.append(costs)
    return rows


def run():
    timing = profile()
    expected = prep.inputs()
    samples = []
    with TemporaryDirectory(dir=prep.ROOT/'.local') as directory:
        tmp = Path(directory)
        reference = tmp/'before.py'
        reference.write_bytes(subprocess.check_output(['git','show',BASE+':tools/recovery_prebind.py'],cwd=prep.ROOT))
        current = prep.TOOLS/'recovery_prebind.py'
        paths = {'full_reference':reference, 'verified_hit':current}
        for ranks in ((26,),shared.RANKS):
            samples.append(sample(current,'verified_cold',tmp/str(len(ranks)),expected,ranks,0,tmp))
        for rep in range(7):
            for ranks in ((26,),shared.RANKS) if rep%2==0 else (shared.RANKS,(26,)):
                order = list(paths) if rep%2==0 else list(reversed(paths))
                for mode in order:
                    samples.append(sample(paths[mode],mode,tmp/str(len(ranks)),expected,ranks,rep+1,tmp))
            print('round',rep+1,flush=True)
    summary = []
    for n in (1,2):
        for mode in ('full_reference','verified_cold','verified_hit'):
            rows = [r for r in samples if r['families']==n and r['mode']==mode]
            summary.append(dict(families=n,mode=mode,**{k:median(r[k] for r in rows) for k in
                                   ('attempts','bytes','wall','first','last','preparation','bytes_hour')}))
    return dict(reference=BASE,receipt=shared.RECEIPT,profile=timing,samples=samples,summary=summary,
                full_queue=prep.full_queue(),real_controls=real_controls(),remaining=remaining_costs())


if __name__=='__main__':
    if sys.argv[1:2]==['worker']:
        worker(Path(sys.argv[2]),Path(sys.argv[3]),Path(sys.argv[4]),sys.argv[5:])
    else:
        (HERE/'results.json').write_text(json.dumps(run(),indent=2)+'\n',encoding='utf-8')
