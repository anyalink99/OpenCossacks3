"""Build one pinned Delphi carrier and verify its individual source bodies and links."""
from pathlib import Path
import tempfile
import sys

ROOT=Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'tools'))
from recovery_compile_group import base
from recovery_scan_inputs import BASELINE,PROJECT,digest,read,names_and_bounds
from address_link import image_bytes,decode,prove_body,replay_link

def recipe(seed,slug,entry,sources):
    layer={k:v for k,v in seed.items() if k not in ('module','functions','claim','skipped')}
    layer.update(source_directory=slug,entry_point=entry,output_image=Path(entry).stem+'.dll',
                 unit_directories=list(dict.fromkeys([seed['source_directory'],*seed.get('unit_directories',[])])))
    pins={s['path']:s for s in seed['sources'] if not s['path'].lower().endswith('.dpr')}
    for path in sources:
        pins[path]=dict(path=path,sha256=digest((PROJECT/path).read_bytes()))
    layer['sources']=list(pins.values())
    return layer

def verify(here,layer,unit,source,cases,identify,install=False,extra_inputs=()):
    native=base.engine.load_image()
    project=read(PROJECT/'project.json')
    old=[project['pascal'],*project['pascal_layers']]
    ref=(here/'proof.json').relative_to(ROOT).as_posix()
    other=[l for l in old if l.get('module')!=here.name]
    occupied=[(f['va'],f['va']+f['size']) for l in other for f in l['functions']]
    ledger=read(ROOT/'recovery/accepted.json')
    occupied.extend((a,b) for r in ledger['functions'] if ref not in r['proof_sources'] for a,b in r['ranges'])
    _,owners,spans,_=names_and_bounds()
    results=[];installations=[]
    assert not install or (not (here/'proof.json').exists() and other==old)
    with tempfile.TemporaryDirectory(prefix='h',dir=ROOT/'.local') as temp:
        work=Path(temp)/'p'
        compiled,text=base.shared.compile_owned(base.helper,work,layer)
        entries=base.map_entries(text,compiled)
        mapped=base.MapBounds(text,compiled,entries).for_unit(unit.lower())
        lines=base.engine.line_tables(text,compiled)[unit.lower()]
        syntax=base.engine.declarations.source_index(work/source)
        for case in cases:
            va=case['va']; method=case['method']; label=unit+'.'+method
            ca,=[a for a,m in mapped.items() if m['name'].casefold()==method.casefold()]
            end=owners[va]
            assert not any(a<end and b>va for a,b in occupied)
            assert not any(a<end and b>va and owner!=va for a,b,owner in spans)
            ch,nh,known,evidence=identify(case,ca,compiled,va,native,entries,layer)
            code,_=base.bounded_body(compiled,ca,mapped[ca]['upper_bound'],profile='recovery',finally_handlers=ch)
            raw,_=base.bounded_body(native,va,end,profile='recovery',finally_handlers=nh)
            assert len(code)==len(raw)==end-va,(label,hex(va),len(code),len(raw),end-va)
            decl=base.engine.declarations.source_owner(syntax,lines,label.lower(),ca,len(code))
            patches=prove_body(code,ca,compiled,raw,va,native,known,finally_handlers=nh)
            proof=dict(schema=1,compiled_va=ca,native_va=va,size=len(code),compiled_sha256=digest(code),native_sha256=digest(raw),
                       instruction_sizes=[i.size for i in decode(code,ca)],patches=patches,compiled_finally_handlers=list(ch))
            assert replay_link(code,ca,compiled,va,proof)==raw
            def graph(pe,a,upper,data):
                return dict(entry=a,upper_bound=upper,size=len(data),instructions=[
                    dict(offset=i.address-a,size=i.size,mnemonic=i.mnemonic,operands=i.op_str)
                    for i in decode(data,a)])
            results.append(dict(proof,va=va,symbol=label,source=dict(decl,path=source),ownership=evidence,code=code.hex(),native=raw.hex(),
                  graph=graph(compiled,ca,mapped[ca]['upper_bound'],code),native_graph=graph(native,va,end,raw),
                  native_chunks=[dict(start=va,end=end)],indexed_bytes=len(raw),outside_index_bytes=0,status='full_pascal_exact',profile='ordinary'))
            installations.append(dict(unit=unit,name=method,map_symbol=label,va=va,size=len(raw),indexed_bytes=len(raw),baseline_sha256=digest(raw),
                file_offset=native.get_offset_from_rva(va-project['image_base']),instructions=len(proof['instruction_sizes']),link_proof=proof))
            occupied.append((va,end))
            print('proved',hex(va),len(code),label,flush=True)
    layer.update(module=here.name,functions=installations,claim='Editable source verified by native ownership, fresh Delphi MAP/CFG and strict operand replay.')
    total=sum(r['size'] for r in results)
    report=dict(module=here.name,accepted_count=len(results),full_native_bytes=total,indexed_bytes=total,outside_index_bytes=0,
                functions=results,pins=dict(binary_sha256=BASELINE,index_sha256=digest((ROOT/'decomp/reference/native_ranges.json').read_bytes())),
                source_edit_completed=False,runtime_tested=False)
    inherited=read(ROOT/'decomp/experiments/variants-array-info-owner-20261121/inputs-sha256.json')
    pins=dict(inherited)
    for p in (Path(__file__),here/'verify.py',here/'cases.json',ROOT/'tools/recovery_compile_group.py',*extra_inputs):
        pins[p.relative_to(ROOT).as_posix()]=digest(p.read_bytes())
    pins.update({'decomp/recovered/'+s['path']:s['sha256'] for s in layer['sources']})
    if install:
        project['pascal_layers'].append(layer)
        (PROJECT/'project.json').write_bytes(base.v.ENC(project))
        (here/'proof.json').write_bytes(base.encode(report))
        (here/'inputs-sha256.json').write_bytes(base.encode(pins))
    else:
        assert [l for l in old if l.get('module')==here.name]==[layer]
        assert report==read(here/'proof.json') and pins==read(here/'inputs-sha256.json')
    print('Fresh source bytes',total,flush=True)
