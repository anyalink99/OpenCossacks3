"""Fresh compiler data, poisoned originals, full builds and unchanged scalar CPU fixture."""
import argparse
import copy
import importlib.util
import json
import os
import tempfile
from pathlib import Path
import build


def load(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    module=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def rejected(action,message):
    try:action()
    except (ValueError,RuntimeError) as error:
        build.require(message in str(error),'Wrong refusal: '+str(error))
        return
    raise AssertionError('Missing refusal: '+message)


def run():
    frozen=json.loads((build.HERE/'inputs-sha256.json').read_bytes())
    for name,digest in frozen.items():
        build.require(build.sha((build.ROOT/name).read_bytes())==digest,'Frozen input changed: '+name)
    parent=Path(os.environ.get('C3_SCROLL_DATA_STORAGE',tempfile.gettempdir()))
    parent.mkdir(exist_ok=True,parents=True)
    work=Path(tempfile.mkdtemp(prefix='c3g-',dir=parent))
    source=work/'s'
    build.prior.clone(build.ROOT/'decomp/recovered',source)
    opaque=source/'opaque.bin'
    original=opaque.read_bytes()
    for poison in (b'\xa5'*4,b'\xff'*4,b'\x12\x34\x56\x78'):
        raw=bytearray(original)
        raw[build.OFFSET:build.OFFSET+4]=poison
        ep=build.prior.EXPECTED['file_offset']
        raw[ep:ep+4]=poison
        opaque.write_bytes(raw)
        build.masked_input(source)
    raw[build.OFFSET+4]^=1
    opaque.write_bytes(raw)
    rejected(lambda:build.masked_input(source),'outside the two source-owned slots')
    raw[build.OFFSET+4]^=1
    opaque.write_bytes(raw)
    asm=source/'asm/00_005a1012.asm'
    asm_before=asm.read_bytes()
    asm.write_bytes(asm_before+b'\n; unexpected\n')
    rejected(lambda:build.masked_input(source),'ASM owner changed')
    asm.write_bytes(asm_before)
    unit=source/build.UNIT/'ScrollBounds.pas'
    before=unit.read_bytes()
    build.require(before.count(b'ScrollComparisonZero:Single=0.0;')==1,'Edit anchor changed')
    unit.write_bytes(before.replace(b'ScrollComparisonZero:Single=0.0;',b'ScrollComparisonZero:Double=0.0;'))
    rejected(lambda:build.compile_zero(source,True),'Incompatible types')
    unit.write_bytes(before.replace(b'ScrollComparisonZero:Single=0.0;',b'ScrollComparisonZero:Single=0.25;'))
    rejected(lambda:build.compile_zero(source),'Scroll data source changed')
    rejected(lambda:build.compile_zero(source,True),'must remain positive Single zero')
    unit.write_bytes(before)
    probe=source/build.UNIT/'ScrollBoundsProbe.dpr'
    probe_before=probe.read_bytes()
    probe.write_bytes(probe_before+b'\n')
    rejected(lambda:build.compile_zero(source,True),'Scroll data source changed')
    probe.write_bytes(probe_before)
    print('scroll-data: compiler contract and 6 negative checks passed',flush=True)
    baseline=build.build(source,work/'b')
    build.require(baseline['whole_file_byte_exact'],'Full baseline differs')
    build.require(opaque.read_bytes()==raw,'Builder modified input project')
    print('scroll-data: poisoned-input full baseline exact',flush=True)
    code=source/'pascal-gui-scroll-position/ScrollPosition.pas'
    code_before=code.read_bytes()
    build.require(code_before.count(b'if Horizontal then begin')==2,'Axis edit anchors changed')
    code.write_bytes(code_before.replace(b'if Horizontal then begin',b'if not Horizontal then begin'))
    edited=build.build(source,work/'e',True)
    code.write_bytes(code_before)
    a,b=work/'b/build/cossacks.exe',work/'e/build/cossacks.exe'
    aa,bb=a.read_bytes(),b.read_bytes()
    pe=build.prior.pefile.PE(data=aa)
    changes=[i for i,(x,y) in enumerate(zip(aa,bb)) if x!=y]
    vas=[pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(i) for i in changes]
    build.require(len(aa)==len(bb) and vas==[0x5A8C1E,0x5A8C7C]
                  and all((aa[i],bb[i])==(0x74,0x75) for i in changes),'Axis edit escaped proved code')
    prior_dir=build.ROOT/'decomp/experiments/gui-scroll-position'
    # Load the accepted fixture under its own original build module. This is
    # reuse of its independent IEEE cases and CPU checks, not a modified oracle.
    import sys
    saved=sys.modules['build']
    oldbuild=load('_scroll_data_prior_build',prior_dir/'build.py')
    sys.modules['build']=oldbuild
    try:fixture=load('_scroll_data_prior_fixture',prior_dir/'fixture.py')
    finally:sys.modules['build']=saved
    manifest=json.loads((source/'project.json').read_bytes())
    cfg=copy.deepcopy(next(s for s in manifest['pascal_layers'] if s['source_directory']=='pascal-gui-scroll-position'))
    cpu=fixture.run(work/'b',cfg,[(a,'0'),(b,'1')])
    report=dict(schema=1,module='gui-scroll-data',functions=[],source_coverage_credit=0,
        baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],
        source_data=baseline['source_data'],changed_axis_vas=vas,poison_patterns_checked=3,
        negative_checks=6,mapped_CPU=cpu,
        scope='Compiler-generated four-byte readonly comparison zero before ASM/replay; old EPSILON2 source route retained. Fixed native address and mixed image remain. Real input/rendering is a separate runtime obligation.')
    build.write_json(work/'report.json',report)
    print('scroll-data: full EXE edit and both owned CPU fixtures passed; evidence '+str(work),flush=True)
    return report,work


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--draft',action='store_true')
    args=parser.parse_args()
    report,work=run()
    frozen=build.HERE/'proof.json'
    if args.draft:
        build.write_json(build.ROOT/'.local/gui-scroll-followup/draft-proof.json',report)
        build.write_json(build.ROOT/'.local/gui-scroll-followup/archive.json',dict(path=str(work)))
    else:build.require(json.loads(frozen.read_bytes())==report,'Fresh proof differs')


if __name__=='__main__':main()
