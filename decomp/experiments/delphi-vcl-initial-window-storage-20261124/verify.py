"""Recover nine Delphi VCL initial data regions with named and relocated pointers."""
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


shared = load('_vcl_initial_compiler',SHARED)
fixture = load('_vcl_initial_fixture',FIXTURE)
read = shared.read
sha = physical.sha

STOCK = {
    'classes': ROOT/'decomp/reference/delphi7/Source/Rtl/Common/Classes.pas',
    **{unit: ROOT/f'decomp/reference/delphi7/Source/Vcl/{unit.title()}.pas'
       for unit in ('dialogs','forms','graphics')},
}
DONORS = {
    'allocate': (0x42f520,'classes.allocatehwnd',80),
    'class_proc': (0x42f520,'classes.allocatehwnd',49),
    'create_handle': (0x47b500,'forms.tapplication.createhandle',None),
    'default_proc': (0x4461e4,'clipbrd.tclipboard.wndproc',22),
    'clipboard': (0x434d38,'graphics.getclipboardformats',2),
    'formats': (0x434d18,'graphics.getfileformats',2),
    'dialog_hook': (0x43ea14,'dialogs.dialoghook',30),
    'call_default': (0x43f888,'dialogs.calldefwndproc',34),
    'create_dialog': (0x4404f4,'dialogs.createmessagedialog',1135),
    'init_procs': (0x47dd94,'forms.initprocs',29),
    'restore_focus': (0x4733ac,'forms.restorefocusstate',1),
}


def donor(project, ledger, native, key):
    va,symbol,offset = DONORS[key]
    body, = [r for layer in project['pascal_layers'] for r in layer['functions']
             if r['va']==va and r['map_symbol'].lower()==symbol]
    accepted = ledger[va]
    assert accepted['ranges']==[[va,va+body['size']]]
    digest = sha(image_bytes(native,va,body['size']))
    proof_path, = [ROOT/p for p in accepted['proof_sources'] if p.endswith('/proof.json')]
    formerly, = [r for r in read(proof_path)['functions'] if r['va']==va]
    assert digest==body['baseline_sha256']==formerly['native_sha256']
    patches = body['link_proof']['patches']
    if offset is None:
        witness, = [p for p in patches if p['kind']=='image_immediate'
                    and p['native_target']==0x8f3d14]
        offset = witness['offset']
    else:
        witness, = [p for p in patches if p['offset']==offset]
    assert witness['native_target']!=0
    return va,offset,witness,digest,proof_path.relative_to(ROOT).as_posix()


def declared_binding(project,ledger,native,compiled,mapped,key,symbol,adjust=0):
    va,offset,patch,digest,path = donor(project,ledger,native,key)
    fn, = mapped[1,DONORS[key][1]]
    cp, = mapped[2,symbol.lower()]
    relocs = relocation_types(compiled)
    next_start = min(a for (seg,_),addresses in mapped.items() if seg==1
                     for a in addresses if a>fn)
    uses = [v-fn for v,t in relocs.items() if t==3 and fn<=v<next_start
            and shared.pointer(compiled,v)==cp+adjust]
    assert uses,(key,symbol)
    n, = struct.unpack('<I',image_bytes(native,va+offset,4))
    assert n==patch['native_target']
    return cp,n-adjust,dict(retained_body=va,native_operand=offset,compiled_operands=uses,
                           native_sha256=digest,source_proof=path,field_offset=adjust)


def c_string(pe,text,start,end):
    b = image_bytes(pe,start,end-start)
    needle = text.encode('ascii')+b'\x00'
    off, = [at for at in range(len(b)) if b[at:at+len(needle)]==needle]
    return start+off


def wndclass(project,ledger,native,compiled,mapped,key,default_key,symbol,text,search,adjust):
    cp,np,record = declared_binding(project,ledger,native,compiled,mapped,key,symbol,adjust)
    va,operand,patch,digest,path = donor(project,ledger,native,default_key)
    word = int.from_bytes(image_bytes(native,va+operand,4),'little',signed=True)
    native_proc = va+operand+4+word if patch['relative'] else word
    assert native_proc==patch['native_target']
    compiled_proc, = mapped[1,'windows.defwindowproc']
    from recovery_scan_imports import UniqueThunks, witness
    both = witness(UniqueThunks(compiled),UniqueThunks(native),compiled_proc,native_proc,'relative_branch')
    assert both and both['symbol']=='DefWindowProcA' and both['library']=='user32.dll'
    native_name = c_string(native,text,*search)
    compiled_name = shared.pointer(compiled,cp+36)
    assert image_bytes(compiled,compiled_name,len(text)+1)==text.encode()+b'\x00'
    def values(proc,name):
        return [0,proc,0,0,0,0,0,0,0,name]
    return cp,np,values(compiled_proc,compiled_name),values(native_proc,native_name),[
        record,dict(import_proof=both,retained_body=va,native_operand=operand,native_sha256=digest,
                    source_proof=path,c_string=text,native_string_search=list(search))]


def ansi_candidates(native,value,first,last):
    payload=struct.pack('<iI',-1,len(value))+value+b'\x00'
    raw=image_bytes(native,first,last-first)
    return {first+i+8 for i in range(len(raw)) if raw[i:i+len(payload)]==payload}


def predict(work,manifest,cases,native,ledger):
    outputs = {}
    pins = set(STOCK.values())
    carriers = {}
    for tag,seed in [
        ('forms','stock-forms-application-window-class-20261124-frames'),
        ('rtl','classes-window-instance-lifetime-20261120'),
        ('vcl','delphi-unit-import-tables-20261121-02'),
    ]:
        layer, = [r for r in manifest['pascal_layers'] if r.get('module')==seed]
        settings = {key:value for key,value in layer.items() if key not in shared.EXCLUDED}
        pe,mp = shared.compile_workspace(work/tag,settings)
        symbols = defaultdict(set)
        for row in shared.map_entries(mp.read_text(encoding='latin1'),pe):
            symbols[row['segment'],row['symbol'].lower()].add(row['address'])
        carriers[tag]=(settings,pe,symbols)
        pins.update(REC/r['path'] for r in settings['sources'])
    for case in cases:
        label = case['symbol']
        unit,name = label.lower().split('.')
        stock = STOCK[unit].read_text(encoding='latin1')
        tag = 'rtl' if unit=='classes' else 'forms' if name=='windowclass' else 'vcl'
        settings,pe,symbols = carriers[tag]
        source, = [r['path'] for r in settings['sources'] if Path(r['path']).stem.lower()==unit]
        published = (REC/source).read_text(encoding='latin1')
        width = 4
        if label in ('Forms.WindowClass','Classes.UtilWindowClass'):
            shape = r'\b'+name+r':\s*TWndClass\s*=\s*\((.*?)\);'
            stock_shape, = re.findall(shape,stock,flags=re.I|re.S)
            active_shape, = re.findall(shape,published,flags=re.I|re.S)
            assert stock_shape==active_shape
            fields = dict((key,val.strip()) for key,val in re.findall(r'(\w+)\s*:\s*([^;\n]+)',active_shape))
            expected_label = 'TApplication' if unit=='forms' else 'TPUtilWindow'
            assert fields==dict(style='0',lpfnWndProc='@DefWindowProc',cbClsExtra='0',cbWndExtra='0',
                                hInstance='0',hIcon='0',hCursor='0',hbrBackground='0',lpszMenuName='nil',
                                lpszClassName=f"'{expected_label}'")
            options = ('create_handle','default_proc',(0x47b0a0,0x47b500)) if unit=='forms' else (
                'allocate','class_proc',(0x42f4b0,0x42f520))
            cp,np,cv,nv,ev = wndclass(manifest,ledger,native,pe,symbols,*options[:2],label,expected_label,options[2],0)
        elif label=='Dialogs.ButtonNames':
            pattern = r'\bButtonNames:\s*array\[TMsgDlgBtn\]\s*of\s*string\s*=\s*\((.*?)\);'
            decl, = re.findall(pattern,stock,flags=re.S)
            active, = re.findall(pattern,published,flags=re.S)
            assert decl==active
            values = [x.encode('ascii') for x in re.findall("'([^']+)'",decl)]
            cp,np,ev = declared_binding(manifest,ledger,native,pe,symbols,'create_dialog',label)
            cv = [shared.pointer(pe,cp+4*i) for i in range(len(values))]
            assert len(values)==11
            assert all(ansi_literal(pe,p)==struct.pack('<iI',-1,len(s))+s+b'\x00'
                       for p,s in zip(cv,values,strict=True))
            first,last = 0x440400,0x4404f4
            delta, = set.intersection(*[{p-c for p in ansi_candidates(native,s,first,last)}
                                        for c,s in zip(cv,values,strict=True)])
            nv = [p+delta for p in cv]
            ev = [ev,dict(ansi_literals=[s.decode() for s in values],native_search=[first,last],delta=delta)]
        else:
            key,decl,width = {
                'Graphics.ClipboardFormats':('clipboard','TClipboardFormats = nil',4),
                'Graphics.FileFormats':('formats','TFileFormatsList = nil',4),
                'Dialogs.CreationControl':('dialog_hook','TCommonDialog = nil',4),
                'Dialogs.WndProcPtrAtom':('call_default','TAtom = 0',2),
                'Forms.SetLayeredWindowAttributes':('init_procs','TSetLayeredWindowAttributes = nil',4),
                'Forms.FocusCount':('restore_focus','Integer = 0',4),
            }[label]
            assert all(re.search(r'\b'+name+r':\s*'+re.escape(decl)+r';',s,flags=re.I)
                       for s in (stock,published))
            cp,np,ev = declared_binding(manifest,ledger,native,pe,symbols,key,label)
            cv=nv=[0]
            ev=[ev]
        size = case['size']
        assert np==case['va'] and size==width*len(nv)==width*len(cv), (label,hex(np),size)
        t = dict(case,compiled_va=cp,source=source,width=width,values=nv,compiled_values=cv,
                 file_offset=native.get_offset_from_rva(np-manifest['image_base']),witnesses=ev)
        output,_,data = physical.emit(t)
        assert len(data)==size and data==image_bytes(native,np,size)
        for image,start,values in [(pe,cp,cv),(native,np,nv)]:
            fmt = {2:'H',4:'I'}[width]
            assert image_bytes(image,start,size)==struct.pack('<'+fmt*len(values),*values)
            rva = start-image.OPTIONAL_HEADER.ImageBase
            sec = image.get_section_by_rva(rva)
            assert sec.Characteristics&0x80000000 and rva+size<=sec.VirtualAddress+sec.SizeOfRawData
            relocs = {a:t for a,t in relocation_types(image).items() if start<=a<start+size}
            assert relocs=={start+4*i:3 for i,v in enumerate(values) if v}
        outputs[label] = t
    pins.update(ROOT/w['source_proof'] for table in outputs.values() for w in table['witnesses'] if 'source_proof' in w)
    return list(outputs.values()),pins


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
    assert sum(r['size'] for r in cases)==146
    for case in cases:
        va,size = case['va'],case['size']
        at = native.get_offset_from_rva(va-project['image_base'])
        assert not any(a<va+size and va<b for a,b in occupied)
        assert not any(r['file_offset']<at+size and at<r['file_offset']+r['size'] for r in prior['chunks'])
        assert sum(low[at:at+size])==size
    with TemporaryDirectory(prefix='vcl-initial-',dir=ROOT/'.local') as scratch:
        work = Path(scratch)
        tables,pins=predict(work/'carrier',project,cases,native,ledger)
        rows=[physical.emit(t) for t in tables]
        fixtures = work/'fixtures'
        fixtures.mkdir()
        checked = fixture.challenge(fixtures,project,tables,rows,opaque)
    pins.update({Path(__file__),HERE/'physical.py',HERE/'cases.json',SHARED,FIXTURE,
                ROOT/'tools/recovery_carriers.py',ROOT/'tools/recovery_opaque_audit.py',
                ROOT/'decomp/toolchain/c3/fixed_image.py',ROOT/'decomp/toolchain/c3/address_link.py',
                EXP/'fixed-map-bindings-127/mixed_data_image.py'})
    proof = dict(module=HERE.name,functions=[],physical_bytes=146,image_sha256=sha(baseline),
                 tables=tables,substitution=checked,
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
        assert report.read_bytes()==data and after==project
    if not preview:
        high,_=dependencies(after,baseline,2,False)
        assert sum(low)-sum(high)==146
        assert sum(r['size'] for r in physical.owners(lambda p:(ROOT/p).read_bytes(),after,baseline))==146
    print('146 unique VCL initial-state bytes restored from typed Pascal storage.',flush=True)


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--prove-only',action='store_true')
    option = parser.parse_args()
    verify(option.install,option.prove_only)
