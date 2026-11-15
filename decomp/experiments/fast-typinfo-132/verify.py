"""Fresh official TypInfo overload proof with stock guarded dense-case replay."""
import argparse
import copy
import importlib.util
import json
from pathlib import Path
import re
import shutil
import sys
import tempfile

if sys.flags.optimize:
    raise RuntimeError('TypInfo132 requires enabled assertions')

EXP=Path(__file__).resolve().parent
D=EXP.parents[1]
ROOT=D.parent
MODULE='fast-typinfo-132'
SOURCE=D/'recovered/pascal-fast-rtl-123'
PRIOR=D/'experiments/fast-rtl-123'
ENTRY='RTLProbe123'
BOUNDARY='TypInfo.GetTypeData'

def load(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    module=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module

prior=load('_typinfo132_base',PRIOR/'build.py')
from address_link import image_bytes, sha
import d7_case_link as case

def read(path):
    return json.loads(path.read_bytes())

def encode(value):
    return (json.dumps(value,indent=2,sort_keys=True)+'\n').encode()

def source_inputs():
    return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())
            for p in sorted(SOURCE.iterdir()) if p.suffix.lower() in ('.pas','.dpr','.res')}

def input_hashes():
    paths={EXP/q for q in ('verify.py','selection.json','native-identities.map','.gitattributes')}
    paths.update(D/q for q in read(PRIOR/'inputs-sha256.json'))
    paths.update({PRIOR/'proof.json',PRIOR/'inputs-sha256.json',SOURCE/'upstream.json',D/'toolchain/c3/d7_case_link.py'})
    return {p.relative_to(D).as_posix():sha(p.read_bytes()) for p in sorted(paths)}

def ownership(rows,index,manifest):
    ranges=sorted((q['va'],q['va']+q['size']) for q in rows)
    assert all(b<=c for (a,b),(c,d) in zip(ranges,ranges[1:]))
    vas={a for a,b in ranges}
    def overlaps(a,b):
        return any(a<hi and lo<b for lo,hi in ranges)
    for va,owner in index['ranges'].items():
        if int(va) not in vas:
            assert not any(overlaps(q['start'],q['end']) for q in owner['chunks'])
    for layer in [manifest['pascal'],*manifest['pascal_layers']]:
        if layer.get('module')!=MODULE:
            assert not any(overlaps(q['va'],q['va']+q['size']) for q in layer.get('functions',[]))
    for q in read(ROOT/'recovery/accepted.json')['functions']:
        if q['va'] in vas:
            assert 'decomp/experiments/fast-typinfo-132/proof.json' in q['proof_sources']
        else:
            assert not any(overlaps(a,b) for a,b in q['ranges'])

def source_span(name):
    source=(SOURCE/'TypInfo.pas').read_text(encoding='latin1')
    expected=read(SOURCE/'upstream.json')['sources']['TypInfo.pas']['sha256']
    assert sha((SOURCE/'TypInfo.pas').read_bytes())==expected
    start_of_implementation=source.lower().index('implementation')
    short=name.split('.')[1]
    match,=[q for q in re.finditer(r'(?m)^(?:function|procedure) '+short+r'\(Instance: TObject; PropInfo: PPropInfo[):;]',
                                  source) if q.start()>start_of_implementation]
    following=re.search(r'(?m)^(?:function|procedure) ',source[match.end():])
    assert following
    end=match.end()+following.start()
    body=source[match.start():end]
    assert re.search(r'\bcase\s+.*\s+of\b',body,re.I)
    assert not re.search(r'\b(?:asm|assembler)\b',body,re.I)
    return source.count('\n',0,match.start())+1,source.count('\n',0,end)

def proof(q):
    keys=('compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers')
    return dict(schema=1,native_va=q['va'],cfg_profile=case.PROFILE,compiled_case_shape=q['graph'],
                native_case_shape=q['native_graph'],**{k:q[k] for k in keys})

def produce():
    n,index,manifest,pins=prior.base.p.inputs()
    cfg=prior.settings(manifest)
    identities=(EXP/'native-identities.map').read_text()
    with tempfile.TemporaryDirectory(prefix='c3-typ132-') as directory:
        out=Path(directory)
        work=out/prior.UNIT
        shutil.copytree(SOURCE,work,ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
        c=prior.base.carrier_compile.compile_carrier(out,cfg)
        assert (work/'TypInfo.dcu').is_file()
        text=(work/'build'/f'{ENTRY}.map').read_text()
        entries=prior.base.b.b.b.map_entries(text,c)
        code_symbols=prior.code_symbols(text,c,'TypInfo',allow_methods=True)
        symbols={}
        for row in entries:
            if row['segment']==1:
                symbols.setdefault(row['symbol'],set()).add(row['address'])
        at,=symbols[BOUNDARY]
        old=read(PRIOR/'proof.json')
        boundary,=[q for q in old['functions']+old['zero_credit_dependencies'] if q['symbol']==BOUNDARY]
        va=boundary['va']
        assert f'{BOUNDARY}_{va:08X}' in identities and va==0x420D5C
        assert at==boundary['compiled_va']
        assert sha(image_bytes(c,at,boundary['size']))==boundary['compiled_sha256']
        assert sha(image_bytes(n,va,boundary['size']))==boundary['native_sha256']
        bindings={at:va}
        rows=[]
        source_lines=prior.scene.line_table(text,c,'TypInfo')
        for spec in read(EXP/'selection.json')['selected']:
            symbol,va=spec['symbol'],spec['va']
            assert f'{symbol}_{va:08X}' in identities
            mapped=sorted(symbols[symbol])
            assert len(mapped)==2
            at=mapped[spec['map_ordinal']]
            assert at==spec['compiled_va']
            schema=code_symbols[at]
            assert schema['upper_bound']==spec['compiled_upper']
            lower_line,upper_line=source_span(symbol)
            exact_lines=[line for location,line in source_lines if at<=location<at+spec['size']]
            assert exact_lines and min(exact_lines)>=lower_line and max(exact_lines)<=upper_line
            assert spec['native_upper']==min(int(k) for k in index['ranges'] if int(k)>va)
            code,cg,ci,_=case.bounded(c,at,spec['compiled_upper'])
            raw,ng,_,_=case.bounded(n,va,spec['native_upper'])
            assert len(raw)==len(code)==spec['size'] and not cg['seh'] and not ng['seh']
            patches,cg,ng=case.prove(code,at,c,raw,va,n,bindings)
            owners=index['ranges'][str(va)]['chunks']
            indexed=sum(max(0,min(va+len(raw),q['end'])-max(va,q['start'])) for q in owners)
            table_bytes=sum(4*q['count'] for q in ng['tables'])
            assert table_bytes==len(raw)-indexed and indexed==spec['indexed_bytes']
            for table in ng['tables']:
                a=va+table['offset']
                b=a+4*table['count']
                assert not any(a<q['end'] and q['start']<b for q in owners)
            row=dict(spec,name=symbol.split('.')[1]+'.PropInfo',map_symbol=symbol,unit='TypInfo',
                     source_line_range=[lower_line,upper_line],compiled_source_lines=exact_lines,
                     code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,
                     patches=patches,indexed_bytes=indexed,outside_index_bytes=table_bytes,
                     compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[q.size for q in ci],
                     compiled_finally_handlers=[],status='full_pascal_exact',
                     native_chunks=[dict(start=va,end=va+len(raw))])
            assert case.replay(code,at,c,va,proof(row))==raw
            rows.append(row)
        ownership(rows,index,manifest)
        assert len(rows)==2 and sum(q['indexed_bytes'] for q in rows)==694
        report=dict(schema=1,module=MODULE,functions=rows,sources=source_inputs(),accepted_count=2,
                    indexed_bytes=694,full_native_bytes=774,outside_index_bytes=80,
                    retained_boundaries=[dict(boundary,source_credit=0)],
                    pins={k:v for k,v in pins.items() if k!='manifest_sha256'},
                    source_edit_completed=False,runtime_tested=False)
        saved=ROOT/'.local/fast-typinfo-132'
        saved.mkdir(exist_ok=True)
        archive=Path(tempfile.mkdtemp(prefix='proof-',dir=saved))
        shutil.copytree(work,archive/prior.UNIT)
        (archive/'proof.json').write_bytes(encode(report))
        return read(archive/'proof.json'),n,manifest

def install(report,n,manifest,write):
    functions=[]
    for row in report['functions']:
        va=row['va']
        functions.append(dict(name=row['name'],unit=row['unit'],va=va,size=row['size'],
                              indexed_bytes=row['indexed_bytes'],file_offset=n.get_offset_from_rva(va-manifest['image_base']),
                              baseline_sha256=row['native_sha256'],instructions=len(row['instruction_sizes']),
                              link_proof=proof(row)))
    layer=dict(copy.deepcopy(manifest['pascal']),module=MODULE,origin='recovered_pascal',
               compiler_profile=prior.base.carrier_compile.PROFILE,source_directory=prior.UNIT,
               entry_point=ENTRY+'.dpr',output_image=ENTRY+'.dll',
               sources=[dict(path=path,sha256=hash) for path,hash in sorted(report['sources'].items())],
               functions=functions,claim='Two original TypInfo floating-property bodies with 694 indexed source bytes and 80 compiler-generated case table bytes outside the index')
    layer.pop('skipped',None)
    old=[q for q in manifest['pascal_layers'] if q.get('module')==MODULE]
    if write:
        assert not old
        manifest['pascal_layers'].append(layer)
        (D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert old==[layer]

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--freeze',action='store_true')
    parser.add_argument('--install',action='store_true')
    args=parser.parse_args()
    hashes=input_hashes()
    if not args.freeze:
        assert read(EXP/'inputs-sha256.json')==hashes
    report,n,manifest=produce()
    assert input_hashes()==hashes
    install(report,n,manifest,args.install)
    if args.freeze:
        assert not (EXP/'proof.json').exists()
        (EXP/'proof.json').write_bytes(encode(report))
        (EXP/'inputs-sha256.json').write_bytes(encode(hashes))
    else:
        assert read(EXP/'proof.json')==report
    print(json.dumps(dict(passed=True,matched_count=2,indexed_bytes=694,full_native_bytes=774)),flush=True)

if __name__=='__main__':
    main()
