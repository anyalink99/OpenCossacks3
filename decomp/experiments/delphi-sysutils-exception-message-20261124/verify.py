"""Prove the complete Delphi SysUtils exception formatter and its dependency boundaries."""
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
STEM = 'pascal-sysutils-exception-message'
SOURCE = STEM+'/SysUtils.pas'
ENTRY = STEM+'/RTLProbe123.dpr'
VA = 0x410B50
SIZE = 400
SEED = 'fast-rtl-123'
CALLER = EXP/'sysutils-bool-and-exception-display-20261120/proof.json'
FORMAT_CALLER = EXP/'vcl-help-memo-and-resource-cleanup-20261120/proof.json'
VMT_CALLER = EXP/'sysutils-exception-and-runtime-slots-20261120/proof.json'
SYSCONST = D/'reference/delphi7/Source/Rtl/Sys/SysConst.pas'
WIN = D/'reference/delphi7/Source/Rtl/Win/Windows.pas'
HISTORICAL = D/'reference/native_ranges.json'
sys.path[:0] = [str(ROOT/'tools'),str(D/'toolchain/c3')]
from address_link import decode, image_bytes, prove_body, relocation_types, replay_link, resource_string_identity, sha
from graph_link import bounded_body
from project_manifest import encode
from recovery_carriers import EXCLUDED,compile_workspace
from recovery_scan_engine import declarations,line_tables,load_image,map_entries
from recovery_scan_imports import CHECKER,checker
from recovery_scan_inputs import IDR,INDEX,Intervals,names_and_bounds,read

def expose_retained_helper(section):
    # Delphi emits a nested routine before its parent. Keep that order as two
    # sibling implementations, so the recovered source boundary is all Pascal.
    declaration, start = section.split(b'\n{$IFDEF MSWINDOWS}\n\n', 1)
    helper, body = start.split(b'\n\nvar\n', 1)
    assert helper.startswith(b'  function ConvertAddr(Address: Pointer): Pointer; assembler;')
    helper = b'\n'.join(line[2:] if line.startswith(b'  ') else line
                        for line in helper.splitlines())
    return (b'{$IFDEF MSWINDOWS}\n'+helper+b'\n{$ENDIF}\n\n'+declaration+
            b'\n{$IFDEF MSWINDOWS}\n\nvar\n'+body)


def import_order_fixture(pristine):
    return (pristine.replace(b'TypInfo, SysUtils;', b'TypInfo, SysUtils, Windows;')
            .replace(b'array[0..230]',b'array[0..231]')
            .replace(b'  Refs[230] := @SysUtils.SafeLoadLibrary;\n',
                     b'  Refs[230] := @SysUtils.SafeLoadLibrary;\n'
                     b'  Refs[231] := @Windows.GetModuleFileNameA;\n'))


def source_recipe(seed):
    initial = STOCK.read_bytes().replace(b'\r\n',b'\n')
    a = initial.index(b'function ExceptionErrorMessage(ExceptObject: TObject; ExceptAddr: Pointer;\n  Buffer: PChar; Size: Integer): Integer;\n{$IFDEF MSWINDOWS}')
    b = initial.index(b'{$ENDIF}\n{$IFDEF LINUX}',a)
    section = initial[a:b]
    replacements = [
        (b'  MsgPtr: PChar;\n  MsgEnd: PChar;',
         b'  Msg: record case Boolean of False: (EndValue, PtrValue: PChar); True: (EndBits,PtrBits: Cardinal) end;'),
        (b'  ConvertedAddress: Pointer;',
         b'  ConvertedAddress: record case Boolean of False: (Value: Pointer); True: (Bits: Integer) end;'),
        (b'ConvertedAddress := ConvertAddr',b'ConvertedAddress.Value := ConvertAddr'),
        (b'Integer(ConvertedAddress)',b'Integer(ConvertedAddress.Value)'),
        (b"MsgPtr := '';",b"Msg.PtrValue := '';"),
        (b"MsgEnd := '';",b"Msg.EndValue := '';"),
        (b'MsgPtr := PChar(Exception(ExceptObject).Message);',
         b'Msg.PtrBits := Cardinal(PChar(Exception(ExceptObject).Message));'),
        (b'StrLen(MsgPtr)',b'StrLen(Msg.PtrValue)'),
        (b"MsgPtr[MsgLen - 1] <> '.') then MsgEnd := '.';",
         b"Msg.PtrValue[MsgLen - 1] <> '.') then Msg.EndValue := '.';"),
        (b'ConvertedAddress, MsgPtr, MsgEnd]',b'ConvertedAddress.Value, Msg.PtrValue, Msg.EndValue]'),
    ]
    for old,new in replacements:
        assert section.count(old)==1
        section = section.replace(old,new)
    assert (PROJECT/SOURCE).read_bytes()==initial[:a]+expose_retained_helper(section)+initial[b:]
    pristine = (PROJECT/seed['source_directory']/seed['entry_point']).read_bytes().replace(b'\r\n',b'\n')
    assert (PROJECT/ENTRY).read_bytes()==import_order_fixture(pristine)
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

def verified_donor(path,va,ledger,native):
    row, = [r for r in read(path)['functions'] if r['va']==va]
    assert ledger[va]['ranges']==[[va,va+row['size']]]
    assert path.relative_to(ROOT).as_posix() in ledger[va]['proof_sources']
    assert sha(image_bytes(native,va,row['size']))==row['native_sha256']
    return row


def dependency(pe,start,size,digest,edges):
    data,fields=bounded_body(pe,start,start+size,profile='recovery')
    result=bytearray(data)
    assert len(data)==size and len(edges)==len(fields)
    for f,(at,width,target) in zip(fields,edges,strict=True):
        assert (f.offset,f.width,f.target)==(at,width,target)
        result[at:at+width]=bytes(width)
    assert sha(result)==digest
    return dict(va=start,size=size,sha256=sha(data),insn_sha256=digest,
                branches=[list(x) for x in edges])


def paired_abi(compiled,native,mapped,names,c_refs,n_refs,ledger):
    # AnsiStrRScan passes the same character to AnsiStrScan on both edges. The
    # retained body keeps current/result pointers in local stack slots.
    cp,np=c_refs[126].target,n_refs[126].target
    assert mapped[1,'sysutils.ansistrrscan']=={cp}
    assert names['sysutils.sub_00411d98']=={np}
    c_scan, = mapped[1,'sysutils.ansistrscan']
    n_scan, = names['sysutils.ansistrscan']
    source=dependency(compiled,cp,40,'31899e7cd94ad1149019b5675488312974465960210881aa07f73064874ff5bd',
                      [(7,4,c_scan),(16,1,cp+35),(20,1,cp+35),(27,4,c_scan),(34,1,cp+21)])
    target=dependency(native,np,71,'a4225e8d9343bed38558e6d4ed004e737a5f1b41bdd7005a46e07e121cd05512',
                      [(17,4,n_scan),(32,1,np+62),(37,1,np+62),(51,4,n_scan),(61,1,np+38)])
    yield cp,np,dict(kind='paired_PChar_Char_to_PChar_reverse_scan',compiled=source,native=target)

    # StrLFmt has a frozen caller with independent diagnosis of the native
    # function and its non-register result slot. Argument order stays exact.
    cp,np=c_refs[380].target,n_refs[380].target
    assert mapped[1,'sysutils.strlfmt']=={cp}
    caller=verified_donor(FORMAT_CALLER,0x46e9e8,ledger,native)
    call, = [x for x in caller['patches'] if x['offset']==79]
    assert call['native_target']==np and call['kind']=='relative_branch'
    c_fmt, = mapped[1,'sysutils.formatbuf']
    n_fmt, = names['sysutils.formatbuf']
    c_len, = mapped[1,'sysutils.strlen']
    n_len, = names['sysutils.strlen']
    source=dependency(compiled,cp,64,'4e9558a2dfde981689cc1f30abadbe9fdbad67063067e5c7acddc1e1b965ef50',
                      [(15,1,cp+55),(19,1,cp+55),(23,4,c_len),(43,4,c_fmt),(54,1,cp+57)])
    target=dependency(native,np,73,'f285fdfd046196eace69348861e978cabae9ba616a76e586c1c29b9b8bd98736',
                      [(16,1,np+57),(20,1,np+57),(24,4,n_len),(44,4,n_fmt),(56,1,np+62)])
    yield cp,np,dict(kind='paired_StrLFmt_register_and_open_array_ABI',compiled=source,native=target,
                     accepted_caller=caller['va'],accepted_operand=79)


def pointer(pe,va):
    return int.from_bytes(image_bytes(pe,va,4),'little')


def verify_anchors(compiled,native,mapped,starts,names,ledger,ca,cf,nf):
    def fields(pe,entry,upper):
        return {f.offset:f for f in bounded_body(pe,entry,upper,profile='recovery')[1]}

    entries=[
        (CALLER,0x410ce8,'sysutils.showexception',{16:None,141:86,152:256}),
        (VMT_CALLER,0x4114e0,'sysutils.initexceptions',{75:169}),
    ]
    for path,va,sym,offsets in entries:
        row=verified_donor(path,va,ledger,native)
        cp, = mapped[1,sym]
        peers=fields(compiled,cp,starts[bisect_right(starts,cp)])
        for source,own in offsets.items():
            p, = [r for r in row['patches'] if r['offset']==source]
            if own is None:
                assert peers[source].target==ca and p['native_target']==VA
                continue
            c,n=cf[own].target,nf[own].target
            assert peers[source].target==c and p['native_target']==n
            yield c,n,dict(kind='accepted_operand',caller=va,offset=source,operand=own,
                           proof=path.relative_to(ROOT).as_posix(),sha256=row['native_sha256'])


def prove(compiled,mp,native,ledger,history,settings):
    content=mp.read_text(encoding='latin1')
    mapped=defaultdict(set)
    for row in map_entries(content,compiled):
        mapped[row['segment'],row['symbol'].casefold()].add(row['address'])
    starts=sorted({v for (segment,_),addrs in mapped.items() if segment==1 for v in addrs})
    ca, = mapped[1,'sysutils.exceptionerrormessage']
    code,cf=bounded_body(compiled,ca,starts[bisect_right(starts,ca)],profile='recovery')
    raw,nf=bounded_body(native,VA,VA+SIZE,profile='recovery')
    assert len(code)==len(raw)==SIZE and code[-3:]==raw[-3:]==b'\xc2\x04\x00'
    ownership=declarations.source_owner(declarations.source_index(PROJECT/SOURCE),
                                         line_tables(content,compiled)['sysutils'],
                                         'sysutils.exceptionerrormessage',ca,SIZE)
    assert ownership['parent'] is None
    names,upper,spans,_=names_and_bounds()
    assert names['sysutils.exceptionerrormessage']=={VA} and upper[VA]==VA+SIZE
    assert not any(a<VA+SIZE and VA<b and p!=VA for a,b,p in spans)
    ci,ni={f.offset:f for f in cf},{f.offset:f for f in nf}
    mapping={}
    references=[]

    def bind(c,n,evidence):
        assert mapping.setdefault(c,n)==n
        references.append(dict(evidence,compiled_target=c,native_target=n))

    for triplet in verify_anchors(compiled,native,mapped,starts,names,ledger,ca,ci,ni):
        bind(*triplet)
    for triplet in paired_abi(compiled,native,mapped,names,ci,ni,ledger):
        bind(*triplet)

    expected_imports = {29:('virtualquery','kernel32','VirtualQuery'),
                        65:('getmodulefilename','kernel32','GetModuleFileNameA'),
                        92:('getmodulefilename','kernel32','GetModuleFileNameA'),
                        256:('loadstring','user32','LoadStringA')}
    cimport,nimport=checker.import_thunks(compiled),checker.import_thunks(native)
    for off,(alias,library,symbol) in expected_imports.items():
        cp,np=ci[off].target,ni[off].target
        assert mapped[1,'windows.'+alias]=={cp}
        peers=sorted(names[f'windows.{library}.{symbol.lower()}'])
        expected=((library+'.dll').encode(),symbol.encode())
        kind='named_PE_IAT'
        if symbol=='GetModuleFileNameA':
            declaration = ("function GetModuleFileName; external kernel32 name 'GetModuleFileNameA';\n"
                           "function GetModuleFileNameA; external kernel32 name 'GetModuleFileNameA';")
            assert declaration in WIN.read_text(encoding='latin1')
            explicit, = mapped[1,'windows.getmodulefilenamea']
            first,second=peers
            assert (cp+8,np,np+8)==(explicit,first,second)
            assert cimport(explicit)==nimport(second)==expected
            assert image_bytes(native,first,6)==image_bytes(native,second,6)
            kind='ordered_PE_IAT_alias_pair'
        else:
            assert peers==[np]
        assert cimport(cp)==nimport(np)==expected
        bind(cp,np,dict(kind=kind,library=library+'.dll',symbol=symbol,operand=off,native_thunks=peers))
    for off,sym in {145:'sysutils.strlcopy',174:'system.@isclass',186:'system.@lstrtopchar',
                    197:'sysutils.strlen',250:'system.findresourcehinstance',
                    269:'system.tobject.classname',387:'sysutils.strlen'}.items():
        cp,np=ci[off].target,ni[off].target
        assert mapped[1,sym]=={cp} and names[sym]=={np}
        bind(cp,np,dict(kind='MAP_and_native_symbol',symbol=sym,operand=off))

    cp,np=ci[99].target,ni[99].target
    assert mapped[1,'sysutils.convertaddr']=={cp} and names['sysutils.convertaddr']=={np}
    short,cf_nested=bounded_body(compiled,cp,ca,profile='recovery')
    long,nf_nested=bounded_body(native,np,upper[np],profile='recovery')
    assert len(short)==len(long)==10 and short==long
    assert len(cf_nested)==len(nf_nested)==1 and not (set(range(np,np+10)) & set(relocation_types(native)))
    assert cf_nested[0].target-cp==nf_nested[0].target-np==9
    bind(cp,np,dict(kind='unchanged_nested_assembler_dependency',symbol='ConvertAddr',sha256=sha(long)))

    for off,label,start,content in [(150,'empty_string',0,b'\0'),(158,'empty_string',0,b'\0'),
                                    (216,'period',4,b'.\0')]:
        cp,np=ci[off].target,ni[off].target
        assert cp==ca+SIZE+start and np==VA+SIZE+start
        assert image_bytes(compiled,cp,len(content))==image_bytes(native,np,len(content))==content
        bind(cp,np,dict(kind='procedure_local_immutable_PChar',literal=label,body_end_offset=start))
    assert mapped[2,'sysinit.hinstance']=={ci[86].target}
    assert ci[86].target==ci[245].target and ni[86].target==ni[245].target
    for pe,cell in [(compiled,ci[169].target),(native,ni[169].target)]:
        vmt=pointer(pe,cell)
        assert vmt-cell==76 and relocation_types(pe).get(cell)==3
        assert image_bytes(pe,pointer(pe,vmt-44),10)==b'\x09Exception'
        assert pointer(pe,vmt-40)==12

    text=SYSCONST.read_text(encoding='latin1')
    assert "SException = 'Exception %s in module %s at %p.' + sLineBreak + '%s%s' + sLineBreak;" in text
    expected='Exception %s in module %s at %p.\r\n%s%s\r\n'
    cp,np=ci[236].target,ni[236].target
    for pe,cell,hinstance in [(compiled,cp,ci[245].target),(native,np,ni[245].target)]:
        descriptor=pointer(pe,cell)
        assert relocation_types(pe).get(cell)==3
        assert resource_string_identity(pe,descriptor)==(hinstance,{0:expected})
    bind(cp,np,dict(kind='SysConst.SException_resource_pointer',text=expected))

    patches=prove_body(code,ca,compiled,raw,VA,native,mapping)
    link=dict(schema=1,compiled_va=ca,native_va=VA,size=SIZE,compiled_sha256=sha(code),native_sha256=sha(raw),
              patches=patches,instruction_sizes=[i.size for i in decode(code,ca)],compiled_finally_handlers=[])
    assert replay_link(code,ca,compiled,VA,link)==raw
    chunks=history['ranges'][str(VA)]['chunks']
    indexed=sum(r['end']-r['start'] for r in chunks)
    assert indexed==SIZE
    info=dict(link,va=VA,symbol='SysUtils.ExceptionErrorMessage',status='full_pascal_exact',
              source=dict(ownership,path=SOURCE),native_graph=positional_graph(VA,raw),
              graph=positional_graph(ca,code),code=code.hex(),native=raw.hex(),
              native_chunks=chunks,indexed_bytes=indexed,outside_index_bytes=0,operand_witnesses=references)
    body=dict(unit='SysUtils',name='ExceptionErrorMessage',map_symbol='SysUtils.ExceptionErrorMessage',va=VA,
              size=SIZE,indexed_bytes=indexed,baseline_sha256=sha(raw),link_proof=link,
              file_offset=native.get_offset_from_rva(VA-native.OPTIONAL_HEADER.ImageBase),
              instructions=len(link['instruction_sizes']))
    return info,dict(settings,module=HERE.name,origin='recovered_pascal',functions=[body],
                     claim='SysUtils Delphi 7 exception formatting and typed stack-local storage.')

def verify(install,preview):
    assert not sys.flags.optimize and not (install and preview)
    batch=read(HERE/'cases.json')['targets']
    assert batch==[dict(va=VA,size=SIZE,symbol='SysUtils.ExceptionErrorMessage')]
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
    files={Path(__file__),HERE/'cases.json',STOCK,SYSCONST,WIN,CALLER,FORMAT_CALLER,VMT_CALLER,INDEX,IDR,HISTORICAL,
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
    print('400 unique source bytes: full Pascal exception formatter, strict ABI, CFG, relocation and byte replay.',flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--install',action='store_true')
    p.add_argument('--prove-only',action='store_true')
    args=p.parse_args()
    verify(args.install,args.prove_only)
