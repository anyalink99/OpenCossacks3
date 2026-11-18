"""Verify the VCL non-client border and theme dispatch layer."""
import argparse
from collections import defaultdict
import importlib.util
import json
from pathlib import Path
import re
import sys
import shutil
import struct
import tempfile

HERE = Path(__file__).resolve().parent
PARENT = HERE.parent/'imagelist-construction-20261118'
DRAG = HERE.parent/'vcl-listview-drag-images-20261118'
spec = importlib.util.spec_from_file_location('_imagelist_handle_contract',DRAG/'verify.py')
drag = importlib.util.module_from_spec(spec)
spec.loader.exec_module(drag)
from address_link import address_fields, decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl, read, sha = drag.D, drag.ROOT, drag.vcl, drag.read, drag.sha
PROP, FINALLY = drag.PROP, drag.FINALLY
MODULE = 'vcl-nonclient-border'
REPORT = HERE.relative_to(ROOT).as_posix()+'/proof.json'
CARRIER = 'pascal-vcl-142'
ENTRY = 'VCLProbe142.dpr'
OBSERVATIONS = drag.workarea.queries.OBSERVATIONS
RTL = drag.CATALOG
GEOMETRY = drag.workarea.queries.geometry
SEED = HERE.parent/'vcl-drag-cursor-20261118'

spec = importlib.util.spec_from_file_location('_nonclient_metrics',SEED/'verify.py')
drag_cursor = importlib.util.module_from_spec(spec)
spec.loader.exec_module(drag_cursor)
WINDOWS = D/'reference/delphi7/Source/Rtl/Win/Windows.pas'
DMT = drag.workarea.queries.dmt
DETAILS = 'Themes.TThemeServices.GetElementDetails'
WM_NCPAINT = 0x85
TABLES = {
    0x8F3F20: ('InnerStyles',(0,8,4,0)),
    0x8F3F30: ('OuterStyles',(0,2,1,0)),
    0x8F3F40: ('EdgeStyles',(0,0,0x1000,0x4000)),
    0x8F3F50: ('Ctl3DStyles',(0x8000,0)),
}


def edge_table(pe, at, code, target, values, offset, reloc):
    instructions=decode(code,at)
    ins,=[i for i in instructions if i.address+i.disp_offset==at+offset and i.disp_size==4]
    memory,=[op.mem for op in ins.operands if op.type==3 and op.size==4]
    assert memory.disp==target and memory.index and memory.scale==4 and not memory.base
    assert reloc.get(at+offset)==3
    assert struct.unpack('<'+'i'*len(values),image_bytes(pe,target,4*len(values)))==values
    section=pe.get_section_by_rva(target-pe.OPTIONAL_HEADER.ImageBase)
    assert section.Name.rstrip(b'\0')==b'DATA' and not section.Characteristics&0x20000000
    return dict(address=target,indexed_operand=ins.address,element_width=4,values=list(values),source_data_installed=False)


def edit_details(pe, at, code):
    instructions={i.address-at:i for i in decode(code,at)}
    assert [(instructions[offset].mnemonic,instructions[offset].op_str) for offset in (284,287,289)]==[
        ('lea','ecx, [ebp - 0x34]'),('mov','dl, 2'),('mov','eax, esi')]
    call=instructions[291]
    assert call.mnemonic=='call' and call.size==5
    return call.operands[0].imm


def native_evidence(native,index,manifest,methods):
    spans = {r['va']:r['va']+r['size'] for r in methods}
    ordered = sorted(spans.items())
    assert len(spans)==len(methods) and all(end<=lo for (_,end),(lo,_) in zip(ordered,ordered[1:]))

    def overlaps(lo,hi,owner=None):
        return any(lo<end and va<hi for va,end in ordered if va!=owner)

    for va,r in index['ranges'].items():
        assert not any(overlaps(c['start'],c['end'],int(va)) for c in r['chunks'])
    for layer in [manifest['pascal'],*manifest['pascal_layers']]:
        if layer.get('module')!=MODULE:
            assert not any(overlaps(r['va'],r['va']+r['size']) for r in layer['functions'])
    for r in read(ROOT/'recovery/accepted.json')['functions']:
        va = r['va']
        if va in spans:
            assert REPORT in r['proof_sources'] and r['ranges']==[[va,spans[va]]]
        else:
            assert not any(overlaps(lo,hi) for lo,hi in r['ranges'])
    observations = read(OBSERVATIONS)['records']
    data = {r['record_id']:r for r in observations}
    reloc = relocation_types(native)
    gaps = [(a['end'],b['start']) for method in methods
            for a,b in zip(method['native_chunks'],method['native_chunks'][1:])]
    incoming = GEOMETRY.possible_incoming(native,gaps)
    rows = []
    for method in methods:
        va,size = method['va'],method['size']
        end,upper = va+size,method['native_bound']
        entry,next_entry = data[method['observation']],data[method['next_observation']]
        for witness in (entry,next_entry):
            assert witness['source']=='idr' and witness['offset_consistent'] and witness['valid_name']
        assert (entry['address'],entry['name'])==(va,method['symbol'])
        assert (next_entry['address'],next_entry['name'])==(upper,method['next_symbol'])
        assert not any(va<r['address']<upper for r in observations)
        chunks = index['ranges'].get(str(va),{}).get('chunks',[])
        assert chunks==method['native_chunks'] and all(va<=c['start']<c['end']<=end for c in chunks)
        raw,graph = vcl.prior.managed.bounded(native,va,upper,FINALLY)
        assert len(raw)==size and sha(raw)==method['native_sha256']
        padding = image_bytes(native,end,upper-end).hex() if upper>end else ''
        assert padding==method['padding'] and padding in ('','8d4000')
        missing = [(a['end'],b['start']) for a,b in zip(chunks,chunks[1:])]
        expected_gaps = [(frame['handler'],frame['continuation']) for frame in graph['frames']]
        assert missing==expected_gaps and chunks[0]['start']==va and chunks[-1]['end']==end
        frame_entries = []
        for low,high in missing:
            for at,target in incoming[low]:
                assert va<=at<end and low<=target<high
                containing,=[ins for ins in decode(raw,va) if ins.address<=at<ins.address+ins.size]
                assert containing.address<at
            actual = {(at,target) for at,kind in reloc.items()
                      if kind==3 and low<=(target:=PROP.ptr(native,at))<high}
            frame,=[f for f in graph['frames'] if f['handler']==low]
            assert actual=={(frame['registration']+4,low)}
            frame_entries.extend(sorted(actual))
        native_dmt=None
        if method['dispatch']=='dmt':
            native_dmt=DMT(native,0x4878E4,reloc)[WM_NCPAINT]
            assert native_dmt['va']==va
        indexed = sum(c['end']-c['start'] for c in chunks)
        rows.append(dict(method,native=raw.hex(),native_graph=graph,
                         boundary=dict(next_entry=upper,finally_entries=frame_entries,native_dmt=native_dmt),
                         indexed_bytes=indexed,outside_index_bytes=size-indexed))
    return rows


def import_identity(native,compiled,symbol,at,va,dll,name):
    bound,proof=vcl.prior.terminals(compiled,native,{symbol:at},dict(terminals=[
        dict(symbol=symbol,va=va,evidence=[dict(kind='complete6byte_import_thunk_identity',dll=dll,entry=name)])]))
    assert bound=={at:va}
    return proof


def prove(native,compiled,map_text,manifest,rows):
    names=defaultdict(set)
    for entry in vcl.base.b.b.b.map_entries(map_text,compiled):
        names[entry['symbol'],entry['segment']].add(entry['address'])

    def address(symbol,segment=1):
        at,=names[symbol,segment]
        return at

    def class_pair(cls,width):
        cv,nv=vcl.prior.class_identity(compiled,native,cls)
        assert PROP.ptr(native,nv-40)==PROP.ptr(compiled,cv-40)==width
        return cv,nv

    owners=code_symbols(map_text,compiled,'Controls',allow_methods=True)
    owners.update(code_symbols(map_text,compiled,'Themes',allow_methods=True))
    relc,reln=relocation_types(compiled),relocation_types(native)
    cv,nv=class_pair('TWinControl',516)
    assert nv==0x4878E4
    vcl.prior.class_identity(compiled,native,'TThemeServices')
    paint=address('Themes.TThemeServices.PaintBorder')
    raw_paint=next(bytes.fromhex(r['native']) for r in rows if r['symbol']=='Themes.TThemeServices.PaintBorder')
    assert edit_details(native,0x4615F0,raw_paint)==0x460F64
    emitted_paint,_=vcl.prior.managed.bounded(compiled,paint,owners[paint]['upper_bound'],
                                              address('System.@HandleFinally'))
    details=edit_details(compiled,paint,emitted_paint)
    assert len(names[DETAILS,1])>1 and details in names[DETAILS,1]

    def resolve(symbol):
        return details if symbol==DETAILS else address(symbol)

    fch=address('System.@HandleFinally')
    installed={r['va']:r for layer in [manifest['pascal'],*manifest['pascal_layers']]
               if layer.get('module')!=MODULE for r in layer['functions']}
    library=read(RTL)
    assert library['input_sha256']==sha(native.__data__)
    catalog={(r['symbol'],int(r['address'],16)) for key in ('matches','identities') for r in library[key]}
    batch={r['va']:r['symbol'] for r in rows}
    boundaries={}
    results=[]
    for row in rows:
        va,at=row['va'],resolve(row['symbol'])
        code,graph = vcl.prior.managed.bounded(compiled,at,owners[at]['upper_bound'],fch)
        raw=bytes.fromhex(row['native'])
        assert len(code)==len(raw)
        known={}
        for target,kind,*args in row['dependencies']:
            if target in boundaries:
                ca=boundaries[target]['compiled_va']
                assert boundaries[target]['kind']==kind and boundaries[target]['arguments']==args
            else:
                if kind=='batch':
                    symbol,=args
                    assert batch[target]==symbol
                    ca=resolve(symbol)
                    evidence={}
                elif kind=='installed':
                    symbol,size,digest=args
                    saved=installed[target]
                    assert (saved['map_symbol'],saved['size'],saved['baseline_sha256'])==(symbol,size,digest)
                    assert sha(image_bytes(native,target,size))==digest
                    ca=resolve(symbol)
                    evidence=dict(size=size,sha256=digest)
                elif kind=='catalog':
                    symbol,=args
                    assert (symbol,target) in catalog
                    ca=resolve(symbol)
                    evidence={}
                elif kind=='import_thunk':
                    symbol,dll,name=args
                    ca=resolve(symbol)
                    evidence=import_identity(native,compiled,symbol,ca,target,dll,name)
                elif kind in ('multimon_metrics_cell','edge_table'):
                    left,right=(address_fields(decode(blob,base),base,pe)
                                for blob,base,pe in ((code,at,compiled),(raw,va,native)))
                    fields=[(a,b) for a,b in zip(left,right) if b.target==target and
                            a.offset==b.offset and a.kind==b.kind=='image_memory']
                    ca,={a.target for a,_ in fields}
                    if kind=='edge_table':
                        (_,field),=fields
                        name,values=TABLES[target]
                        evidence=dict(name=name,native=edge_table(native,va,raw,target,values,field.offset,reln),
                                      compiled=edge_table(compiled,at,code,ca,values,field.offset,relc))
                    else:
                        storage=address('MultiMon.GetSystemMetrics',2)
                        n=drag_cursor.metrics_cell(native,target,reln,0x8FFDB0,0x439E74,0x439880)
                        c=drag_cursor.metrics_cell(compiled,ca,relc,storage,address('MultiMon.InitMultiMonStubs'),
                                                   address('MultiMon._GetSystemMetrics'))
                        evidence=dict(native=n,compiled=c,variable='MultiMon.GetSystemMetrics')
                else:
                    raise ValueError(f'Unknown relocation boundary {kind}')
                boundaries[target]=dict(kind=kind,arguments=args,compiled_va=ca,native_va=target,evidence=evidence)
            assert ca not in known
            known[ca]=target
        compiled_dmt=None
        if row['dispatch']=='dmt':
            compiled_dmt=DMT(compiled,cv,relc)[WM_NCPAINT]
            assert compiled_dmt['va']==at
        patches=vcl.base.p.prove_body(code,at,compiled,raw,va,native,known,finally_handlers=(FINALLY,))
        assert {r['native_target'] for r in patches if r['evidence']=='pinned_symbol_binding'}==set(known.values())
        link=dict(row,name=row['method'],map_symbol=row['symbol'],compiled_va=at,code=code.hex(),
                  compiled_sha256=sha(code),graph=graph,patches=patches,compiled_dmt=compiled_dmt,
                  instruction_sizes=[i.size for i in decode(code,at)],
                  compiled_finally_handlers=[fch] if graph['frames'] else [],status='full_pascal_exact')
        assert replay_link(code,at,compiled,va,vcl.proof(link))==raw
        results.append(link)
    size,indexed=sum(r['size'] for r in results),sum(r['indexed_bytes'] for r in results)
    return dict(schema=1,module=MODULE,functions=results,matched_count=len(results),full_native_bytes=size,
                indexed_bytes=indexed,outside_index_bytes=size-indexed,
                abi=dict(boundaries=list(boundaries.values())),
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
    rows=native_evidence(native,index,manifest,contract['methods'])
    if args.native_evidence:
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC(rows))
        return

    recover=D/'recovered'
    controls=recover/CARRIER/'Controls.pas'
    themes=recover/CARRIER/'Themes.pas'
    source_units={'Controls':controls.read_text(encoding='latin1'),'Themes':themes.read_text(encoding='latin1')}
    for row in rows:
        suffix=row.get('source_overload','')
        pattern=rf'(?ims)^(?:procedure|function) {re.escape(row["method"])}\b{re.escape(suffix)}.*?(?=^end;)'
        body,=re.findall(pattern,source_units[row['unit']])
        assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)
    assert 'procedure WMNCPaint(var Message: TMessage); message WM_NCPAINT;' in source_units['Controls']
    assert 'Details := GetElementDetails(teEditTextNormal);' in source_units['Themes']
    assert 'TThemedElementDetails = record' in source_units['Themes']
    constants=WINDOWS.read_text(encoding='latin1')
    assignments=dict(re.findall(r'(?m)^\s*(BDR_\w+|BF_\w+)\s*=\s*(\$[0-9A-F]+|\d+)\s*;',constants))

    def ordinal(token):
        value=assignments.get(token,token)
        return int(value[1:],16) if value.startswith('$') else int(value)

    for name,values in TABLES.values():
        initializer=re.search(rf'(?m)^\s*{name}: array\[[^]]+\] of Integer = \(([^)]+)\);',
                              source_units['Controls'])
        assert tuple(ordinal(token) for token in initializer[1].split(', '))==values
    seed,=[r for r in manifest['pascal_layers'] if r.get('module')=='vcl-drag-cursor']
    sources=[recover/r['path'] for r in seed['sources']]
    inherited=read(SEED/'inputs-sha256.json')
    paths={HERE/'verify.py',contract_file,SEED/'verify.py',SEED/'inputs-sha256.json',WINDOWS,*sources}

    def pins():
        for key,digest in inherited.items():
            assert sha((D/key).read_bytes())==digest,key
        return {**inherited,**{p.relative_to(D).as_posix():sha(p.read_bytes()) for p in paths}}

    before=pins()
    if not args.freeze_install:
        assert before==read(HERE/'inputs-sha256.json')
    archives=ROOT/'.local'/MODULE
    archives.mkdir(exist_ok=True)
    out=Path(tempfile.mkdtemp(prefix='proof-',dir=archives))
    for path in sources:
        destination=out/path.relative_to(recover)
        destination.parent.mkdir(exist_ok=True)
        shutil.copyfile(path,destination)
    settings=vcl.settings(manifest)
    settings.update({key:seed[key] for key in ('source_directory','unit_directories','entry_point','output_image')})
    compiled=vcl.base.carrier_compile.compile_carrier(out,settings)
    assert any(p.stat().st_size>1024 for p in out.rglob('Controls.dcu'))
    report=prove(native,compiled,(out/CARRIER/'build/VCLProbe142.map').read_text(),manifest,rows)
    encoded=vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins()==before
    layer=PROP.core.base.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=MODULE,claim=contract['claim'])
    for row,proof_row in zip(layer['functions'],report['functions']):
        row['unit']=proof_row['unit']
    installed=[r for r in manifest['pascal_layers'] if r.get('module')==MODULE]
    if args.freeze_install:
        assert not installed
        for filename,contents in [('inputs-sha256.json',vcl.ENC(before)),('proof.json',encoded)]:
            with (HERE/filename).open('xb') as output:
                output.write(contents)
        manifest['pascal_layers'].append(layer)
        (recover/'project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert installed==[json.loads(vcl.ENC(layer))]
        assert (HERE/'proof.json').read_bytes()==encoded
    print(json.dumps(dict(passed=True,bodies=len(rows),bytes=report['full_native_bytes'],archive=str(out))))


if __name__=='__main__':
    main()
