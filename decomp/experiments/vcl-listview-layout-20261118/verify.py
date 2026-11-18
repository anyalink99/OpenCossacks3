"""Recover ListView layout methods and verify their complete local typed tables."""
import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import struct
import tempfile

HERE=Path(__file__).resolve().parent
BASE=HERE.parent/'vcl-property-and-named-methods-20261118'
spec=importlib.util.spec_from_file_location('_listview_layout_base',BASE/'verify.py')
base=importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
from address_link import decode,image_bytes,relocation_types,replay_link
from capstone import CS_AC_READ
from capstone.x86_const import X86_OP_MEM
from graph_link import code_symbols

D,ROOT,vcl,read,sha=base.D,base.ROOT,base.vcl,base.read,base.sha
RTL=D/'reference/delphi7/Source/Rtl/Win/CommCtrl.pas'
TABLES={
    'SetViewStyle':('ViewStyles','array[TViewStyle] of Integer','LVS_ICON LVS_SMALLICON LVS_LIST LVS_REPORT'),
    'Arrange':('Codes','array[TListArrangement] of Longint','LVA_ALIGNBOTTOM LVA_ALIGNLEFT LVA_ALIGNRIGHT LVA_ALIGNTOP LVA_DEFAULT LVA_SNAPTOGRID'),
    'UpdateColumn':('IAlignment','array[Boolean, TAlignment] of LongInt','LVCFMT_LEFT LVCFMT_RIGHT LVCFMT_CENTER LVCFMT_RIGHT LVCFMT_LEFT LVCFMT_CENTER'),
}


def table(image,body,start,values,target=None,indirect=False):
    expected=struct.pack('<'+'i'*len(values),*values)
    reloc=relocation_types(image)
    result=[]
    instructions=list(decode(body,start))
    for ordinal,ins in enumerate(instructions):
        for operand in ins.operands:
            if operand.type!=X86_OP_MEM or operand.size!=4 or not operand.access&CS_AC_READ:
                continue
            mem=operand.mem
            if mem.base or not mem.index or mem.scale!=4 or reloc.get(ins.address+ins.disp_offset)!=3:
                continue
            address=mem.disp&0xffffffff
            if target is not None and target!=address:
                continue
            section=image.get_section_by_rva(address-image.OPTIONAL_HEADER.ImageBase)
            if section is None or section.Name.rstrip(b'\0')!=b'DATA':
                continue
            if image_bytes(image,address,len(expected))!=expected:
                continue
            if indirect:
                sequence=instructions[ordinal-1:ordinal+6]
                assert len(sequence)==7
                assert bytes(sequence[0].bytes).hex()=='8d0440'
                assert [i.op_str for i in sequence[2:6]]==['edx, edx','dl, byte ptr [esp]',
                                                             'eax, dword ptr [eax + edx*4]','dword ptr [esp + 5], eax']
                assert ins.mnemonic=='lea' and sequence[6].mnemonic=='jmp'
            else:
                assert ins.mnemonic in ('or','mov')
            result.append(dict(address=address,width=len(expected),values=values,
                               site=ins.address,relocation=ins.address+ins.disp_offset,
                               displacement=ins.disp_offset,read_instruction=ins.mnemonic))
    record,=result
    start=record['address']
    refs=[]
    for at,kind in reloc.items():
        if kind==3:
            raw=image.get_data(at-image.OPTIONAL_HEADER.ImageBase,4)
            if len(raw)==4 and start<=int.from_bytes(raw,'little')<start+len(expected):
                refs.append(at)
    assert refs==[record['relocation']]
    return record


def prove(native,compiled,map_text,manifest,contract,rows):
    entries=vcl.base.b.b.b.map_entries(map_text,compiled)
    def address(symbol):
        at,={r['address'] for r in entries if r['symbol']==symbol and r['segment']==1}
        return at
    cv,nv=vcl.prior.class_identity(compiled,native,'TCustomListView')
    assert nv==0x44EC34 and base.ptr(native,nv-40)==base.ptr(compiled,cv-40)==888
    expected=address('ComCtrls.TCustomListView.SetViewStyle')
    assert base.ptr(native,nv+296)==0x4571C8 and base.ptr(compiled,cv+296)==expected
    symbols=code_symbols(map_text,compiled,'ComCtrls',allow_methods=True)
    finally_c=address('System.@HandleFinally')
    bodies={}
    for row in rows:
        at=address('ComCtrls.'+row['method'])
        code,graph=vcl.prior.managed.bounded(compiled,at,symbols[at]['upper_bound'],finally_c)
        raw=bytes.fromhex(row['native'])
        assert len(code)==len(raw)==row['size']
        bodies[row['method'].rsplit('.',1)[1]]=dict(compiled=at,code=code,graph=graph,raw=raw,row=row)

    catalog=read(D/'reference/library_matches.json')
    assert catalog['input_sha256']==sha(native.__data__)
    library={(r['symbol'],int(r['address'],16)) for kind in ('matches','identities') for r in catalog[kind]}
    pair={}
    evidence=[]
    for boundary in contract['bindings']:
        va,kind,args=boundary['va'],boundary['kind'],boundary['args']
        extra={}
        if kind=='installed':
            symbol,size,digest=args
            row,=[r for layer in manifest['pascal_layers'] for r in layer['functions']
                  if r['va']==va and r['map_symbol']==symbol]
            assert (row['size'],row['baseline_sha256'])==(size,digest)
            assert sha(image_bytes(native,va,size))==digest
            at=address(symbol)
        elif kind=='import_thunk':
            symbol,dll,api=args
            at=address(symbol)
            checked,report=vcl.prior.terminals(compiled,native,{symbol:at},dict(terminals=[
                dict(symbol=symbol,va=va,evidence=[dict(kind='complete6byte_import_thunk_identity',dll=dll,entry=api)])
            ]))
            assert checked=={at:va}
            extra=dict(import_identity=report)
        elif kind=='historical':
            symbol,path=args
            assert vcl.historical_pair(path,symbol,va)
            at=address(symbol)
        elif kind=='catalog':
            symbol,=args
            assert (symbol,va) in library
            at=address(symbol)
        elif kind=='batch':
            symbol,=args
            at=address(symbol)
            assert any(row['va']==va and 'ComCtrls.'+row['method']==symbol for row in rows)
        elif kind=='typed_table':
            name,size,values=args
            record=bodies[name]
            old=table(native,record['raw'],record['row']['va'],values,target=va,indirect=name=='UpdateColumn')
            new=table(compiled,record['code'],record['compiled'],values,indirect=name=='UpdateColumn')
            assert old['width']==new['width']==size
            at=new['address']
            extra=dict(native_table=old,compiled_table=new,source_data_installed=False)
        else:
            raise ValueError(f'Unsupported ListView dependency {kind}')
        assert at not in pair or pair[at]==va
        pair[at]=va
        evidence.append(dict(boundary,compiled_va=at,**extra))

    results=[]
    for suffix,record in bodies.items():
        row=record['row']
        va,at=row['va'],record['compiled']
        code,raw=record['code'],record['raw']
        patches=vcl.base.p.prove_body(code,at,compiled,raw,va,native,pair)
        symbol='ComCtrls.'+row['method']
        link=dict(row,name=row['method'],symbol=symbol,map_symbol=symbol,
                  compiled_va=at,code=code.hex(),compiled_sha256=sha(code),graph=record['graph'],patches=patches,
                  instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[],status='full_pascal_exact')
        assert replay_link(code,at,compiled,va,vcl.proof(link))==raw
        results.append(link)
    size=sum(r['size'] for r in results)
    return dict(schema=1,module=contract['module'],functions=results,matched_count=len(results),
                full_native_bytes=size,indexed_bytes=size,outside_index_bytes=0,
                abi=dict(convention='Delphi register',listview_instance_size=888,typed_uses=evidence),
                source_edit_completed=False,runtime_tested=False)


def main():
    parser=argparse.ArgumentParser()
    phase=parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence',type=Path)
    phase.add_argument('--freeze-install',action='store_true')
    args=parser.parse_args()
    contract_file=HERE/'contract.json'
    contract=read(contract_file)
    native,index,manifest,_=vcl.base.p.inputs()
    rows=base.native_evidence(HERE,contract,native,index,manifest)
    if args.native_evidence:
        with args.native_evidence.open('xb') as out:out.write(vcl.ENC(rows))
        return
    original,definitions=base.core.base.bodies_for_unit('ComCtrls')
    constants=RTL.read_text(encoding='latin1')
    for name,width,values in (r['args']for r in contract['bindings'] if r['kind']=='typed_table'):
        variable,data_type,identifiers=TABLES[name]
        body,=definitions['TCustomListView.'+name]
        assert variable in body and data_type in body
        names=identifiers.split()
        assert len(values)*4==width and len(names)==len(values)
        for symbol,value in zip(names,values):
            assert symbol in body
            match=re.search(rf'(?m)^\s*{symbol}\s*=\s*\$([0-9A-F]+);',constants,re.I)
            assert match and int(match[1],16)==value,(symbol,value)
    seed,=[r for r in manifest['pascal_layers'] if r.get('module')=='official-vcl-142']
    inherited=read(BASE/'inputs-sha256.json')
    paths={HERE/'verify.py',contract_file,BASE/'inputs-sha256.json',original,RTL,base.IDR}
    paths.update(ROOT/r['args'][1] for r in contract['bindings'] if r['kind']=='historical')
    def pins():
        for key,digest in inherited.items():
            assert sha((D/key).read_bytes())==digest,key
        return {**inherited,**{p.relative_to(D).as_posix():sha(p.read_bytes()) for p in paths}}
    before=pins()
    if not args.freeze_install:
        assert before==read(HERE/'inputs-sha256.json')
    archives=ROOT/'.local'/contract['module']
    archives.mkdir(exist_ok=True)
    out=Path(tempfile.mkdtemp(prefix='proof-',dir=archives))
    directory=seed['source_directory']
    shutil.copytree(D/'recovered'/directory,out/directory,
                    ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
    settings=vcl.settings(manifest)
    settings.update({k:seed[k] for k in ('source_directory','unit_directories','entry_point','output_image')})
    compiled=vcl.base.carrier_compile.compile_carrier(out,settings)
    assert any(path.stat().st_size>1024 for path in out.rglob('ComCtrls.dcu'))
    map_text=(out/directory/'build'/Path(seed['entry_point']).with_suffix('.map')).read_text()
    report=prove(native,compiled,map_text,manifest,contract,rows)
    encoded=vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins()==before
    layer=base.core.base.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=contract['module'],claim=contract['claim'])
    for row in layer['functions']:
        row['unit']='ComCtrls'
    installed=[r for r in manifest['pascal_layers'] if r.get('module')==contract['module']]
    if args.freeze_install:
        assert not installed
        for name,data in [('inputs-sha256.json',vcl.ENC(before)),('proof.json',encoded)]:
            with (HERE/name).open('xb') as output:output.write(data)
        manifest['pascal_layers'].append(layer)
        (D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert installed==[json.loads(vcl.ENC(layer))]
        assert (HERE/'proof.json').read_bytes()==encoded
    print(json.dumps(dict(passed=True,bodies=len(rows),bytes=report['full_native_bytes'],archive=str(out))))


if __name__=='__main__':
    main()
