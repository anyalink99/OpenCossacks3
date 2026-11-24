"""Recover the stock THintWindow ActivateHint, including all finally paths."""
import argparse
from bisect import bisect_right
from collections import defaultdict
from pathlib import Path
import re
import struct
import sys
from tempfile import TemporaryDirectory

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
EXP=HERE.parent
D=ROOT/'decomp'
REC=D/'recovered'
STOCK=D/'reference/delphi7/Source/Vcl/Controls.pas'
FORMS=D/'reference/delphi7/Source/Vcl/Forms.pas'
PAINT=EXP/'official-vcl-116/proof.json'
INIT=EXP/'vcl-unicor-controls-init-20261120/proof.json'
MOUSE=EXP/'controls-paired-20261119/proof.json'
APP=EXP/'official-vcl-110/proof.json'
WINDOWS=D/'reference/delphi7/Source/Rtl/Win/Windows.pas'
SEED='library-vcl-drag-and-undock-20261121'
HISTORY=D/'reference/native_ranges.json'
VA=0x49399C
SIZE=487
NAME='Controls.THintWindow.ActivateHint'
sys.path[:0]=[str(ROOT/'tools'),str(D/'toolchain/c3')]
from address_link import address_fields, closed_cfg, decode, image_bytes, image_contains, prove_body
from address_link import relocation_types, replay_link, sha
from d7_frames_bounds import recognize
from project_manifest import encode
from recovery_carriers import EXCLUDED, compile_workspace
from recovery_scan_engine import declarations,line_tables,load_image,map_entries
from recovery_scan_imports import CHECKER,checker
from recovery_scan_inputs import IDR, INDEX, Intervals, names_and_bounds, read


def graph(instructions,start):
    return [dict(offset=i.address-start,size=i.size,mnemonic=i.mnemonic,operands=i.op_str) for i in instructions]

def pointer(pe,a):
    return struct.unpack('<I',image_bytes(pe,a,4))[0]


def verified_donor(path,va,offset,native,ledger):
    row,=[r for r in read(path)['functions'] if r['va']==va]
    assert ledger[va]['ranges']==[[va,va+row['size']]]
    assert path.relative_to(ROOT).as_posix() in ledger[va]['proof_sources']
    assert sha(image_bytes(native,va,row['size']))==row['native_sha256']
    p,=[p for p in row['patches'] if p['offset']==offset]
    return p['native_target'],dict(proof=path.relative_to(ROOT).as_posix(),caller=va,offset=offset,
                                   native_sha256=row['native_sha256'])


def find_in_sections(pe,pattern,writable):
    for section in pe.sections:
        if bool(section.Characteristics&0x80000000)!=writable:
            continue
        data=section.get_data()
        start=pe.OPTIONAL_HEADER.ImageBase+section.VirtualAddress
        offset=-1
        while (offset:=data.find(pattern,offset+1))>=0:
            yield start+offset


def frame(pe,body,start,finally_handler):
    from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_REG_ES, X86_REG_FS
    from capstone import CS_GRP_CALL, CS_GRP_JUMP
    from graph_link import RECOVERY_INTEGER_OPS, RECOVERY_X87_OPS
    instructions=decode(body,start)
    relocations=relocation_types(pe)
    fields=address_fields(instructions,start,pe)
    frames,allowed=recognize(body,start,start+len(body),relocations,{finally_handler})
    one,=frames
    assert {k:v-start for k,v in one.items() if k not in ('register','runtime')}=={
        'registration':39,'handler':473,'unlink':435,'cleanup':448,'continuation':480}
    assert one['register']=='eax' and one['runtime']==finally_handler
    assert {a-start for a in allowed}=={47,50,440}
    es=set()
    indirect=[]
    unexpected=set()
    for ins in instructions:
        off=ins.address-start
        assert ins.mnemonic in RECOVERY_INTEGER_OPS | RECOVERY_X87_OPS | {'movsd'}
        for operand in ins.operands:
            if operand.type==X86_OP_MEM and operand.mem.segment:
                if operand.mem.segment==X86_REG_FS:
                    assert ins.address in allowed
                else:
                    assert operand.mem.segment==X86_REG_ES and bytes(ins.bytes)==b'\xa5'
                    es.add(off)
            if (operand.type==X86_OP_IMM and not ins.group(CS_GRP_CALL) and not ins.group(CS_GRP_JUMP)
                    and image_contains(pe,operand.imm&0xffffffff)
                    and not any(f.offset==off+ins.imm_offset and f.kind=='image_immediate' for f in fields)):
                unexpected.add(off)
        if ins.group(CS_GRP_CALL) and ins.operands[0].type!=X86_OP_IMM:
            indirect.append(off)
        if ins.group(CS_GRP_JUMP) and ins.mnemonic!='jmp':
            assert ins.operands[0].type==X86_OP_IMM
            assert start<=ins.operands[0].imm<start+len(body)
    assert not unexpected
    assert es=={14,15,16,17}
    assert indirect==[387,432]
    assert body[427:435]==bytes.fromhex('8b45fc8b10ff527c')
    assert body[387:389]==b'\xff\x15' and relocations.get(start+389)==3
    assert body[472]==body[-1]==0xc3
    closed_cfg(instructions,start,fields,(finally_handler,))
    return instructions,fields,dict(one,implicit_dword_copies=sorted(es),indirect_calls=indirect)


def vmt_for_hintwindow(pe,mapped=None):
    declaration=b'\x0bTHintWindow'
    names=set(find_in_sections(pe,declaration,False))
    rels=relocation_types(pe)
    if mapped is not None:
        variable,=mapped[2,'forms.hintwindowclass']
        vmt=pointer(pe,variable)
        assert rels.get(variable)==3
        candidates=[vmt]
    else:
        candidates=[]
        for at,kind in rels.items():
            if kind!=3 or not 0x470000<=at<0x4A0000:
                continue
            if pointer(pe,at) in names and pointer(pe,at-32)==at+44:
                candidates.append(at+44)
    vmt,=candidates
    assert rels.get(vmt-76)==rels.get(vmt-44)==rels.get(vmt+0x7c)==3
    assert pointer(pe,vmt-76)==vmt and pointer(pe,vmt-44) in names
    return vmt,pointer(pe,vmt+0x7c)


def prove(compiled,mp,native,ledger,cfg,source):
    text=mp.read_text(encoding='latin1')
    entries=map_entries(text,compiled)
    mapped=defaultdict(set)
    for row in entries:
        mapped[row['segment'],row['symbol'].lower()].add(row['address'])
    ca,=mapped[1,NAME.lower()]
    starts=sorted({a for (segment,_),addresses in mapped.items() if segment==1 for a in addresses})
    names,upper,spans,_=names_and_bounds()
    assert names[NAME.lower()]=={VA} and upper[VA]==VA+473
    assert names['controls.thintwindow.activatehintdata']=={VA+488}
    assert starts[bisect_right(starts,ca)]==ca+488
    assert not any(a<VA+SIZE and VA<b and v!=VA for a,b,v in spans)
    assert image_bytes(native,VA+SIZE,1)==image_bytes(compiled,ca+SIZE,1)==b'\x90'
    c_fin,=mapped[1,'system.@handlefinally']
    n_fin,=names['system.@handlefinally']
    code=image_bytes(compiled,ca,SIZE)
    raw=image_bytes(native,VA,SIZE)
    ci,cf,c_frame=frame(compiled,code,ca,c_fin)
    ni,nf,n_frame=frame(native,raw,VA,n_fin)
    decl=declarations.source_owner(declarations.source_index(REC/source),
                                   line_tables(text,compiled)['controls'],NAME.lower(),ca,SIZE)
    assert decl['parent'] is None
    vb=STOCK.read_text(encoding='latin1')
    section=vb.split('procedure THintWindow.ActivateHint(Rect: TRect; const AHint: string);',1)[1]
    section=section.split('procedure THintWindow.ActivateHintData(',1)[0]
    assert 'try' in section and 'finally' in section and 'Invalidate;' in section
    assert 'AnimateWindowProc(Handle, 100, AnimationStyle[Style] or AW_SLIDE)' in section
    assert 'TRect' in FORMS.read_text(encoding='latin1')
    a,b={f.offset:f for f in cf},{f.offset:f for f in nf}
    bindings={c_fin:n_fin}
    witnesses=[]
    def bind(off,expected_c,expected_n,description):
        assert a[off].target==expected_c and b[off].target==expected_n
        assert bindings.setdefault(expected_c,expected_n)==expected_n
        witnesses.append(dict(description,operand=off,compiled=expected_c,native=expected_n))

    identities={
        59:'controls.tcontrol.settext',74:'controls.tcontrol.updateboundsrect',
        81:'forms.tscreen.getdesktopheight',101:'forms.tscreen.getdesktopheight',
        117:'forms.tscreen.getdesktopwidth',137:'forms.tscreen.getdesktopwidth',
        153:'forms.tscreen.getdesktopleft',165:'forms.tscreen.getdesktopleft',
        175:'forms.tscreen.getdesktoptop',187:'forms.tscreen.getdesktoptop',
        224:'controls.twincontrol.gethandle',262:'system.@lstrlen',
        341:'controls.tmouse.getcursorpos',382:'controls.twincontrol.gethandle',
        407:'controls.twincontrol.setparentwindow',417:'controls.twincontrol.gethandle',
    }
    for off,symbol in identities.items():
        c,=mapped[1,symbol]
        n,=names[symbol]
        bind(off,c,n,dict(kind='MAP_and_native_symbol',symbol=symbol))
    c_thunks,n_thunks=checker.import_thunks(compiled),checker.import_thunks(native)
    imports={
        230:('user32','SetWindowPos','setwindowpos'),235:('kernel32','GetTickCount','gettickcount'),
        294:('user32','SystemParametersInfoA','systemparametersinfo'),
        318:('user32','SystemParametersInfoA','systemparametersinfo'),
        423:('user32','ShowWindow','showwindow'),449:('kernel32','GetTickCount','gettickcount'),
    }
    for off,(dll,entry,alias) in imports.items():
        c,=mapped[1,'windows.'+alias]
        n,=names[f'windows.{dll}.{entry.lower()}']
        label=((dll+'.dll').encode(),entry.encode())
        assert c_thunks(c)==n_thunks(n)==label
        bind(off,c,n,dict(kind='named_PE_IAT',library=dll+'.dll',symbol=entry))

    for lookup,base,off,donor,va,witness_off in [
        ('Forms.Screen',True,25,PAINT,0x4937f0,47),
        ('Controls.AnimateWindowProc',False,273,INIT,0x497140,342),
        ('Controls.AnimateWindowProc',False,389,INIT,0x497140,342),
        ('Controls.Mouse',False,336,MOUSE,0x4970b8,43),
        ('Forms.Application',True,394,APP,0x4889f4,4),
    ]:
        c,=mapped[2,lookup.lower()]
        n,detail=verified_donor(donor,va,witness_off,native,ledger)
        if base:
            slot=a[off].target
            assert relocation_types(compiled).get(slot)==relocation_types(native).get(n)==3
            assert pointer(compiled,slot)==c
            c=slot
        bind(off,c,n,dict(detail,kind='accepted_typed_global_binding',symbol=lookup,indirect=base))

    lookup={k:int(v,16) for k,v in re.findall(r'\b(AW_\w+)\s*=\s*\$([0-9a-fA-F]+);',WINDOWS.read_text(encoding='latin1'))}
    first=r'AnimationStyle: array\[TAnimationStyle\] of Integer = \(([^)]+)\);'
    values,=re.findall(first,section)
    labels=[s.strip() for s in values.split(',')]
    assert labels==['AW_VER_NEGATIVE','AW_VER_POSITIVE','AW_BLEND']
    data=struct.pack('<3I',*(lookup[key] for key in labels))
    c,=mapped[2,'controls.animationstyle']
    n,=find_in_sections(native,data,True)
    assert tuple(find_in_sections(compiled,data,True))==(c,)
    for pe,target in [(compiled,c),(native,n)]:
        assert image_bytes(pe,target,len(data))==data
        assert not any(target<=off<target+12 for off in relocation_types(pe))
    bind(366,c,n,dict(kind='Controls.AnimationStyle_ordinal_table',labels=labels,values=[lookup[k] for k in labels]))

    assert re.search(r'AnimateWindowProc:\s*TAnimateWindowProc\s*=\s*nil;',vb,re.I)
    cv,ce=vmt_for_hintwindow(compiled,mapped)
    nv,ne=vmt_for_hintwindow(native)
    assert mapped[1,'controls.twincontrol.invalidate']=={ce}
    assert names['controls.twincontrol.invalidate']=={ne}
    witnesses.append(dict(kind='THintWindow_virtual_Invalidate',field=0x7c,operand=432,
                          compiled_vmt=cv,native_vmt=nv,compiled_default=ce,native_default=ne))
    patches=prove_body(code,ca,compiled,raw,VA,native,bindings,finally_handlers=(n_fin,))
    link=dict(schema=1,compiled_va=ca,native_va=VA,size=SIZE,compiled_sha256=sha(code),native_sha256=sha(raw),
              patches=patches,instruction_sizes=[i.size for i in ci],compiled_finally_handlers=[c_fin])
    assert replay_link(code,ca,compiled,VA,link)==raw
    chunks=read(HISTORY)['ranges'][str(VA)]['chunks']
    indexed=sum(r['end']-r['start'] for r in chunks)
    assert indexed==473
    function=dict(link,va=VA,symbol=NAME,status='full_pascal_exact',native_chunks=chunks,
                  indexed_bytes=indexed,outside_index_bytes=SIZE-indexed,source=dict(decl,path=source),
                  compiled_graph=graph(ci,ca),native_graph=graph(ni,VA),compiled_frame=c_frame,
                  native_frame=n_frame,operand_witnesses=witnesses,code=code.hex(),native=raw.hex())
    row=dict(unit='Controls',name='THintWindow.ActivateHint',map_symbol=NAME,va=VA,size=SIZE,
             baseline_sha256=sha(raw),link_proof=link,file_offset=native.get_offset_from_rva(VA-native.OPTIONAL_HEADER.ImageBase),
             indexed_bytes=indexed,instructions=len(ci))
    return function,dict(cfg,module=HERE.name,origin='recovered_pascal',functions=[row],
                         claim='Stock THintWindow.ActivateHint with complete D7 cleanup frame and exact operand replay.')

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
    src,=[r['path'] for r in cfg['sources'] if Path(r['path']).name=='Controls.pas']
    assert (REC/src).read_bytes()==STOCK.read_bytes()
    native=load_image()
    assert sha(native.__data__)==manifest['original_sha256']
    with TemporaryDirectory(prefix='activate-hint-proof-',dir=ROOT/'.local') as folder:
        compiled,mp=compile_workspace(Path(folder)/'carrier',cfg)
        body,layer=prove(compiled,mp,native,{r['va']:r for r in ledger['functions']},cfg,src)
    pins={Path(__file__),HERE/'cases.json',STOCK,FORMS,WINDOWS,PAINT,INIT,MOUSE,APP,CHECKER,IDR,INDEX,HISTORY,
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
    print('487 unique bytes of stock ActivateHint including 14 bytes of Delphi finally and return paths.',flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--prove-only',action='store_true')
    opt=parser.parse_args()
    verify(opt.install,opt.prove_only)
