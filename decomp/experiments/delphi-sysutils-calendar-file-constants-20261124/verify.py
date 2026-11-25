"""Recover four source-initialized SysUtils lookup tables from their Delphi declarations."""
import argparse
from collections import defaultdict
from importlib.util import spec_from_file_location,module_from_spec
import json
from pathlib import Path
import re
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
EXP = HERE.parent
ROOT = HERE.parents[2]
REC = ROOT/'decomp/recovered'
STOCK = ROOT/'decomp/reference/delphi7/Source/Rtl/Sys/SysUtils.pas'
WIN = ROOT/'decomp/reference/delphi7/Source/Rtl/Win/Windows.pas'
DATE = EXP/'rtl-date-tables-20261121/proof.json'
FILE = EXP/'sysutils-sync-file-and-format-20261120/proof.json'
COMBINED = EXP/'combined-main-20261122/proof.json'
SHARED = EXP/'delphi-library-resource-table-storage-20261124/resource_tables.py'
FIXTURE = EXP/'delphi-resource-array-initial-storage-20261124/verify.py'
sys.path[:0] = [str(HERE),str(ROOT/'tools'),str(ROOT/'decomp/toolchain/c3'),
                str(EXP/'fixed-map-bindings-127')]
from address_link import image_bytes, relocation_types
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


def source_values():
    text = STOCK.read_text(encoding='latin1')
    assert 'TDayTable = array[1..12] of Word;' in text
    days, = re.findall(r'MonthDays:\s*array \[Boolean\] of TDayTable\s*=\s*\(\(([\d,\s) (]+)\)\);',text)
    monthly = [int(v) for v in re.findall(r'\d+',days)]
    assert len(monthly)==24 and monthly[1]==28 and monthly[13]==29
    windows = WIN.read_text(encoding='latin1')
    flags = {'0':0}
    for key in ('GENERIC_READ','GENERIC_WRITE','FILE_SHARE_READ','FILE_SHARE_WRITE'):
        literal, = re.findall(r'\b'+key+r'\s*=\s*(?:DWORD\()?\$([a-fA-F0-9]+)\)?\s*;',windows)
        flags[key] = int(literal,16)
    result = {'MonthDays': (2,monthly)}
    for key,count in [('AccessMode',3),('ShareMode',5)]:
        declaration, = re.findall(r'\b'+key+r': array\[0\.\.'+str(count-1)+r'\] of LongWord = \(([^)]+)\);',text)
        entries = []
        for names in declaration.split(','):
            value = 0
            for name in names.strip().split(' or '):
                value |= flags[name]
            entries.append(value)
        assert len(entries)==count
        result[key] = (4,entries)
    patterns = re.findall(r"Format:\s*array\[0\.\.3\] of Char = '([^']+)';",text)
    assert patterns==['%.*d','%.*d']
    result['Format'] = (1,list(patterns[0].encode('ascii')))
    return result


def predict(work,manifest,cases,native,ledger):
    incoming = source_values()
    layer, = [r for r in manifest['pascal_layers'] if r.get('module')=='fast-rtl-123']
    settings = {k:v for k,v in layer.items() if k not in shared.EXCLUDED}
    source, = [r['path'] for r in settings['sources'] if Path(r['path']).name=='SysUtils.pas']
    assert STOCK.read_bytes()==(REC/source).read_bytes()
    compiled,mp = shared.compile_workspace(work,settings)
    keys = defaultdict(set)
    for row in shared.map_entries(mp.read_text(encoding='latin1'),compiled):
        keys[row['segment'],row['symbol'].lower()].add(row['address'])
    specs = {
        'MonthDays': (DATE,0x40ed28,'sysutils.tryencodedate',35),
        'AccessMode': (FILE,0x40cd2c,'sysutils.fileopen',65),
        'ShareMode': (FILE,0x40cd2c,'sysutils.fileopen',57),
        'Format': (FILE,0x40f0d0,'sysutils.appendnumber',39),
    }
    result = []
    for case in cases:
        va,size,symbol = case['va'],case['size'],case['symbol']
        name = symbol.split('.')[1]
        width,values = incoming[name]
        assert width*len(values)==size
        proof,at,caller,offset = specs[name]
        donor, = [r for r in read(proof)['functions'] if r['va']==at]
        assert ledger[at]['ranges']==[[at,at+donor['size']]]
        relative = proof.relative_to(ROOT).as_posix()
        accepted = ledger[at]['proof_sources']
        if relative not in accepted:
            assert COMBINED.relative_to(ROOT).as_posix() in accepted
            owner, = [r for r in read(COMBINED)['functions'] if r['va']==at]
            assert relative in owner['reports'] and owner['native_sha256']==donor['native_sha256']
        assert sha(image_bytes(native,at,donor['size']))==donor['native_sha256']
        assert any(p['offset']==offset and p['native_target']==va for p in donor['patches'])
        cc, = keys[1,caller]
        ca, = keys[2,symbol.lower()]
        compiled_operand = 39 if name=='MonthDays' else offset
        assert shared.pointer(compiled,cc+compiled_operand)==ca and shared.pointer(native,at+offset)==va
        for pe,base in [(compiled,ca),(native,va)]:
            assert not any(base<=a<base+size for a in relocation_types(pe))
        start = native.get_offset_from_rva(va-manifest['image_base'])
        row = dict(case,width=width,values=values,file_offset=start,compiled_va=ca,
                   consumer=at,operand=offset,compiled_operand=compiled_operand,consumer_hash=donor['native_sha256'])
        _,_,data = physical.emit(row)
        assert data==image_bytes(compiled,ca,size)==image_bytes(native,va,size)
        result.append(row)
    return source,result,{REC/r['path'] for r in settings['sources']}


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
    assert sum(r['size'] for r in cases)==84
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
    pins.update({Path(__file__),HERE/'physical.py',HERE/'cases.json',DATE,FILE,COMBINED,SHARED,FIXTURE,STOCK,WIN,
                ROOT/'tools/recovery_carriers.py',ROOT/'tools/recovery_opaque_audit.py',
                ROOT/'decomp/toolchain/c3/fixed_image.py',ROOT/'decomp/toolchain/c3/address_link.py',
                EXP/'fixed-map-bindings-127/mixed_data_image.py'})
    proof = dict(module=HERE.name,check=CHECK,functions=[],physical_bytes=84,image_sha256=sha(baseline),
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
        assert sum(low)-sum(high)==84
        assert sum(r['size'] for r in physical.owners(lambda p:(ROOT/p).read_bytes(),after,baseline))==84
    print('84 unique SysUtils numeric and formatting bytes restored from typed constants.',flush=True)


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--prove-only',action='store_true')
    option = parser.parse_args()
    verify(option.install,option.prove_only)
