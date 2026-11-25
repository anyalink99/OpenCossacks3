"""Rebuild the stock Buttons and Forms startup tables with independent storage witnesses."""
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
COMMON = EXP/'delphi-library-resource-table-storage-20261124'
INIT = EXP/'delphi-unit-import-tables-20261121'
COMBINED = EXP/'combined-main-20261122/proof.json'
HINT = EXP/'synedit-scroll-hint-20261121/proof.json'
METADATA = EXP/'save-replay-18/metadata_contract.py'
STOCK = ROOT/'decomp/reference/delphi7/Source/Vcl'
sys.path[:0] = [str(HERE),str(ROOT/'tools'),str(ROOT/'decomp/toolchain/c3'),
                str(EXP/'fixed-map-bindings-127')]
from address_link import image_bytes, relocation_types, resource_string_identity
from fixed_image import assemble
from mixed_data_image import build_project
from project_manifest import encode
from recovery_opaque_audit import dependencies
import physical


def load(name,path):
    spec = spec_from_file_location(name,path)
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


shared = load('_vcl_startup_resources',COMMON/'resource_tables.py')
scope = load('_vcl_startup_abi',INIT/'imports_scope.py')
meta = load('_vcl_startup_class',METADATA)
read = shared.read
sha = physical.sha


def witness(ledger, path, pe, va):
    row, = [r for r in read(path)['functions'] if r['va']==va]
    refs = ledger[va]['proof_sources']
    if path.relative_to(ROOT).as_posix() not in refs:
        assert COMBINED.relative_to(ROOT).as_posix() in refs
        owner, = [r for r in read(COMBINED)['functions'] if r['va']==va]
        assert path.relative_to(ROOT).as_posix() in owner['reports']
        assert owner['native_sha256']==row['native_sha256']
    assert ledger[va]['ranges']==[[va,va+row['size']]]
    assert sha(image_bytes(pe,va,row['size']))==row['native_sha256']
    return row


def buttons(compiled,native,resources,source,mapped,ct,va):
    text = source.read_text(encoding='latin1')
    declaration, = re.findall(r'BitBtnCaptions:\s*array\[TBitBtnKind\] of Pointer = \(([^)]+)\);',text)
    labels = [v.strip() for v in declaration.split(',')]
    assert len(labels)==11 and labels[0]=='nil' and all(re.fullmatch(r'@S\w+',v) for v in labels[1:])
    labels = [None,*[v[1:] for v in labels[1:]]]
    cv, = mapped[2,'buttons.bitbtncaptions']
    cr = relocation_types(compiled)
    nr = relocation_types(native)
    assert image_bytes(compiled,cv,4)==bytes(4) and cv not in cr
    assert image_bytes(compiled,ct,4)==struct.pack('<I',10)
    items = []
    for i,index in enumerate(range(10,0,-1)):
        at = ct+4+12*i
        assert shared.pointer(compiled,at)==cv+4*index
        cell = shared.pointer(compiled,at+4)
        descriptor = shared.pointer(compiled,cell)
        assert shared.pointer(compiled,cv+4*index)==descriptor
        identity = resource_string_identity(compiled,descriptor)
        assert identity[0] in mapped[2,'sysinit.hinstance']
        assert image_bytes(compiled,at+8,4)==bytes(4) and at+8 not in cr
        na = va+4+12*i
        assert nr.get(na)==nr.get(na+4)==3 and na+8 not in nr
        items.append((index,cell,descriptor,tuple(sorted(identity[1].items()))))
    options = set.intersection(*[{v-d for v in resources.descriptors[key]} for _,_,d,key in items])

    # A writable array that matches all initialized positions identifies the
    # destination independently of any byte in the inverted startup table.
    placements = []
    for delta in sorted(options):
        first,_,d,_ = items[0]
        for cell in sorted(resources.import_cells[d+delta]):
            base = cell-4*first
            candidate = [i for i,_,d,_ in items if base+4*i in resources.import_cells[d+delta]]
            if len(candidate)==len(items) and base not in nr and image_bytes(native,base,4)==bytes(4):
                placements.append((delta,base))
    (delta,base), = placements
    storage = {base+4*i for i in range(11)}
    choices = [resources.import_cells[d+delta]-storage for _,_,d,_ in items]
    deltas = set.intersection(*[{v-cell for v in viable}
                              for viable,(_,cell,_,_) in zip(choices,items,strict=True)])
    import_delta = None
    if deltas:
        import_delta, = deltas
    else:
        assert all(len(c)==1 for c in choices),[sorted(hex(v) for v in c) for c in choices]
    records = []
    for (index,cell,descriptor,key), viable in zip(items,choices,strict=True):
        if import_delta is None:
            native_cell, = viable
        else:
            native_cell = cell+import_delta
        assert shared.pointer(native,native_cell)==descriptor+delta
        records.append(dict(index=index, symbol=labels[index],languages={str(k):v for k,v in key},
                            native_descriptor=descriptor+delta,compiled_descriptor=descriptor,
                            native_import=native_cell,compiled_import=cell,addend=0))
    values = [10]
    for r in records:
        values.extend([base+4*r['index'],r['native_import'],0])
    return dict(native_base=base,compiled_base=cv,records=records,descriptor_delta=delta,
                import_delta=import_delta,digest=sha(struct.pack('<'+'I'*len(values),*values)))


def forms(compiled,native,source,mapped,ct,va,ledger):
    assert 'HintWindowClass: THintWindowClass = THintWindow;' in source.read_text(encoding='latin1')
    cv, = meta.vmts(compiled,'THintWindow')
    nv, = meta.vmts(native,'THintWindow')
    for pe,vmt in [(compiled,cv),(native,nv)]:
        assert shared.pointer(pe,vmt-76)==vmt
        name = shared.pointer(pe,vmt-44)
        assert image_bytes(pe,name,12)==bytes([11])+b'THintWindow'
    assert image_bytes(compiled,cv-40,4)==image_bytes(native,nv-40,4)
    ca, = mapped[2,'forms.hintwindowclass']
    h = witness(ledger,HINT,native,0x8b29c8)
    donor = h['pointer_chain'][1]
    assert any(p['native_target']==donor['hint_cell'] for p in h['patches'])
    storage = shared.pointer(native,donor['hint_cell'])
    assert storage==donor['hint_class'] and nv==donor['vmt']
    assert shared.pointer(compiled,ca)==cv
    assert image_bytes(compiled,ct,4)==struct.pack('<I',1)
    assert shared.pointer(compiled,ct+4)==ca
    assert shared.pointer(compiled,ct+8)==cv-76
    assert image_bytes(compiled,ct+12,4)==bytes(4)
    for pe,at in [(compiled,ct),(native,va)]:
        rel = relocation_types(pe)
        assert rel.get(at+4)==rel.get(at+8)==3 and at not in rel and at+12 not in rel
    assert relocation_types(native).get(storage)==3
    section = native.get_section_by_rva(storage-native.OPTIONAL_HEADER.ImageBase)
    assert section.Characteristics&0x80000000
    data = struct.pack('<IIII',1,storage,nv-76,0)
    return dict(native_base=storage,compiled_base=ca,native_import=nv-76,compiled_import=cv-76,
                addend=0,digest=sha(data),storage=dict(va=storage, vmt=nv, compiled_vmt=cv,
                file_offset=native.get_offset_from_rva(storage-native.OPTIONAL_HEADER.ImageBase),
                independent_consumer=donor['hint_cell'],consumer_sha256=h['native_sha256']))


def predict(work, project, cases, pe, ledger):
    configuration, = [r for r in project['pascal_layers'] if r.get('module')=='delphi-unit-import-tables-20261121-02']
    settings = {k:v for k,v in configuration.items() if k not in shared.EXCLUDED}
    sources = {}
    for name in ('Buttons','Forms'):
        path, = [p['path'] for p in settings['sources'] if Path(p['path']).name==name+'.pas']
        assert (REC/path).read_bytes()==(STOCK/(name+'.pas')).read_bytes()
        sources[name]=path
    resources = shared.NativeResources(pe,cases)
    native = resources.image
    compiled,mp = shared.compile_workspace(work,settings)
    names = defaultdict(set)
    for r in shared.map_entries(mp.read_text(encoding='latin1'),compiled):
        names[r['segment'],r['symbol'].lower()].add(r['address'])
    fin, = names[1,'system.@handlefinally']
    cl, = names[1,'system.@initimports']
    nl, abi, _ = scope.LOADERS['imports']
    abi = bytes.fromhex(abi)
    assert image_bytes(compiled,cl,len(abi))==image_bytes(native,nl,len(abi))==abi
    output = []
    for case,unit,ni in [(cases[0],'Buttons',0x449024),(cases[1],'Forms',0x47de7c)]:
        ci, = names[1,(unit+'.'+unit).lower()]
        accepted = witness(ledger,INIT/'proof.json',native,ni)
        lifecycle = shared.replay_lifecycle(compiled,native,ci,ni,accepted,fin)
        for image,start,loader in [(compiled,ci,cl),(native,ni,nl)]:
            data = image_bytes(image,start+14,5)
            assert data[0]==0xe8 and start+19+int.from_bytes(data[1:],'little',signed=True)==loader
        va,size = case['va'],case['size']
        assert shared.pointer(native,ni+10)==va
        ct = shared.pointer(compiled,ci+10)
        if unit=='Buttons':
            binding = buttons(compiled,native,resources,REC/sources[unit],names,ct,va)
        else:
            binding = forms(compiled,native,REC/sources[unit],names,ct,va,ledger)
            assert binding['storage']['va']==cases[2]['va']
        table = dict(binding,unit=unit,va=va,size=size,source=sources[unit],
                     compiled_table=ct,initializer=lifecycle,
                     loader=dict(compiled=cl,native=nl,sha256=sha(abi)))
        result,_ = physical.encoded(table)
        assert result==image_bytes(pe,va,size)
        assert all(x!=y for x,y in zip(result,image_bytes(native,va,size),strict=True))
        output.append(table)
    forms_data = physical.class_data(output[1])[2]
    assert forms_data==image_bytes(pe,cases[2]['va'],4)
    assert all(x!=y for x,y in zip(forms_data,image_bytes(native,cases[2]['va'],4),strict=True))
    return output,{REC/p['path'] for p in settings['sources']}


def challenge(work,manifest,old,packages,originals,offsets,baseline,opaque):
    (work/'asm').mkdir()
    poisoned = bytearray(opaque)
    for at,size in offsets:
        assert opaque[at:at+size]==baseline[at:at+size]
        poisoned[at:at+size] = bytes(x^255 for x in poisoned[at:at+size])
    (work/'opaque.bin').write_bytes(poisoned)
    expected = bytearray(opaque)
    for row in old:
        lo,hi = row['file_offset'],row['file_offset']+row['size']
        expected[lo:hi] = baseline[lo:hi]
    control = bytearray(expected)
    for at,size in offsets:
        control[at:at+size] = poisoned[at:at+size]

    def execute(chunks,sources,result_bytes):
        for row,text in zip(chunks,sources,strict=True):
            (work/row['source']).write_bytes(text)
        cfg = dict(manifest,chunks=chunks,pascal=None,pascal_layers=[],
                   original_sha256=sha(result_bytes),opaque_sha256=sha(poisoned))
        (work/'project.json').write_bytes(encode(cfg))
        output = work/'result.exe'
        with redirect_stdout(io.StringIO()):
            run = build_project(work,REC/'tools/nasm.exe',output,workers=2,
                                apply_pascal=lambda *a,**k: ({},None),assemble=assemble)
        assert output.read_bytes()==result_bytes
        assert run['whole_file_byte_exact'] and run['assembly_chunks_built']==len(chunks)

    controls = []
    for row in old:
        lo,hi = row['file_offset'],row['file_offset']+row['size']
        controls.append(dict(row,baseline_sha256=sha(control[lo:hi])))
    execute(controls,originals,control)
    execute([row for row,_,_ in packages],[text for _,text,_ in packages],expected)
    return dict(inverted_bytes=sum(size for _,size in offsets),control_sha256=sha(control),
                restored_sha256=sha(expected))


def verify(install,preview):
    assert not sys.flags.optimize and not (install and preview)
    path = REC/'project.json'
    project = read(path)
    read_source = lambda p: (ROOT/p).read_bytes()
    before = project if install or preview else physical.prior_manifest(read_source,project)
    pe = shared.load_image()
    snapshot = bytes(pe.__data__)
    opaque = (REC/'opaque.bin').read_bytes()
    assert sha(snapshot)==project['original_sha256'] and sha(opaque)==project['opaque_sha256']
    ledger = {r['va']:r for r in read(ROOT/'recovery/accepted.json')['functions']}
    cases = read(HERE/'cases.json')['targets']
    assert [(c['va'],c['size']) for c in cases]==[(0x448f70,124),(0x47de10,16),(0x8f3c14,4)]
    spans = [pair for r in ledger.values() for pair in r['ranges']]
    spans.extend((r['va'],r['va']+r['size'])
                 for l in [project['pascal'],*project['pascal_layers']] for r in l['functions'])
    offsets = []
    mask,_ = dependencies(before,snapshot,2,False)
    for case in cases:
        va,size = case['va'],case['size']
        assert not any(a<va+size and va<b for a,b in spans)
        at = pe.get_offset_from_rva(va-project['image_base'])
        assert sum(mask[at:at+size])==size
        offsets.append((at,size))
    containers = []
    for case in cases[:2]:
        va,size = case['va'],case['size']
        row, = [r for r in before['chunks'] if r['va']<=va and va+size<=r['va']+r['size']]
        containers.append(row)
    originals = [(REC/r['source']).read_bytes() for r in containers]
    with TemporaryDirectory(prefix='vcl-startup-',dir=ROOT/'.local') as folder:
        work = Path(folder)
        tables,pins = predict(work/'carrier',project,cases,pe,ledger)
        packages = [physical.replace(old,src,table)
                    for old,src,table in zip(containers,originals,tables,strict=True)]
        packages.append(physical.class_data(tables[1]))
        scratch = work/'challenge'
        scratch.mkdir()
        checked = challenge(scratch,project,containers,packages,originals,offsets,snapshot,opaque)
    total = 144
    assert total==checked['inverted_bytes']
    pins.update({HERE/'verify.py',HERE/'physical.py',HERE/'cases.json', COMMON/'resource_tables.py',
                 INIT/'imports_scope.py',INIT/'proof.json',COMBINED,HINT,METADATA,
                 STOCK/'Forms.pas',STOCK/'Buttons.pas',ROOT/'tools/recovery_carriers.py',
                 ROOT/'tools/recovery_opaque_audit.py',ROOT/'decomp/toolchain/c3/address_link.py',
                 ROOT/'decomp/toolchain/c3/fixed_image.py',
                 EXP/'fixed-map-bindings-127/mixed_data_image.py',*(REC/r['source'] for r in containers)})
    result = dict(module=HERE.name,functions=[],physical_bytes=total,image_sha256=sha(snapshot),tables=tables,
                  previous_chunks=containers,substitution=checked,
                  inputs={p.relative_to(ROOT).as_posix():sha(p.read_bytes()) for p in sorted(pins)},
                  pins=dict(index_sha256=sha((ROOT/'decomp/reference/native_ranges.json').read_bytes())))
    report = HERE/'proof.json'
    text = (json.dumps(result,sort_keys=True,indent=2)+'\n').encode()
    replacements = {old['source']:current for old,(current,_,_) in zip(containers,packages[:2],strict=True)}
    manifest = dict(before,chunks=[*[replacements.get(r['source'],r) for r in before['chunks']],packages[2][0]])
    if install:
        assert not report.exists() and all(not (REC/r['source']).exists() for r,_,_ in packages)
        for row,data,_ in packages:
            (REC/row['source']).write_bytes(data)
        report.write_bytes(text)
        path.write_bytes(encode(manifest))
    elif not preview:
        assert manifest==project and text==report.read_bytes()
    if not preview:
        remaining,_ = dependencies(manifest,snapshot,2,False)
        assert sum(mask)-sum(remaining)==total
        assert sum(r['size'] for r in physical.owners(read_source,manifest,snapshot))==total
    print('144 unique bytes of Forms/Buttons imports and Forms class storage restored.',flush=True)


if __name__=='__main__':
    arg = argparse.ArgumentParser(description=__doc__)
    arg.add_argument('--install',action='store_true')
    arg.add_argument('--prove-only',action='store_true')
    opts = arg.parse_args()
    verify(opts.install,opts.prove_only)
