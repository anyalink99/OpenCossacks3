"""Fresh production Pascal/MAP/full CFG/SEH/relocation proof for audio62."""
import sys, json, copy, shutil, tempfile, importlib.util
from pathlib import Path
if sys.flags.optimize: raise RuntimeError('Audio62 requires enabled assertions')
EXP = Path(__file__).resolve().parent; D = EXP.parents[1]; ROOT = D.parent
sp = importlib.util.spec_from_file_location('_audio62_base58', D/'experiments/script-api-58/build.py')
base = importlib.util.module_from_spec(sp); sp.loader.exec_module(base)
sys.path.insert(0, str(EXP))
sys.path.append(str(D/'experiments/regex-62'))
import bitset_finally
from address_link import image_bytes, sha, decode, relocation_types
from graph_link import code_symbols
from rtl_catalog import canonical
UNIT = 'pascal-audio-loader'; MODULE = 'audio-loader-62'
read = lambda name: json.loads((EXP/name).read_bytes())
API = read('api.json'); TARGETS = read('targets.json')
RTL = {'FMod.GetAddress':0x56ae1c,'Windows.LoadLibrary':0x40836c,'Windows.FreeLibrary':0x408344}



def settings(m):
    cfg = copy.deepcopy(m['pascal'])
    for key in ['compiler', 'library_directory']:
        cfg[key] = str((D/'recovered'/cfg[key]).resolve())
    for key in ['libraries', 'compiler_support']:
        for row in cfg.get(key, []): row['path'] = str((D/'recovered'/row['path']).resolve())
    cfg.update(compiler_profile=base.carrier_compile.PROFILE, source_directory=UNIT,
               entry_point='AudioProbe.dpr', output_image='AudioProbe.dll')
    return cfg


def bound(pe, at, upper, spec, finally_handler):
    assert spec['bounds'] == 'ordinary'
    return bitset_finally.bounded(pe, at, upper, finally_handler)


def run():
    n, index, m, pins = base.p.inputs(); cfg = settings(m)
    out = Path(tempfile.mkdtemp(prefix='c3-audio62-'))
    shutil.copytree(D/'recovered'/UNIT, out/UNIT, ignore=shutil.ignore_patterns('build', '__pycache__'))
    c = base.carrier_compile.compile_carrier(out, cfg)
    text = (out/UNIT/'build/AudioProbe.map').read_text()
    entries = base.b.b.b.map_entries(text, c); names = {}
    for row in entries: names.setdefault(row['symbol'], row['address'])
    symbols = code_symbols(text, c, 'FMod', allow_methods=True)
    catalog = json.loads((D/'reference/library_matches.json').read_bytes())
    cn = {canonical(k): v for k, v in names.items()}
    bindings = {cn[canonical(row['symbol'])]: int(row['address'], 16)
                for row in catalog['matches'] + catalog['identities'] if canonical(row['symbol']) in cn}
    bindings.update({names[k]: v for k, v in {**TARGETS, **RTL}.items() if k in names})
    registry=read('procedures.json');relc=relocation_types(c);reln=relocation_types(n)
    def initial(pe,at):return base.b.initial(pe,at,4)
    # Independently named unload operand identifies the single module handle.
    nraw,_=bound(n,0x56d680,0x56d69c,API[1],0)
    ni=decode(nraw,0x56d680);handle=ni[0].operands[0].mem.disp
    bindings[names['FMod.FMODHandle']]=handle
    assert initial(c,names['FMod.FMODHandle'])==initial(n,handle)==bytes(4)
    def imported(pe,at):
        raw=image_bytes(pe,at,6);assert raw[:2]==b'\xff\x25';cell=int.from_bytes(raw[2:],'little')
        return next((lib.dll.decode().lower(),z.name.decode())for lib in pe.DIRECTORY_ENTRY_IMPORT for z in lib.imports if z.address==cell)
    free=next(z.operands[0].imm for z in ni if z.mnemonic=='call')
    for label,va in [('Windows.LoadLibrary',0x40836c),('Windows.FreeLibrary',free)]:
        assert imported(c,names[label])==imported(n,va)
        bindings[names[label]]=va;RTL[label]=va
    compiled_loader,_=bound(c,names['FMod.FMOD_Load'],names['FMod.FMOD_Load']+8192,API[0],0)
    native_loader,_=bound(n,0x56af28,0x56af28+8192,API[0],0)
    ci=decode(compiled_loader,names['FMod.FMOD_Load']);ni=decode(native_loader,0x56af28)
    cc=[i for i,z in enumerate(ci)if z.mnemonic=='call'and z.operands[0].imm==names['FMod.GetAddress']]
    nn=[i for i,z in enumerate(ni)if z.mnemonic=='call'and z.operands[0].imm==0x56ae1c]
    assert len(cc)==len(nn)==len(registry)==226
    export_evidence=[];constants=[]
    for row,i,k in zip(registry,cc,nn):
        ca,na=ci[i-2],ni[k-2];assert ca.mnemonic==na.mnemonic=='mov'and ca.op_str.startswith('edx, ')and na.op_str.startswith('edx, ')
        cl,nl=ca.operands[1].imm,na.operands[1].imm;literal=row['export'].encode()+b'\0'
        assert image_bytes(c,cl,len(literal))==image_bytes(n,nl,len(literal))==literal
        cs,ns=ci[i+1],ni[k+1];assert cs.mnemonic==ns.mnemonic=='mov'and cs.op_str.endswith(', eax')and ns.op_str.endswith(', eax')
        cv,nv=cs.operands[0].mem.disp,ns.operands[0].mem.disp
        assert cv==names['FMod.'+row['symbol']]and nv==row['slot']and relc.get(cs.address+1)==reln.get(ns.address+1)==3
        assert initial(c,cv)==initial(n,nv)==bytes(4);bindings[cv]=nv;bindings[cl]=nl
        constants.append(dict(symbol=row['symbol']+'.ExportName',compiled_va=cl,native_va=nl,size=len(literal),hex=literal.hex()))
        export_evidence.append(dict(symbol=row['symbol'],export=row['export'],compiled_slot=cv,native_slot=nv,initial_hex='00000000'))
    assert len({q['native_slot']for q in export_evidence})==226
    # Default PChar library name comes from the source nil-name branch.
    ca,na=ci[9],ni[9];assert ca.mnemonic==na.mnemonic=='mov'and ca.op_str.startswith('esi, ')
    cl,nl=ca.operands[1].imm,na.operands[1].imm
    assert image_bytes(c,cl,9)==image_bytes(n,nl,9)==b'fmod.dll\0';bindings[cl]=nl
    constants.append(dict(symbol='DefaultLibraryName',compiled_va=cl,native_va=nl,size=9,hex=b'fmod.dll\0'.hex()))
    native_starts = sorted({q['ea'] for q in index['snapshot']['functions']} | set(TARGETS.values()))
    rows = []
    for spec in API:
        label, va = spec['symbol'], spec['va']; at = names[label]
        upper = min(q for q in native_starts if q > va)
        raw, ng = bound(n, va, min(upper,va+8192), spec, 0x404d1c)
        code, graph = bound(c, at, min(symbols[at]['upper_bound'],at+8192), spec, names['System.@HandleFinally'])
        spans = []
        patches = base.p.prove_body(code, at, c, raw, va, n, bindings, finally_handlers=[0x404d1c])
        for patch in patches:
            owner=next((v for v in constants if v['compiled_va']<=patch['compiled_target']<v['compiled_va']+v['size']),None)
            if owner and not patch['relative']:patch['dependency']=dict(va=owner['compiled_va'],size=owner['size'],sha256=sha(bytes.fromhex(owner['hex'])))
        chunks = index['ranges'][str(va)]['chunks']
        indexed = sum(max(0, min(va+len(raw), q['end'])-max(va, q['start'])) for q in chunks)
        rows.append(dict(symbol=label, va=va, compiled_va=at, size=len(code), indexed_bytes=indexed,
                         outside_index_bytes=len(raw)-indexed, code=code.hex(), native=raw.hex(),
                         graph=graph, native_graph=ng, patches=patches, status='MATCH', bounds=spec['bounds']))
    classes = []
    boundary = [dict(symbol=k, native_va=v, prefix_sha256=sha(image_bytes(n, v, 16)),
                     body_installed=False, source_credit=0) for k, v in sorted({**TARGETS, **RTL}.items())
                if k in names and v not in {q['va'] for q in rows}]
    print('audio62', len(rows), 'indexed', sum(q['indexed_bytes'] for q in rows), 'full', sum(q['size'] for q in rows), flush=True)
    return dict(functions=rows, constants=constants, classes=classes, exports=export_evidence, handle_slot=handle, native_boundaries=boundary,
                pins={k:v for k,v in pins.items() if k != 'manifest_sha256'}), c, n, index, names, bindings, out, cfg


if __name__ == '__main__':
    r, *_ = run()
    (ROOT/'.local/audio62-draft.json').write_text(json.dumps(r, indent=2, default=vars)+'\n')
