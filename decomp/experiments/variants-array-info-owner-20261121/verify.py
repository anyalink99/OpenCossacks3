"""Fresh Delphi proof for private Variants helpers identified by named callers."""
import argparse
import importlib.util
import json
from pathlib import Path
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT/'tools'))
import recovery_scan_engine as engine
from recovery_scan_inputs import PROJECT, IDR, INDEX, BASELINE, digest, names_and_bounds, read
from address_link import decode, image_bytes, prove_body, replay_link
from graph_link import bounded_body
from recovery_map_bounds import MapBounds
from library_batch import map_entries

EXP = HERE.parent
SHARED = EXP/'delphi-file-dialog-20261120/verify.py'
PAIR = EXP/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py'
spec = importlib.util.spec_from_file_location('_array_compiler', SHARED)
shared = importlib.util.module_from_spec(spec)
spec.loader.exec_module(shared)
helper = shared.load(shared.RTL, '_array_rtl')
v = helper.v
paired = v.load('_array_paired_fields', PAIR)
require = helper.require
UNIT = 'c3stockvariants'
SLUG = 'pascal-variant-source-probe-20261121'
SOURCE = Path(SLUG)/'C3StockVariants.pas'
DPR = Path(SLUG)/'VariantArrayOwnerProbe.dpr'
STOCK = ROOT/'decomp/reference/delphi7/Source/Rtl/Sys/Variants.pas'
SEED = 'delphi-menus-variants-and-visuals-20261121-05'
CASES = (
    ('VarIsArray','AResolveByRef','GetVarDataArrayInfo','Result := GetVarDataArrayInfo(TVarData(A),',0x420488),
)


def encode(obj):
    return (json.dumps(obj, ensure_ascii=True,sort_keys=True,indent=2)+'\n').encode()


def graph(image,start,upper):
    data,fields=bounded_body(image,start,upper,profile='recovery')
    instructions=decode(data,start)
    return data,dict(entry=start,upper_bound=upper,size=len(data),fields=[vars(f) for f in fields],
                     instructions=[dict(offset=i.address-start,size=i.size,op=i.mnemonic) for i in instructions])


def verify(work,install):
    native=engine.load_image()
    manifest=read(PROJECT/'project.json')
    old_layers=[manifest['pascal'],*manifest['pascal_layers']]
    seed,=[layer for layer in old_layers if layer.get('module')==SEED]
    layer={k:v for k,v in seed.items() if k not in ('claim','functions','module','skipped')}
    src=(PROJECT/SOURCE).read_bytes()
    require(src==STOCK.read_bytes().replace(b'unit Variants;',b'unit C3StockVariants;',1),'Different RTL source')
    layer.update(entry_point=DPR.name,output_image='VariantArrayOwnerProbe.dll',
                 sources=[dict(path=p.as_posix(),sha256=digest((PROJECT/p).read_bytes())) for p in (SOURCE,DPR)])
    compiled,text=shared.compile_owned(helper,work,layer)
    entries=map_entries(text,compiled)
    bounds=MapBounds(text,compiled,entries).for_unit(UNIT)
    lines=engine.line_tables(text,compiled)[UNIT]
    parsed=engine.declarations.source_index(work/SOURCE)
    src_lines=src.decode('latin1').splitlines()
    names,owners,spans,_=names_and_bounds()
    ledger=read(ROOT/'recovery/accepted.json')
    report_ref=(HERE/'proof.json').relative_to(ROOT).as_posix()
    occupied=[(lo,hi) for r in ledger['functions'] if report_ref not in r['proof_sources'] for lo,hi in r['ranges']]
    occupied += [(f['va'],f['va']+f['size']) for l in old_layers if l.get('module')!=HERE.name for f in l['functions']]
    rows=[]
    functions=[]
    for caller,marker,callee,source_call,expected in CASES:
        caller_name=UNIT+'.'+caller.lower()
        hits=[]
        for pc,m in bounds.items():
            if m['name'].lower()!=caller.lower():
                continue
            for pn in names['variants.'+caller.lower()]:
                if pn not in owners:
                    continue
                size=owners[pn]-pn
                if size>m['upper_bound']-pc:
                    continue
                dec=engine.declarations.source_owner(parsed,lines,caller_name,pc,size)
                if marker not in dec['declaration']:
                    continue
                donor, _ = graph(compiled,pc,m['upper_bound'])
                native_donor, _ = graph(native,pn,owners[pn])
                if len(donor)!=size or len(native_donor)!=size:
                    continue
                # Full independently named caller, all non-address bytes and all operand roles.
                pair=paired.paired_fields(v,compiled,native,pc,pn,size)
                for offset,(left,right) in pair.items():
                    if left.kind!='relative_branch' or left.width!=4 or left.target not in bounds:
                        continue
                    if bounds[left.target]['name'].lower()!=callee.lower():
                        continue
                    at=pc+offset-1
                    if image_bytes(compiled,at,1)!=b'\xe8' or image_bytes(native,pn+offset-1,1)!=b'\xe8':
                        continue
                    line=max((pos,num) for pos,num in lines if pc<=pos<=at)[1]
                    require(source_call in src_lines[line-1],'Different Pascal caller line: '+str((line,src_lines[line-1])))
                    hits.append((left.target,right.target,dict(symbol=caller_name,declaration=dec['declaration'],
                        compiled=pc,native=pn,size=size,call_offset=offset-1,source_line=line,
                        source_statement=src_lines[line-1].strip(),compiled_sha256=digest(image_bytes(compiled,pc,size)),
                        native_sha256=digest(image_bytes(native,pn,size)),native_idr='variants.'+caller.lower())))
        require(len(hits)==1,'Expected one source-linked call: '+str((caller,hits)))
        ca,va,witness=hits[0]
        require(va==expected and va in owners,'Native call does not identify the frozen candidate')
        top=bounds[ca]['upper_bound']
        code,cg=graph(compiled,ca,top)
        raw,ng=graph(native,va,owners[va])
        end=va+len(raw)
        require(end==owners[va] and len(raw)==len(code),'Incomplete native extent')
        require(not any(lo<end and va<hi for lo,hi in occupied),'Existing installation overlaps')
        require(not any(o!=va and lo<end and va<hi for lo,hi,o in spans),'Conflicting native index owner')
        source=engine.declarations.source_owner(parsed,lines,UNIT+'.'+callee.lower(),ca,len(code))
        require((source['parent'] is None if callee=='GetVarDataArrayInfo' else
                 source['parent']==witness['declaration']),'Different lexical parent')
        # Both helpers only branch inside themselves. No guessed/external bindings.
        patches=prove_body(code,ca,compiled,raw,va,native,{})
        proof=dict(schema=1,compiled_va=ca,native_va=va,size=len(code),compiled_sha256=digest(code),
                   native_sha256=digest(raw),instruction_sizes=[i.size for i in decode(code,ca)],
                   compiled_finally_handlers=[],patches=patches)
        require(replay_link(code,ca,compiled,va,proof)==raw,'Native replay differs')
        symbol='C3StockVariants.'+callee
        rows.append(dict(proof,va=va,symbol=symbol,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,
                         ownership=witness,source=dict(source,path=SOURCE.as_posix()),native_chunks=[dict(start=va,end=end)],
                         profile='ordinary',status='full_pascal_exact',indexed_bytes=len(code),outside_index_bytes=0))
        function=dict(unit='C3StockVariants',name=callee,va=va,size=len(code),indexed_bytes=len(code),
                      baseline_sha256=digest(raw),file_offset=native.get_offset_from_rva(va-manifest['image_base']),
                      instructions=len(proof['instruction_sizes']),link_proof=proof)
        if sum(m['name'].lower()==callee.lower() for m in bounds.values())==1:
            function['map_symbol']=symbol
        functions.append(function)
        print(symbol,hex(va),len(code),'from',caller,'line',witness['source_line'],flush=True)
    from nested_control import inspect
    diagnostic=inspect(compiled,native,bounds,owners,lines,parsed,engine.declarations.source_owner,names,src_lines)
    layer.update(module=HERE.name,functions=functions,claim='Editable Delphi RTL with paired named caller, complete CFG and exact replay.')
    total=sum(row['size'] for row in rows)
    report=dict(module=HERE.name,deferred_nested=diagnostic,functions=rows,accepted_count=len(rows),full_native_bytes=total,indexed_bytes=total,
                outside_index_bytes=0,pins=dict(binary_sha256=BASELINE,index_sha256=digest((ROOT/'decomp/reference/native_ranges.json').read_bytes())),sources={s['path']:s['sha256'] for s in layer['sources']},
                source_edit_completed=False,runtime_tested=False)
    hashes={'decomp/'+k:h for k,h in helper.inventory().items()}
    for p in (Path(__file__),HERE/'nested_control.py',SHARED,PAIR,Path(engine.__file__),engine.MODULE,INDEX,IDR,STOCK,PROJECT/SOURCE,PROJECT/DPR,
              ROOT/'tools/recovery_map_bounds.py',ROOT/'tools/recovery_scan_inputs.py',ROOT/'tools/recovery_pe_index.py',
              ROOT/'decomp/toolchain/c3/address_link.py',ROOT/'decomp/toolchain/c3/graph_link.py'):
        hashes[p.relative_to(ROOT).as_posix()]=digest(p.read_bytes())
    present=[l for l in old_layers if l.get('module')==HERE.name]
    if install:
        require(not present and not (HERE/'proof.json').exists(),'Already installed')
        manifest['pascal_layers'].append(layer)
        (PROJECT/'project.json').write_bytes(v.ENC(manifest))
        (HERE/'proof.json').write_bytes(encode(report))
        (HERE/'inputs-sha256.json').write_bytes(encode(hashes))
    else:
        require(present==[layer] and read(HERE/'proof.json')==report and read(HERE/'inputs-sha256.json')==hashes,
                'Fresh proof differs from installed layer or frozen evidence')


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--install',action='store_true')
    args=parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='variants-owner-') as temp:
        verify(Path(temp)/'fresh',args.install)
