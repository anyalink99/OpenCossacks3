"""Verify editable VCL alignment methods and their layout table."""
import argparse
from collections import defaultdict
import importlib.util
import json
from pathlib import Path
import re
import sys
import shutil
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
MODULE = 'vcl-control-alignment'
REPORT = HERE.relative_to(ROOT).as_posix()+'/proof.json'
CARRIER = 'pascal-vcl-142'
ENTRY = 'VCLProbe142.dpr'
OBSERVATIONS = drag.workarea.queries.OBSERVATIONS
RTL = drag.CATALOG
GEOMETRY = drag.workarea.queries.geometry
SEED = HERE.parent/'vcl-list-and-docking-dispatch-20261118'
spec = importlib.util.spec_from_file_location('_alignment_runtime',PARENT/'verify.py')
construction = importlib.util.module_from_spec(spec)
spec.loader.exec_module(construction)
ALIGN_ROLE = dict(unit='ExtCtrls',cls='TPanel',property='Align',accessor='set',property_type=[3,'TAlign'])
ANCHOR_SETS = bytes((3,7,13,11,14,15,3))


def dispatch_cells(pe, method, vmt_for, reloc, target):
    if method['dispatch']=='rtti':
        at,cell = PROP.property_slot(pe,vmt_for('TPanel'),ALIGN_ROLE,reloc)
        assert at==target
        return [cell]
    if method['dispatch']=='vmt':
        cell = vmt_for('TWinControl')+0x90
        assert reloc.get(cell)==3 and PROP.ptr(pe,cell)==target
        return [cell]
    return []


def alignment_table(pe, blob, at, target, reloc):
    read_site = at+29
    ins = next(i for i in decode(blob,at) if i.address==read_site)
    assert ins.mnemonic=='mov' and ins.op_str==f'dl, byte ptr [eax + {target:#x}]'
    assert reloc.get(read_site+2)==3
    assert image_bytes(pe,target,len(ANCHOR_SETS))==ANCHOR_SETS
    section=pe.get_section_by_rva(target-pe.OPTIONAL_HEADER.ImageBase)
    assert section.Name.rstrip(b'\0')==b'DATA' and not section.Characteristics&0x20000000
    return dict(address=target,instruction=read_site,element_width=1,
                elements=list(ANCHOR_SETS),source_data_installed=False)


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
    native_classes = vcl.prior.base.meta

    def native_vmt(name):
        at,=native_classes.vmts(native,name)
        return at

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
        assert padding==method['padding'] and upper-end<=2
        missing = [(a['end'],b['start']) for a,b in zip(chunks,chunks[1:])]
        expected_gaps = [(frame['handler'],frame['continuation']) for frame in graph['frames']]
        assert missing==expected_gaps and chunks[0]['start']==va and chunks[-1]['end']==end
        frame_entries = []
        for low,high in missing:
            assert not incoming[low]
            actual = {(at,target) for at,kind in reloc.items()
                      if kind==3 and low<=(target:=PROP.ptr(native,at))<high}
            frame,=[f for f in graph['frames'] if f['handler']==low]
            assert actual=={(frame['registration']+4,low)}
            frame_entries.extend(sorted(actual))
        cells = dispatch_cells(native,method,native_vmt,reloc,va)
        indexed = sum(c['end']-c['start'] for c in chunks)
        rows.append(dict(method,native=raw.hex(),native_graph=graph,
                         boundary=dict(next_entry=upper,finally_entries=frame_entries,dispatch_cells=cells),
                         indexed_bytes=indexed,outside_index_bytes=size-indexed))
    return rows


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
    relc,reln=relocation_types(compiled),relocation_types(native)
    assert class_pair('TWinControl',516)[1]==0x4878E4
    assert class_pair('TControl',348)[1]==0x487200
    labels=defaultdict(set)
    for entry in read(OBSERVATIONS)['records']:
        if entry['source']=='idr' and entry['valid_name'] and entry['offset_consistent']:
            labels[entry['name'].lower()].add(entry['address'])

    def compiled_vmt(name):
        cv,_=vcl.prior.class_identity(compiled,native,name)
        return cv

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
        va,at=row['va'],address(row['symbol'])
        code,graph = vcl.prior.managed.bounded(compiled,at,owners[at]['upper_bound'],fch)
        raw=bytes.fromhex(row['native'])
        assert len(code)==len(raw)
        cells=dispatch_cells(compiled,row,compiled_vmt,relc,at)
        known={}
        for target,kind,*args in row['dependencies']:
            if target in boundaries:
                ca=boundaries[target]['compiled_va']
                assert boundaries[target]['kind']==kind and boundaries[target]['arguments']==args
            else:
                if kind=='batch':
                    symbol,=args
                    assert batch[target]==symbol
                    ca=address(symbol)
                    evidence={}
                elif kind=='installed':
                    symbol,size,digest=args
                    saved=installed[target]
                    assert (saved['map_symbol'],saved['size'],saved['baseline_sha256'])==(symbol,size,digest)
                    assert sha(image_bytes(native,target,size))==digest
                    ca=address(symbol)
                    evidence=dict(size=size,sha256=digest)
                elif kind=='catalog':
                    symbol,=args
                    assert (symbol,target) in catalog
                    ca=address(symbol)
                    evidence={}
                elif kind=='retained_object_constructor':
                    ca,evidence=construction.runtime_boundary(native,compiled,map_text,address,target,args[0],labels)
                elif kind=='anchor_align_table':
                    left,right=(address_fields(decode(blob,base),base,pe)
                                for blob,base,pe in ((code,at,compiled),(raw,va,native)))
                    ca,=[a.target for a,b in zip(left,right) if b.target==target and
                         a.offset==b.offset==31 and a.kind==b.kind=='image_memory']
                    evidence=dict(native=alignment_table(native,raw,va,target,reln),
                                  compiled=alignment_table(compiled,code,at,ca,relc))
                elif kind in ('class_cell','vmt_slot'):
                    cls,*offset,width=args
                    cv,nv=class_pair(cls,width)
                    delta=-76 if kind=='class_cell' else offset[0]
                    assert relc.get(cv+delta)==reln.get(nv+delta)==3
                    if kind=='class_cell':
                        assert nv+delta==target
                        assert PROP.ptr(compiled,cv+delta)==cv and PROP.ptr(native,nv+delta)==nv
                    else:
                        assert PROP.ptr(native,nv+delta)==target
                    ca=cv+delta if kind=='class_cell' else PROP.ptr(compiled,cv+delta)
                    evidence=dict(native_class=nv,compiled_class=cv,instance_width=width)
                else:
                    raise ValueError(f'Unknown relocation boundary {kind}')
                boundaries[target]=dict(kind=kind,arguments=args,compiled_va=ca,native_va=target,evidence=evidence)
            assert ca not in known
            known[ca]=target
        patches=vcl.base.p.prove_body(code,at,compiled,raw,va,native,known,finally_handlers=(FINALLY,))
        assert {r['native_target'] for r in patches if r['evidence']=='pinned_symbol_binding'}==set(known.values())
        link=dict(row,name=row['method'],map_symbol=row['symbol'],compiled_va=at,code=code.hex(),
                  compiled_sha256=sha(code),graph=graph,patches=patches,compiled_dispatch_cells=cells,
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
    source=recover/CARRIER/'Controls.pas'
    data=source.read_text(encoding='latin1')
    for row in rows:
        body,=re.findall(rf'(?ims)^(?:procedure|function) {re.escape(row["method"])}\b.*?(?=^end;)',data)
        assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)
    indexed_seed,=[r for r in manifest['pascal_layers'] if r.get('module')=='vcl-list-and-docking-dispatch']
    sources=[recover/r['path'] for r in indexed_seed['sources']]
    seed=indexed_seed
    inherited=read(SEED/'inputs-sha256.json')
    assert 'TAlign = (alNone, alTop, alBottom, alLeft, alRight, alClient, alCustom);' in data
    assert 'TAnchorKind = (akLeft, akTop, akRight, akBottom);' in data
    assert 'property Align: TAlign read FAlign write SetAlign default alNone;' in data
    table = re.search(r'AnchorAlign: array\[TAlign\] of TAnchors = \(([^)]+)\)',data)
    anchors = ['akLeft','akTop','akRight','akBottom']
    encoded = bytes(sum(1<<anchors.index(name) for name in names.split(', '))
                    for names in re.findall(r'\[([^\]]+)\]',table[1]))
    assert encoded==ANCHOR_SETS
    paths={HERE/'verify.py',contract_file,SEED/'inputs-sha256.json',PARENT/'verify.py',*sources}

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
    for row in layer['functions']:
        row['unit']='Controls'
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
