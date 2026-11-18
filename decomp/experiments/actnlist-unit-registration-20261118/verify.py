"""Recover Delphi ActnList registration from the actual unit startup tables."""
import argparse
import importlib.util
import json
from pathlib import Path
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
SHORTCUTS = HERE.parent / 'action-shortcuts-20261118'
spec = importlib.util.spec_from_file_location('_actnlist_shortcut_carrier', SHORTCUTS/'verify.py')
shortcuts = importlib.util.module_from_spec(spec)
spec.loader.exec_module(shortcuts)
from address_link import decode, image_bytes, relocation_types, replay_link

D, ROOT, vcl = shortcuts.D, shortcuts.ROOT, shortcuts.vcl
read, sha, ptr = shortcuts.read, shortcuts.sha, vcl.prior.ptr
MODULE = 'actnlist-unit-registration'
REPORT = HERE.relative_to(ROOT).as_posix()+'/proof.json'
INIT, INIT_SIZE = 0x470ABC, 42
FINI, FINI_SIZE = 0x470A8C, 46
NATIVE_ROOT, NATIVE_LOADER = 0x8F1A18, 0x407D98
NATIVE_PACKAGE, NATIVE_TABLE, NATIVE_SLOT = 0x8F0B48, 0x8F0B50, 78
REGISTER = 0x424380
FINALLY = 0x404D1C
CLASSES = ('TControl','TCustomActionList','TContainedAction')


def package(image, root, loader):
    mov, call = decode(image_bytes(image,root,10),root)
    assert bytes(mov.bytes[:1]) == b'\xb8' and mov.mnemonic == 'mov'
    assert bytes(call.bytes[:1]) == b'\xe8' and call.operands[0].imm == loader
    reloc = relocation_types(image)
    descriptor = mov.operands[1].imm
    assert reloc.get(root+1) == reloc.get(descriptor+4) == 3
    count, table = ptr(image,descriptor),ptr(image,descriptor+4)
    assert 0<count<=1024
    rows = []
    for i in range(count):
        cell = table+i*8
        init, fini = ptr(image,cell), ptr(image,cell+4)
        for at,value in [(cell,init),(cell+4,fini)]:
            if value:
                section = image.get_section_by_rva(value-image.OPTIONAL_HEADER.ImageBase)
                assert section is not None and section.Characteristics&0x20000000
                assert reloc.get(at) == 3
        rows.append((init,fini))
    return dict(root=root,loader=loader,descriptor=descriptor,table=table,count=count),rows


def registration(image, va, class_cells, register):
    instructions = decode(image_bytes(image,va,INIT_SIZE),va)
    assert [i.mnemonic for i in instructions] == ['sub','jae','mov','mov','call','mov','mov','call','ret']
    update, branch, a, b, call1, c, d, call2, end = instructions
    assert update.operands[0].size==4 and update.operands[1].imm==1
    assert branch.operands[0].imm==end.address
    assert [i.operands[1].mem.disp for i in (a,b,c,d)] == [class_cells[0],class_cells[1],
                                                         class_cells[0],class_cells[2]]
    assert [i.reg_name(i.operands[0].reg) for i in (a,b,c,d)] == ['edx','eax','edx','eax']
    assert call1.operands[0].imm==call2.operands[0].imm==register
    return update.operands[0].mem.disp, (call1.address,call2.address)


def counter_contract(image, counter, init, fini):
    section = image.get_section_by_rva(counter-image.OPTIONAL_HEADER.ImageBase)
    assert section and section.Name.rstrip(b'\0')==b'BSS' and section.SizeOfRawData==0
    assert section.Characteristics&0x80000000 and not section.Characteristics&0x20000000
    offset = counter-image.OPTIONAL_HEADER.ImageBase-section.VirtualAddress
    assert counter%4==0 and 0<=offset<=section.Misc_VirtualSize-4
    references = []
    for at,kind in relocation_types(image).items():
        if kind==3 and image.get_data(at-image.OPTIONAL_HEADER.ImageBase,4)==counter.to_bytes(4,'little'):
            references.append(at)
    assert sorted(references)==sorted((init+2,fini+0x13))
    raw = image_bytes(image,fini,FINI_SIZE)
    increment, = [i for i in decode(raw,fini) if i.mnemonic=='inc']
    assert increment.address==fini+0x11 and increment.operands[0].size==4
    assert increment.operands[0].mem.disp==counter
    return dict(address=counter,width=4,initial_value=0,relocated_references=sorted(references),
                lifetime='private unit counter retained in native BSS',source_data_installed=False)


def native_contract(native,index,manifest):
    table,rows = package(native,NATIVE_ROOT,NATIVE_LOADER)
    assert (table['descriptor'],table['table'],table['count']) == (NATIVE_PACKAGE,NATIVE_TABLE,471)
    assert rows[NATIVE_SLOT]==(INIT,FINI) and rows.count((INIT,FINI))==1
    assert sum(INIT in row for row in rows)==sum(FINI in row for row in rows)==1
    classes = shortcuts.shared.read(D/'reference/delphi_metadata.json')
    assert classes['input_sha256']==sha(native.__data__)
    metadata={r['name']:r for r in classes['classes']}
    cells=[metadata[name]['vmt']-76 for name in CLASSES]
    assert cells==[0x4871B4,0x46F264,0x46F0A8]
    counter,calls = registration(native,INIT,cells,REGISTER)
    assert counter==0x900030
    state = counter_contract(native,counter,INIT,FINI)
    for va,size in ((INIT,INIT_SIZE),(FINI,FINI_SIZE)):
        assert not any(c['start']<va+size and va<c['end'] for row in index['ranges'].values() for c in row['chunks'])
        assert not any(va<=r['address']<va+size for row in metadata.values()
                       for r in row['virtual_methods']+row['dynamic_methods'])
    for layer in [manifest['pascal'],*manifest['pascal_layers']]:
        if layer.get('module')!=MODULE:
            assert not any(r['va']<INIT+INIT_SIZE and INIT<r['va']+r['size'] for r in layer['functions'])
    for row in read(ROOT/'recovery/accepted.json')['functions']:
        if row['va']==INIT:
            assert REPORT in row['proof_sources'] and row['ranges']==[[INIT,INIT+INIT_SIZE]]
        else:
            assert not any(a<INIT+INIT_SIZE and INIT<b for a,b in row['ranges'])
    return dict(package=table,slot=NATIVE_SLOT,class_cells=cells,register_sites=list(calls),counter=state,
                init=dict(va=INIT,size=INIT_SIZE),fini=dict(va=FINI,size=FINI_SIZE,source_credit=0))


def prove(native,compiled,map_text,manifest,ownership):
    entries=vcl.base.b.b.b.map_entries(map_text,compiled)
    def address(symbol):
        at, = {r['address'] for r in entries if r['symbol']==symbol and r['segment']==1}
        return at
    pair = address('Classes.GroupDescendentsWith')
    frozen, = [r for layer in manifest['pascal_layers'] for r in layer['functions']
               if r['va']==REGISTER and r['map_symbol']=='Classes.GroupDescendentsWith']
    assert sha(image_bytes(native,REGISTER,frozen['size']))==frozen['baseline_sha256']
    reloc_c,reloc_n=relocation_types(compiled),relocation_types(native)
    bindings = {pair:REGISTER}
    cells = []
    for name,ncell in zip(CLASSES,ownership['class_cells']):
        cv,nv=vcl.prior.class_identity(compiled,native,name)
        ccell=cv-76
        assert ncell==nv-76 and ptr(compiled,ccell)==cv and ptr(native,ncell)==nv
        assert reloc_c.get(ccell)==reloc_n.get(ncell)==3
        bindings[ccell]=ncell
        cells.append(ccell)

    entry=compiled.OPTIONAL_HEADER.ImageBase+compiled.OPTIONAL_HEADER.AddressOfEntryPoint
    prologue = decode(image_bytes(compiled,entry,16),entry)
    assert bytes(prologue[0].bytes)==b'\x55'
    assert b''.join(i.bytes for i in prologue[1:3])==bytes.fromhex('8bec83c4c4')
    table, rows=package(compiled,entry+6,address('SysInit.@InitLib'))
    candidates = []
    for i,(iv,fv) in enumerate(rows):
        if not iv or not fv or image_bytes(compiled,iv,2)!=b'\x83\x2d':
            continue
        try:
            counter,calls=registration(compiled,iv,cells,pair)
        except (ValueError,AssertionError):
            continue
        candidates.append((i,iv,fv,counter,calls))
    (slot, ci, cf, cstate, calls), = candidates
    assert sum(ci in row for row in rows)==sum(cf in row for row in rows)==1
    state=counter_contract(compiled,cstate,ci,cf)
    bindings[cstate]=ownership['counter']['address']
    cf_handler=address('System.@HandleFinally')
    assert vcl.historical_pair('decomp/experiments/3ds-material-50/build.py','System.@HandleFinally',FINALLY)
    bindings[cf_handler]=FINALLY

    def prove_entry(name, va, at, size, managed):
        raw,ng=vcl.prior.managed.bounded(native,va,va+size,FINALLY)
        code,cg=vcl.prior.managed.bounded(compiled,at,at+size,cf_handler)
        assert len(raw)==len(code)==size
        patches=vcl.base.p.prove_body(code,at,compiled,raw,va,native,bindings,
                                       finally_handlers=(FINALLY,) if managed else ())
        row=dict(name=name,symbol=name,va=va,size=size,compiled_va=at,code=code.hex(),native=raw.hex(),
                 compiled_sha256=sha(code),native_sha256=sha(raw),native_graph=ng,graph=cg,patches=patches,
                 instruction_sizes=[i.size for i in decode(code,at)],
                 compiled_finally_handlers=[cf_handler] if managed else [])
        assert replay_link(code,at,compiled,va,vcl.proof(row))==raw
        return row
    init=prove_entry('ActnList unit initialization',INIT,ci,INIT_SIZE,False)
    init.update(native_chunks=[],indexed_bytes=0,outside_index_bytes=INIT_SIZE,status='full_pascal_exact')
    fini=prove_entry('ActnList generated finalization envelope',FINI,cf,FINI_SIZE,True)
    fini['source_credit']=0
    return dict(schema=1,module=MODULE,functions=[init],matched_count=1,full_native_bytes=INIT_SIZE,
                indexed_bytes=0,outside_index_bytes=INIT_SIZE,
                abi=dict(native=ownership,compiled=dict(package=table,slot=slot,class_cells=cells,
                register_sites=list(calls),counter=state),retained_finalization=fini),
                source_edit_completed=False,runtime_tested=False)


def main():
    parser=argparse.ArgumentParser()
    phase=parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence',type=Path)
    phase.add_argument('--freeze-install',action='store_true')
    args=parser.parse_args()
    native,index,manifest,_=vcl.base.p.inputs()
    ownership=native_contract(native,index,manifest)
    if args.native_evidence:
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC(ownership))
        return
    seed, = [r for r in manifest['pascal_layers'] if r.get('module')==vcl.MODULE]
    directory=D/'recovered'/vcl.UNIT
    original=D/'reference/delphi7/Source/Vcl/ActnList.pas'
    source=directory/'ActnList.pas'
    assert source.read_bytes()==original.read_bytes()
    block=source.read_text(encoding='latin1').split('\ninitialization\n',1)[1].split('end.',1)[0]
    assert block.split()==['GroupDescendentsWith(TCustomActionList,','TControl);',
                          'GroupDescendentsWith(TContainedAction,','TControl);']
    inherited=read(SHORTCUTS/'inputs-sha256.json')
    system=D/'reference/delphi7/Source/Rtl/Sys'
    paths=[HERE/'verify.py',SHORTCUTS/'inputs-sha256.json',original,system/'System.pas',system/'SysInit.pas',
           D/'reference/delphi_metadata.json',D/'experiments/3ds-material-50/build.py']
    def pins():
        for relative,expected in inherited.items():
            assert sha((D/relative).read_bytes())==expected,relative
        return {**inherited,**{p.relative_to(D).as_posix():sha(p.read_bytes()) for p in paths}}
    before=pins()
    if not args.freeze_install:
        assert before==read(HERE/'inputs-sha256.json')
    archives=ROOT/'.local'/MODULE
    archives.mkdir(exist_ok=True)
    out=Path(tempfile.mkdtemp(prefix='proof-',dir=archives))
    shutil.copytree(directory,out/vcl.UNIT,ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
    settings=vcl.settings(manifest)
    compiled=vcl.base.carrier_compile.compile_carrier(out,settings)
    assert any(p.stat().st_size>1024 for p in out.rglob('ActnList.dcu'))
    map_path=out/vcl.UNIT/'build'/Path(settings['entry_point']).with_suffix('.map')
    report=prove(native,compiled,map_path.read_text(),manifest,ownership)
    encoded=vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins()==before
    layer=shortcuts.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=MODULE,claim='Delphi ActnList unit class-registration initialization')
    row,=layer['functions']
    row.pop('map_symbol')
    row['unit']='ActnList'
    installed=[r for r in manifest['pascal_layers'] if r.get('module')==MODULE]
    if args.freeze_install:
        assert not installed
        for name,data in [('inputs-sha256.json',vcl.ENC(before)),('proof.json',encoded)]:
            with (HERE/name).open('xb') as output:
                output.write(data)
        manifest['pascal_layers'].append(layer)
        (D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert installed==[json.loads(vcl.ENC(layer))]
        assert (HERE/'proof.json').read_bytes()==encoded
    print(json.dumps(dict(passed=True,bodies=1,bytes=INIT_SIZE,archive=str(out))))


if __name__=='__main__':
    main()
