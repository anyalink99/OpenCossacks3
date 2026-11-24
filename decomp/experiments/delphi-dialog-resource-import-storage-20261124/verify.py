"""Rebuild the Delphi Dialogs startup import table from independently bound fields."""
import argparse
from collections import defaultdict
from contextlib import redirect_stdout
from importlib.util import spec_from_file_location, module_from_spec
import io
import json
from pathlib import Path
import re
import struct
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
EXP = HERE.parent
ROOT = HERE.parents[2]
REC = ROOT/'decomp/recovered'
SHARED = EXP/'delphi-library-resource-table-storage-20261124'
sys.path[:0] = [str(HERE), str(ROOT/'tools'), str(ROOT/'decomp/toolchain/c3'),
                str(EXP/'fixed-map-bindings-127')]
from address_link import image_bytes, relocation_types, resource_string_identity
from fixed_image import assemble
from mixed_data_image import build_project
import physical
from project_manifest import encode
from recovery_opaque_audit import dependencies

VA, SIZE = 0x440F9C, 184
INIT = 0x4410B0
CONSUMER = 0x4404F4
INIT_PROOF = EXP/'delphi-unit-import-tables-20261121/proof.json'
CONSUMER_PROOF = EXP/'library-dialog-tables-20261121/proof.json'
COMBINED = EXP/'combined-main-20261122/proof.json'
STOCK = ROOT/'decomp/reference/delphi7/Source/Vcl/Dialogs.pas'
CASES = HERE/'cases.json'


def module(name, path):
    spec = spec_from_file_location(name,path)
    result = module_from_spec(spec)
    spec.loader.exec_module(result)
    return result


tables = module('_shared_library_resources', SHARED/'resource_tables.py')
scope = module('_startup_abi', INIT_PROOF.with_name('imports_scope.py'))
read = tables.read
digest = physical.digest


def accepted(ledger, native, path, va):
    proof, = (r for r in read(path)['functions'] if r['va']==va)
    assert ledger[va]['ranges'] == [[va,va+proof['size']]]
    assert digest(image_bytes(native,va,proof['size'])) == proof['native_sha256']
    rel = path.relative_to(ROOT).as_posix()
    sources = ledger[va]['proof_sources']
    if rel not in sources:
        assert COMBINED.relative_to(ROOT).as_posix() in sources
        parent, = (r for r in read(COMBINED)['functions'] if r['va']==va)
        assert rel in parent['reports'] and proof['native_sha256']==parent['native_sha256']
    return proof


def declarations(source, mapped, consumer, native):
    result = {}
    for name, enum in [('ButtonCaptions','TMsgDlgBtn'), ('Captions','TMsgDlgType')]:
        raw, = re.findall(r'\b'+name+r':\s*array\['+enum+r'\] of Pointer = \(([^)]+)\);', source)
        symbols = [token.strip() for token in raw.split(',')]
        assert all(token=='nil' or re.fullmatch(r'@SMsgDlg\w+',token) for token in symbols)
        bases = set()
        values = None
        for patch in consumer['patches']:
            binding = consumer['bindings'].get(str(patch['compiled_target']), {})
            if binding.get('symbol') != 'Dialogs.'+name:
                continue
            native_base = tables.pointer(native, CONSUMER+patch['offset'])
            assert patch['native_target']==native_base
            assert patch['offset'] in binding['relocated_uses'] and binding['index_type']==enum
            bases.add(native_base)
            values = binding['values']
        native_base, = bases
        assert values is not None
        assert [v['resource'] if v else 'nil' for v in values] == symbols
        compiled_base, = mapped[2, 'dialogs.'+name.lower()]
        assert native.get_section_by_rva(native_base-native.OPTIONAL_HEADER.ImageBase).Characteristics & 0x80000000
        result[name] = dict(native_base=native_base,compiled_base=compiled_base,
                            resources=[None if s=='nil' else s[1:] for s in symbols],
                            values=[v['texts'] if v else None for v in values])
    return result


def predict(work, manifest, baseline, ledger):
    configuration, = [r for r in manifest['pascal_layers']
                      if r.get('module')=='delphi-unit-import-tables-20261121-02']
    settings = {k:v for k,v in configuration.items() if k not in tables.EXCLUDED}
    source, = [r['path'] for r in settings['sources'] if Path(r['path']).name=='Dialogs.pas']
    assert (REC/source).read_bytes()==STOCK.read_bytes()
    cases = read(CASES)['targets']
    assert cases == [dict(symbol='Dialogs.ResourceImportTable', va=VA, size=SIZE)]
    resources = tables.NativeResources(baseline, cases)
    challenged = resources.image
    init = accepted(ledger,challenged,INIT_PROOF,INIT)
    consumer = accepted(ledger,challenged,CONSUMER_PROOF,CONSUMER)
    compiled, mp = tables.compile_workspace(work,settings)
    mapped = defaultdict(set)
    for entry in tables.map_entries(mp.read_text(encoding='latin1'),compiled):
        mapped[entry['segment'],entry['symbol'].lower()].add(entry['address'])
    ci, = mapped[1,'dialogs.dialogs']
    fin, = mapped[1,'system.@handlefinally']
    replay = tables.replay_lifecycle(compiled,challenged,ci,INIT,init,fin)
    cl, = mapped[1,'system.@initimports']
    nl, abi, _ = scope.LOADERS['imports']
    assert bytes.fromhex(abi)==image_bytes(compiled,cl,len(abi)//2)==image_bytes(challenged,nl,len(abi)//2)
    for pe,start,loader in [(compiled,ci,cl),(challenged,INIT,nl)]:
        call = image_bytes(pe,start+14,5)
        assert call[0]==0xe8 and start+19+int.from_bytes(call[1:],'little',signed=True)==loader
    assert tables.pointer(challenged,INIT+10)==VA
    _, startup = tables.select_table(challenged,[INIT],tables.NATIVE_STARTUP_TABLE)
    assert any(a==INIT for a,_ in startup)
    _, startup_compiled = tables.select_table(compiled,[ci])
    assert any(a==ci for a,_ in startup_compiled)
    ct = tables.pointer(compiled,ci+10)
    arrays = declarations(STOCK.read_text(encoding='latin1'),mapped,consumer,challenged)
    ordinals = [(name,index) for name in ('ButtonCaptions','Captions')
                for index in reversed(range(len(arrays[name]['resources'])))
                if arrays[name]['resources'][index] is not None]
    assert len(ordinals)==15 and image_bytes(compiled,ct,4)==struct.pack('<I',len(ordinals))
    cr,nr = relocation_types(compiled),relocation_types(challenged)
    evidence = []
    for pos,(name,index) in enumerate(ordinals):
        ca, na = ct+4+12*pos, VA+4+12*pos
        array = arrays[name]
        assert tables.pointer(compiled,ca)==array['compiled_base']+4*index
        cell = tables.pointer(compiled,ca+4)
        descriptor = tables.pointer(compiled,cell)
        resource = resource_string_identity(compiled,descriptor)
        assert resource[0] in mapped[2,'sysinit.hinstance']
        assert {str(k):v for k,v in resource[1].items()}==array['values'][index], (name,index,resource,array['values'][index])
        addend, = struct.unpack('<I',image_bytes(compiled,ca+8,4))
        assert addend==0 and cr.get(ca+8) is None and nr.get(na+8) is None
        assert nr.get(na)==nr.get(na+4)==3
        rows = resources.descriptors[tuple(sorted(resource[1].items()))]
        evidence.append((name,index,cell,descriptor,addend,rows))
    delta, = set.intersection(*[{candidate-d for candidate in rows}
                                for _,_,_,d,_,rows in evidence])
    table_cells = {a['native_base']+4*i for a in arrays.values() for i in range(len(a['resources']))}
    choices = [resources.import_cells[d+delta] - table_cells for _,_,_,d,_,_ in evidence]
    candidates = set.intersection(*[{target-cell for target in viable}
                                   for viable,(_,_,cell,_,_,_) in zip(choices,evidence,strict=True)])
    if candidates:
        import_delta, = candidates
    else:
        import_delta = None
        assert all(len(v)==1 for v in choices), [sorted(hex(x) for x in v) for v in choices]
    records = []
    for viable,(name,index,cell,d,addend,_) in zip(choices,evidence,strict=True):
        if import_delta is None:
            native_cell, = viable
        else:
            native_cell = cell+import_delta
        assert tables.pointer(challenged,native_cell)==d+delta
        records.append(dict(array=name,index=index,compiled_import=cell,compiled_descriptor=d,
                            native_import=native_cell,native_descriptor=d+delta,addend=addend))
    result = dict(va=VA,size=SIZE,source=source,arrays=arrays,records=records,
                  initializer=replay,compiled_table=ct,descriptor_delta=delta,import_delta=import_delta,
                  loader=dict(compiled=cl,native=nl,sha256=digest(bytes.fromhex(abi))))
    payload, _, _ = physical.payload_and_source(result)
    result['sha256'] = digest(payload)
    assert payload==image_bytes(baseline,VA,SIZE)
    observed = image_bytes(challenged,VA,SIZE)
    assert all(x!=y for x,y in zip(payload,observed,strict=True))
    return result, {REC/r['path'] for r in settings['sources']}


def challenge(folder, manifest, chunks, changes, originals, offset, baseline, opaque):
    (folder/'asm').mkdir()
    before = bytearray(opaque)
    assert before[offset:offset+SIZE]==baseline[offset:offset+SIZE]
    before[offset:offset+SIZE] = bytes(x^255 for x in before[offset:offset+SIZE])
    (folder/'opaque.bin').write_bytes(before)
    native = bytearray(opaque)
    for chunk in chunks:
        lo, hi = chunk['file_offset'], chunk['file_offset']+chunk['size']
        native[lo:hi] = baseline[lo:hi]
    control = bytearray(native)
    control[offset:offset+SIZE] = before[offset:offset+SIZE]

    def isolated(selected, sources, expected):
        for chunk,source in zip(selected,sources,strict=True):
            (folder/chunk['source']).write_bytes(source)
        fixture = dict(manifest,chunks=selected,pascal=None,pascal_layers=[],
                       opaque_sha256=digest(before),original_sha256=digest(expected))
        (folder/'project.json').write_bytes(encode(fixture))
        out = folder/'result.exe'
        with redirect_stdout(io.StringIO()):
            result = build_project(folder,REC/'tools/nasm.exe',out,workers=2,
                                   apply_pascal=lambda *a,**k: ({},None),assemble=assemble)
        assert result['whole_file_byte_exact'] and result['assembly_chunks_built']==len(selected)
        assert out.read_bytes()==expected

    controls = []
    for chunk in chunks:
        offset_at = chunk['file_offset']
        controls.append(dict(chunk,baseline_sha256=digest(control[offset_at:offset_at+chunk['size']])))
    isolated(controls,originals,control)
    isolated([row for row,_,_ in changes],[text for _,text,_ in changes],native)
    return dict(inverted_bytes=SIZE,control_sha256=digest(control),restored_sha256=digest(native))



def verify(install, preview):
    assert not sys.flags.optimize and not (install and preview)
    project_path = REC/'project.json'
    manifest = read(project_path)
    baseline = tables.load_image()
    snapshot = bytes(baseline.__data__)
    ledger = {r['va']:r for r in read(ROOT/'recovery/accepted.json')['functions']}
    assert not any(a<VA+SIZE and VA<b for r in ledger.values() for a,b in r['ranges'])
    assert not any(r['va']<VA+SIZE and VA<r['va']+r['size']
                   for l in [manifest['pascal'],*manifest['pascal_layers']] for r in l['functions'])
    read_bytes = lambda path: (ROOT/path).read_bytes()
    previous = manifest if install or preview else physical.prior_manifest(read_bytes, manifest)
    prior = [r for r in previous['chunks'] if r['va']<VA+SIZE and VA<r['va']+r['size']]
    first,last = prior
    assert first['va']<=VA<last['va']<=VA+SIZE<=last['va']+last['size']
    assert first['va']+first['size']==last['va']
    assert first['file_offset']+first['size']==last['file_offset']
    offset = first['file_offset']+VA-first['va']
    assert offset==baseline.get_offset_from_rva(VA-manifest['image_base'])
    before,_ = dependencies(previous,snapshot,2,False)
    assert sum(before[offset:offset+SIZE])==SIZE
    with TemporaryDirectory(prefix='dialog-imports-',dir=ROOT/'.local') as tmp:
        work = Path(tmp)
        table, inputs = predict(work/'carrier', manifest, baseline, ledger)
        originals = [(REC/row['source']).read_bytes() for row in prior]
        changes = [physical.produce(row,text,table) for row,text in zip(prior,originals,strict=True)]
        assert b''.join(payload for _,_,payload in changes)==snapshot[offset:offset+SIZE]
        folder = work/'test'
        folder.mkdir()
        witness = challenge(folder,manifest,prior,changes,originals,offset,
                            snapshot,(REC/'opaque.bin').read_bytes())
    inputs.update(REC/row['source'] for row in prior)
    inputs.update({Path(__file__), HERE/'physical.py', CASES, STOCK, INIT_PROOF, CONSUMER_PROOF, COMBINED,
                   SHARED/'resource_tables.py', INIT_PROOF.with_name('imports_scope.py'),
                   ROOT/'decomp/toolchain/c3/address_link.py', ROOT/'tools/recovery_carriers.py',
                   ROOT/'decomp/toolchain/c3/d7_unit_lifecycle.py', ROOT/'tools/recovery_opaque_audit.py',
                   EXP/'fixed-map-bindings-127/mixed_data_image.py', ROOT/'decomp/toolchain/c3/fixed_image.py'})
    proof = dict(module=HERE.name,functions=[],physical_bytes=SIZE,baseline_sha256=digest(snapshot),
                 table=table,previous_chunks=prior,substitution=witness,
                 inputs={p.relative_to(ROOT).as_posix():digest(p.read_bytes()) for p in sorted(inputs)},
                 pins=dict(index_sha256=digest((ROOT/'decomp/reference/native_ranges.json').read_bytes())))
    rendered = (json.dumps(proof,sort_keys=True,indent=2)+'\n').encode()
    replacements = {old['source']:new for old,(new,_,_) in zip(prior,changes,strict=True)}
    result = dict(previous,chunks=[replacements.get(r['source'],r) for r in previous['chunks']])
    path = HERE/'proof.json'
    if install:
        assert not path.exists() and all(not (REC/row['source']).exists() for row,_,_ in changes)
        for row,text,_ in changes:
            (REC/row['source']).write_bytes(text)
        path.write_bytes(rendered)
        project_path.write_bytes(encode(result))
    elif not preview:
        assert path.read_bytes()==rendered and result==manifest
    if not preview:
        after,_ = dependencies(result,snapshot,2,False)
        assert sum(before)-sum(after)==SIZE and not any(after[offset:offset+SIZE])
        assert physical.owners(read_bytes,result,snapshot)[0]['size']==SIZE
    print('Dialogs: 184 unique bytes verified with fresh Delphi compilation and poisoned opaque input.',flush=True)


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--prove-only',action='store_true')
    options = parser.parse_args()
    verify(options.install,options.prove_only)
