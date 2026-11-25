"""Replace installed stock DCU routine bodies with fresh Delphi 7 source."""
import argparse
from bisect import bisect_right
from collections import defaultdict
from importlib.util import spec_from_file_location, module_from_spec
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
DECOMP = ROOT/'decomp'
PROJECT = DECOMP/'recovered'
EXP = HERE.parent
sys.path[:0] = [str(ROOT/'tools'),str(DECOMP/'toolchain/c3')]
from address_link import decode, image_bytes, prove_body, relocation_types, replay_link, sha
import d7_frames_bounds as frames
from project_manifest import encode
from recovery_carriers import EXCLUDED, compile_workspace
from recovery_dcu_retirement import exchange
import recovery_scan_engine as engine
from recovery_scan_inputs import INDEX, IDR, names_and_bounds, read

COMMON = EXP/'stock-classes-names-and-string-items-20261124/verify.py'
spec = spec_from_file_location('_classes_previous_owner_checks',COMMON)
owners = module_from_spec(spec)
spec.loader.exec_module(owners)
owners.HERE = HERE
FINALLY = 0x404D1C
CLASSES = DECOMP/'reference/delphi7/Source/Rtl/Common/Classes.pas'
CONTROLS = DECOMP/'reference/delphi7/Source/Vcl/Controls.pas'
HISTORICAL = DECOMP/'reference/native_ranges.json'
IME = EXP/'vcl-ime-edit-20261119/proof.json'
DONORS = {
    'classes.ownedby': ('fast-classes-103',0x42ced0,'classes.getcomponentvalue',110),
    'classes.tcomponent.getcomponentcount': ('fast-classes-103',0x42ea48,'classes.tcomponent.setdesigning',37),
    'classes.tlist.indexof': ('fast-classes-103',0x425a7c,'classes.tcollectionitem.getindex',12),
    'classes.tfiler.setroot': ('fast-classes-103',0x42b910,'classes.twriter.setroot',11),
    'controls.imm32isime': ('bulk-vcl-storage-20261121',0x47a510,'forms.tscreen.getimes',119),
    'handle': ('vcl-ime-edit-20261119',0x496d44,'controls.initimm32',0x6c),
    'callback': ('vcl-ime-edit-20261119',0x496d44,'controls.initimm32',0x136),
}
owners.DONORS = DONORS
RETIRED = {0x424dac,0x425ddc,0x4278d8,0x428348,0x428964,0x42ceb8,0x42e9e4}


def ime_bindings(compiled,native, entries,mapped,starts,ledger,fin):
    slots = defaultdict(set)
    for row in entries:
        if row['segment']==2:
            slots[row['symbol'].casefold()].add(row['address'])
    ca, = mapped['controls.initimm32']
    native_init = DONORS['handle'][1]
    rows, evidence = {}, []
    for key, label, offset, text, opcode in [
        ('handle','controls.imm32dll',0x6c,b'imm32.dll\0',b'\xa3'),
        ('callback','controls._immisime',0x136,b'ImmIsIME\0',b'\xa3'),
    ]:
        c,n,review = owners.donor_binding(key,compiled,native,mapped,starts,ledger,fin)
        assert slots[label]=={c}
        for pe,start,addr in [(compiled,ca,c),(native,native_init,n)]:
            r = relocation_types(pe)
            assert r[start+offset]==3
            assert image_bytes(pe,start+offset-1,1)==opcode
            assert int.from_bytes(image_bytes(pe,start+offset,4),'little')==addr
            use = 0x62 if key=='handle' else 0x126
            assert image_bytes(pe,start+use-1,1)==b'\x68' and r[start+use]==3
            literal = int.from_bytes(image_bytes(pe,start+use,4),'little')
            assert image_bytes(pe,literal,len(text))==text
        rows[c] = n
        evidence.append(dict(review,symbol=label,native_target=n,compiled_target=c))
    return rows,evidence


def verify_carrier(home, settings, cases, native, ledger, ownership, baseline):
    rebuilt, map_path = compile_workspace(home,settings)
    text = map_path.read_text(encoding='latin1')
    entries = engine.map_entries(text,rebuilt)
    mapped, starts = owners.entry_ranges(entries)
    source_unit = cases[0]['symbol'].split('.')[0]
    stock = {'classes':CLASSES,'controls':CONTROLS}[source_unit]
    src, = [r['path'] for r in settings['sources'] if Path(r['path']).name==stock.name]
    assert (PROJECT/src).read_bytes()==stock.read_bytes()
    lines = engine.line_tables(text,rebuilt)[source_unit]
    syntax = engine.declarations.source_index(PROJECT/src)
    fin, = mapped['system.@handlefinally']
    layer = dict(settings,module=HERE.name+'-'+source_unit,origin='recovered_pascal',functions=[],
                 claim='Stock Delphi source at independently owned Classes and IME routine intervals')
    proofs = []
    for row in cases:
        va,size,symbol = row['va'],row['size'],row['symbol']
        ca, = mapped[symbol]
        label, = {p['symbol'] for p in entries if p['address']==ca and p['symbol'].casefold()==symbol}
        owner = engine.declarations.source_owner(syntax,lines,symbol,ca,size)
        if symbol=='classes.ownedby':
            assert 'writeproperty' in str(owner['parent']).casefold(), owner
        else:
            assert owner['parent'] is None
        chunks,upper = ownership[va]
        code,cf,cg = frames.bounded(rebuilt,ca,starts[bisect_right(starts,ca)],(fin,))
        raw,nf,ng = frames.bounded(native,va,upper,(FINALLY,))
        assert len(code)==len(raw)==size
        abi = []
        if symbol in DONORS:
            left,right,entry = owners.donor_binding(symbol,rebuilt,native,mapped,starts,ledger,fin)
            assert (left,right)==(ca,va)
            abi.append(dict(entry,kind='accepted_caller'))
        if source_unit=='controls':
            binds, entries_abi = ime_bindings(rebuilt,native,entries,mapped,starts,ledger,fin)
            abi.extend(entries_abi)
            assert {f.target for f in cf if not f.relative} == set(binds)
            assert {f.target for f in nf if not f.relative} == set(binds.values())
        else:
            binds = {}
            abi.append(dict(kind='named_DCU_slot',symbol=label,native_va=va))
        patches = prove_body(code,ca,rebuilt,raw,va,native,binds,finally_handlers=(FINALLY,))
        link = dict(schema=1,compiled_va=ca,native_va=va,size=size,native_sha256=sha(raw),
                    compiled_sha256=sha(code),patches=patches,compiled_finally_handlers=[fin],
                    instruction_sizes=[i.size for i in decode(code,ca)])
        assert replay_link(code,ca,rebuilt,va,link)==raw
        indexed = sum(p['end']-p['start'] for p in chunks)
        assert indexed==size
        layer['functions'].append(dict(unit=label.partition('.')[0],name=label.partition('.')[2],
                     map_symbol=label,va=va,size=size,indexed_bytes=indexed,baseline_sha256=sha(raw),
                     file_offset=native.get_offset_from_rva(va-baseline['image_base']),
                     instructions=len(link['instruction_sizes']),link_proof=link))
        proofs.append(dict(link,va=va,name=label.partition('.')[2],symbol=label,source=dict(owner,path=src),
                     status='full_pascal_exact',graph=cg,native_graph=ng,native_chunks=chunks,
                     indexed_bytes=indexed,outside_index_bytes=0,code=code.hex(),native=raw.hex(),
                     operand_witnesses=abi))
    return layer,proofs


def verify(install,preview):
    assert not sys.flags.optimize and not (install and preview)
    manifest_path = PROJECT/'project.json'
    manifest = read(manifest_path)
    ledger = read(ROOT/'recovery/accepted.json')
    accepted = {r['va']:r for r in ledger['functions']}
    cases = read(HERE/'cases.json')['targets']
    assert len(cases)==8 and {r['va'] for r in cases}==RETIRED|{0x4970a4}
    prior = [l for l in manifest['pascal_layers'] if l.get('module','').startswith(HERE.name+'-')]
    assert bool(prior)==bool(not install and not preview)
    layers = list(manifest['pascal_layers'])
    exchanges = []
    for i,old in enumerate(layers):
        if old.get('origin')!='stock_dcu':
            continue
        retained = dict(old,functions=[r for r in old['functions'] if r['va'] not in RETIRED])
        if retained!=old:
            exchanges.append((old,retained))
            layers[i] = retained
    dropped = {r['va'] for old,_ in exchanges for r in old['functions'] if r['va'] in RETIRED}
    assert dropped==(RETIRED if not prior else set())
    native = engine.load_image()
    assert sha(native.__data__)==manifest['original_sha256']
    names, _, spans, starts=names_and_bounds()
    ownership = owners.verify_ownership(cases,dict(manifest,pascal_layers=layers),ledger,names,spans,starts,
                                        read(HISTORICAL)['ranges'],bool(prior))
    groups = defaultdict(list)
    for case in cases:
        groups[case['seed']].append(case)
    generated, proofs = [], []
    pins = {Path(__file__),HERE/'cases.json',COMMON,CLASSES,CONTROLS,HISTORICAL,INDEX,IDR,IME,
            owners.COMBINED,Path(frames.__file__),engine.MODULE,ROOT/'tools/recovery_carriers.py',
            ROOT/'tools/recovery_dcu_retirement.py',ROOT/'tools/recovery_scan_anchors.py',
            ROOT/'tools/recovery_scan_inputs.py',DECOMP/'toolchain/c3/address_link.py',
            EXP/'save-replay-38/carrier_compile.py'}
    pins.update(EXP/name/'proof.json' for name,_,_,_ in DONORS.values())
    with TemporaryDirectory(prefix='classes-ime-',dir=ROOT/'.local') as tmp:
        for i,(seed,batch) in enumerate(groups.items()):
            source, = [q for q in layers if q.get('module')==seed]
            settings = {k:v for k,v in source.items() if k not in EXCLUDED}
            current, reports = verify_carrier(Path(tmp)/str(i),settings,batch,native,accepted,ownership,manifest)
            generated.append(current)
            proofs.extend(reports)
            pins.update(PROJECT/r['path'] for r in settings['sources'])
    for old,retained in exchanges:
        exchange(old,retained,generated)
    proofs.sort(key=lambda r:r['va'])
    total = sum(r['size'] for r in proofs)
    assert total==109
    proof = dict(module=HERE.name,functions=proofs,accepted_count=len(proofs),
                 full_native_bytes=total,indexed_bytes=total,outside_index_bytes=0,
                 pins=dict(binary_sha256=sha(native.__data__),index_sha256=sha(HISTORICAL.read_bytes())),
                 source_edit_tested=False,runtime_tested=False)
    hashes = {p.relative_to(ROOT).as_posix():sha(p.read_bytes()) for p in sorted(pins)}
    if install:
        assert not (HERE/'proof.json').exists()
        manifest['pascal_layers'] = layers+generated
        manifest_path.write_bytes(encode(manifest))
        (HERE/'proof.json').write_bytes(encode(proof))
        (HERE/'inputs-sha256.json').write_bytes(encode(hashes))
    elif not preview:
        assert prior==generated and proof==read(HERE/'proof.json')
        assert hashes==read(HERE/'inputs-sha256.json')
    print('Eight Pascal bodies, 109 unique bytes. Seven stock DCU rows replaced at unchanged intervals.',flush=True)


if __name__=='__main__':
    arg = argparse.ArgumentParser(description=__doc__)
    arg.add_argument('--install',action='store_true')
    arg.add_argument('--prove-only',action='store_true')
    opt = arg.parse_args()
    verify(opt.install,opt.prove_only)
