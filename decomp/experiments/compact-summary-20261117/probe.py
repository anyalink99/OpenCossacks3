"""One fresh two-body JPEG probe with unchanged historical proof helpers.

No source installation is performed. A passing body still needs reviewed ABI,
ownership/integration and the applicable checkpoint before acceptance.
"""
import argparse
import importlib.util
import json
from pathlib import Path
import shutil
import sys
import time

ROOT=Path(__file__).resolve().parents[3]
EXP=Path(__file__).resolve().parent
LOCAL=ROOT/'.local/compact-summary-20261117'
OUT=LOCAL/'batch'
sys.path.insert(0,str(ROOT/'tools'))
import recovery_attempt as capture

spec=importlib.util.spec_from_file_location('jpeg_probe_base',ROOT/'decomp/experiments/fast-script-98aa/verify.py')
j=importlib.util.module_from_spec(spec);spec.loader.exec_module(j)
TARGETS=[(0x4D40D8,'jpeg.TJPEGImage.ReadData'),(0x4D4010,'jpeg.TJPEGImage.GetWidth')]


def rel(p):return p.relative_to(ROOT).as_posix()
def save(p,value):p.write_bytes(j.encoded(value))


def prepare():
    OUT.mkdir(parents=True,exist_ok=False)
    native,index,manifest,pins=j.base.p.inputs()
    cfg=j.stock.settings(manifest)
    inputs=set('decomp/'+p for p in j.input_hashes())
    inputs.update(['decomp/game/cossacks.exe','decomp/reference/native_ranges.json',
                   'decomp/reference/native_index_v2.json','recovery/accepted.json',
                   rel(Path(__file__)), 'tools/recovery_attempt.py'])
    # Record the effective compiler/profile and all configured library/support files.
    inputs.add(rel(Path(cfg['compiler'])))
    for group in ('libraries','compiler_support'):
        inputs.update(rel(Path(row['path'])) for row in cfg.get(group,[]))
    source_dir=OUT/j.UNIT
    outputs=[dict(role='report',path=rel(OUT/'failures.json')),
             dict(role='probe_result',path=rel(OUT/'result.json')),
             dict(role='compiled_image',path=rel(source_dir/'build'/f'{j.PROBE}.dll')),
             dict(role='map',path=rel(source_dir/'build'/f'{j.PROBE}.map')),
             dict(role='compiler_log',path=rel(source_dir/'build/compiler.log'))]
    save(LOCAL/('capture-'+OUT.name+'.json'),dict(schema=1,inputs=[dict(role='native_image' if p=='decomp/game/cossacks.exe' else 'declared_input',path=p) for p in sorted(inputs)],outputs=outputs))
    save(OUT/'plan.json',dict(targets=TARGETS,source=rel(j.SOURCE),compiler_profile=j.base.carrier_compile.PROFILE,
                            selected_source_sha256=j.source_hashes(),expected_native_sizes=[39,43],
                            original_image_dependencies='Retained; no source-data or codec independence claimed.'))
    print('Prepared two-body probe and declared artifact capture.')


def run():
    if sys.flags.optimize:raise RuntimeError('Assertions required')
    began=time.perf_counter()
    native,index,manifest,pins=j.base.p.inputs()
    cfg=j.stock.settings(manifest)
    cfg.update(source_directory=j.UNIT,entry_point=j.PROBE+'.dpr',output_image=j.PROBE+'.dll')
    shutil.copytree(j.SOURCE,OUT/j.UNIT,ignore=shutil.ignore_patterns('build'))
    compile_start=time.perf_counter()
    carrier=j.base.carrier_compile.compile_carrier(OUT,cfg)
    compile_seconds=time.perf_counter()-compile_start
    map_text=(OUT/j.UNIT/'build'/f'{j.PROBE}.map').read_text()
    entries=j.base.b.b.b.map_entries(map_text,carrier)
    names={row['symbol']:row['address'] for row in entries}
    bounds=j.code_symbols(map_text,carrier,'jpeg',allow_methods=True)
    bindings,evidence=j.bindings_for_carrier(carrier,native,names)
    spans,data_evidence=j.retained_jpeg_values(carrier,native,names,bindings)
    evidence.extend(data_evidence)
    pins={k:v for k,v in pins.items() if k!='manifest_sha256'}
    results=[];first_error=None
    save(OUT/'failures.json',dict(pins=pins,deferred=[]))
    for va,symbol in TARGETS:
        at=names[symbol];code=raw=graph=native_graph=None
        start=time.perf_counter()
        try:
            chunks=index['ranges'][str(va)]['chunks']
            # Same indexed-body fallback as fast-script-98aa/verify.py: the
            # specialized SEH upper resolver does not apply to every plain body.
            try:upper=j.prior.native_bounds.upper(native,va,index,j.HANDLER)
            except ValueError:upper=max(chunk['end'] for chunk in chunks)
            code,graph=j.prior.managed.bounded(carrier,at,bounds[at]['upper_bound'],names['System.@HandleFinally'])
            raw,native_graph=j.prior.managed.bounded(native,va,upper,j.HANDLER)
            assert all(va<=r['start']<r['end']<=va+len(raw) for r in chunks)
            patches=j.prove_body(code,at,carrier,raw,va,native,bindings,spans=spans,finally_handlers=(j.HANDLER,))
            row=dict(va=va,symbol=symbol,compiled_va=at,size=len(raw),code=code.hex(),native=raw.hex(),
                     compiled_sha256=j.sha(code),native_sha256=j.sha(raw),graph=graph,native_graph=native_graph,
                     patches=patches,instruction_sizes=[i.size for i in j.decode(code,at)],
                     compiled_finally_handlers=[names['System.@HandleFinally']])
            assert j.replay_link(code,at,carrier,va,j.proof(row))==raw
            row.update(outcome='match_pending_review',seconds=time.perf_counter()-start)
        except (ValueError,AssertionError) as error:
            capture.record_failure(OUT/'failures.json',va=va,symbol=symbol,error=error,pins=pins,
                compiled_va=at,code=code,native=raw,graph=graph,native_graph=native_graph)
            row=dict(va=va,symbol=symbol,outcome='deferred',reason=str(error),seconds=time.perf_counter()-start)
            if first_error is None:first_error=error
        results.append(row)
        print(json.dumps({k:v for k,v in row.items() if k in ('va','symbol','outcome','reason','seconds')}),flush=True)
    save(OUT/'result.json',dict(pins=pins,source_credit=0,installed_unique_bytes=0,functions=results,
        compiler_seconds=compile_seconds,producer_seconds=time.perf_counter()-began,
        native_boundaries=evidence,source_hashes=j.source_hashes(),
        source_edit='pending',runtime='pending',integration='not performed'))
    if first_error is not None:raise first_error


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('action',choices=['prepare','run'])
    ap.add_argument('--round',choices=['batch','batch02'],default='batch');args=ap.parse_args()
    OUT=LOCAL/args.round
    prepare() if args.action=='prepare' else run()
