"""Prove the complete Delphi SysUtils thread-counter Open method."""
import argparse
from bisect import bisect_right
from collections import defaultdict
from pathlib import Path
import re
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
EXP = HERE.parent
ROOT = HERE.parents[2]
D = ROOT/'decomp'
PROJECT = D/'recovered'
STOCK = D/'reference/delphi7/Source/Rtl/Sys/SysUtils.pas'
STEM = 'pascal-sysutils-thread-counter-open'
SOURCE = STEM+'/SysUtils.pas'
ENTRY = STEM+'/RTLProbe123.dpr'
VA = 0x41274C
SIZE = 146
SEED = 'fast-rtl-123'
CALLER = EXP/'sysutils-sync-file-and-format-20261120/proof.json'
HISTORICAL = D/'reference/native_ranges.json'
sys.path[:0] = [str(ROOT/'tools'),str(D/'toolchain/c3')]
from address_link import decode, image_bytes, prove_body, relocation_types, replay_link, sha
from graph_link import bounded_body
from project_manifest import encode
from recovery_carriers import EXCLUDED,compile_workspace
from recovery_scan_engine import declarations,line_tables,load_image,map_entries
from recovery_scan_imports import CHECKER,checker
from recovery_scan_inputs import IDR,INDEX,Intervals,names_and_bounds,read

def source_recipe(seed):
    stock = STOCK.read_text(encoding='latin1')
    a = stock.index('procedure TThreadLocalCounter.Open(')
    b = stock.index('procedure TThreadLocalCounter.Close(',a)
    text = stock[a:b].replace('P: PThreadInfo;',
        'Slot: record case Boolean of False: (Current: PThreadInfo); True: (Bits: Cardinal) end;')
    first=text.index('begin\n')
    body,epilogue=text[first+6:].rsplit('end;',1)
    body=re.sub(r'\bP\b','Current',body)
    body=body.replace('(Current <> nil)','(Bits <> 0)')
    body=body.replace('Current := Current.Next;','Bits := Cardinal(Current.Next);')
    scope='  with Slot do\n  begin\n'+''.join('  '+line+'\n' if line else '\n' for line in body.splitlines())+'  end;\nend;'
    initial=stock.encode('latin1')
    section=(text[:first+6]+scope+epilogue).encode('latin1')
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

def dependency(pe,start,size,digest,edges):
    code,fields=bounded_body(pe,start,start+size,profile='recovery')
    masked=bytearray(code)
    assert len(code)==size and len(edges)==len(fields)
    for f,(off,width,target) in zip(fields,edges,strict=True):
        assert (f.offset,f.width,f.target)==(off,width,target)
        masked[off:off+width]=bytes(width)
    assert sha(masked)==digest
    return dict(va=start,size=size,sha256=sha(code),closed_graph=[list(x) for x in edges])


def prove(compiled,mp,native,ledger,history,settings):
    content=mp.read_text(encoding='latin1')
    mapped=defaultdict(set)
    for row in map_entries(content,compiled):
        mapped[row['segment'],row['symbol'].casefold()].add(row['address'])
    starts=sorted({v for (seg,_),values in mapped.items() if seg==1 for v in values})
    ca, = mapped[1,'sysutils.tthreadlocalcounter.open']
    code,cf=bounded_body(compiled,ca,starts[bisect_right(starts,ca)],profile='recovery')
    raw,nf=bounded_body(native,VA,VA+SIZE,profile='recovery')
    assert len(code)==len(raw)==SIZE and code[-1:]==raw[-1:]==b'\xc3'
    ownership=declarations.source_owner(declarations.source_index(PROJECT/SOURCE),
                                         line_tables(content,compiled)['sysutils'],
                                         'sysutils.tthreadlocalcounter.open',ca,SIZE)
    assert ownership['parent'] is None
    names,upper,spans,_=names_and_bounds()
    assert names['sysutils.tthreadlocalcounter.open']=={VA} and upper[VA]==VA+SIZE
    assert not any(a<VA+SIZE and VA<b and p!=VA for a,b,p in spans)
    ci,ni={f.offset:f for f in cf},{f.offset:f for f in nf}
    bindings={}
    references=[]
    for off,key in {19:'sysutils.tthreadlocalcounter.hashindex',87:'sysutils.allocmem'}.items():
        cp,np=ci[off].target,ni[off].target
        assert mapped[1,key]=={cp} and names[key]=={np}
        bindings[cp]=np
        references.append(dict(kind='MAP_and_native_symbol',symbol=key,compiled=cp,native=np,offset=off))
    c_get,n_get=ci[26].target,ni[26].target
    assert mapped[1,'windows.getcurrentthreadid']=={c_get}
    assert names['windows.kernel32.getcurrentthreadid']=={n_get}
    api=b'kernel32.dll',b'GetCurrentThreadId'
    assert checker.import_thunks(compiled)(c_get)==checker.import_thunks(native)(n_get)==api
    bindings[c_get]=n_get
    references.append(dict(kind='GetCurrentThreadId_PE_IAT',compiled=c_get,native=n_get,offset=26))

    c_exchange,n_exchange=ci[124].target,ni[124].target
    assert mapped[1,'sysutils.interlockedexchange']=={c_exchange}
    assert names['sysutils.sub_004126b8']=={n_exchange}
    ca_body,ca_fields=bounded_body(compiled,c_exchange,c_exchange+5,profile='recovery')
    na_body,na_fields=bounded_body(native,n_exchange,n_exchange+5,profile='recovery')
    assert not ca_fields and not na_fields and ca_body==na_body==bytes.fromhex('871089d0c3')
    bindings[c_exchange]=n_exchange
    references.append(dict(kind='retained_atomic_exchange_ABI',compiled=c_exchange,native=n_exchange,
                           offset=124,sha256=sha(na_body)))

    cp,np=ci[70].target,ni[70].target
    assert mapped[1,'sysutils.tthreadlocalcounter.recycle']=={cp}
    assert names['sysutils.sub_004127f0']=={np} and upper[np]==np+84
    # Complete retained Recycle graphs implement the same allocation state
    # transition. The native copy addresses its current pointer through a slot.
    c_hash,n_hash=ci[19].target,ni[19].target
    source=dependency(compiled,cp,63,'75b4c4db74ee650b7fce93f7e0d20ec331d6e36a75e8b1051f09ec52a27b1998',
                      [(6,4,c_hash),(22,1,cp+59),(32,4,c_exchange),(42,1,cp+53),(44,4,c_get),
                       (52,1,cp+59),(58,1,cp+23)])
    retained=dependency(native,np,84,'7dc12e1ea93f2bfe1df89e22e92c567b3d9d5ce9e2e1d06e8bc4e93432c8b723',
                        [(10,4,n_hash),(29,1,np+78),(41,4,n_exchange),(54,1,np+67),(56,4,n_get),
                         (66,1,np+78),(77,1,np+30)])
    bindings[cp]=np
    references.append(dict(kind='paired_Recycle_instance_and_PThreadInfo_return_ABI',
                           compiled=source,native=retained,offset=70))

    caller,=[r for r in read(CALLER)['functions'] if r['va']==0x412ab0]
    caller_va=caller['va']
    assert CALLER.relative_to(ROOT).as_posix() in ledger[caller_va]['proof_sources']
    assert ledger[caller_va]['ranges']==[[caller_va,caller_va+caller['size']]]
    assert sha(image_bytes(native,caller_va,caller['size']))==caller['native_sha256']
    c_peer,=mapped[1,'sysutils.tmultireadexclusivewritesynchronizer.endread']
    accepted,=[p for p in caller['patches'] if p['offset']==10]
    assert accepted['native_target']==VA and accepted['kind']=='relative_branch'
    for pe,start,target in [(compiled,c_peer,ca),(native,caller_va,VA)]:
        at=start+accepted['offset']-1
        instruction=image_bytes(pe,at,5)
        assert instruction[0]==0xe8 and at+5+int.from_bytes(instruction[1:],'little',signed=True)==target
    references.append(dict(kind='accepted_EndRead_caller',caller=caller_va,caller_operand=10,
                           proof=CALLER.relative_to(ROOT).as_posix(),sha256=caller['native_sha256']))

    patches=prove_body(code,ca,compiled,raw,VA,native,bindings)
    link=dict(schema=1,compiled_va=ca,native_va=VA,size=SIZE,compiled_sha256=sha(code),native_sha256=sha(raw),
              patches=patches,instruction_sizes=[i.size for i in decode(code,ca)],compiled_finally_handlers=[])
    assert replay_link(code,ca,compiled,VA,link)==raw
    chunks=history['ranges'][str(VA)]['chunks']
    indexed=sum(r['end']-r['start'] for r in chunks)
    info=dict(link,va=VA,symbol='SysUtils.TThreadLocalCounter.Open',status='full_pascal_exact',
              source=dict(ownership,path=SOURCE),native_graph=positional_graph(VA,raw),
              graph=positional_graph(ca,code),code=code.hex(),native=raw.hex(),
              native_chunks=chunks,indexed_bytes=indexed,outside_index_bytes=SIZE-indexed,operand_witnesses=references)
    body=dict(unit='SysUtils',name='TThreadLocalCounter.Open',map_symbol='SysUtils.TThreadLocalCounter.Open',va=VA,
              size=SIZE,indexed_bytes=indexed,baseline_sha256=sha(raw),link_proof=link,
              file_offset=native.get_offset_from_rva(VA-native.OPTIONAL_HEADER.ImageBase),
              instructions=len(link['instruction_sizes']))
    return info,dict(settings,module=HERE.name,origin='recovered_pascal',functions=[body],
                     claim='SysUtils TThreadLocalCounter.Open with typed local pointer representation.')

def verify(install,preview):
    assert not sys.flags.optimize and not (install and preview)
    batch=read(HERE/'cases.json')['targets']
    assert batch==[dict(va=VA,size=SIZE,symbol='SysUtils.TThreadLocalCounter.Open')]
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
    files={Path(__file__),HERE/'cases.json',STOCK,CALLER,INDEX,IDR,HISTORICAL,
           ROOT/'tools/recovery_carriers.py',ROOT/'tools/recovery_scan_imports.py',ROOT/'tools/recovery_scan_inputs.py',
           CHECKER,D/'toolchain/c3/graph_link.py',D/'toolchain/c3/address_link.py',EXP/'save-replay-38/carrier_compile.py'}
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
    print('146 unique Pascal bytes: SysUtils thread counter allocation and strict linkage replay.',flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--install',action='store_true')
    p.add_argument('--prove-only',action='store_true')
    args=p.parse_args()
    verify(args.install,args.prove_only)
