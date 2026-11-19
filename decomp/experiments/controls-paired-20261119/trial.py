"""Prospective Controls trials on fresh VCL142 builds and their saved artifacts."""
import argparse
from collections import defaultdict
from datetime import datetime
from pathlib import Path
import re
import shutil
import sys
from time import perf_counter

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE.parent / 'shared-batch-proof-20261118'))
from evidence import forms, v
from run import digest, read, require, save
from carrier_context import compilation_context
from call_bindings import import_thunks

BASE = ROOT/'.local/paired19'


def products(folder):
    return [folder/'build'/(v.ENTRY+ext) for ext in ('.dll','.map')] + list(folder.glob('*.dcu'))


def prepare(home, manifest, sources, fresh):
    folder = home/v.UNIT
    settings = v.settings(manifest)
    receipt = home/'producer.json'
    t = perf_counter()
    if fresh:
        require(not home.exists(), 'Trial directory already exists')
        shutil.copytree(v.D/'recovered'/v.UNIT, folder, ignore=shutil.ignore_patterns('build','*.dcu','*.drc'))
        ctx = compilation_context(home,settings,sources)
        started = perf_counter()
        built = v.base.carrier_compile.compile_carrier(home,settings)
        compile_seconds = perf_counter()-started
        require((folder/'Controls.dcu').stat().st_size>1024, 'No fresh Controls DCU')
        require(compilation_context(home,settings,sources)==ctx, 'Compiler inputs changed')
        save(receipt,dict(context=ctx, compile_seconds=compile_seconds,
                          artifacts={p.relative_to(home).as_posix():digest(p) for p in products(folder)}))
    else:
        r = read(receipt)
        require(compilation_context(home,settings,sources)==r['context'],'Changed compiler context')
        require({p.relative_to(home).as_posix():digest(p) for p in products(folder)}==r['artifacts'],'Changed DLL/MAP/DCU')
        built = v.load_pe((folder/'build'/(v.ENTRY+'.dll')).read_bytes())
    text = (folder/'build'/(v.ENTRY+'.map')).read_text()
    entries = v.s.base.b.b.b.map_entries(text,built)
    return built, entries, v.code_symbols(text,built,'Controls',allow_methods=True), perf_counter()-t


def symbols(entries):
    native = defaultdict(set)
    for name, va in re.findall(r'^\s*0001:[\da-fA-F]+\s+(\S+)_([\da-fA-F]{8})\s*$', forms.IDR.read_text(), re.M):
        native[name.casefold()].add(int(va,16))
    mapped = defaultdict(set)
    for e in entries:
        mapped[e['segment'], e['symbol'].casefold()].add(e['address'])
    return mapped, native


def boundary_evidence(family, images, entries, mapped, idr, frozen):
    c,n = images
    thunks = [import_thunks(pe) for pe in images]
    pairs, basis = {}, {}
    def add(ca, va, why):
        require(pairs.get(ca,va)==va, 'Conflicting boundary')
        pairs[ca],basis[ca] = va,why
    targets = {(b['compiled'],b['native']) for row in family['bodies'] for b in row['bindings']}
    for r in frozen['functions']:
        if not any((p['compiled_target'],p['native_target']) in targets for p in r['patches']):
            continue
        ca,va,size=r['compiled_va'],r['va'],r['size']
        if mapped[1,r['symbol'].casefold()]!={ca} or v.sha(v.image_bytes(c,ca,size))!=r['compiled_sha256']:
            continue
        require(v.sha(v.image_bytes(n,va,size))==r['native_sha256'], 'Changed frozen witness')
        for p in r['patches']:
            k=p['compiled_target'],p['native_target']
            if k in targets and p['evidence']=='pinned_symbol_binding':
                add(*k, 'frozen body '+r['symbol'])
    for e in entries:
        ca,name=e['address'],e['symbol'].casefold()
        if e['segment']==1 and mapped[1,name]=={ca} and len(idr[name])==1:
            va,=idr[name]
            if (ca,va) in targets: add(ca,va,'unique MAP/IDR '+name)
    for ca,va in targets:
        left,right=thunks[0](ca),thunks[1](va)
        if left and left==right: add(ca,va,'matching relocated import '+repr(left))
    return pairs,basis


def strict(row, images, index, bounds, mapped, idr, pairs, ledger):
    name,va,size=row['symbol'],row['va'],row['size']
    require(idr[name.casefold()]=={va},'Missing unique native IDR name '+name)
    ca,=mapped[1,name.casefold()]
    chunk=dict(start=va,end=va+size)
    require(index['ranges'][str(va)]['chunks']==[chunk], 'Native extent differs')
    require(not any(a['start']<va+size and a['end']>va for k,r in index['ranges'].items()
                    if int(k)!=va for a in r['chunks']), 'Overlapping native owner')
    owners=[r for r in ledger if any(a<va+size and b>va for a,b in r['ranges'])]
    expected=(HERE.relative_to(ROOT)/'proof.json').as_posix()
    require(all(r['va']==va and r['ranges']==[[va,va+size]] and expected in r['proof_sources']
                for r in owners),'Conflicting ledger owner')
    c,n=images
    helper,=mapped[1,'system.@handlefinally']
    code,cg=v.s.managed.bounded(c,ca,bounds[ca]['upper_bound'],helper)
    raw,ng=v.s.managed.bounded(n,va,va+size,0x404d1c)
    require(len(code)==len(raw)==size, 'CFG extent differs')
    patches=v.prove_body(code,ca,c,raw,va,n,pairs,finally_handlers=(0x404d1c,))
    result=dict(symbol=name,map_symbol=name,name=name.partition('.')[2],va=va,compiled_va=ca,
                size=size,indexed_bytes=size,outside_index_bytes=0,native_chunks=[chunk],profile='ordinary',
                graph=cg,native_graph=ng,code=code.hex(),native=raw.hex(),compiled_sha256=v.sha(code),
                native_sha256=v.sha(raw),patches=patches,compiled_finally_handlers=[helper] if cg['frames'] else [],
                instruction_sizes=[i.size for i in v.decode(code,ca)],status='full_pascal_exact')
    require(v.replay_link(code,ca,c,va,v.proof(result))==raw,'Replay differs')
    return result


def run(families, mode, root, changed=None):
    native,index,manifest,pins=v.s.base.p.inputs()
    frozen=read(forms.FROZEN)
    require(pins['binary_sha256']==frozen['pins']['binary_sha256'],'Native image differs')
    ledger=read(ROOT/'recovery/accepted.json')['functions']
    specs=v.source_entries()
    for f in families:
        started=perf_counter()
        home=root/str(f['rank'])
        built,entries,bounds,prep=prepare(home,manifest,frozen['sources'],mode=='first')
        mapped,idr=symbols(entries)
        pairs,basis=boundary_evidence(f,(built,native),entries,mapped,idr,frozen)
        if mode!='first':
            from witnesses import extra
            additions=extra(f,(built,native),mapped,idr,index)
            for ca,(va,why) in additions.items():
                require(pairs.get(ca,va)==va,'Conflicting additional witness')
                pairs[ca],basis[ca]=va,why
        out=dict(rank=f['rank'],start=datetime.now().astimezone().isoformat(),prepare_seconds=prep,
                 compiler_launches=int(mode=='first'),rows=[],bindings=basis)
        for row in f['bodies']:
            if mode=='targeted' and any(r['symbol']==row['symbol'] and 'proof' in r
                    for r in read(home/'retry.json')['rows']): continue
            if changed is not None and row['symbol'] not in changed: continue
            t=perf_counter()
            name=row['symbol']
            try:
                impl=[s for s in specs[name.lower()] if not re.search(r'\bforward\s*;',s,re.I)]
                require(len(impl)==1 and not re.search(r'\basm\b|\bassembler\b',impl[0],re.I), 'Unresolved Pascal implementation')
                data=strict(row,(built,native),index,bounds,mapped,idr,pairs,ledger)
                verdict=dict(symbol=name,proof=data)
            except (AssertionError, ValueError, KeyError) as e:
                verdict=dict(symbol=name,error=str(e) or repr(e))
            verdict['seconds']=perf_counter()-t
            out['rows'].append(verdict)
            print(name,verdict.get('error','PASS'),flush=True)
        out['total_seconds']=perf_counter()-started
        save(home/(mode+'.json'),out)


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('mode',choices=['first','retry','targeted','last'])
    ap.add_argument('--symbol',action='append')
    ap.add_argument('--rank',type=int)
    a=ap.parse_args()
    fs=read(HERE/'forecast.json')['families']
    run([f for f in fs if a.rank in (None,f['rank'])],a.mode,BASE,a.symbol)
