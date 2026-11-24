"""Compile Delphi initial resource storage and restore its bytes from typed declarations."""
import argparse
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor
from contextlib import redirect_stdout
from importlib.util import spec_from_file_location, module_from_spec
import io
import json
from pathlib import Path
import struct
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
EXP = HERE.parent
ROOT = HERE.parents[2]
REC = ROOT/'decomp/recovered'
SHARED = EXP/'delphi-library-resource-table-storage-20261124'
DIALOG = EXP/'delphi-dialog-resource-import-storage-20261124'
sys.path[:0] = [str(HERE),str(ROOT/'tools'),str(ROOT/'decomp/toolchain/c3'),
                str(EXP/'fixed-map-bindings-127')]
from address_link import image_bytes, relocation_types, resource_string_identity
from fixed_image import assemble
from mixed_data_image import build_project
from project_manifest import encode
from recovery_opaque_audit import dependencies
import physical


def load(name, path):
    spec = spec_from_file_location(name,path)
    result = module_from_spec(spec)
    spec.loader.exec_module(result)
    return result


shared = load('_source_arrays',SHARED/'resource_tables.py')
read = shared.read
sha = physical.sha

CONFIG = {
    'Menus': ('fast-vcl-129','Vcl','Menus.pas','MenuKeyCaps',18),
    'IdComponent': ('network-indy-20261115','Indy','IdComponent.pas','IdStati',9),
    'Dialogs': ('delphi-unit-import-tables-20261121-02','Vcl','Dialogs.pas',None,None),
}


def witness(manifest, native_blob, unit, cases, work):
    # PE readers keep mutable caches and are owned by the current worker.
    native = shared.load_indexed_pe(native_blob)
    seed_name, folder, stock_name, variable, length = CONFIG[unit]
    seed, = [r for r in manifest['pascal_layers'] if r.get('module')==seed_name]
    settings = {k:v for k,v in seed.items() if k not in shared.EXCLUDED}
    source, = [r['path'] for r in settings['sources'] if Path(r['path']).name==stock_name]
    stock = ROOT/'decomp/reference/delphi7/Source'/folder/stock_name
    assert stock.read_bytes()==(REC/source).read_bytes()
    compiled, mp = shared.compile_workspace(work,settings)
    mapped = defaultdict(set)
    for row in shared.map_entries(mp.read_text(encoding='latin1'),compiled):
        mapped[row['segment'],row['symbol'].lower()].add(row['address'])
    c_rel,n_rel = relocation_types(compiled),relocation_types(native)
    result = []
    if unit=='Dialogs':
        prior_path = DIALOG/'proof.json'
        prior = read(prior_path)['table']
        assert len(prior['records'])==15 and 'HintWindowClass' not in prior['arrays']
        init, = mapped[1,'dialogs.dialogs']
        assert shared.pointer(compiled,init+10)==prior['compiled_table']
        assert sha(image_bytes(compiled,init,prior['initializer']['size']))==prior['initializer']['compiled_sha256']
        offsets = {(r['array'],r['index']):r for r in prior['records']}
    else:
        prior_path = SHARED/'proof.json'
        prior, = [t for t in read(prior_path)['tables'] if t['unit']==unit]
        source_info,labels = shared.source_labels(unit,variable,settings)
        assert source_info['path']==source and len(labels)==length==prior['count']
        init, = mapped[1,(unit+'.'+unit).lower()]
        assert init==prior['compiled_initializer']
        _, startup = shared.select_table(compiled,[init])
        assert (init,prior['compiled_finalizer']) in startup
        fini = prior['compiled_finalizer']
        fin = prior['lifecycle'][1]
        assert sha(image_bytes(compiled,fini,fin['size']))==fin['compiled_sha256']
        assert sha(image_bytes(native,fin['va'],fin['size']))==fin['native_sha256']
    for case in cases:
        va,size,symbol = case['va'],case['size'],case['symbol']
        name = symbol.split('.')[1]
        ca, = mapped[2,symbol.lower()]
        if unit=='Dialogs':
            array = prior['arrays'][name]
            assert (ca,va)==(array['compiled_base'],array['native_base'])
            names = array['resources']
            by_index = [offsets.get((name,i)) for i in range(len(names))]
            values = [r['native_descriptor'] if r else 0 for r in by_index]
            compiled_values = [r['compiled_descriptor'] if r else 0 for r in by_index]
            for i,row in enumerate(by_index):
                if row:
                    expected = array['values'][i]
                    for pe,desc in [(compiled,compiled_values[i]),(native,values[i])]:
                        assert {str(k):v for k,v in resource_string_identity(pe,desc)[1].items()}==expected
        else:
            assert name==variable and (ca,va)==(prior['compiled_array'],prior['base'])
            assert shared.pointer(compiled,fini+prior['finalizer_operand'])==ca
            assert shared.pointer(native,fin['va']+prior['finalizer_operand'])==va
            names = labels
            values = compiled_values = [0]*length
        assert size==4*len(names)==4*len(values)
        for pe,rel,base,vec in [(compiled,c_rel,ca,compiled_values),(native,n_rel,va,values)]:
            rva = base-pe.OPTIONAL_HEADER.ImageBase
            sec = pe.get_section_by_rva(rva)
            assert sec.Characteristics & 0x80000000
            assert rva+size <= sec.VirtualAddress+sec.SizeOfRawData
            expected = {base+4*i:3 for i,value in enumerate(vec) if value}
            assert {a:t for a,t in rel.items() if base<=a<base+size}==expected
            assert image_bytes(pe,base,size)==struct.pack('<'+'I'*len(vec),*vec)
        offset = native.get_offset_from_rva(va-manifest['image_base'])
        result.append(dict(case,source=source,values=values,resources=names,compiled_va=ca,
                           compiled_values=compiled_values,file_offset=offset,
                           compiled_digest=sha(image_bytes(compiled,ca,size))))
    inputs = {stock,prior_path,*(REC/r['path'] for r in settings['sources'])}
    return result,inputs


def challenge(work, project, tables, packages, expected):
    (work/'asm').mkdir()
    poisoned = bytearray(expected)
    for t,(row,src,data) in zip(tables,packages,strict=True):
        i = t['file_offset']
        j = i+t['size']
        assert data==expected[i:j]
        poisoned[i:j] = bytes(x^255 for x in poisoned[i:j])
        (work/row['source']).write_bytes(src)
    (work/'opaque.bin').write_bytes(poisoned)

    def execute(chunks, result_bytes):
        fixture = dict(project,chunks=chunks,pascal=None,pascal_layers=[],
                       original_sha256=sha(result_bytes),opaque_sha256=sha(poisoned))
        (work/'project.json').write_bytes(encode(fixture))
        output = work/'result.exe'
        with redirect_stdout(io.StringIO()):
            r = build_project(work,REC/'tools/nasm.exe',output,workers=2,
                              apply_pascal=lambda *a,**k: ({},None),assemble=assemble)
        assert r['whole_file_byte_exact'] and r['assembly_chunks_built']==len(chunks)
        assert output.read_bytes()==result_bytes

    execute([],poisoned)
    execute([row for row,_,_ in packages],expected)
    return dict(inverted_bytes=sum(t['size'] for t in tables), control_sha256=sha(poisoned),
                restored_sha256=sha(expected))


# Check v2 (integration on main): experiments installed later may append their rows
# after this experiment's rows, so the check compares this experiment's rows and
# the remaining rows separately instead of requiring this experiment to be last.
CHECK = 'own-rows-v2'


def installed_as(project, prior, rows):
    own = [r for r in project['chunks'] if r['source'].startswith(physical.ASM)]
    others = [r for r in project['chunks'] if not r['source'].startswith(physical.ASM)]
    return own == rows and dict(project, chunks=others) == prior


def verify(install, preview):
    assert not sys.flags.optimize and not (install and preview)
    project_path = REC/'project.json'
    project = read(project_path)
    prior = dict(project,chunks=[r for r in project['chunks'] if not r['source'].startswith(physical.ASM)])
    native = shared.load_image()
    snapshot = bytes(native.__data__)
    opaque = (REC/'opaque.bin').read_bytes()
    assert sha(snapshot)==project['original_sha256'] and sha(opaque)==project['opaque_sha256']
    cases = read(HERE/'cases.json')['targets']
    code = [p for r in read(ROOT/'recovery/accepted.json')['functions'] for p in r['ranges']]
    code.extend((r['va'],r['va']+r['size'])
                for l in [project['pascal'],*project['pascal_layers']] for r in l['functions'])
    low, _ = dependencies(prior,snapshot,2,False)
    total = 0
    for c in cases:
        va,size = c['va'],c['size']
        offset = native.get_offset_from_rva(va-project['image_base'])
        assert not any(a<va+size and va<b for a,b in code)
        assert not any(r['file_offset']<offset+size and offset<r['file_offset']+r['size'] for r in prior['chunks'])
        assert sum(low[offset:offset+size])==size
        total += size
    assert total==172
    inputs = {HERE/'verify.py',HERE/'physical.py',HERE/'cases.json',SHARED/'resource_tables.py',
              ROOT/'tools/recovery_carriers.py', ROOT/'tools/recovery_opaque_audit.py',
              ROOT/'decomp/toolchain/c3/address_link.py', ROOT/'decomp/toolchain/c3/d7_unit_lifecycle.py',
              ROOT/'decomp/toolchain/c3/fixed_image.py',EXP/'fixed-map-bindings-127/mixed_data_image.py'}
    with TemporaryDirectory(prefix='rtl-arrays-',dir=ROOT/'.local') as scratch:
        work = Path(scratch)
        with ThreadPoolExecutor(2) as pool:
            jobs = [pool.submit(witness,project,snapshot,unit,
                               [c for c in cases if c['symbol'].startswith(unit+'.')],work/unit)
                    for unit in CONFIG]
            tables = []
            for future in jobs:
                rows,pins = future.result()
                tables.extend(rows)
                inputs.update(pins)
        tables.sort(key=lambda t:t['va'])
        packages = [physical.artifact(table) for table in tables]
        test = work/'test'
        test.mkdir()
        proof = challenge(test,project,tables,packages,opaque)
    report = dict(module=HERE.name,check=CHECK,functions=[],physical_bytes=total, image_sha256=sha(snapshot),tables=tables,
                  substitution=proof,inputs={p.relative_to(ROOT).as_posix():sha(p.read_bytes()) for p in sorted(inputs)},
                  pins=dict(index_sha256=sha((ROOT/'decomp/reference/native_ranges.json').read_bytes())))
    result = dict(prior,chunks=[*prior['chunks'],*[r for r,_,_ in packages]])
    data = (json.dumps(report,sort_keys=True,indent=2)+'\n').encode()
    proof_path = HERE/'proof.json'
    if preview:
        print(f'{total} unique bytes restored in preview.',flush=True)
        return
    if install:
        assert not proof_path.exists() and project==prior
        assert all(not (REC/r['source']).exists() for r,_,_ in packages)
        for row,src,_ in packages:
            (REC/row['source']).write_bytes(src)
        proof_path.write_bytes(data)
        project_path.write_bytes(encode(result))
    else:
        assert data==proof_path.read_bytes() and installed_as(project,prior,[r for r,_,_ in packages])
    high,_ = dependencies(result,snapshot,2,False)
    assert sum(low)-sum(high)==total
    assert sum(r['size'] for r in physical.owners(lambda path:(ROOT/path).read_bytes(),result,snapshot))==total
    print(f'{total} unique bytes from four typed Delphi array declarations; poisoned template restored.',flush=True)


if __name__=='__main__':
    arg = argparse.ArgumentParser(description=__doc__)
    arg.add_argument('--install',action='store_true')
    arg.add_argument('--prove-only',action='store_true')
    opts = arg.parse_args()
    verify(opts.install,opts.prove_only)
