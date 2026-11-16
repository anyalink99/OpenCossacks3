"""Fresh Delphi 7 RTL source/MAP/CFG/replay proof for unclaimed Pascal methods."""
import argparse
import copy
import importlib.util
import json
import re
import sys
from pathlib import Path

if sys.flags.optimize:
    raise RuntimeError('Assertions required')
EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
ROOT = D.parent
spec = importlib.util.spec_from_file_location('_rtl_stream_prior123', D/'experiments/fast-rtl-123/build.py')
old = importlib.util.module_from_spec(spec)
spec.loader.exec_module(old)
from address_link import sha, decode, image_bytes, replay_link
from graph_link import code_symbols
from geometry_catalog import linked_body
from library_batch import map_entries, unique_names
from rtl_catalog import canonical

MODULE = 'terra-classes-tls-20261116'
AMBIGUOUS = frozenset({
})
ENC = lambda x: (json.dumps(x, indent=2, sort_keys=True)+'\n').encode()
read = lambda p: json.loads(Path(p).read_bytes())

def inputs():
    paths = {D/p for p in read(D/'experiments/fast-rtl-123/inputs-sha256.json')}
    paths.update([D/'experiments/fast-rtl-123/proof.json', D/'experiments/fast-classes-141/native-identities.map',
                  EXP/'verify.py', EXP/'selection.json', EXP/'native-identities.map', EXP/'.gitattributes', D/'experiments/camera-completion-20261025/contract-report.json'])
    for module in list(sys.modules.values()):
        value = getattr(module, '__file__', None)
        if value:
            p = Path(value).resolve()
            if p.suffix == '.py' and p.is_relative_to(D.resolve()):
                paths.add(p)
    return {p.relative_to(D).as_posix():sha(p.read_bytes()) for p in sorted(paths)}

def named_bindings(names, bindings, native):
    # Inspect only dependencies actually used by the selected compiled bodies.
    # Keep the equality assertion for every registered ABI pair. Unrelated
    # overloaded destructor aliases are outside this batch's call graph.
    identities = (EXP/'native-identities.map').read_text(encoding='latin1')
    byname, byva = {}, {}
    for symbol, addr in re.findall(r'^ 0001:[0-9A-Fa-f]{8} (.*?)_([0-9A-Fa-f]{8})$', identities, re.M):
        if '.sub_' in symbol:
            continue
        va = int(addr,16)
        byname.setdefault(symbol.lower(),set()).add(va)
        byva.setdefault(va,set()).add(symbol)
    independent = {}
    for symbol, at in names.items():
        candidates = byname.get(symbol.lower(), set())
        if len(candidates) != 1:
            continue
        va, = candidates
        if at in bindings:
            continue
        else:
            bindings[at] = va
            independent[at] = dict(symbol=symbol,compiled_va=at,native_va=va,
                                   native_owner=sorted(byva[va]),prefix_sha256=sha(image_bytes(native,va,16)),
                                   basis='Independent exact IDR name and Delphi MAP symbol; no source credit')
    return independent, byva

def source_ownership(rows, compiled, text, owners):
    for unit in ('Classes','SysUtils','TypInfo'):
        source = (D/'recovered/pascal-fast-rtl-123'/(unit+'.pas')).read_text(encoding='latin1')
        clean = re.sub(r'\{.*?\}|\(\*.*?\*\)|//[^\n]*',lambda m:'\n'*m[0].count('\n'),source,flags=re.S)
        implementation = clean.lower().index('implementation')
        heads = list(re.finditer(r'(?im)^[ \t]*(?:class\s+)?(?:procedure|function|constructor|destructor)\s+([\w.]+)', clean[implementation:]))
        parts = {}
        for i,head in enumerate(heads):
            lo = implementation+head.start()
            later = next((h for h in heads[i+1:] if len(h[0])-len(h[0].lstrip()) <= len(head[0])-len(head[0].lstrip())),None)
            hi = implementation+later.start() if later else len(clean)
            part = clean[lo:hi]
            if re.search(r'\bbegin\b',part,re.I) and not re.search(r'\b(?:asm|assembler|external)\b',part,re.I):
                parts.setdefault((unit+'.'+head[1]).lower(),[]).append((clean.count('\n',0,lo)+1,clean.count('\n',0,hi)+1))
        lines = old.scene.line_table(text,compiled,unit)
        for row in rows:
            if row['symbol'].split('.')[0].lower()!=unit.lower():continue
            at,size = row['compiled_va'],row['size']
            candidates = [(lo,hi) for lo,hi in parts[row['symbol'].lower()]
                          if any(at<=addr<at+size and lo<=line<=hi for addr,line in lines)]
            assert candidates,(row['symbol'],'missing source/MAP ownership',parts.get(row['symbol'].lower()),[(hex(addr),line) for addr,line in lines if at-64<=addr<at+size+64])
            row['source_lines'] = list(candidates[0])
            assert any(name.lower()==row['symbol'].lower() for name in owners[row['va']])
            row['native_IDR_owners'] = sorted(owners[row['va']])

def ownership(rows,index,manifest):
    spans=sorted((q['va'],q['va']+q['size']) for q in rows)
    vas={q['va']for q in rows}
    assert len(rows)==len(vas)==3 and sum(q['indexed_bytes']for q in rows)==222
    assert sum(q['size']for q in rows)==222 and all(b<=c for (a,b),(c,d)in zip(spans,spans[1:]))
    overlap=lambda lo,hi:any(lo<b and a<hi for a,b in spans)
    for va,record in index['ranges'].items():
        if int(va)not in vas:assert not any(overlap(p['start'],p['end'])for p in record['chunks'])
    for layer in [manifest['pascal'],*manifest['pascal_layers']]:
        if layer.get('module')!=MODULE:assert not any(overlap(q['va'],q['va']+q['size'])for q in layer['functions'])
    for q in read(ROOT/'recovery/accepted.json')['functions']:
        if q['va']in vas:assert 'decomp/experiments/'+MODULE+'/proof.json'in q['proof_sources']
        else:assert not any(overlap(a,b)for a,b in q['ranges'])

def produce():
    historical,compiled,native,index,names,bindings,out,cfg=old.run()
    text=(out/old.UNIT/'build/RTLProbe123.map').read_text()
    selection=read(EXP/'selection.json')
    assert len(selection)==3 and len({q['va']for q in selection})==3
    unique=unique_names(map_entries(text,compiled))
    ambiguous={q['symbol']for q in selection if unique.get(canonical(q['symbol']))!=q['compiled_va']}
    assert ambiguous==AMBIGUOUS,sorted(ambiguous)
    symbol_tables={unit:code_symbols(text,compiled,unit,allow_methods=True)for unit in ('Classes','SysUtils','TypInfo')}
    old_bindings=dict(bindings)
    independent,owners=named_bindings(names,bindings,native)
    tls_va=0x407d4c; tls_at=names['SysInit.@GetTls']; historical_tls=json.loads((D/'experiments/camera-completion-20261025/contract-report.json').read_bytes()); assert '"symbol": "SysInit.@GetTls"' in json.dumps(historical_tls) and '"native_va": 4226380' in json.dumps(historical_tls); bindings[tls_at]=tls_va; independent[tls_at]=dict(symbol='SysInit.@GetTls',compiled_va=tls_at,native_va=tls_va,basis='historical camera contract native binding',prefix_sha256=sha(image_bytes(native,tls_va,16)))
    rows=[]
    pending=list(selection)
    for _ in range(3):
        deferred=[];progress=False
        for q in pending:
            sym,va,at=q['symbol'],q['va'],q['compiled_va']
            try:
                assert names[sym]==at
                symbols=symbol_tables[sym.split('.')[0]]
                chunks=index['ranges'][str(va)]['chunks']
                if q['profile']=='linked':
                    code=linked_body(compiled,at,symbols[at]['upper_bound'])
                    raw=linked_body(native,va,max(p['end']for p in chunks))
                    assert code is not None and raw is not None
                    cg=ng=dict(profile='unchanged_linked_body',frames=[])
                else:
                    assert q['profile']=='ordinary'
                    try:nu=old.prior.native_bounds.upper(native,va,index,0x404d1c)
                    except ValueError:nu=max(p['end']for p in chunks)
                    code,cg=old.prior.managed.bounded(compiled,at,symbols[at]['upper_bound'],names['System.@HandleFinally'])
                    raw,ng=old.prior.managed.bounded(native,va,nu,0x404d1c)
                assert len(code)==len(raw)==q['size']
                indexed=sum(max(0,min(va+len(raw),p['end'])-max(va,p['start']))for p in chunks)
                assert indexed==q['indexed_bytes'] and len(raw)-indexed==q['outside_index_bytes']
                patches=old.base.p.prove_body(code,at,compiled,raw,va,native,bindings,spans=[],finally_handlers=(0x404d1c,))
                row=dict(q,name=sym.split('.',1)[1],map_symbol=sym,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,
                         patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),
                         instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[names['System.@HandleFinally']]if cg['frames']else [],
                         native_chunks=[dict(start=va,end=va+len(raw))])
                assert replay_link(code,at,compiled,va,old.proof(row))==raw
                bindings[at]=va;rows.append(row);progress=True
                print('PROVED',f'{va:08X}',indexed,sym,flush=True)
            except (AssertionError,ValueError) as e:
                deferred.append((q,str(e)))
        if not deferred:break
        assert progress,deferred
        pending=[q for q,e in deferred]
    assert not deferred,deferred
    rows.sort(key=lambda q:q['va'])
    source_ownership(rows,compiled,text,owners)
    ownership(rows,index,old.base.p.inputs()[2])
    used={(p['compiled_target'],p['native_target'])for row in rows for p in row['patches']if p['evidence']=='pinned_symbol_binding'}
    # Earlier bodies in this same batch can also be called once their complete
    # source, CFG, native owner and exact replay have been established above.
    selected_bindings={q['compiled_va']:q['va']for q in rows}
    assert all(at in old_bindings or at in independent or at in selected_bindings for at,va in used)
    assert all(old_bindings.get(at,independent.get(at,{}).get('native_va',selected_bindings.get(at)))==va for at,va in used)
    old_evidence=historical['native_boundaries']
    # Every retained operand was established before proving a candidate.
    named=[q for at,q in independent.items()if (at,q['native_va'])in used]
    for q in named:assert sha(image_bytes(native,q['native_va'],16))==q['prefix_sha256']
    report=dict(schema=1,module=MODULE,functions=rows,
                native_boundaries=named,prior_native_boundaries=old_evidence,
                pins=historical['pins'],sources={q['path']:q['sha256']for q in next(x for x in old.base.p.inputs()[2]['pascal_layers']if x.get('module')=='fast-rtl-123')['sources']},
                accepted_count=3,indexed_bytes=222,full_native_bytes=222,outside_index_bytes=0,
                source_edit_completed=False,behavior_tested=False,full_image_tested=False)
    return json.loads(ENC(report)),native

def install(report,native,write):
    path=D/'recovered/project.json';manifest=read(path)
    prior=next(q for q in manifest['pascal_layers']if q.get('module')=='fast-rtl-123')
    layer=copy.deepcopy(prior)
    functions=[]
    for q in report['functions']:
        row=dict(name=q['name'],unit=q['symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],
                 file_offset=native.get_offset_from_rva(q['va']-manifest['image_base']),baseline_sha256=q['native_sha256'],
                 instructions=len(q['instruction_sizes']),link_proof=old.proof(q))
        # The full link proof pins the compiled VA of overloaded MAP names.
        # A unique MAP name remains the preferred build-time lookup.
        if q['symbol'] not in AMBIGUOUS:row['map_symbol']=q['symbol']
        functions.append(row)
    layer.update(module=MODULE,origin='recovered_pascal',claim='3 original Classes global-loading functions; 222 indexed bytes; ASM and stock DCU overlaps excluded, runtime pending',
                 functions=functions)
    found=[q for q in manifest['pascal_layers']if q.get('module')==MODULE]
    if write:
        assert not found
        manifest['pascal_layers'].append(layer)
        temporary=path.with_name('project.rtl-streaming.tmp')
        assert not temporary.exists()
        temporary.write_bytes(ENC(manifest))
        temporary.replace(path)
    else:assert found==[layer]

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--freeze',action='store_true');args=parser.parse_args()
    before=inputs()
    if not args.freeze:assert before==read(EXP/'inputs-sha256.json')
    report,native=produce();assert before==inputs()
    install(report,native,args.freeze)
    if args.freeze:
        assert not (EXP/'proof.json').exists()
        (EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(before))
    else:assert report==read(EXP/'proof.json')
    print(json.dumps(dict(passed=True,fresh_compilation=True,functions=3,indexed_bytes=222,outside_index_bytes=0)),flush=True)

if __name__=='__main__':main()


