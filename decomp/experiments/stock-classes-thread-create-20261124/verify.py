"""Recover the stock Classes TThread constructor through its complete error cleanup."""
import argparse
from bisect import bisect_right
from collections import defaultdict
from pathlib import Path
import re
import sys
from tempfile import TemporaryDirectory

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
EXP=HERE.parent
D=ROOT/'decomp'
REC=D/'recovered'
STOCK=D/'reference/delphi7/Source/Rtl/Common/Classes.pas'
RTLCONSTS=D/'reference/delphi7/Source/Rtl/Common/RTLConsts.pas'
HINSTANCE=EXP/'sysutils-bool-and-exception-display-20261120/proof.json'
SEED='rtl-core-20261116'
HISTORY=D/'reference/native_ranges.json'
VA=0x42DE98
SIZE=208
NAME='Classes.TThread.Create'
sys.path[:0]=[str(ROOT/'tools'),str(D/'toolchain/c3')]
from address_link import decode, image_bytes, prove_body, resource_string_identity
from address_link import relocation_types, replay_link, sha
from d7_frames_bounds import bounded
from project_manifest import encode
from recovery_carriers import EXCLUDED, compile_workspace
from recovery_scan_engine import declarations,line_tables,load_image,map_entries
from recovery_scan_imports import CHECKER,checker
from recovery_scan_inputs import IDR, INDEX, Intervals, names_and_bounds, read


def graph(instructions,start):
    return [dict(offset=i.address-start,size=i.size,mnemonic=i.mnemonic,operands=i.op_str) for i in instructions]

def pointer(pe,addr):
    return int.from_bytes(image_bytes(pe,addr,4),'little')


def prove(compiled,mp,native,ledger,cfg,source):
    text=mp.read_text(encoding='latin1')
    entries=map_entries(text,compiled)
    mapped=defaultdict(set)
    for r in entries:
        mapped[r['segment'],r['symbol'].casefold()].add(r['address'])
    starts=sorted({p for (seg,_),xs in mapped.items() if seg==1 for p in xs})
    ca,=mapped[1,NAME.lower()]
    names,upper,spans,_=names_and_bounds()
    assert names[NAME.lower()]=={VA} and upper[VA]==VA+170
    assert names['classes.tthread.destroy']=={VA+SIZE}
    assert starts[bisect_right(starts,ca)]==ca+SIZE
    assert not any(a<VA+SIZE and VA<b and x!=VA for a,b,x in spans)
    c_fin,=mapped[1,'system.@handlefinally']
    n_fin,=names['system.@handlefinally']
    code,cf,cframes=bounded(compiled,ca,ca+SIZE,(c_fin,))
    raw,nf,nframes=bounded(native,VA,VA+SIZE,(n_fin,))
    assert len(code)==len(raw)==SIZE
    assert cframes['constructor_pops']==nframes['constructor_pops']==[190]
    for profile,handler in [(cframes,c_fin),(nframes,n_fin)]:
        assert profile['frames']==[dict(registration=32,register='eax',handler=170,
                                        runtime=handler,unlink=148,cleanup=161,continuation=177)]
    assert raw[:20].count(b'\x84\xd2')==code[:20].count(b'\x84\xd2')==1
    assert raw[-1:]==code[-1:]==b'\xc3'
    decl=declarations.source_owner(declarations.source_index(REC/source),
                                   line_tables(text,compiled)['classes'],NAME.lower(),ca,SIZE)
    assert decl['parent'] is None
    cls=STOCK.read_text(encoding='latin1')
    bo=cls.split('constructor TThread.Create(CreateSuspended: Boolean);',1)[1]
    bo=bo.split('destructor TThread.Destroy;',1)[0]
    assert 'BeginThread(nil, 0, @ThreadProc, Pointer(Self), CREATE_SUSPENDED, FThreadID)' in bo
    assert 'raise EThread.CreateResFmt(@SThreadCreateError, [SysErrorMessage(GetLastError)])' in bo
    assert re.search(r'\bEThread\s*=\s*class\(Exception\)',cls)
    c_fields,n_fields={f.offset:f for f in cf},{f.offset:f for f in nf}
    bindings={}
    witnesses=[]
    def bind(off,description,c,n):
        assert (c_fields[off].target,n_fields[off].target)==(c,n)
        assert bindings.setdefault(c,n)==n
        witnesses.append(dict(description,operand=off,compiled=c,native=n))

    identities={
        21:'system.@classcreate',51:'system.tobject.create',56:'classes.addthread',
        74:'classes.threadproc',83:'system.beginthread',105:'sysutils.syserrormessage',
        139:'sysutils.exception.createresfmt',144:'system.@raiseexcept',165:'system.@lstrclr',
        171:'system.@handlefinally',186:'system.@afterconstruction',
    }
    for off,symbol in identities.items():
        c,=mapped[1,symbol]
        n,=names[symbol]
        bind(off,dict(kind='MAP_and_native_symbol',symbol=symbol),c,n)
    c_api,=mapped[1,'windows.getlasterror']
    n_api,=names['windows.kernel32.getlasterror']
    assert checker.import_thunks(compiled)(c_api)==checker.import_thunks(native)(n_api)==(
        b'kernel32.dll',b'GetLastError')
    bind(97,dict(kind='named_PE_IAT',library='kernel32.dll',symbol='GetLastError'),c_api,n_api)

    old,=[r for r in read(HINSTANCE)['functions'] if r['va']==0x410ce8]
    old_va=old['va']
    assert HINSTANCE.relative_to(ROOT).as_posix() in ledger[old_va]['proof_sources']
    assert ledger[old_va]['ranges']==[[old_va,old_va+old['size']]]
    assert sha(image_bytes(native,old_va,old['size']))==old['native_sha256']
    n_inst,=[p['native_target'] for p in old['patches'] if p['offset']==141]
    c_inst,=mapped[2,'sysinit.hinstance']
    res=RTLCONSTS.read_text(encoding='latin1')
    literal,=re.findall(r"\bSThreadCreateError\s*=\s*'([^']+)';",res)
    cr,nr=c_fields[127].target,n_fields[127].target
    cc,nc=c_fields[134].target,n_fields[134].target
    for pe,slot,cls_slot,instance in [(compiled,cr,cc,c_inst),(native,nr,nc,n_inst)]:
        rels=relocation_types(pe)
        assert rels.get(slot)==rels.get(cls_slot)==3
        assert resource_string_identity(pe,pointer(pe,slot))==(instance,{0:literal})
        vmt=pointer(pe,cls_slot)
        assert vmt==cls_slot+76 and rels.get(vmt-44)==3
        assert image_bytes(pe,pointer(pe,vmt-44),8)==b'\x07EThread'
        assert pointer(pe,vmt-40)==12
    bind(127,dict(kind='RTLConsts.SThreadCreateError',text=literal),cr,nr)
    bind(134,dict(kind='relocated_EThread_class_self_pointer',instance_size=12),cc,nc)

    patches=prove_body(code,ca,compiled,raw,VA,native,bindings,finally_handlers=(n_fin,))
    c_ins,n_ins=decode(code,ca),decode(raw,VA)
    link=dict(schema=1,compiled_va=ca,native_va=VA,size=SIZE,compiled_sha256=sha(code),native_sha256=sha(raw),
              patches=patches,instruction_sizes=[i.size for i in c_ins],compiled_finally_handlers=[c_fin])
    assert replay_link(code,ca,compiled,VA,link)==raw
    chunks=read(HISTORY)['ranges'][str(VA)]['chunks']
    indexed=sum(r['end']-r['start'] for r in chunks)
    assert indexed==170
    info=dict(link,va=VA,symbol=NAME,status='full_pascal_exact',native_chunks=chunks,
              indexed_bytes=indexed,outside_index_bytes=SIZE-indexed,source=dict(decl,path=source),
              compiled_graph=graph(c_ins,ca),native_graph=graph(n_ins,VA),
              compiled_frame=cframes,native_frame=nframes,operand_witnesses=witnesses,
              code=code.hex(),native=raw.hex())
    row=dict(unit='Classes',name='TThread.Create',map_symbol=NAME,va=VA,size=SIZE,
             baseline_sha256=sha(raw),link_proof=link,file_offset=native.get_offset_from_rva(VA-native.OPTIONAL_HEADER.ImageBase),
             indexed_bytes=indexed,instructions=len(c_ins))
    return info,dict(cfg,module=HERE.name,origin='recovered_pascal',functions=[row],
                     claim='Stock TThread Pascal constructor with class frame and error cleanup tail.')

def verify(install,preview):
    assert not sys.flags.optimize and not (install and preview)
    targets=read(HERE/'cases.json')['targets']
    assert targets==[dict(symbol=NAME,va=VA,size=SIZE)]
    manifest_path=REC/'project.json'
    manifest=read(manifest_path)
    own=[r for r in manifest['pascal_layers'] if r.get('module')==HERE.name]
    assert bool(own)==bool(not install and not preview)
    ledger=read(ROOT/'recovery/accepted.json')
    report=HERE/'proof.json'
    source_report=report.relative_to(ROOT).as_posix()
    occupied=[tuple(span) for r in ledger['functions'] if not own or source_report not in r['proof_sources'] for span in r['ranges']]
    occupied.extend((r['va'],r['va']+r['size']) for l in [manifest['pascal'],*manifest['pascal_layers']]
                    if l not in own for r in l['functions'])
    assert not Intervals(occupied).overlaps(VA,VA+SIZE)
    seed,=[l for l in manifest['pascal_layers'] if l.get('module')==SEED]
    cfg={k:v for k,v in seed.items() if k not in EXCLUDED}
    src,=[r['path'] for r in cfg['sources'] if Path(r['path']).name=='Classes.pas']
    assert (REC/src).read_bytes()==STOCK.read_bytes()
    native=load_image()
    assert sha(native.__data__)==manifest['original_sha256']
    with TemporaryDirectory(prefix='tthread-proof-',dir=ROOT/'.local') as folder:
        compiled,mp=compile_workspace(Path(folder)/'carrier',cfg)
        body,layer=prove(compiled,mp,native,{r['va']:r for r in ledger['functions']},cfg,src)
    pins={Path(__file__),HERE/'cases.json',STOCK,RTLCONSTS,HINSTANCE,CHECKER,IDR,INDEX,HISTORY,
          ROOT/'tools/recovery_carriers.py',D/'toolchain/c3/address_link.py',D/'toolchain/c3/d7_frames_bounds.py'}
    pins.update(REC/r['path'] for r in cfg['sources'])
    pin_bytes=encode({p.relative_to(ROOT).as_posix():sha(p.read_bytes()) for p in sorted(pins)})
    pin_path=HERE/'inputs-sha256.json'
    data=encode(dict(module=HERE.name,functions=[body],accepted_count=1,full_native_bytes=SIZE,
                     indexed_bytes=body['indexed_bytes'],outside_index_bytes=body['outside_index_bytes'],
                     runtime_tested=False,source_edit_tested=False,
                     pins=dict(binary_sha256=sha(native.__data__),index_sha256=sha(HISTORY.read_bytes()))))
    if install:
        assert not report.exists()
        manifest['pascal_layers'].append(layer)
        manifest_path.write_bytes(encode(manifest))
        report.write_bytes(data)
        pin_path.write_bytes(pin_bytes)
    elif not preview:
        assert own==[layer] and report.read_bytes()==data and pin_path.read_bytes()==pin_bytes
    print('208 unique Pascal bytes in TThread.Create, including the complete error cleanup and return.',flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--prove-only',action='store_true')
    opt=parser.parse_args()
    verify(opt.install,opt.prove_only)
