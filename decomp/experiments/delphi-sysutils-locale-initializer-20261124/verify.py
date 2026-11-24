"""Prove the full Delphi SysUtils locale initializer with an addressable Pascal pointer."""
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
STEM = 'pascal-sysutils-locale-initializer'
SOURCE = STEM+'/SysUtils.pas'
ENTRY = STEM+'/RTLProbe123.dpr'
VA = 0x411F14
SIZE = 344
SEED = 'fast-rtl-123'
STATE = EXP/'delphi-sysutils-pe-initial-state-20261124/proof.json'
CALLER = EXP/'sysutils-locale-settings-20261120/proof.json'
ORIGIN = EXP/'fast-vcl-117/proof.json'
HISTORICAL = D/'reference/native_ranges.json'
sys.path[:0] = [str(ROOT/'tools'),str(D/'toolchain/c3')]
from address_link import decode, image_bytes, prove_body, relocation_types, replay_link, sha
from graph_link import bounded_body
from project_manifest import encode
from recovery_carriers import EXCLUDED,compile_workspace
from recovery_scan_engine import declarations,line_tables,load_image,map_entries
from recovery_scan_imports import CHECKER,UniqueThunks,checker,witness
from recovery_scan_inputs import IDR,INDEX,Intervals,names_and_bounds,read

DONORS = {
    'sysutils.initleadbytes': (EXP/'fast-rtl-123/proof.json',0x411e9c),
    'sysutils.iswesterngroup': (EXP/'sysutils-locale-settings-20261120/proof.json',0x411efc),
}


def source_recipe(seed):
    initial = STOCK.read_bytes().replace(b'\r\n',b'\n')
    text = b'PCharA: PChar;'
    a = initial.index(b'procedure InitSysLocale;\n{$IFDEF MSWINDOWS}')
    b = initial.index(b'{$ENDIF}\n{$IFDEF LINUX}',a)
    section = initial[a:b]
    replacements = [
        (text,b'PCharA: record case Boolean of False: (Ptr: PChar); True: (Other: Cardinal) end;'),
        (b'PCharA := @BufferA',b'PCharA.Other := Cardinal(@BufferA)'),
        (b'CT_CTYPE2, PCharA,',b'CT_CTYPE2, PCharA.Ptr,'),
    ]
    for old,new in replacements:
        assert section.count(old)==1
        section = section.replace(old,new)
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
    mapped=defaultdict(set)
    content=mp.read_text(encoding='latin1')
    entries=map_entries(content,compiled)
    for r in entries:
        mapped[r['segment'],r['symbol'].casefold()].add(r['address'])
    ca, = mapped[1,'sysutils.initsyslocale']
    begins=sorted({r['address'] for r in entries if r['segment']==1})
    compiled_upper = begins[bisect_right(begins,ca)]
    code, cf = bounded_body(compiled,ca,compiled_upper,profile='recovery')
    raw, nf = bounded_body(native,VA,VA+SIZE,profile='recovery')
    assert len(code)==len(raw)==SIZE
    parsed=declarations.source_index(PROJECT/SOURCE)
    lines=line_tables(content,compiled)['sysutils']
    ownership=declarations.source_owner(parsed,lines,'sysutils.initsyslocale',ca,SIZE)
    assert ownership['parent'] is None
    references=[]
    bindings={}
    names, upper, spans, _ = names_and_bounds()
    assert names['sysutils.initsyslocale']=={VA} and upper[VA]==VA+SIZE
    assert not any(a<VA+SIZE and VA<b and p!=VA for a,b,p in spans)
    for name,(report,expected) in DONORS.items():
        donor, = [r for r in read(report)['functions'] if r['va']==expected]
        assert ledger[expected]['ranges']==[[expected,expected+donor['size']]]
        assert report.relative_to(ROOT).as_posix() in ledger[expected]['proof_sources']
        assert sha(image_bytes(native,expected,donor['size']))==donor['native_sha256']
        assert names[name]=={expected}
        rebuild, = mapped[1,name]
        bindings[rebuild]=expected
        references.append(dict(symbol=name,compiled=rebuild,native=expected,
                               proof=report.relative_to(ROOT).as_posix(),sha256=donor['native_sha256']))
    set_eq, = mapped[1,'system.@seteq']
    set_original, = names['system.@seteq']
    assert set_original==0x403f68
    bindings[set_eq]=set_original
    state={r['symbol']:r for r in read(STATE)['tables']}
    for label, symbol, size in [('Win32Platform','Win32VersionInitialState',20),('LeadBytes','LeadBytes',32)]:
        cell, = mapped[2,'sysutils.'+label.lower()]
        row=state['SysUtils.'+symbol]
        expected=row['va']
        assert row['size']==size and image_bytes(compiled,cell,size)==image_bytes(native,expected,size)==bytes(size)
        bindings[cell]=expected
        references.append(dict(kind='verified_initial_storage',symbol=label,compiled=cell,native=expected,size=size))
    location, = [r for r in read(ORIGIN)['native_boundaries'] if r.get('kind')=='retained_native_initialized_TSysLocale']
    cb, = mapped[2,'sysutils.syslocale']
    nb=location['native_va']
    assert nb==0x8ff964 and location['size']==14
    assert location['native_initializer']==VA and location['native_initializer_sha256']==sha(raw)
    assert location['field_offsets']==dict(DefaultLCID=0,PriLangID=4,SubLangID=8,FarEast=12,MiddleEast=13)
    for pe,a in [(compiled,cb),(native,nb)]:
        section=pe.get_section_by_rva(a-pe.OPTIONAL_HEADER.ImageBase)
        assert section.Characteristics&0x80000000
        assert a-pe.OPTIONAL_HEADER.ImageBase+14<=section.VirtualAddress+section.Misc_VirtualSize
    scoped=[dict(rebuilt=cb,native=nb,size=14)]
    references.append(dict(kind='packed_SysLocale',fields=location['field_offsets'],**scoped[0]))

    ci,ni={f.offset:f for f in cf},{f.offset:f for f in nf}
    empty_compiled,empty_native=ca+SIZE,VA+SIZE
    for image,at,fs,empty in [(compiled,ca,ci,empty_compiled),(native,VA,ni,empty_native)]:
        assert fs[89].target==fs[159].target==empty
        assert image_bytes(image,empty,32)==bytes(32)
        assert not any(empty<=v<empty+32 for v in relocation_types(image))
        assert image_bytes(image,at+98,7)==bytes.fromhex('b908000000f3a5')
    scoped.append(dict(rebuilt=empty_compiled,native=empty_native,size=32))
    references.append(dict(kind='procedure_local_empty_Char_set',copied_dwords=8,**scoped[1]))

    expected_imports={43:('kernel32.dll','GetThreadLocale'),251:('kernel32.dll','GetStringTypeExA'),
                      294:('user32.dll','GetSystemMetrics'),311:('user32.dll','GetSystemMetrics')}
    c_import,n_import=UniqueThunks(compiled),UniqueThunks(native)
    for offset,(dll,api) in expected_imports.items():
        left,right=ci[offset],ni[offset]
        evidence=witness(c_import,n_import,left.target,right.target,left.kind)
        if offset==43:
            # Native GetThreadLocale has several thunks. Use the exact call in
            # the already accepted ConvertYearString from this source carrier.
            path=EXP/'fast-rtl-123/proof.json'
            peer_va=0x40f330
            peer, = [r for r in read(path)['functions'] if r['va']==peer_va]
            assert path.relative_to(ROOT).as_posix() in ledger[peer_va]['proof_sources']
            assert ledger[peer_va]['ranges']==[[peer_va,peer_va+peer['size']]]
            cpeer, = mapped[1,'sysutils.convertyearstring']
            assert sha(image_bytes(native,peer_va,peer['size']))==peer['native_sha256']
            assert sha(image_bytes(compiled,cpeer,peer['size']))==peer['compiled_sha256']
            edge, = [p for p in peer['patches'] if p['offset']==135]
            assert (edge['compiled_target'],edge['native_target'])==(left.target,right.target)
            assert all(checker.import_thunks(pe)(target)==(dll.encode(),api.encode())
                       for pe,target in [(compiled,left.target),(native,right.target)])
            evidence=dict(kind='accepted_caller_import_thunk',library=dll,symbol=api,
                          compiled=left.target,native=right.target,caller=peer_va,caller_operand=135)
        assert evidence and (evidence['library'],evidence['symbol'])==(dll,api)
        assert bindings.setdefault(left.target,right.target)==right.target
        references.append(dict(evidence,operand=offset))
    caller, = [r for r in read(CALLER)['functions'] if r['va']==0x41208c]
    assert CALLER.relative_to(ROOT).as_posix() in ledger[caller['va']]['proof_sources']
    assert sha(image_bytes(native,caller['va'],caller['size']))==caller['native_sha256']
    callsite, = [p for p in caller['patches'] if p['native_target']==VA]
    assert callsite['kind']=='relative_branch'
    get_format, = mapped[1,'sysutils.getformatsettings']
    for pe,entry,target in [(compiled,get_format,ca),(native,caller['va'],VA)]:
        ip=entry+callsite['offset']-1
        code_at=image_bytes(pe,ip,5)
        assert code_at[0]==0xe8
        assert ip+5+int.from_bytes(code_at[1:],'little',signed=True)==target
    references.append(dict(kind='accepted_locale_caller',va=caller['va'],source=CALLER.relative_to(ROOT).as_posix(),
                           operand=callsite['offset'],native_sha256=caller['native_sha256']))
    patches=prove_body(code,ca,compiled,raw,VA,native,bindings,spans=scoped)
    link=dict(schema=1,compiled_va=ca,native_va=VA,size=SIZE,compiled_sha256=sha(code),native_sha256=sha(raw),
              patches=patches,instruction_sizes=[i.size for i in decode(code,ca)],compiled_finally_handlers=[])
    assert replay_link(code,ca,compiled,VA,link)==raw
    chunks=history['ranges'][str(VA)]['chunks']
    indexed=sum(r['end']-r['start'] for r in chunks)
    assert indexed==SIZE
    info=dict(link,va=VA,symbol='SysUtils.InitSysLocale',status='full_pascal_exact',
              source=dict(ownership,path=SOURCE),native_graph=positional_graph(VA,raw),
              graph=positional_graph(ca,code),code=code.hex(),native=raw.hex(),
              native_chunks=chunks,indexed_bytes=indexed,outside_index_bytes=0,operand_witnesses=references)
    body=dict(unit='SysUtils',name='InitSysLocale',map_symbol='SysUtils.InitSysLocale',va=VA,
              size=SIZE,indexed_bytes=indexed,baseline_sha256=sha(raw),link_proof=link,
              file_offset=native.get_offset_from_rva(VA-native.OPTIONAL_HEADER.ImageBase),
              instructions=len(link['instruction_sizes']))
    return info,dict(settings,module=HERE.name,origin='recovered_pascal',functions=[body],
                     claim='SysUtils locale initialization with typed local pointer storage.')


def verify(install,preview):
    assert not sys.flags.optimize and not (install and preview)
    batch=read(HERE/'cases.json')['targets']
    assert batch==[dict(va=VA,size=SIZE,symbol='SysUtils.InitSysLocale')]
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
    report=dict(module=HERE.name,functions=[body],accepted_count=1,full_native_bytes=SIZE,indexed_bytes=SIZE,
                outside_index_bytes=0,pins=dict(binary_sha256=sha(native.__data__),index_sha256=sha(HISTORICAL.read_bytes())),
                runtime_tested=False,source_edit_tested=False)
    files={Path(__file__),HERE/'cases.json',STOCK,STATE,CALLER,ORIGIN,INDEX,IDR,HISTORICAL,
           ROOT/'tools/recovery_carriers.py',ROOT/'tools/recovery_scan_imports.py',ROOT/'tools/recovery_scan_inputs.py',
           CHECKER,D/'toolchain/c3/graph_link.py',D/'toolchain/c3/address_link.py',EXP/'save-replay-38/carrier_compile.py'}
    files.update(p for p,_ in DONORS.values())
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
    print('344 unique source bytes: full locale initialization, named imports, memory copy and strict replay.',flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--install',action='store_true')
    p.add_argument('--prove-only',action='store_true')
    args=p.parse_args()
    verify(args.install,args.prove_only)
