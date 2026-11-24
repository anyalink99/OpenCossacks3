"""Prove the complete Delphi SysUtils StrLFmt open-array overload."""
import argparse
from bisect import bisect_right
from collections import defaultdict
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
EXP = HERE.parent
ROOT = HERE.parents[2]
D = ROOT/'decomp'
PROJECT = D/'recovered'
STOCK = D/'reference/delphi7/Source/Rtl/Sys/SysUtils.pas'
STEM = 'pascal-sysutils-strlfmt'
SOURCE = STEM+'/SysUtils.pas'
ENTRY = STEM+'/RTLProbe123.dpr'
VA = 0x40DDAC
SIZE = 73
SEED = 'fast-rtl-123'
CALLER = EXP/'vcl-help-memo-and-resource-cleanup-20261120/proof.json'
MESSAGE = EXP/'delphi-sysutils-exception-message-20261124/proof.json'
HISTORICAL = D/'reference/native_ranges.json'
sys.path[:0] = [str(ROOT/'tools'),str(D/'toolchain/c3')]
from address_link import decode, image_bytes, prove_body, relocation_types, replay_link, sha
from graph_link import bounded_body
from project_manifest import encode
from recovery_carriers import EXCLUDED,compile_workspace
from recovery_scan_engine import declarations,line_tables,load_image,map_entries
from recovery_scan_inputs import IDR,INDEX,Intervals,names_and_bounds,read

def source_recipe(seed):
    initial = STOCK.read_bytes().replace(b'\r\n',b'\n')
    signature = b'function StrLFmt(Buffer: PChar; MaxBufLen: Cardinal; Format: PChar;\n  const Args: array of const): PChar;\nbegin'
    a=initial.index(signature)
    b=initial.index(b'function StrLFmt(',a+len(signature))
    section=initial[a:b]
    section=section.replace(b'begin\n', b'var\n  Local: record Value: PChar end;\nbegin\n',1)
    section=section.replace(b'Result := Buffer',b'Local.Value := Buffer')
    section=section.replace(b'Result := nil;',b'Local.Value := nil;\n  Result := Local.Value;')
    assert (PROJECT/SOURCE).read_bytes()==initial[:a]+section+initial[b:]
    assert (PROJECT/ENTRY).read_bytes()==(PROJECT/seed['source_directory']/seed['entry_point']).read_bytes().replace(b'\r\n',b'\n')
    options = {k:v for k,v in seed.items() if k not in EXCLUDED}
    options.update(source_directory=STEM,entry_point=Path(ENTRY).name,
                   unit_directories=[seed['source_directory'],*seed.get('unit_directories',[])],
                   sources=[*[r for r in seed['sources'] if Path(r['path']).name not in ('SysUtils.pas',Path(ENTRY).name)],
                            *[dict(path=path,sha256=sha((PROJECT/path).read_bytes())) for path in (SOURCE,ENTRY)]])
    return options, section

def positional_graph(start,body):
    instructions=decode(body,start)
    return [dict(offset=i.address-start,size=i.size,opcode=i.mnemonic,operands=i.op_str)
            for i in instructions]

def prove(compiled,mp,native,ledger,history,settings):
    content=mp.read_text(encoding='latin1')
    mapped=defaultdict(set)
    for row in map_entries(content,compiled):
        mapped[row['segment'],row['symbol'].casefold()].add(row['address'])
    starts=sorted({v for (seg,_),addresses in mapped.items() if seg==1 for v in addresses})
    ca,=mapped[1,'sysutils.strlfmt']
    code,cf=bounded_body(compiled,ca,starts[bisect_right(starts,ca)],profile='recovery')
    raw,nf=bounded_body(native,VA,VA+SIZE,profile='recovery')
    assert len(code)==len(raw)==SIZE and code[-3:]==raw[-3:]==b'\xc2\x08\x00'
    ownership=declarations.source_owner(declarations.source_index(PROJECT/SOURCE),
                                         line_tables(content,compiled)['sysutils'],
                                         'sysutils.strlfmt',ca,SIZE)
    assert ownership['parent'] is None
    names,upper,spans,_=names_and_bounds()
    assert names['sysutils.sub_0040ddac']=={VA} and upper[VA]==VA+SIZE
    assert not any(a<VA+SIZE and VA<b and p!=VA for a,b,p in spans)
    ci,ni={f.offset:f for f in cf},{f.offset:f for f in nf}
    bindings={}
    refs=[]
    for off,key in [(24,'sysutils.strlen'),(44,'sysutils.formatbuf')]:
        cp,np=ci[off].target,ni[off].target
        assert mapped[1,key]=={cp} and names[key]=={np}
        bindings[cp]=np
        refs.append(dict(kind='MAP_and_native_symbol',symbol=key,operand=off,compiled=cp,native=np))
    for path,va,offset,name in [
        (CALLER,0x46e9e8,79,'WinHelpViewer.TWinHelpViewer.DisplayTopic'),
        (MESSAGE,0x410b50,380,'SysUtils.ExceptionErrorMessage'),
    ]:
        row,=[r for r in read(path)['functions'] if r['va']==va]
        assert path.relative_to(ROOT).as_posix() in ledger[va]['proof_sources']
        assert ledger[va]['ranges']==[[va,va+row['size']]]
        assert sha(image_bytes(native,va,row['size']))==row['native_sha256']
        mark,=[p for p in row['patches'] if p['offset']==offset]
        assert mark['kind']=='relative_branch' and mark['native_target']==VA
        at=va+offset-1
        op=image_bytes(native,at,5)
        assert op[0]==0xe8 and at+5+int.from_bytes(op[1:],'little',signed=True)==VA
        refs.append(dict(kind='accepted_direct_caller',symbol=name,va=va,operand=offset,
                         proof=path.relative_to(ROOT).as_posix(),sha256=row['native_sha256']))
    assert raw[7:15]==bytes.fromhex('8bf18bfa8bd885db')
    assert raw[28:43]==bytes.fromhex('508b450c508b4508508bce8bc38bd7')
    assert raw[48:52]==bytes.fromhex('c6040300')
    refs.append(dict(kind='Delphi_PChar_result_and_open_array_ABI',
                     eax='Buffer',edx='MaxBufLen',ecx='Format',callee_stack_bytes=8))
    patches=prove_body(code,ca,compiled,raw,VA,native,bindings)
    link=dict(schema=1,compiled_va=ca,native_va=VA,size=SIZE,compiled_sha256=sha(code),native_sha256=sha(raw),
              patches=patches,instruction_sizes=[i.size for i in decode(code,ca)],compiled_finally_handlers=[])
    assert replay_link(code,ca,compiled,VA,link)==raw
    chunks=history['ranges'][str(VA)]['chunks']
    indexed=sum(r['end']-r['start'] for r in chunks)
    info=dict(link,va=VA,symbol='SysUtils.StrLFmt',status='full_pascal_exact',
              source=dict(ownership,path=SOURCE),native_graph=positional_graph(VA,raw),
              graph=positional_graph(ca,code),code=code.hex(),native=raw.hex(),
              native_chunks=chunks,indexed_bytes=indexed,outside_index_bytes=SIZE-indexed,operand_witnesses=refs)
    row=dict(unit='SysUtils',name='StrLFmt',map_symbol='SysUtils.StrLFmt',va=VA,
             size=SIZE,indexed_bytes=indexed,baseline_sha256=sha(raw),link_proof=link,
             file_offset=native.get_offset_from_rva(VA-native.OPTIONAL_HEADER.ImageBase),
             instructions=len(link['instruction_sizes']))
    return info,dict(settings,module=HERE.name,origin='recovered_pascal',functions=[row],
                     claim='SysUtils stock buffer-format wrapper with a typed result slot.')

def verify(install,preview):
    assert not sys.flags.optimize and not (install and preview)
    batch=read(HERE/'cases.json')['targets']
    assert batch==[dict(va=VA,size=SIZE,symbol='SysUtils.StrLFmt')]
    manifest_path=PROJECT/'project.json'
    manifest=read(manifest_path)
    installed=[l for l in manifest['pascal_layers'] if l.get('module')==HERE.name]
    assert bool(installed)==bool(not install and not preview)
    ledger=read(ROOT/'recovery/accepted.json')
    accepted={r['va']:r for r in ledger['functions']}
    own=(HERE/'proof.json').relative_to(ROOT).as_posix()
    used=[tuple(p) for r in accepted.values() if not installed or own not in r['proof_sources'] for p in r['ranges']]
    used.extend((r['va'],r['va']+r['size']) for l in [manifest['pascal'],*manifest['pascal_layers']]
                if l not in installed for r in l['functions'])
    assert not Intervals(used).overlaps(VA,VA+SIZE)
    seed, = [l for l in manifest['pascal_layers'] if l.get('module')==SEED]
    settings,_=source_recipe(seed)
    native=load_image()
    assert sha(native.__data__)==manifest['original_sha256']
    history=read(HISTORICAL)
    with TemporaryDirectory(prefix='sl-proof-',dir=ROOT/'.local') as tmp:
        compiled,mp=compile_workspace(Path(tmp)/'carrier',settings)
        body,layer=prove(compiled,mp,native,accepted,history,settings)
    report=dict(module=HERE.name,functions=[body],accepted_count=1,full_native_bytes=SIZE,indexed_bytes=body['indexed_bytes'],
                outside_index_bytes=body['outside_index_bytes'],pins=dict(binary_sha256=sha(native.__data__),index_sha256=sha(HISTORICAL.read_bytes())),
                runtime_tested=False,source_edit_tested=False)
    files={Path(__file__),HERE/'cases.json',STOCK,CALLER,MESSAGE,INDEX,IDR,HISTORICAL,
           ROOT/'tools/recovery_carriers.py',ROOT/'tools/recovery_scan_imports.py',ROOT/'tools/recovery_scan_inputs.py',
           D/'toolchain/c3/graph_link.py',D/'toolchain/c3/address_link.py',EXP/'save-replay-38/carrier_compile.py'}
    files.update(PROJECT/r['path'] for r in settings['sources'])
    pins={p.relative_to(ROOT).as_posix():sha(p.read_bytes()) for p in sorted(files)}
    out=HERE/'proof.json'
    input_path=HERE/'inputs-sha256.json'
    if install:
        assert not out.exists()
        manifest['pascal_layers'].append(layer)
        manifest_path.write_bytes(encode(manifest))
        out.write_bytes(encode(report))
        input_path.write_bytes(encode(pins))
    elif not preview:
        assert installed==[layer] and report==read(out) and pins==read(input_path)
    print('73 unique Pascal bytes: SysUtils.StrLFmt, typed buffer result and open-array ABI.',flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--install',action='store_true')
    p.add_argument('--prove-only',action='store_true')
    args=p.parse_args()
    verify(args.install,args.prove_only)
