"""Recover the PE-backed initial SysUtils platform, locale and callback state."""
import argparse
from collections import defaultdict
from importlib.util import spec_from_file_location,module_from_spec
import json
from pathlib import Path
import re
import sys
import struct
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
EXP = HERE.parent
ROOT = HERE.parents[2]
REC = ROOT/'decomp/recovered'
STOCK = ROOT/'decomp/reference/delphi7/Source/Rtl/Sys/SysUtils.pas'
COMBINED = EXP/'combined-main-20261122/proof.json'
SHARED = EXP/'delphi-library-resource-table-storage-20261124/resource_tables.py'
FIXTURE = EXP/'delphi-resource-array-initial-storage-20261124/verify.py'
sys.path[:0] = [str(HERE),str(ROOT/'tools'),str(ROOT/'decomp/toolchain/c3'),
                str(EXP/'fixed-map-bindings-127')]
from address_link import image_bytes, relocation_types, ansi_literal
from project_manifest import encode
from recovery_opaque_audit import dependencies
import physical


def load(name,path):
    spec = spec_from_file_location(name,path)
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


shared = load('_numeric_rtl_compiler',SHARED)
fixture = load('_numeric_rtl_fixture',FIXTURE)
read = shared.read
sha = physical.sha



WITNESSES = {
    'platform': ('fast-sysutils-138',0x4115e4,'sysutils.initplatformid'),
    'lead': ('fast-rtl-123',0x411e9c,'sysutils.initleadbytes'),
    'prefix': ('delphi-sysutils-bootstrap-20261121',0x41310c,'sysutils.sysutils'),
    'exit': ('library-sysutils-exit-callback-20261121',0x40bcb4,'sysutils.addexitproc'),
    'bool': ('sysutils-bool-and-exception-display-20261120',0x40cbfc,'sysutils.booltostr'),
    'group': ('sysutils-locale-settings-20261120',0x411efc,'sysutils.iswesterngroup'),
}


def donor(key, native, ledger):
    folder,va,label = WITNESSES[key]
    path = EXP/folder/'proof.json'
    row, = [r for r in read(path)['functions'] if r['va']==va]
    entry = ledger[va]
    if path.relative_to(ROOT).as_posix() not in entry['proof_sources']:
        assert COMBINED.relative_to(ROOT).as_posix() in entry['proof_sources']
        parent, = [r for r in read(COMBINED)['functions'] if r['va']==va]
        assert path.relative_to(ROOT).as_posix() in parent['reports']
        assert parent['native_sha256']==row['native_sha256']
    assert entry['ranges']==[[va,va+row['size']]]
    assert sha(image_bytes(native,va,row['size']))==row['native_sha256']
    return path,va,label,row


def compiler(work, manifest, seed):
    layer, = [r for r in manifest['pascal_layers'] if r.get('module')==seed]
    settings = {k:v for k,v in layer.items() if k not in shared.EXCLUDED}
    source, = [r['path'] for r in settings['sources'] if Path(r['path']).name=='SysUtils.pas']
    compiled,mp = shared.compile_workspace(work,settings)
    symbols = defaultdict(set)
    for row in shared.map_entries(mp.read_text(encoding='latin1'),compiled):
        symbols[row['segment'],row['symbol'].lower()].add(row['address'])
    return compiled,symbols,source,{REC/r['path'] for r in settings['sources']}


def storage_binding(compiled,mapped,native,ledger,key,name,offset):
    path,va,proc,row = donor(key,native,ledger)
    pa, = mapped[1,proc]
    ca, = mapped[2,'sysutils.'+name.lower()]
    expected, = [p['native_target'] for p in row['patches'] if p['offset']==offset]
    ra = shared.pointer(native,va+offset)
    assert ra==expected
    uses = [place-pa for place,kind in relocation_types(compiled).items() if kind==3
            and pa<=place<pa+row['size']+8 and shared.pointer(compiled,place)==ca]
    assert uses
    return ca,ra,dict(retained_body=va,native_operand=offset,compiled_operands=uses,
                       accepted_proof=path.relative_to(ROOT).as_posix(),body_sha256=row['native_sha256'])


def literal_candidates(pe, text, start, end):
    payload = struct.pack('<iI',-1,len(text))+text+b'\0'
    raw = bytes(pe.__data__)
    off = pe.get_offset_from_rva(start-pe.OPTIONAL_HEADER.ImageBase)
    limit = pe.get_offset_from_rva(end-pe.OPTIONAL_HEADER.ImageBase)
    result = set()
    while (off:=raw.find(payload,off,limit))>=0:
        v = pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(off+8)
        assert ansi_literal(pe,v)==payload
        result.add(v)
        off += 1
    return result


def predict(work,manifest,cases,native,ledger):
    c,m,source,pins = compiler(work/'rtl',manifest,'fast-rtl-123')
    e,em,exit_source,ep = compiler(work/'exit',manifest,'library-sysutils-exit-callback-20261121')
    pins.update(ep)
    assert STOCK.read_bytes()==(REC/source).read_bytes()
    src = STOCK.read_text(encoding='latin1')
    assert 'ExitProcList: PExitProcInfo = nil;' in src and 'ExitProcList: PExitProcInfo = nil;' in (REC/exit_source).read_text(encoding='latin1')
    assert 'LeadBytes: set of Char = [];' in src
    assert "HexDisplayPrefix: string = '$';" in src
    assert "cSimpleBoolStrs: array [boolean] of String = ('0', '-1');" in src
    group, = re.findall(r'WesternGroups:\s*TLangGroups = \[([^\]]+)\]',src)
    values = {name:int(word,16) for name,word in re.findall(r'(\w+)\s*=\s*TLangGroup\(\$([0-9A-F]+)\);',src)}
    labels = [x.strip() for x in group.split(',')]
    assert len(labels)==len(set(labels))==12 and all(0<=values[x]<32 for x in labels)
    group_bits = sum(1<<values[x] for x in labels)
    outputs = {}
    names = ['Win32Platform','Win32MajorVersion','Win32MinorVersion','Win32BuildNumber','Win32CSDVersion']
    offsets = (28,37,46,69,85)
    locations = [storage_binding(c,m,native,ledger,'platform',n,i) for n,i in zip(names,offsets,strict=True)]
    for i,(ca,va,ev) in enumerate(locations):
        assert ca==locations[0][0]+4*i and va==locations[0][1]+4*i
        initial = "string = ''" if i==4 else 'Integer = 0'
        assert re.search(r'\b'+names[i]+r':\s*'+re.escape(initial)+r';',src)
    outputs['Win32VersionInitialState']=(c,source,4,[0]*5,[0]*5,locations)
    outputs['LeadBytes']=(c,source,4,[0]*8,[0]*8,[storage_binding(c,m,native,ledger,'lead','LeadBytes',61)])
    outputs['ExitProcList']=(e,exit_source,4,[0],[0],[storage_binding(e,em,native,ledger,'exit','ExitProcList',15)])
    outputs['WesternGroups']=(c,source,4,[group_bits],[group_bits],[storage_binding(c,m,native,ledger,'group','WesternGroups',13)])
    pair = storage_binding(c,m,native,ledger,'prefix','HexDisplayPrefix',56)
    cp = shared.pointer(c,pair[0])
    boot = WITNESSES['prefix'][1]
    native_prefix, = literal_candidates(native,b'$',0x401000,boot)
    assert ansi_literal(c,cp)==ansi_literal(native,native_prefix)
    outputs['HexDisplayPrefix']=(c,source,4,[native_prefix],[cp],[pair])
    pair = storage_binding(c,m,native,ledger,'bool','cSimpleBoolStrs',63)
    ce = [shared.pointer(c,pair[0]+4*i) for i in range(2)]
    text = (b'0',b'-1')
    guesses = [{v-addr for v in literal_candidates(native,t,0x401000,boot)}
               for t,addr in zip(text,ce,strict=True)]
    delta, = set.intersection(*guesses)
    native_bool = [x+delta for x in ce]
    assert all(ansi_literal(c,p)==ansi_literal(native,q) for p,q in zip(ce,native_bool,strict=True))
    outputs['cSimpleBoolStrs']=(c,source,4,native_bool,ce,[pair])
    results = []
    for case in cases:
        name = case['symbol'].split('.')[1]
        pe,src_path,width,n_values,c_values,bindings = outputs[name]
        ca,va,_ = bindings[0]
        assert va==case['va'] and case['size']==4*len(n_values)==4*len(c_values)
        row = dict(case,width=width,values=n_values,compiled_values=c_values,
                   compiled_va=ca,source=src_path,file_offset=native.get_offset_from_rva(va-manifest['image_base']),
                   witnesses=[w for _,_,w in bindings])
        _,_,data = physical.emit(row)
        assert data==image_bytes(native,va,case['size'])
        assert image_bytes(pe,ca,case['size'])==struct.pack('<'+'I'*len(c_values),*c_values)
        for image,start,payload in [(pe,ca,c_values),(native,va,n_values)]:
            reloc = {v:t for v,t in relocation_types(image).items() if start<=v<start+case['size']}
            expect = {start+4*i:3 for i,_ in enumerate(payload)} if name in ('HexDisplayPrefix','cSimpleBoolStrs') else {}
            assert reloc==expect
        results.append(row)
    pins.update(EXP/folder/'proof.json' for folder,_,_ in WITNESSES.values())
    return source,results,pins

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
    project = read(path)
    prior = dict(project,chunks=[r for r in project['chunks'] if not r['source'].startswith(physical.ASM)])
    native = shared.load_image()
    baseline = bytes(native.__data__)
    opaque = (REC/'opaque.bin').read_bytes()
    assert sha(baseline)==project['original_sha256'] and sha(opaque)==project['opaque_sha256']
    ledger = {r['va']:r for r in read(ROOT/'recovery/accepted.json')['functions']}
    occupied = [x for r in ledger.values() for x in r['ranges']]
    occupied.extend((r['va'],r['va']+r['size'])
                    for l in [project['pascal'],*project['pascal_layers']] for r in l['functions'])
    cases = read(HERE/'cases.json')['targets']
    low,_ = dependencies(prior,baseline,2,False)
    assert sum(r['size'] for r in cases)==72
    for case in cases:
        va,size = case['va'],case['size']
        at = native.get_offset_from_rva(va-project['image_base'])
        assert not any(a<va+size and va<b for a,b in occupied)
        assert not any(r['file_offset']<at+size and at<r['file_offset']+r['size'] for r in prior['chunks'])
        assert sum(low[at:at+size])==size
    with TemporaryDirectory(prefix='rtl-constant-',dir=ROOT/'.local') as scratch:
        work = Path(scratch)
        source,tables,pins=predict(work/'carrier',project,cases,native,ledger)
        rows=[physical.emit(t) for t in tables]
        fixtures = work/'fixtures'
        fixtures.mkdir()
        checked = fixture.challenge(fixtures,project,tables,rows,opaque)
    pins.update({Path(__file__),HERE/'physical.py',HERE/'cases.json',COMBINED,SHARED,FIXTURE,STOCK,
                ROOT/'tools/recovery_carriers.py',ROOT/'tools/recovery_opaque_audit.py',
                ROOT/'decomp/toolchain/c3/fixed_image.py',ROOT/'decomp/toolchain/c3/address_link.py',
                EXP/'fixed-map-bindings-127/mixed_data_image.py'})
    proof = dict(module=HERE.name,check=CHECK,functions=[],physical_bytes=72,image_sha256=sha(baseline),
                 source=source,tables=tables,substitution=checked,
                 inputs={p.relative_to(ROOT).as_posix():sha(p.read_bytes()) for p in sorted(pins)},
                 pins=dict(index_sha256=sha((ROOT/'decomp/reference/native_ranges.json').read_bytes())))
    report = HERE/'proof.json'
    data = (json.dumps(proof,sort_keys=True,indent=2)+'\n').encode()
    after = dict(prior,chunks=[*prior['chunks'],*[r for r,_,_ in rows]])
    if install:
        assert not report.exists() and project==prior
        for row,asm,_ in rows:
            assert not (REC/row['source']).exists()
            (REC/row['source']).write_bytes(asm)
        report.write_bytes(data)
        path.write_bytes(encode(after))
    elif not preview:
        assert report.read_bytes()==data and installed_as(project,prior,[r for r,_,_ in rows])
    if not preview:
        high,_=dependencies(after,baseline,2,False)
        assert sum(low)-sum(high)==72
        assert sum(r['size'] for r in physical.owners(lambda p:(ROOT/p).read_bytes(),after,baseline))==72
    print('72 unique SysUtils initial-state bytes restored from typed Pascal storage.',flush=True)


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--prove-only',action='store_true')
    option = parser.parse_args()
    verify(option.install,option.prove_only)
