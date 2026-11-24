"""Generate initial SysUtils exception records and stock resource pointer arrays."""
import argparse
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor
from importlib.util import spec_from_file_location,module_from_spec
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
SYS_PROOF = EXP/'delphi-sysutils-resource-import-storage-20261124/proof.json'
BTN_PROOF = EXP/'delphi-vcl-caption-and-hint-imports-20261124/proof.json'
FINAL = EXP/'delphi-sysutils-shutdown-20261121/proof.json'
COMBINED = EXP/'combined-main-20261122/proof.json'
SHARED = EXP/'delphi-library-resource-table-storage-20261124/resource_tables.py'
FIXTURE = EXP/'delphi-resource-array-initial-storage-20261124/verify.py'
METADATA = EXP/'save-replay-18/metadata_contract.py'
SYS_STOCK = ROOT/'decomp/reference/delphi7/Source/Rtl/Sys/SysUtils.pas'
BTN_STOCK = ROOT/'decomp/reference/delphi7/Source/Vcl/Buttons.pas'
sys.path[:0] = [str(HERE),str(ROOT/'tools'),str(ROOT/'decomp/toolchain/c3'),
                str(EXP/'fixed-map-bindings-127')]
from address_link import image_bytes, relocation_types
from project_manifest import encode
from recovery_opaque_audit import dependencies
import physical


def load(name,path):
    spec = spec_from_file_location(name,path)
    result = module_from_spec(spec)
    spec.loader.exec_module(result)
    return result


shared = load('_rtl_array_shared',SHARED)
fixture = load('_rtl_array_fixture',FIXTURE)
meta = load('_rtl_array_meta',METADATA)
read = shared.read
sha = physical.sha


def compiled_settings(work,manifest,seed,stock):
    row, = [r for r in manifest['pascal_layers'] if r.get('module')==seed]
    settings = {k:v for k,v in row.items() if k not in shared.EXCLUDED}
    source, = [q['path'] for q in settings['sources'] if Path(q['path']).name==stock.name]
    assert (REC/source).read_bytes()==stock.read_bytes()
    pe,mp = shared.compile_workspace(work,settings)
    mapping = defaultdict(set)
    for item in shared.map_entries(mp.read_text(encoding='latin1'),pe):
        mapping[item['segment'],item['symbol'].lower()].add(item['address'])
    return pe,mapping,source,{stock,*(REC/p['path'] for p in settings['sources'])}


def pointer_array(array, unit, mapped, entries):
    name = array[0]
    spec = array[1]
    ca, = mapped[2,(unit+'.'+name).lower()]
    assert ca==spec['compiled']
    positions = {(r['array'],r['index']):r for r in entries}
    rows = [positions[name,i] for i in range(len(spec['resources']))]
    assert [r['resource'] for r in rows]==spec['resources']
    return (spec['native'],ca,spec['resources'],[r['native_descriptor'] for r in rows],
            [r['compiled_descriptor'] for r in rows])


def sysutils(work, manifest, blob, ledger):
    native = shared.load_indexed_pe(blob)
    compiled, mapped, source, inputs = compiled_settings(work,manifest,'delphi-sysutils-bootstrap-20261121-01',SYS_STOCK)
    text = SYS_STOCK.read_text(encoding='latin1')
    proof = read(SYS_PROOF)
    arrays = proof['arrays']
    imports = [e for r in proof['tables'] for e in r['entries']]
    lifecycle = proof['lifecycle'][1]
    final = lifecycle['va']
    cf = lifecycle['compiled_va']
    assert sha(image_bytes(compiled,cf,lifecycle['size']))==lifecycle['compiled_sha256']
    assert sha(image_bytes(native,final,lifecycle['size']))==lifecycle['native_sha256']
    assert ledger[final]['ranges']==[[final,final+lifecycle['size']]]
    assert COMBINED.relative_to(ROOT).as_posix() in ledger[final]['proof_sources']
    f, = [r for r in read(FINAL)['functions'] if r['va']==final]
    tagged, = [r for r in read(COMBINED)['functions'] if r['va']==final]
    assert FINAL.relative_to(ROOT).as_posix() in tagged['reports'] and f['native_sha256']==lifecycle['native_sha256']
    output = {}
    pairs = []
    for name,typ,off in [('EmptyStr','string',350),('EmptyWideStr','WideString',340)]:
        assert f"{name}: {typ} = '';" in text
        pair = shared.pointer(native,final+off),shared.pointer(compiled,cf+off)
        assert mapped[2,'sysutils.'+name.lower()]=={pair[1]}
        pairs.append(pair)
    assert all(b-a==4 for a,b in zip(*pairs))
    output['SysUtils.EmptyStrings'] = (*pairs[0],['EmptyStr','EmptyWideStr'],[0,0],[0,0])
    output['SysUtils.FormatErrorStrs'] = pointer_array(('FormatErrorStrs',arrays['FormatErrorStrs']),'SysUtils',mapped,imports)
    calendar = [pointer_array((name,arrays[name]),'SysUtils',mapped,imports)
                for name in ('DefShortMonthNames','DefLongMonthNames','DefShortDayNames','DefLongDayNames')]
    for a,b in zip(calendar,calendar[1:]):
        assert a[0]+4*len(a[2])==b[0] and a[1]+4*len(a[2])==b[1]
    output['SysUtils.DefCalendarNames'] = (calendar[0][0],calendar[0][1],
                                           *[sum([r[i] for r in calendar],[]) for i in range(2,5)])
    assert re.search(r'TErrorRec = record\s+Code:\s*Integer;\s+Ident:\s*string;\s+end;',text)
    assert re.search(r'TExceptRec = record\s+EClass:\s*ExceptClass;\s+EIdent:\s*string;\s+end;',text)
    for name,key,off in [('ErrorMap','Ident',71),('ExceptMap','EIdent',50)]:
        spec = arrays[name]
        ca,va = shared.pointer(compiled,cf+off),shared.pointer(native,final+off)
        assert (ca,va)==(spec['compiled'],spec['native']) and spec['stride']==8 and spec['member']==4
        assert mapped[2,'sysutils.'+name.lower()]=={ca}
        start = text.index(name+': array[')
        stop = text.index('));',start)+1 if name=='ErrorMap' else text.index('{$IFDEF LINUX}',start)
        kind = 'Code' if name=='ErrorMap' else 'EClass'
        definitions = re.findall(r'\('+kind+r':\s*(\w+);\s*'+key+r':\s*(\w+)\)',text[start:stop])
        assert [label for _,label in definitions]==spec['resources']
        c_values,n_values,labels = [],[],[]
        classes = {}
        for val,label in definitions:
            if kind=='Code':
                cc = nn = int(val)
            else:
                if val not in classes:
                    c_vmt, = meta.vmts(compiled,val)
                    n_vmt, = meta.vmts(native,val)
                    for pe,vmt in [(compiled,c_vmt),(native,n_vmt)]:
                        assert shared.pointer(pe,vmt-76)==vmt
                        cell = shared.pointer(pe,vmt-44)
                        assert image_bytes(pe,cell,len(val)+1)==bytes([len(val)])+val.encode('ascii')
                    assert image_bytes(compiled,c_vmt-40,4)==image_bytes(native,n_vmt-40,4)
                    classes[val] = c_vmt,n_vmt
                cc,nn = classes[val]
            c_values.extend([cc,0])
            n_values.extend([nn,0])
            labels.extend([val,label])
        output['SysUtils.'+name] = (va,ca,labels,n_values,c_values)
    return native,compiled,source,output,inputs|{SYS_PROOF,FINAL,COMBINED,METADATA}


def buttons(work,manifest,blob):
    native = shared.load_indexed_pe(blob)
    compiled,mapped,source,inputs = compiled_settings(
        work,manifest,'delphi-unit-import-tables-20261121-02',BTN_STOCK)
    table, = [r for r in read(BTN_PROOF)['tables'] if r['unit']=='Buttons']
    ca, = mapped[2,'buttons.bitbtncaptions']
    init, = mapped[1,'buttons.buttons']
    life = table['initializer']
    assert ca==table['compiled_base'] and sha(image_bytes(compiled,init,life['size']))==life['compiled_sha256']
    assert sha(image_bytes(native,life['va'],life['size']))==life['native_sha256']
    stock = BTN_STOCK.read_text(encoding='latin1')
    raw, = re.findall(r'BitBtnCaptions:\s*array\[TBitBtnKind\] of Pointer = \(([^)]+)\);',stock)
    labels = [x.strip() for x in raw.split(',')]
    rows = sorted(table['records'],key=lambda r:r['index'])
    assert labels==['nil',*['@'+r['symbol'] for r in rows]]
    values = [0,*[r['native_descriptor'] for r in rows]]
    expected = [0,*[r['compiled_descriptor'] for r in rows]]
    description = dict(zip(range(1,11),rows,strict=True))
    assert all(description[i]['index']==i for i in range(1,11))
    result = (table['native_base'],ca,[None,*[r['symbol'] for r in rows]],values,expected)
    return native,compiled,source,{'Buttons.BitBtnCaptions':result},inputs|{BTN_PROOF}


def contents(case,witness,manifest):
    native,compiled,source,tables,inputs = witness
    va,ca,labels,values,expected = tables[case['symbol']]
    size = case['size']
    assert va==case['va'] and size==4*len(labels)==4*len(values)==4*len(expected)
    for pe,base,vector in [(compiled,ca,expected),(native,va,values)]:
        where = base-pe.OPTIONAL_HEADER.ImageBase
        s = pe.get_section_by_rva(where)
        assert s.Characteristics&0x80000000 and where+size<=s.VirtualAddress+s.SizeOfRawData
        _,kind = case['symbol'].split('.')
        if kind=='ErrorMap':
            translated = {}
        else:
            translated = {base+4*i:3 for i,v in enumerate(vector) if v}
        rel = relocation_types(pe)
        assert {at:t for at,t in rel.items() if base<=at<base+size}==translated
        assert image_bytes(pe,base,size)==struct.pack('<'+'I'*len(vector),*vector)
    pos = native.get_offset_from_rva(va-manifest['image_base'])
    return dict(case,source=source,compiled_va=ca,file_offset=pos,values=values,resources=labels,
                compiled_sha256=sha(image_bytes(compiled,ca,size)))


# Check v2 (integration on main): experiments installed later may append their rows
# after this experiment's rows, so the check compares this experiment's rows and
# the remaining rows separately instead of requiring this experiment to be last.
CHECK = 'own-rows-v2'


def installed_as(project, prior, rows):
    own = [r for r in project['chunks'] if r['source'].startswith(physical.ASM)]
    others = [r for r in project['chunks'] if not r['source'].startswith(physical.ASM)]
    return own == rows and dict(project, chunks=others) == prior


def verify(install,preview):
    assert not sys.flags.optimize and not (install and preview)
    path = REC/'project.json'
    current = read(path)
    prior = dict(current,chunks=[r for r in current['chunks'] if not r['source'].startswith(physical.ASM)])
    pe = shared.load_image()
    blob = bytes(pe.__data__)
    opaque = (REC/'opaque.bin').read_bytes()
    assert sha(blob)==current['original_sha256'] and sha(opaque)==current['opaque_sha256']
    ledger = {r['va']:r for r in read(ROOT/'recovery/accepted.json')['functions']}
    cases = read(HERE/'cases.json')['targets']
    assert sum(r['size'] for r in cases)==444
    old_mask,_ = dependencies(prior,blob,2,False)
    occupied = [t for r in ledger.values() for t in r['ranges']]
    occupied.extend((r['va'],r['va']+r['size'])
                    for layer in [current['pascal'],*current['pascal_layers']] for r in layer['functions'])
    for case in cases:
        va,size = case['va'],case['size']
        pos = pe.get_offset_from_rva(va-current['image_base'])
        assert not any(a<va+size and va<b for a,b in occupied)
        assert not any(r['file_offset']<pos+size and pos<r['file_offset']+r['size'] for r in prior['chunks'])
        assert sum(old_mask[pos:pos+size])==size and opaque[pos:pos+size]==blob[pos:pos+size]
    with TemporaryDirectory(prefix='data-rtl-',dir=ROOT/'.local') as tmp:
        work = Path(tmp)
        with ThreadPoolExecutor(2) as workers:
            first = workers.submit(sysutils,work/'r',current,blob,ledger)
            second = workers.submit(buttons,work/'b',current,blob)
            outputs = {'SysUtils':first.result(),'Buttons':second.result()}
        tables = [contents(c,outputs[c['symbol'].split('.')[0]],current) for c in cases]
        packages = [physical.artifact(t) for t in tables]
        target = work/'test'
        target.mkdir()
        poison = fixture.challenge(target,current,tables,packages,opaque)
    inputs = set().union(*(v[4] for v in outputs.values()))
    inputs.update({HERE/'verify.py',HERE/'cases.json',HERE/'physical.py',SHARED,FIXTURE,
                   ROOT/'tools/recovery_carriers.py',ROOT/'tools/recovery_opaque_audit.py',
                   ROOT/'decomp/toolchain/c3/address_link.py',ROOT/'decomp/toolchain/c3/fixed_image.py',
                   EXP/'fixed-map-bindings-127/mixed_data_image.py'})
    report = dict(module=HERE.name,check=CHECK,functions=[],physical_bytes=444,image_sha256=sha(blob),
                  tables=tables,substitution=poison,
                  inputs={p.relative_to(ROOT).as_posix():sha(p.read_bytes()) for p in sorted(inputs)},
                  pins=dict(index_sha256=sha((ROOT/'decomp/reference/native_ranges.json').read_bytes())))
    proof_path = HERE/'proof.json'
    data = (json.dumps(report,sort_keys=True,indent=2)+'\n').encode()
    after = dict(prior,chunks=[*prior['chunks'],*[r for r,_,_ in packages]])
    if install:
        assert not proof_path.exists() and current==prior
        for row,text,_ in packages:
            assert not (REC/row['source']).exists()
            (REC/row['source']).write_bytes(text)
        proof_path.write_bytes(data)
        path.write_bytes(encode(after))
    elif not preview:
        assert proof_path.read_bytes()==data and installed_as(current,prior,[r for r,_,_ in packages])
    if not preview:
        new_mask,_ = dependencies(after,blob,2,False)
        assert sum(old_mask)-sum(new_mask)==444
        assert sum(r['size'] for r in physical.owners(lambda p:(ROOT/p).read_bytes(),after,blob))==444
    print('444 unique bytes of typed SysUtils and Buttons initial storage were restored.',flush=True)


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--prove-only',action='store_true')
    args = parser.parse_args()
    verify(args.install,args.prove_only)
