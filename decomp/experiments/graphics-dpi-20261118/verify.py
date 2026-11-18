"""Fresh Delphi/MAP/CFG/replay for the three forecast ScreenLogPixels callers."""
import argparse
import copy
import importlib.util
from pathlib import Path
import re
import shutil
import tempfile

if not __debug__:
    raise RuntimeError('Assertions required')
HERE = Path(__file__).resolve().parent
D = HERE.parents[1]
ROOT = D.parent
spec = importlib.util.spec_from_file_location('dpi_forms',HERE.parent/'forms-hints-20261118/verify.py')
forms = importlib.util.module_from_spec(spec)
spec.loader.exec_module(forms)
v, read = forms.v, forms.read
windows = D/'reference/delphi7/Source/Rtl/Win/Windows.pas'
forecast = HERE/'forecast.json'


def inputs():
    paths = [Path(__file__),Path(forms.__file__),forecast,windows,
             *(HERE.parent/f'official-vcl-{n}/proof.json' for n in (110,116))]
    return {**forms.inputs(), **{p.relative_to(D).as_posix():v.sha(p.read_bytes()) for p in paths}}


def native_symbol(symbol):
    text = forms.IDR.read_text()
    [va] = {int(va,16) for va in re.findall(r'\s'+re.escape(symbol)+r'_([0-9a-fA-F]{8})\s*$',text,re.M)}
    return va


def unique_bytes(pe,data,executable):
    matches = []
    for s in pe.sections:
        if bool(s.Characteristics & 0x20000000)!=executable:
            continue
        raw = s.get_data()[:s.Misc_VirtualSize]
        off = raw.find(data)
        while off>=0:
            matches.append(pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress+off)
            off = raw.find(data,off+1)
    [at] = matches
    assert not any(at-3<=r<at+len(data) for r in v.relocation_types(pe))
    return at


def gather(built,native,entries,source,boundaries,index):
    bindings,spans,evidence = {},[],{}
    def mapped(name,seg=1):
        return forms.map_va(entries,name,seg)
    def record(name,kind):
        [r] = [r for r in boundaries if r.get('symbol')==name and r.get('kind')==kind]
        return r
    def bind(name,ca,va,**why):
        assert bindings.get(ca,va)==va
        bindings[ca]=va
        evidence[name]=dict(compiled_va=ca,native_va=va,**why)
    for api in ('GetDC','GetDeviceCaps','ReleaseDC','MulDiv'):
        symbol='Windows.'+api
        r=record(symbol,'complete6byte_import_thunk_identity')
        ca,va=mapped(symbol),r['va']
        for pe,at in [(built,ca),(native,va)]:
            assert forms.import_identity(pe,at,v.s.imports(pe))==(r['dll'],r['entry'])
        bind(symbol,ca,va,import_entry=r['entry'],dll=r['dll'])
    for name in ('System.@ClassCreate','System.@AfterConstruction'):
        r=record(name,'existing_pinned_RTL_catalog')
        bind(name,mapped(name),r['va'],basis=r['kind'])
    for name in ('Graphics.TResourceManager.AllocResource','Graphics.GetDefFontCharSet'):
        r=record(name,'frozen_proven_source_boundary')
        path=ROOT/r['file']
        [row]=[row for row in read(path)['functions'] if row['symbol']==name and row['va']==r['va']]
        assert v.sha(v.image_bytes(native,r['va'],row['size']))==row['native_sha256']
        bind(name,mapped(name),r['va'],report=path.relative_to(ROOT).as_posix())
    name='Graphics.CreateSystemPalette'
    bind(name,mapped(name),native_symbol(name),basis='MAP and native IDR')
    for name,kind in [('Graphics.FontManager','retained_native_initialized_object_reference'),
                      ('SysUtils.SysLocale','retained_native_initialized_TSysLocale')]:
        r=record(name,kind)
        assert mapped(name,2)==r['compiled_va']
        assert v.sha(v.image_bytes(native,r['native_initializer'],r['native_initializer_size']))==r['native_initializer_sha256']
        if name=='SysUtils.SysLocale':
            for pe,prefix in [(built,'compiled'),(native,'native')]:
                cell=r[prefix+'_cell']
                assert v.relocation_types(pe).get(cell)==3 and int.from_bytes(v.image_bytes(pe,cell,4),'little')==r[prefix+'_va']
            bind(name+'.cell',r['compiled_cell'],r['native_cell'],basis=kind)
        else:
            bind(name,r['compiled_va'],r['native_va'],basis=kind)
    name='Graphics.DefFontData'
    r=record(name,'unique_complete_named_typed_initial_data')
    pair=(mapped(name,2),r['native_va'])
    assert pair[0]==r['compiled_va'] and r['size']==44
    for pe,at in zip((built,native),pair):
        assert v.sha(v.image_bytes(pe,at,44))==r['initial_sha256']
    spans.append(dict(rebuilt=pair[0],native=pair[1],size=44))
    evidence[name]=dict(compiled_va=pair[0],native_va=pair[1],size=44,basis=r['kind'])

    # Construct both constants from the bytes of the declared source, independent of the consumer operands.
    [palette]=re.findall(r'Pal16: array \[0\.\.15\] of TColor =\s*\(([^)]+)\);',source)
    colors=dict(re.findall(r'(?m)^\s*(cl\w+) = TColor\(\$([0-9a-fA-F]+)\);',source))
    data=b''.join(int(colors[c.strip()],16).to_bytes(4,'little') for c in palette.split(','))
    assert len(data)==64
    [literal]=re.findall(r"DefFontData.Name := '([^']+)';",source)
    shortstring=bytes([len(literal)])+literal.encode('latin1')
    assert len(shortstring)==16
    for name,data,code_section in [('Graphics.Pal16',data,False),('Graphics.InitDefFontData.NameLiteral',shortstring,True)]:
        ca,va=(unique_bytes(pe,data,code_section) for pe in (built,native))
        if not code_section:
            assert mapped(name,2)==ca
        spans.append(dict(rebuilt=ca,native=va,size=len(data)))
        evidence[name]=dict(compiled_va=ca,native_va=va,unique_source_bytes=data.hex())
    assert 'ScreenLogPixels := GetDeviceCaps(DC, LOGPIXELSY);' in source
    assert 'SystemPalette16 := CreateSystemPalette(Pal16);' in source
    assert re.search(r'\bLOGPIXELSY\s*=\s*90;',windows.read_text(encoding='latin1'))
    writes={}
    init='Graphics.InitScreenLogPixels'
    va=native_symbol(init)
    [chunk]=index['ranges'][str(va)]['chunks']
    for name,producer in [('Graphics.ScreenLogPixels','Windows.GetDeviceCaps'),('Graphics.SystemPalette16','Graphics.CreateSystemPalette')]:
        records=[]
        for pe,at,target in [(built,mapped(init),mapped(producer)),(native,va,bindings[mapped(producer)])]:
            ins=v.decode(v.image_bytes(pe,at,chunk['end']-va),at)
            if producer=='Windows.GetDeviceCaps':
                [i]=[i for i,k in enumerate(ins) if k.mnemonic=='call' and k.operands[0].imm==target]
                assert [(k.mnemonic,k.op_str) for k in ins[i-2:i]]==[('push','0x5a'),('push','ebx')]
            records.append(forms.adjacent_store(pe,ins,target))
        assert records[0]['va']==mapped(name,2)
        bind(name,records[0]['va'],records[1]['va'],producer=producer,writes=records)
        writes[name]=records[1]['store_va']
    assert bindings[mapped('Graphics.ScreenLogPixels',2)]==0x8ffd58
    return bindings,spans,evidence,writes


def run():
    native,index,manifest,pins=v.s.base.p.inputs()
    plan=read(forecast)
    [family]=plan['families']
    assert plan['binary_sha256']==pins['binary_sha256']==forms.x.old.IMAGE
    [seed]=[l for l in manifest['pascal_layers'] if l.get('module')=='official-vcl-142']
    local=Path(tempfile.mkdtemp(prefix='graphics-dpi-',dir=ROOT/'.local'))
    folder=local/v.UNIT
    shutil.copytree(D/'recovered'/v.UNIT,folder,ignore=shutil.ignore_patterns('build','*.dcu','*.drc'))
    built=v.base.carrier_compile.compile_carrier(local,v.settings(manifest))
    assert (folder/'Graphics.dcu').stat().st_size>1024
    sources={r['path']:r['sha256'] for r in seed['sources']}
    assert all(v.sha((local/p).read_bytes())==h for p,h in sources.items())
    source=(folder/'Graphics.pas').read_text(encoding='latin1')
    text=(folder/'build'/(v.ENTRY+'.map')).read_text()
    entries=v.s.base.b.b.b.map_entries(text,built)
    bounds=v.code_symbols(text,built,'Graphics',allow_methods=True)
    bindings,spans,evidence,writes=gather(built,native,entries,source,read(forms.FROZEN)['native_boundaries'],index)
    assert family['api_stores'][0]['store_va']==writes['Graphics.ScreenLogPixels']
    rows=[]
    helpers=tuple(forms.map_va(entries,name,1) for name in ('System.@ClassCreate','System.@AfterConstruction'))
    for candidate in family['candidates']:
        symbol=candidate['symbol']
        va=native_symbol(symbol)
        ca=forms.map_va(entries,symbol,1)
        assert va==candidate['va']
        [chunk]=index['ranges'][str(va)]['chunks']
        assert chunk==dict(start=va,end=va+candidate['size'])
        assert not any(c['start']<chunk['end'] and c['end']>va for k,r in index['ranges'].items()
                       if int(k)!=va for c in r['chunks'])
        upper=bounds[ca]['upper_bound']
        if symbol=='Graphics.TFont.Create':
            profile='constructor'
            code,graph=v.ctor.constructor_body(built,ca,upper,helpers)
            raw,ng=v.ctor.constructor_body(native,va,chunk['end'],tuple(bindings[h] for h in helpers))
        else:
            profile='ordinary'
            code,graph=v.s.managed.bounded(built,ca,upper,0)
            raw,ng=v.s.managed.bounded(native,va,chunk['end'],0)
        assert len(raw)==chunk['end']-va
        patches=v.prove_body(code,ca,built,raw,va,native,bindings,spans=spans)
        row=dict(symbol=symbol,map_symbol=symbol,name=symbol.partition('.')[2],va=va,compiled_va=ca,
                 size=len(code),indexed_bytes=len(code),outside_index_bytes=0,native_chunks=[chunk],
                 graph=graph,native_graph=ng,code=code.hex(),native=raw.hex(),compiled_sha256=v.sha(code),
                 native_sha256=v.sha(raw),patches=patches,compiled_finally_handlers=[],
                 instruction_sizes=[i.size for i in v.decode(code,ca)],profile=profile,status='full_pascal_exact')
        assert v.replay_link(code,ca,built,va,v.proof(row))==raw
        print(f'{symbol} verified {len(code)} bytes',flush=True)
        rows.append(row)
    total=sum(r['size'] for r in rows)
    return dict(module=HERE.name,functions=rows,sources=sources,binding_evidence=evidence,
                pins={k:h for k,h in pins.items() if k!='manifest_sha256'},accepted_count=len(rows),
                full_native_bytes=total,indexed_bytes=total,outside_index_bytes=0,
                source_edit_completed=False,runtime_tested=False),native,manifest,seed


def integrate(result,native,m,seed,install):
    module=HERE.name
    layer=copy.deepcopy(seed)
    layer.update(module=module,claim='Graphics DPI and default font routines with retained data.',functions=[])
    layers=[m['pascal'],*m['pascal_layers']]
    ledger=read(ROOT/'recovery/accepted.json')['functions']
    for r in result['functions']:
        lo,size=r['va'],r['size']
        for other in layers:
            if other.get('module')!=module:
                assert all(f['va']+f['size']<=lo or f['va']>=lo+size for f in other.get('functions',[]))
        for owner in ledger:
            if any(a<lo+size and b>lo for a,b in owner['ranges']):
                assert not install and owner['va']==lo and owner['ranges']==[[lo,lo+size]]
                assert (HERE.relative_to(ROOT)/'proof.json').as_posix() in owner['proof_sources']
        layer['functions'].append(dict(unit='Graphics',name=r['name'],map_symbol=r['symbol'],va=lo,size=size,
            indexed_bytes=size,instructions=len(r['instruction_sizes']),link_proof=v.proof(r),
            baseline_sha256=r['native_sha256'],file_offset=native.get_offset_from_rva(lo-m['image_base'])))
    same=[l for l in layers if l.get('module')==module]
    if install:
        assert not same
        m['pascal_layers'].append(layer)
        (D/'recovered/project.json').write_bytes(v.ENC(m))
    else:
        assert same==[layer]


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--install-new',action='store_true')
    install=parser.parse_args().install_new
    before=inputs()
    proof,inventory=HERE/'proof.json',HERE/'inputs-sha256.json'
    if install:
        assert not inventory.exists() and not proof.exists()
    else:
        assert before==read(inventory)
    result,native,manifest,seed=run()
    assert before==inputs()
    raw=v.ENC(result)
    if not install:
        assert raw==proof.read_bytes()
    integrate(result,native,manifest,seed,install)
    if install:
        inventory.write_bytes(v.ENC(before))
        proof.write_bytes(raw)


if __name__=='__main__':
    main()
