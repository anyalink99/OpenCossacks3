"""Recover the stock THintWindow constructor with its complete Delphi frame."""
import argparse
from bisect import bisect_right
from collections import defaultdict
from pathlib import Path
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
SEED='library-vcl-drag-and-undock-20261121'
HISTORY=D/'reference/native_ranges.json'
VA=0x4936B4
SIZE=105
NAME='Controls.THintWindow.Create'
sys.path[:0]=[str(ROOT/'tools'),str(D/'toolchain/c3')]
from address_link import address_fields, closed_cfg, decode, image_bytes, image_contains, prove_body
from address_link import relocation_types, replay_link, sha
from d7_frames_bounds import CTOR_POP, bounded, recognize
from project_manifest import encode
from recovery_carriers import EXCLUDED, compile_workspace
from recovery_scan_engine import declarations,line_tables,load_image,map_entries
from recovery_scan_inputs import IDR, INDEX, Intervals, names_and_bounds, read


def graph(instructions,start):
    return [dict(offset=i.address-start,size=i.size,mnemonic=i.mnemonic,operands=i.op_str) for i in instructions]


def resolvable_immediates(pe,body,start):
    from capstone import CS_GRP_CALL,CS_GRP_JUMP
    from capstone.x86_const import X86_OP_IMM
    relocs=relocation_types(pe)
    for ins in decode(body,start):
        if ins.group(CS_GRP_CALL) or ins.group(CS_GRP_JUMP):
            continue
        if relocs.get(ins.address+ins.imm_offset)==3:
            continue
        for op in ins.operands:
            if op.type==X86_OP_IMM and image_contains(pe,op.imm&0xffffffff):
                yield ins.address-start,op.imm&0xffffffff


def prove(compiled,mp,native,ledger,cfg,source):
    text=mp.read_text(encoding='latin1')
    entries=map_entries(text,compiled)
    mapped=defaultdict(set)
    for e in entries:
        mapped[e['segment'],e['symbol'].lower()].add(e['address'])
    starts=sorted({a for (segment,_),xs in mapped.items() if segment==1 for a in xs})
    ca,=mapped[1,NAME.lower()]
    names,upper,spans,_=names_and_bounds()
    assert names[NAME.lower()]=={VA} and upper[VA]==VA+SIZE
    assert not any(a<VA+SIZE and VA<b and v!=VA for a,b,v in spans)
    c_fin,=mapped[1,'system.@handlefinally']
    n_fin,=names['system.@handlefinally']
    code,cf,compiled_frame=bounded(compiled,ca,starts[bisect_right(starts,ca)],(c_fin,))
    raw=image_bytes(native,VA,SIZE)
    assert len(code)==len(raw)==SIZE
    compiled_insns=decode(code,ca)
    native_insns=decode(raw,VA)
    nf=address_fields(native_insns,VA,native)
    closed_cfg(native_insns,VA,nf,(n_fin,))
    frames,allowed=recognize(raw,VA,VA+SIZE,relocation_types(native),{n_fin})
    assert not frames and not allowed
    pops=[i.address-VA for i in native_insns if bytes(i.bytes)==CTOR_POP]
    assert pops==compiled_frame['constructor_pops'] and len(pops)==1
    assert code[:4]==raw[:4]
    assert any(raw[j:j+2]==b'\x84\xd2' for j in range(24))
    assert code[-1:]==raw[-1:]==b'\xc3'
    decl=declarations.source_owner(declarations.source_index(REC/source),
                                   line_tables(text,compiled)['controls'],NAME.lower(),ca,SIZE)
    assert decl['parent'] is None
    stock=STOCK.read_text(encoding='latin1')
    body, = stock.split('constructor THintWindow.Create(AOwner: TComponent);',1)[1:2]
    body=body.split('end;',1)[0]
    assert 'Color := $80FFFF;' in body and 'Canvas.Font := Screen.HintFont;' in body
    exact=list(resolvable_immediates(native,raw,VA))
    assert exact==[(27,0x80ffff)]
    assert not list(resolvable_immediates(compiled,code,ca))
    for pe,start,data in [(compiled,ca,code),(native,VA,raw)]:
        assert data[27:32]==b'\xba\xff\xff\x80\x00'
        assert not any(start+28<=a<start+32 for a in relocation_types(pe))
    ci,ni={f.offset:f for f in cf},{f.offset:f for f in nf}
    mappings={}
    witnesses=[]
    for off,sym in {10:'system.@classcreate',23:'controls.tcustomcontrol.create',
                    35:'controls.tcontrol.setcolor',59:'graphics.tcanvas.setfont',
                    75:'graphics.tbrush.setstyle',86:'system.@afterconstruction'}.items():
        c,n=ci[off].target,ni[off].target
        assert mapped[1,sym]=={c} and names[sym]=={n}
        mappings[c]=n
        witnesses.append(dict(kind='MAP_and_native_symbol',symbol=sym,compiled=c,native=n,offset=off))

    c,n=ci[40].target,ni[40].target
    c_screen,=mapped[2,'forms.screen']
    assert c_screen==int.from_bytes(image_bytes(compiled,c,4),'little')
    peer,=[r for r in read(PAINT)['functions'] if r['va']==0x4937f0]
    pi=peer['va']
    assert ledger[pi]['ranges']==[[pi,pi+peer['size']]]
    assert PAINT.relative_to(ROOT).as_posix() in ledger[pi]['proof_sources']
    assert sha(image_bytes(native,pi,peer['size']))==peer['native_sha256']
    cell,=[p for p in peer['patches'] if p['offset']==47]
    assert cell['native_target']==n
    n_screen=int.from_bytes(image_bytes(native,n,4),'little')
    for pe,slot,screen in [(compiled,c,c_screen),(native,n,n_screen)]:
        assert relocation_types(pe).get(slot)==3
        s=pe.get_section_by_rva(screen-pe.OPTIONAL_HEADER.ImageBase)
        assert s.Characteristics&0x80000000 and screen+4<=pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress+s.Misc_VirtualSize
    assert 'HintFont: TFont read FHintFont write SetHintFont' in FORMS.read_text(encoding='latin1')
    mappings[c]=n
    witnesses.append(dict(kind='typed_Forms.Screen_cell',compiled=c,native=n,
                          compiled_storage=c_screen,native_storage=n_screen,accepted_paint=pi,operand=47))
    witnesses.append(dict(kind='source_TColor_immediate',instruction_offset=27,value=0x80ffff,
                          source='Color := $80FFFF;',relocation=False))

    patches=prove_body(code,ca,compiled,raw,VA,native,mappings)
    link=dict(schema=1,compiled_va=ca,native_va=VA,size=SIZE,compiled_sha256=sha(code),native_sha256=sha(raw),
              patches=patches,instruction_sizes=[i.size for i in compiled_insns],compiled_finally_handlers=[])
    assert replay_link(code,ca,compiled,VA,link)==raw
    chunks=read(HISTORY)['ranges'][str(VA)]['chunks']
    indexed=sum(r['end']-r['start'] for r in chunks)
    proof=dict(link,va=VA,symbol=NAME,status='full_pascal_exact',native_chunks=chunks,
               indexed_bytes=indexed,outside_index_bytes=SIZE-indexed,source=dict(decl,path=source),
               compiled_instructions=graph(compiled_insns,ca),native_instructions=graph(native_insns,VA),
               constructor_frame=compiled_frame,operand_witnesses=witnesses,code=code.hex(),native=raw.hex())
    row=dict(unit='Controls',name='THintWindow.Create',map_symbol=NAME,va=VA,size=SIZE,
             baseline_sha256=sha(raw),link_proof=link,file_offset=native.get_offset_from_rva(VA-native.OPTIONAL_HEADER.ImageBase),
             indexed_bytes=indexed,instructions=len(compiled_insns))
    return proof,dict(cfg,module=HERE.name,origin='recovered_pascal',functions=[row],
                      claim='Stock Delphi THintWindow constructor with complete class lifetime proof.')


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
    with TemporaryDirectory(prefix='hintwindow-proof-',dir=ROOT/'.local') as folder:
        compiled,mp=compile_workspace(Path(folder)/'carrier',cfg)
        body,layer=prove(compiled,mp,native,{r['va']:r for r in ledger['functions']},cfg,src)
    pins={Path(__file__),HERE/'cases.json',STOCK,FORMS,PAINT,IDR,INDEX,HISTORY,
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
    print('105 unique bytes of stock THintWindow Pascal with constructor and strict replay proof.',flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--prove-only',action='store_true')
    opt=parser.parse_args()
    verify(opt.install,opt.prove_only)
