"""Recompile three Delphi tables and recover every selected byte after opaque input substitution."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from contextlib import redirect_stdout
from functools import partial
import importlib.util
import io
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = ROOT / 'decomp/recovered'
SYS = ROOT / 'decomp/toolchain/c3'
sys.path[:0] = [str(SYS),str(ROOT/'tools'),str(HERE.parent/'fixed-map-bindings-127')]

from address_link import image_bytes
from fixed_image import assemble
from mixed_data_image import build_project, opaque_reads
from project_manifest import encode
from recovery_opaque_audit import dependencies
from recovery_scan_inputs import Intervals


def local(name):
    spec = importlib.util.spec_from_file_location('_library_import_'+name, HERE/(name+'.py'))
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


layout = local('physical')
tables = local('resource_tables')
digest = layout.digest


def frozen_evidence(table, native):
    unit = table['unit']
    init_path = HERE.parent/'delphi-unit-import-tables-20261121/proof.json'
    final_path = HERE.parent/{
        'Menus':'delphi-unit-managed-storage-20261121',
        'IdComponent':'indy-status-array-finalization-20261124',
        'ExtCtrls':'delphi-extctrls-record-finalization-20261122',
    }[unit]/'proof.json'
    ledger = {r['va']:r for r in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']}
    combined_path = HERE.parent/'combined-main-20261122/proof.json'
    combined = {r['va']:r for r in json.loads(combined_path.read_bytes())['functions']}
    for role,path in [('initializer',init_path),('finalizer',final_path)]:
        va = table['native_'+role]
        row, = (r for r in json.loads(path.read_bytes())['functions'] if r['va']==va)
        compiled_va = table['compiled_'+role]
        if role=='initializer':
            assert table['compiled_init_sha256']==row['compiled_sha256']
        assert row['compiled_va']==compiled_va and digest(image_bytes(native,va,row['size']))==row['native_sha256']
        rel=path.relative_to(ROOT).as_posix()
        if rel not in ledger[va]['proof_sources']:
            assert combined_path.relative_to(ROOT).as_posix() in ledger[va]['proof_sources']
            assert rel in combined[va]['reports'] and combined[va]['native_sha256']==row['native_sha256']
    return {init_path,final_path,combined_path}


def test_chunk_build(home, manifest, old, new, sources, placements, baseline, opaque):
    (home/'asm').mkdir()
    mutated=bytearray(opaque)
    for start,size in placements:
        assert opaque[start:start+size] == baseline[start:start+size]
        mutated[start:start+size] = bytes(b^255 for b in opaque[start:start+size])
    (home/'opaque.bin').write_bytes(mutated)
    for name,source in sources.items():
        (home/name).write_bytes(source)

    def no_code(project, settings, rebuilt, allow_changes):
        assert not allow_changes and not settings['pascal_layers'] and settings['pascal'] is None
        return {},None

    def build(chunks, expected, first):
        fixture = dict(manifest,chunks=chunks,pascal=None,pascal_layers=[],
                       original_sha256=digest(expected),opaque_sha256=digest(mutated))
        # Each historical chunk retains all non-selected bytes and its existing string overlay.
        (home/'project.json').write_bytes(encode(fixture))
        output=home/('challenge-before.exe' if first else 'challenge-after.exe')
        with redirect_stdout(io.StringIO()):
            result = build_project(home,REC/'tools/nasm.exe',output,workers=2,apply_pascal=no_code,assemble=assemble)
        assert result['whole_file_byte_exact'] and result['assembly_chunks_built']==3
        assert output.read_bytes()==expected

    # Outside these assembly chunks the scoped build starts from the pinned opaque
    # template. Inside them ordinary NASM and the existing string overlay reproduce the native sections.
    expected=bytearray(opaque)
    for row in new:
        start,end=row['file_offset'],row['file_offset']+row['size']
        expected[start:end]=baseline[start:end]
    control=bytearray(expected)
    for start,size in placements:
        control[start:start+size]=mutated[start:start+size]
    controls=[]
    for row in old:
        start,end=row['file_offset'],row['file_offset']+row['size']
        controls.append(dict(row,baseline_sha256=digest(control[start:end])))
    build(controls,control,True)
    build(new,expected,False)
    return dict(inverted_bytes=sum(size for _,size in placements),without_producer_sha256=digest(control),
                with_producer_sha256=digest(expected),template_sha256=digest(opaque),chunks=3)


def verify(install, preview):
    assert not sys.flags.optimize and not (install and preview)
    manifest=tables.read(REC/'project.json')
    cases=tables.read(HERE/'cases.json')['targets']
    native=tables.load_image()
    resources=tables.NativeResources(native,cases)
    baseline=bytes(native.__data__)
    proof_file=HERE/'proof.json'
    old_manifest=manifest
    if not install and not preview:
        old_manifest=layout.prior_manifest(lambda path:(ROOT/path).read_bytes(),manifest)
    else:
        assert not proof_file.exists()
    old_mask,_=dependencies(old_manifest,baseline,2,False)
    occupied=Intervals([(record['va'],record['va']+record['size']) for layer in
                        [old_manifest['pascal'],*old_manifest['pascal_layers']] for record in layer['functions']])
    inputs={Path(__file__),HERE/'physical.py',HERE/'resource_tables.py',HERE/'cases.json',
            SYS/'address_link.py',SYS/'d7_unit_lifecycle.py',HERE.parent/'fixed-map-bindings-127/mixed_data_image.py',
            SYS/'fixed_image.py',ROOT/'tools/recovery_opaque_audit.py',ROOT/'tools/recovery_carriers.py',
            ROOT/'tools/recovery_pe_index.py',ROOT/'tools/recovery_scan_engine.py'}
    previous=[];updates=[];source_files={};placements=[];scopes=[]
    with ThreadPoolExecutor(2) as pool:
        selected=sorted(pool.map(partial(tables.predict,manifest=manifest,native=native,resources=resources),cases),key=lambda r:r['va'])
    for table in selected:
        va,size=table['va'],table['size']
        assert not occupied.overlaps(va,va+size)
        assert not placements or placements[-1][0]+placements[-1][1] <= native.get_offset_from_rva(va-manifest['image_base'])
        parent,=(c for c in old_manifest['chunks'] if c['va']<=va and va+size<=c['va']+c['size'])
        offset = parent['file_offset']+va-parent['va']
        assert offset==native.get_offset_from_rva(va-manifest['image_base'])
        assert sum(old_mask[offset:offset+size])==size
        inputs.update(frozen_evidence(table,native))
        for q in table.pop('compiler_sources'):
            path=REC/q['path'];assert digest(path.read_bytes())==q['sha256'];inputs.add(path)
        origin=REC/parent['source'];inputs.add(origin)
        inputs.add(ROOT/'decomp/reference/delphi7/Source'/('Indy' if table['unit']=='IdComponent' else 'Vcl')/(table['unit']+'.pas'))
        table['previous_chunk']=parent
        before=origin.read_bytes()
        row,after,payload=layout.produce_chunk(parent,before,table)
        assert payload==baseline[offset:offset+size]
        previous.append(parent);updates.append(row);placements.append((offset,size));scopes.append(table)
        source_files[parent['source']]=before
        source_files[row['source']]=after
    assert len({row['source'] for row in previous})==3
    with TemporaryDirectory(prefix='resource-layout-',dir=ROOT/'.local') as tmp:
        trial=test_chunk_build(Path(tmp),old_manifest,previous,updates,source_files,placements,
                               baseline,(REC/'opaque.bin').read_bytes())
    report=dict(module=HERE.name,functions=[],physical_bytes=sum(t['size'] for t in scopes),
                image_sha256=digest(baseline),tables=scopes,substitution=trial,
                inputs={p.relative_to(ROOT).as_posix():digest(p.read_bytes()) for p in sorted(inputs)},
                pins=dict(index_sha256=digest((ROOT/'decomp/reference/native_ranges.json').read_bytes())))
    assert report['physical_bytes']==trial['inverted_bytes']==604
    encoded=(json.dumps(report,indent=2,sort_keys=True)+'\n').encode()
    changes={old['source']:new for old,new in zip(previous,updates)}
    current=dict(old_manifest,chunks=[changes.get(row['source'],row) for row in old_manifest['chunks']])
    if install:
        for new in updates:
            path=REC/new['source'];assert not path.exists()
        for new in updates:
            (REC/new['source']).write_bytes(source_files[new['source']])
        proof_file.write_bytes(encoded)
        (REC/'project.json').write_bytes(encode(current))
    elif not preview:
        assert current==manifest and proof_file.read_bytes()==encoded
    if not preview:
        mask,_=dependencies(current,baseline,2,False)
        assert sum(old_mask)-sum(mask)==604
        assert all(not any(mask[o:o+n]) for o,n in placements)
        owners=layout.owners(lambda p:(ROOT/p).read_bytes(),current,baseline)
        assert sum(r['size'] for r in owners)==604
    print('604 unique source-owned table bytes; three poisoned assembly chunks reproduced exactly.',flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--prove-only',action='store_true')
    args=parser.parse_args()
    verify(args.install,args.prove_only)
