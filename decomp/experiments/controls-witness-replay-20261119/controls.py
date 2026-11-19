"""Check decoded inputs, every Controls binding and the ordinary queue's failure isolation."""
from collections import defaultdict
from contextlib import ExitStack, redirect_stdout
import hashlib
import io
import json
import os
from pathlib import Path
from statistics import median
import subprocess
import sys
from tempfile import TemporaryDirectory
from time import perf_counter
from unittest.mock import patch

from measure import HERE, bench
import recovery_prebind as pre
from recovery_pe_index import load_indexed_pe

shared = bench.shared
original = pre.frozen_controls_extra
metadata = pre.v.D/'reference/delphi_metadata.json'


def digest(value):
    return hashlib.sha256(json.dumps(value,sort_keys=True,separators=(',',':')).encode()).hexdigest()


def without_times(value):
    if isinstance(value,dict):
        return {k:without_times(v) for k,v in value.items() if k not in ('timings','seconds')}
    if isinstance(value,list):
        return [without_times(v) for v in value]
    return value


def cli_equivalence(tmp):
    before = tmp/'baseline.py'
    before.write_bytes(subprocess.check_output(['git','show',bench.BASE+':tools/recovery_prebind.py'],cwd=bench.ROOT))
    checks = {}
    for name,ranks in bench.SCENARIOS.items():
        reports = []
        for module in (before, bench.ROOT/'tools/recovery_prebind.py'):
            cmd = [sys.executable,str(bench.prep['HERE']/'measure.py'),'worker',str(module),
                   'time',str(tmp/'clock'),*shared.command(ranks)]
            proc = subprocess.run(cmd,capture_output=True,cwd=bench.ROOT)
            assert proc.returncode==(0 if ranks else 2),proc.stderr
            reports.append(without_times(json.loads(proc.stdout)))
        left,right = reports
        assert left==right
        checks[name] = dict(plan_sha256=digest(left), bindings=len(left['bindings']),
                            witnessed=sum(b['basis'] is not None for b in left['bindings']),
                            verdicts=len(left['verdicts']), gaps=left['unresolved_providers'])
    return checks


def check_group(check,rank,bodies,images,mapped,idr,index):
    try:
        rows = check(dict(rank=rank,bodies=bodies),images,mapped,idr,index)
    except (AssertionError,KeyError,ValueError) as exc:
        return {'error':str(exc)}
    return {'bindings': {str(k):v for k,v in sorted(rows.items())}}


def timed_groups(carrier,bodies,optimized):
    # Count actual parser invocations below the one-entry cache. Read, decode and image
    # byte timers are disjoint; residual includes the searches and remaining checks.
    recent = [None,None]
    current = {}
    read_bytes,loads,image_bytes = Path.read_bytes,json.loads,pre.v.image_bytes
    def read(path):
        start = perf_counter()
        data = read_bytes(path)
        if path.suffix=='.json':
            row = current[str(path.relative_to(bench.ROOT).as_posix())]
            row['read_seconds'] += perf_counter()-start
            row['reads'] += 1
            recent[:] = data,row
        return data
    def decode(data,*args,**kwargs):
        start = perf_counter()
        result = loads(data,*args,**kwargs)
        if data is recent[0]:
            recent[1]['decode_seconds'] += perf_counter()-start
            recent[1]['decodes'] += 1
        return result
    byte_time = [0.,0]
    def image(*args):
        start = perf_counter()
        value = image_bytes(*args)
        byte_time[0] += perf_counter()-start
        byte_time[1] += 1
        return value
    reports = []
    with ExitStack() as scope:
        scope.enter_context(patch.object(Path,'read_bytes',read))
        scope.enter_context(patch.object(json,'loads',decode))
        scope.enter_context(patch.object(pre.v,'image_bytes',image))
        scope.enter_context(patch.object(pre.v.scene.p,'image_bytes',image))
        check = pre.with_metadata_snapshot(original) if optimized else original
        for rank in (2,18):
            current = defaultdict(lambda: dict(reads=0,decodes=0,read_seconds=0.,decode_seconds=0.))
            byte_time[:] = 0.,0
            start = perf_counter()
            result = check_group(check,rank,bodies,carrier.images,carrier.mapped,carrier.idr,carrier.index)
            wall = perf_counter()-start
            assert 'bindings' in result
            reports.append(dict(rank=rank,seconds=wall,files=dict(current),image_seconds=byte_time[0],
                                image_reads=byte_time[1],bindings=len(result['bindings']),sha256=digest(result)))
    return reports


def profile(carrier,bodies):
    samples = {'before':[],'after':[]}
    for rep in range(5):
        for mode in (list(samples) if rep%2==0 else reversed(samples)):
            # The previous group in production can warm the historical ABI declaration map.
            pre.v.HISTORICAL.clear()
            samples[mode].append(timed_groups(carrier,bodies,mode=='after'))
    summary = {}
    key = metadata.relative_to(bench.ROOT).as_posix()
    for mode,groups in samples.items():
        summary[mode] = []
        for i in range(2):
            rows = [g[i] for g in groups]
            assert len({r['sha256'] for r in rows})==1
            summary[mode].append(dict(rank=rows[0]['rank'],bindings=rows[0]['bindings'],
                seconds=median(r['seconds'] for r in rows),metadata_reads=rows[0]['files'][key]['reads'],
                metadata_decodes=rows[0]['files'][key]['decodes'],
                file_read=median(sum(f['read_seconds'] for f in r['files'].values()) for r in rows),
                json_decode=median(sum(f['decode_seconds'] for f in r['files'].values()) for r in rows),
                metadata_decode=median(r['files'][key]['decode_seconds'] for r in rows),
                image_seconds=median(r['image_seconds'] for r in rows)))
    for i,expected in enumerate((1,0)):
        assert summary['before'][i]['metadata_decodes']==8 and summary['after'][i]['metadata_decodes']==expected
        assert samples['before'][0][i]['sha256']==samples['after'][0][i]['sha256']
    return dict(summary=summary,samples=samples)


def mutation_matrix(tmp,c,bodies):
    inputs = c.images,c.mapped,c.idr,c.index
    wanted = {(b['compiled'],b['native']) for row in bodies for b in row['bindings']}
    boundaries = c.frozen['native_boundaries']
    cell = next(r for r in boundaries if r.get('kind')=='native_class_reference_cell'
                and (r['compiled_cell'],r['native_cell']) in wanted)
    class_va = pre.v.scene.pointer(c.images[1],cell['native_cell'])
    raw = metadata.read_bytes()
    meta = json.loads(raw)
    cls, = [r for r in meta['classes'] if r['vmt']==class_va]
    sha = meta['input_sha256'].encode()
    altered = bytes([ord('1') if sha[0]==ord('0') else ord('0')])+sha[1:]
    wrong_image = tmp/'metadata-image.json'
    wrong_image.write_bytes(raw.replace(sha,altered))
    stamp = metadata.stat()
    os.utime(wrong_image,ns=(stamp.st_atime_ns,stamp.st_mtime_ns))
    assert wrong_image.stat().st_size==stamp.st_size and wrong_image.stat().st_mtime_ns==stamp.st_mtime_ns
    duplicate = tmp/'metadata-duplicate.json'
    meta['classes'].append(cls)
    duplicate.write_text(json.dumps(meta))
    proof = next(r for r in boundaries if r.get('kind')=='frozen_proven_source_boundary' and
                 any((ca,r['va']) in wanted for ca in c.mapped.get((1,r['symbol'].casefold()),())))
    source = pre.v.ROOT/proof['file']
    value = json.loads(source.read_bytes())
    for row in value['functions']:
        if row.get('symbol')==proof['symbol'] and row['va']==proof['va']:
            row['native_sha256']='0'*64
    bad_proof = tmp/'changed-proof.json'
    bad_proof.write_text(json.dumps(value))
    pascal = pre.v.D/'recovered'/pre.v.UNIT/'Controls.pas'
    text = pascal.read_bytes()
    assert b'DragObject := ADragObject;' in text
    changed_source = tmp/'Controls.pas'
    changed_source.write_bytes(text.replace(b'DragObject := ADragObject;',b'DragObject := nil;'))

    mapped = c.mapped.copy()
    key = 2,'controls.dragobject'
    address, = mapped[key]
    mapped[key] = {address+4}
    drag, = c.mapped[1,'controls.draginit']
    dll,native = c.images
    data = bytearray(dll.__data__)
    offset = dll.get_offset_from_rva(drag+0xe-dll.OPTIONAL_HEADER.ImageBase)
    data[offset] ^= 4  # Displace the first DragObject store while keeping its opcode and HIGHLOW site.
    moved = load_indexed_pe(bytes(data)),native
    imm, = c.idr['controls.initimm32']
    index = dict(c.index, ranges=c.index['ranges'].copy())
    del index['ranges'][str(imm)]
    cases = [
        ('intact',inputs,{},None,None),
        ('MAP address',(c.images,mapped,c.idr,c.index),{},'MAP differs for DragObject',None),
        ('stored operand',(moved,c.mapped,c.idr,c.index),{},'DragObject receiver differs',None),
        ('absent owner',(c.images,c.mapped,c.idr,index),{},None,'Unknown witness extent'),
        ('Pascal witness',inputs,{pascal:changed_source},'Drag source differs',None),
        ('source proof',inputs,{source:bad_proof},'No matching frozen body','No matching frozen body'),
        ('metadata image hash',inputs,{metadata:wrong_image},'Native metadata changed','Native metadata changed'),
        ('duplicate VMT owner',inputs,{metadata:duplicate},'Class cell differs','Class cell differs'),
        ('restored',inputs,{},None,None)]
    full = {}
    read,read_text = Path.read_bytes,Path.read_text
    for mode in ('before','after'):
        # Reuse the warmed decoder even across mutations, a stronger invalidation test than separate CLI calls.
        check = pre.with_metadata_snapshot(original) if mode=='after' else original
        full[mode] = {}
        for label,args,overrides,err2,err18 in cases:
            def redirected_text(path,*args,**kwargs):
                return read_text(overrides.get(path,path),*args,**kwargs)
            with patch.object(Path,'read_bytes',lambda path:read(overrides.get(path,path))),patch.object(Path,'read_text',redirected_text):
                results = [check_group(check,rank,bodies,*args) for rank in (2,18)]
            for i,(result,error) in enumerate(zip(results,(err2,err18))):
                assert result.get('error')==error,(label,mode,i,result.get('error'),error)
                if not error and label!='intact':
                    assert result==full[mode]['intact'][i]
            full[mode][label] = results
    assert full['before']==full['after']
    return dict(intact=full['after']['intact'],cases={label:[
        {'error':r['error']} if 'error' in r else {'bindings':len(r['bindings']),'sha256':digest(r)}
        for r in results] for label,results in full['after'].items()},
        source_proof=proof['file'],source_symbol=proof['symbol'],class_name=cls['name'])


def failed_group_queue():
    from recovery import main
    expected = bench.references()[1]
    plan = pre.Carrier.plan
    def wrong_owner(c,*args):
        key = 2,'controls.dragobject'
        addr, = c.mapped[key]
        c.mapped[key] = {addr+4}
        return plan(c,*args)
    results = []
    for factory in (lambda fn:fn,pre.with_metadata_snapshot):
        out = io.StringIO()
        with patch.object(pre,'with_metadata_snapshot',factory),patch.object(pre.Carrier,'plan',wrong_owner),redirect_stdout(out):
            assert main(shared.command([]))==2
        results.append(without_times(json.loads(out.getvalue())))
    assert results[0]==results[1]
    report = results[1]
    assert {'provider':'Controls group 2','error':'MAP differs for DragObject'} in report['unresolved_providers']
    assert not any(r['provider']=='Controls group 18' for r in report['unresolved_providers'])
    attempts = report['queue']['attempts']
    assert all(expected[r['symbol']]==r['proof_sha256'] for r in attempts)
    return dict(plan_sha256=digest(report),providers=report['unresolved_providers'],
                matches=len(attempts),waiting=len(report['queue']['remaining']),ineligible=len(report['ineligible']))


if __name__ == '__main__':
    carrier = pre.Carrier(shared.CARRIER,shared.RECEIPT)
    bodies = pre.bodies_of(shared.read(shared.ARCHIVE)['families'])
    with TemporaryDirectory(dir=bench.ROOT/'.local') as directory:
        tmp = Path(directory)
        results = dict(cli=cli_equivalence(tmp),profile=profile(carrier,bodies),
                       changes=mutation_matrix(tmp,carrier,bodies),failed_group_queue=failed_group_queue())
    (HERE/'controls.json').write_text(json.dumps(results,indent=2)+'\n',encoding='utf-8')
