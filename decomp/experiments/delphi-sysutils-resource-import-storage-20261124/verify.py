"""Restore both SysUtils resource startup tables from fixed typed operands."""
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
INIT = EXP/'delphi-sysutils-bootstrap-20261121/proof.json'
FINI = EXP/'delphi-sysutils-shutdown-20261121/proof.json'
LOCALE = EXP/'sysutils-locale-settings-20261120/proof.json'
FORMAT = EXP/'rtl-core-20261116/proof.json'
COMBINED = EXP/'combined-main-20261122/proof.json'
SHARED = EXP/'delphi-library-resource-table-storage-20261124/resource_tables.py'
ABI = EXP/'delphi-unit-import-tables-20261121/imports_scope.py'
STOCK = ROOT/'decomp/reference/delphi7/Source/Rtl/Sys/SysUtils.pas'
sys.path[:0] = [str(HERE),str(ROOT/'tools'),str(ROOT/'decomp/toolchain/c3'),
                str(EXP/'fixed-map-bindings-127')]
from address_link import decode, image_bytes, prove_body, relocation_types, replay_link, resource_string_identity
from fixed_image import assemble
from mixed_data_image import build_project
from project_manifest import encode
from recovery_opaque_audit import dependencies
import physical


def load(name,path):
    spec = spec_from_file_location(name,path)
    obj = module_from_spec(spec)
    spec.loader.exec_module(obj)
    return obj


shared = load('_sysutils_resources',SHARED)
scope = load('_sysutils_abi',ABI)
read = shared.read
sha = physical.sha
VA = 0x412CBC
SIZE = 720
NATIVE_INIT = 0x41310C
NATIVE_FINI = 0x412F8C


def accepted(ledger, path, va, native):
    proof, = [r for r in read(path)['functions'] if r['va']==va]
    rel = path.relative_to(ROOT).as_posix()
    entry = ledger[va]
    assert entry['ranges']==[[va,va+proof['size']]]
    if rel not in entry['proof_sources']:
        assert COMBINED.relative_to(ROOT).as_posix() in entry['proof_sources']
        parent, = [r for r in read(COMBINED)['functions'] if r['va']==va]
        assert rel in parent['reports'] and parent['native_sha256']==proof['native_sha256']
    assert sha(image_bytes(native,va,proof['size']))==proof['native_sha256']
    return proof


def operand(donor,offset,compiled,ca,native):
    target, = [p['native_target'] for p in donor['patches'] if p['offset']==offset]
    assert shared.pointer(native,donor['va']+offset)==target
    return shared.pointer(compiled,ca+offset),target


def arrays_from_source(text,names,compiled,native,ledger,fini,cf):
    locale = accepted(ledger,LOCALE,0x410694,native)
    fmt = accepted(ledger,FORMAT,0x40D960,native)
    lc, = names[1,'sysutils.getmonthdaynames']
    fc, = names[1,'sysutils.formaterror']
    result = {}
    specs = [
        ('ErrorMap',7,8,4,fini,cf,71),
        ('ExceptMap',22,8,4,fini,cf,50),
        ('DefShortMonthNames',12,4,0,locale,lc,59),
        ('DefLongMonthNames',12,4,0,locale,lc,94),
        ('DefShortDayNames',7,4,0,locale,lc,170),
        ('DefLongDayNames',7,4,0,locale,lc,207),
        ('FormatErrorStrs',2,4,0,fmt,fc,70),
    ]
    for name,count,stride,member,donor,ca,offset in specs:
        cs,ns = operand(donor,offset,compiled,ca,native)
        assert names[2,'sysutils.'+name.lower()]=={cs}
        if stride==8:
            start = text.index(name+': array[')
            if name=='ErrorMap':
                body = text[start:text.index('));',start)+3]
                resources = re.findall(r'\bIdent:\s*(S\w+)',body)
            else:
                body = text[start:text.index('{$IFDEF LINUX}',start)]
                resources = re.findall(r'\bEIdent:\s*(S\w+)',body)
            for image,at in [(compiled,ca),(native,donor['va'])]:
                assert image_bytes(image,at+offset+4,5)==b'\xb9'+struct.pack('<I',count)
        else:
            raw, = re.findall(r'\b'+name+r':\s*array\[\d+\.\.\d+\] of (?:Pointer|PResStringRec) = \(([^)]+)\);',text)
            resources = [q.strip() for q in raw.split(',')]
            assert all(re.fullmatch(r'@S\w+',q) for q in resources)
            resources = [q[1:] for q in resources]
        assert len(resources)==count
        for image,base in [(compiled,cs),(native,ns)]:
            rva = base-image.OPTIONAL_HEADER.ImageBase
            section = image.get_section_by_rva(rva)
            assert section.Characteristics&0x80000000
            assert rva+stride*count<=section.VirtualAddress+section.SizeOfRawData
        result[name] = dict(compiled=cs,native=ns,stride=stride,member=member,resources=resources,
                            consumer_va=donor['va'],consumer_operand=offset,
                            consumer_hash=donor['native_sha256'])
    all_dest = [a['native']+i*a['stride']+a['member'] for a in result.values() for i in range(len(a['resources']))]
    assert len(set(all_dest))==len(all_dest)==69
    return result


def replay(compiled,native,ca,va,proof,finally_handler):
    assert (ca,va)==(proof['compiled_va'],proof['va'])
    size = proof['size']
    code,raw = image_bytes(compiled,ca,size),image_bytes(native,va,size)
    assert sha(code)==proof['compiled_sha256'] and sha(raw)==proof['native_sha256']
    bindings = {}
    for patch in proof['patches']:
        if patch['evidence']=='pinned_symbol_binding':
            left,right = patch['compiled_target'],patch['native_target']
            assert bindings.setdefault(left,right)==right
    patches = prove_body(code,ca,compiled,raw,va,native,bindings,finally_handlers=(0x404D1C,))
    assert patches==proof['patches']
    widths = [i.size for i in decode(code,ca)]
    metadata = dict(schema=1,compiled_va=ca,native_va=va,size=size,compiled_sha256=sha(code),
                    native_sha256=sha(raw),patches=patches,compiled_finally_handlers=[finally_handler],
                    instruction_sizes=widths)
    assert replay_link(code,ca,compiled,va,metadata)==raw
    return dict(va=va,size=size,native_sha256=sha(raw),compiled_sha256=sha(code),
                compiled_va=ca,instructions=len(widths),patches=len(patches))


def direct(pe,at):
    code = image_bytes(pe,at,5)
    assert code[0]==0xe8
    return at+5+int.from_bytes(code[1:],'little',signed=True)


def predict(work,manifest,cases,pe,ledger):
    seed, = [q for q in manifest['pascal_layers'] if q.get('module')=='delphi-sysutils-bootstrap-20261121-01']
    settings = {k:v for k,v in seed.items() if k not in shared.EXCLUDED}
    source, = [q['path'] for q in settings['sources'] if Path(q['path']).name=='SysUtils.pas']
    assert (REC/source).read_bytes()==STOCK.read_bytes()
    resources = shared.NativeResources(pe,cases)
    native = resources.image
    init = accepted(ledger,INIT,NATIVE_INIT,native)
    fini = accepted(ledger,FINI,NATIVE_FINI,native)
    compiled,map_path = shared.compile_workspace(work,settings)
    names = defaultdict(set)
    for row in shared.map_entries(map_path.read_text(encoding='latin1'),compiled):
        names[row['segment'],row['symbol'].lower()].add(row['address'])
    ci, = names[1,'sysutils.sysutils']
    fin, = names[1,'system.@handlefinally']
    _, cstartup = shared.select_table(compiled,[ci])
    (_,cf), = [r for r in cstartup if r[0]==ci]
    _, nstartup = shared.select_table(native,[NATIVE_INIT],shared.NATIVE_STARTUP_TABLE)
    assert (NATIVE_INIT,NATIVE_FINI) in nstartup
    lifecycle = [replay(compiled,native,ci,NATIVE_INIT,init,fin),
                 replay(compiled,native,cf,NATIVE_FINI,fini,fin)]
    arrays = arrays_from_source(STOCK.read_text(encoding='latin1'),names,compiled,native,ledger,fini,cf)
    excluded = {field['native']+i*field['stride']
                for field in arrays.values() for i in range(len(field['resources'])) if field['stride']==4}
    cr,nr = relocation_types(compiled),relocation_types(native)
    tables = []
    possible = []
    for case,groups,role,off,count,stride in [
        (cases[0],('ExceptMap','ErrorMap'),'resstringimports',27,29,8),
        (cases[1],('DefLongDayNames','DefShortDayNames','DefLongMonthNames',
                   'DefShortMonthNames','FormatErrorStrs'),'imports',37,40,12),
    ]:
        va,size = case['va'],case['size']
        ct = shared.pointer(compiled,ci+off)
        assert shared.pointer(native,NATIVE_INIT+off)==va
        cl, = names[1,'system.@init'+role]
        nl,prefix,suffix = scope.LOADERS[role]
        head,tail = bytes.fromhex(prefix),bytes.fromhex(suffix)
        for image,start,loader,loads in [(compiled,ci,cl,names[1,'system.loadresstring']),
                                         (native,NATIVE_INIT,nl,{0x407AE0})]:
            assert direct(image,start+off+4)==loader
            assert image_bytes(image,loader,len(head))==head
            if tail:
                call = loader+len(head)
                assert direct(image,call) in loads and image_bytes(image,call+5,len(tail))==tail
        assert image_bytes(compiled,ct,4)==struct.pack('<I',count) and ct not in cr and va not in nr
        ordinal = [(group,i) for group in groups                       for i in reversed(range(len(arrays[group]['resources'])))]
        assert len(ordinal)==count and size==4+count*stride
        entries = []
        for pos,(group,i) in enumerate(ordinal):
            a,b = ct+4+pos*stride, va+4+pos*stride
            field = arrays[group]
            shift = field['stride']*i+field['member']
            assert shared.pointer(compiled,a)==field['compiled']+shift
            c_import = shared.pointer(compiled,a+4)
            c_desc = shared.pointer(compiled,c_import)
            identity = resource_string_identity(compiled,c_desc)
            assert identity[0] in names[2,'sysinit.hinstance']
            if field['stride']==4:
                assert shared.pointer(compiled,field['compiled']+shift)==c_desc
            key = tuple(sorted(identity[1].items()))
            possible.append({addr-c_desc for addr in resources.descriptors[key]})
            assert nr.get(b)==nr.get(b+4)==3
            if stride==12:
                assert image_bytes(compiled,a+8,4)==bytes(4) and a+8 not in cr and b+8 not in nr
            entries.append(dict(array=group,index=i,resource=field['resources'][i],
                                languages={str(k):v for k,v in key},compiled_descriptor=c_desc,
                                compiled_import=c_import,addend=0))
        tables.append(dict(va=va,size=size,symbol=case['symbol'].split('.')[1],stride=stride,
                           entries=entries,compiled_table=ct,loader=dict(compiled=cl,native=nl)))
    delta, = set.intersection(*possible)
    for table in tables:
        for row in table['entries']:
            d = row['compiled_descriptor']+delta
            cell, = resources.import_cells[d]-excluded
            assert shared.pointer(native,cell)==d
            row.update(native_import=cell,native_descriptor=d)
    payload,_ = physical.render(tables,arrays)
    cursor = 0
    for table in tables:
        data = payload[cursor:cursor+table['size']]
        assert data==image_bytes(pe,table['va'],table['size'])
        assert all(x!=y for x,y in zip(data,image_bytes(native,table['va'],table['size']),strict=True))
        table['digest'] = sha(data)
        cursor += table['size']
    return source,arrays,tables,lifecycle,delta,{REC/q['path'] for q in settings['sources']}


def poison(folder,project,old,current,original,updated,offset,baseline,opaque):
    (folder/'asm').mkdir()
    bad = bytearray(opaque)
    assert bad[offset:offset+SIZE]==baseline[offset:offset+SIZE]
    bad[offset:offset+SIZE] = bytes(b^255 for b in bad[offset:offset+SIZE])
    (folder/'opaque.bin').write_bytes(bad)
    lo,hi = old['file_offset'],old['file_offset']+old['size']
    good = bytearray(opaque)
    good[lo:hi] = baseline[lo:hi]
    control = bytearray(good)
    control[offset:offset+SIZE] = bad[offset:offset+SIZE]
    for chunk,text,expected in [(dict(old,baseline_sha256=sha(control[lo:hi])),original,control),
                                (current,updated,good)]:
        (folder/chunk['source']).write_bytes(text)
        fixture = dict(project,chunks=[chunk],pascal=None,pascal_layers=[],
                       original_sha256=sha(expected),opaque_sha256=sha(bad))
        (folder/'project.json').write_bytes(encode(fixture))
        output = folder/'result.exe'
        with redirect_stdout(io.StringIO()):
            result = build_project(folder,REC/'tools/nasm.exe',output,workers=1,
                                   apply_pascal=lambda *a,**k: ({},None),assemble=assemble)
        assert result['whole_file_byte_exact'] and result['assembly_chunks_built']==1
        assert output.read_bytes()==expected
    return dict(inverted_bytes=SIZE,control_sha256=sha(control),restored_sha256=sha(good))


def verify(install,preview):
    assert not sys.flags.optimize and not (install and preview)
    manifest_path = REC/'project.json'
    manifest = read(manifest_path)
    in_root = lambda path:(ROOT/path).read_bytes()
    before = manifest if install or preview else physical.prior_manifest(in_root,manifest)
    old, = [r for r in before['chunks'] if r['va']<=VA and VA+SIZE<=r['va']+r['size']]
    offset = old['file_offset']+VA-old['va']
    native = shared.load_image()
    baseline = bytes(native.__data__)
    opaque = (REC/'opaque.bin').read_bytes()
    assert sha(baseline)==manifest['original_sha256'] and sha(opaque)==manifest['opaque_sha256']
    assert offset==native.get_offset_from_rva(VA-manifest['image_base'])
    ledger = {r['va']:r for r in read(ROOT/'recovery/accepted.json')['functions']}
    assert not any(a<VA+SIZE and VA<b for r in ledger.values() for a,b in r['ranges'])
    assert not any(r['va']<VA+SIZE and VA<r['va']+r['size']
                   for layer in [before['pascal'],*before['pascal_layers']] for r in layer['functions'])
    mask,_ = dependencies(before,baseline,2,False)
    assert sum(mask[offset:offset+SIZE])==SIZE
    cases = read(HERE/'cases.json')['targets']
    assert [(r['va'],r['size']) for r in cases]==[(VA,236),(VA+236,484)]
    original = (REC/old['source']).read_bytes()
    with TemporaryDirectory(prefix='sysutils-boot-',dir=ROOT/'.local') as tmp:
        work = Path(tmp)
        src, arrays, tables, lifecycle, delta, inputs = predict(work/'carrier',manifest,cases,native,ledger)
        current, updated, data = physical.replace(old,original,tables,arrays)
        assert data==baseline[offset:offset+SIZE]
        temp = work/'trial'
        temp.mkdir()
        checked = poison(temp,manifest,old,current,original,updated,offset,baseline,opaque)
    inputs.update({Path(__file__),HERE/'cases.json',HERE/'physical.py',INIT,FINI,LOCALE,FORMAT,COMBINED,SHARED,ABI,
                   STOCK,REC/old['source'],ROOT/'tools/recovery_carriers.py',ROOT/'tools/recovery_opaque_audit.py',
                   ROOT/'decomp/toolchain/c3/address_link.py',ROOT/'decomp/toolchain/c3/fixed_image.py',
                   ROOT/'decomp/toolchain/c3/d7_unit_lifecycle.py',EXP/'fixed-map-bindings-127/mixed_data_image.py'})
    proof = dict(module=HERE.name,functions=[],physical_bytes=SIZE,image_sha256=sha(baseline),
                 source=src,arrays=arrays,tables=tables,lifecycle=lifecycle,descriptor_delta=delta,
                 previous_chunk=old,substitution=checked,
                 inputs={p.relative_to(ROOT).as_posix():sha(p.read_bytes()) for p in sorted(inputs)},
                 pins=dict(index_sha256=sha((ROOT/'decomp/reference/native_ranges.json').read_bytes())))
    target = HERE/'proof.json'
    rendered = (json.dumps(proof,sort_keys=True,indent=2)+'\n').encode()
    after = dict(before,chunks=[current if r==old else r for r in before['chunks']])
    if install:
        assert not target.exists() and not (REC/current['source']).exists()
        (REC/current['source']).write_bytes(updated)
        target.write_bytes(rendered)
        manifest_path.write_bytes(encode(after))
    elif not preview:
        assert target.read_bytes()==rendered and after==manifest
    if not preview:
        remaining,_ = dependencies(after,baseline,2,False)
        assert sum(mask)-sum(remaining)==SIZE and not any(remaining[offset:offset+SIZE])
        assert sum(r['size'] for r in physical.owners(in_root,after,baseline))==SIZE
    print('720 unique SysUtils startup table bytes recovered with fresh Delphi compile and poison test.',flush=True)


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--prove-only',action='store_true')
    args = parser.parse_args()
    verify(args.install,args.prove_only)
