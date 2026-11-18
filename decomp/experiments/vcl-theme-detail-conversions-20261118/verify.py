"""Verify the editable Delphi button and toolbar theme details."""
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
from capstone.x86_const import X86_OP_MEM, X86_REG_ECX

D, ROOT, vcl, read, sha = drag.D, drag.ROOT, drag.vcl, drag.read, drag.sha
PROP, FINALLY = drag.PROP, drag.FINALLY
MODULE = 'vcl-theme-detail-conversions'
REPORT = HERE.relative_to(ROOT).as_posix()+'/proof.json'
CARRIER = 'pascal-vcl-142'
ENTRY = 'VCLProbe142.dpr'
OBSERVATIONS = drag.workarea.queries.OBSERVATIONS
RTL = drag.CATALOG
GEOMETRY = drag.workarea.queries.geometry
SEED = HERE.parent/'vcl-control-alignment-20261118'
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
        assert padding==method['padding'] and padding in ('90','8d4000')
        assert chunks==[dict(start=va,end=end)] and len(graph['frames'])==0
        indexed = sum(c['end']-c['start'] for c in chunks)
        rows.append(dict(method,native=raw.hex(),native_graph=graph,
                         boundary=dict(next_entry=upper),
                         indexed_bytes=indexed,outside_index_bytes=size-indexed))
    return rows


def result_layout(code, at, element):
    assert code[:3]==bytes((0xC6,0x01,element))
    instructions=decode(code,at)
    writes={(item.mem.disp,item.size) for ins in instructions if ins.mnemonic=='mov'
            for item in ins.operands[:1] if item.type==X86_OP_MEM and item.mem.base==X86_REG_ECX}
    assert writes=={(0,1),(4,4),(8,4)}
    return dict(result_register='ECX',selector_register='EDX',span=12,
                element=dict(offset=0,width=1),part=dict(offset=4,width=4),state=dict(offset=8,width=4))


def prove(native,compiled,map_text,rows):
    vcl.prior.class_identity(compiled,native,'TThemeServices')
    symbol='Themes.TThemeServices.GetElementDetails'
    assert {r['symbol'] for r in rows}=={symbol}
    publics={r['address'] for r in vcl.base.b.b.b.map_entries(map_text,compiled)
             if r['segment']==1 and r['symbol']==symbol}
    owners=code_symbols(map_text,compiled,'Themes',allow_methods=True)
    assert len(publics)>1 and publics<=owners.keys()
    bounds=vcl.prior.managed.bounded
    results=[]
    for row in rows:
        va, size = row['va'],row['size']
        raw=bytes.fromhex(row['native'])
        prefix=bytes((0xC6,0x01,row['discriminator']))
        at,=[at for at in publics if image_bytes(compiled,at,len(prefix))==prefix]
        code,graph=bounds(compiled,at,owners[at]['upper_bound'],0)
        assert len(code)==size and not graph['frames']
        layout=result_layout(raw,va,row['discriminator'])
        assert layout==result_layout(code,at,row['discriminator'])
        patches=vcl.base.p.prove_body(code,at,compiled,raw,va,native,{})
        assert {p['evidence'] for p in patches}=={'same_internal_instruction'}
        link=dict(row,name=row['method'],map_symbol=symbol,compiled_va=at,code=code.hex(),
                  compiled_sha256=sha(code),graph=graph,patches=patches,abi=layout,
                  instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[],
                  status='full_pascal_exact')
        assert replay_link(code,at,compiled,va,vcl.proof(link))==raw
        results.append(link)
    size=sum(r['size'] for r in results)
    return dict(schema=1,module=MODULE,functions=results,matched_count=len(results),
                full_native_bytes=size,indexed_bytes=size,outside_index_bytes=0,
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
    source=recover/CARRIER/'Themes.pas'
    data=source.read_text(encoding='latin1')
    element_names=re.search(r'TThemedElement = \(([^)]+)\)',data)[1]
    elements=[s.strip() for s in element_names.split(',')]
    assert re.search(r'TThemedElementDetails = record\s+Element: TThemedElement;\s+Part,\s+State: Integer;',data)
    for row in rows:
        overload=row['source_overload']
        signature=f"function {row['method']}(Detail: {overload}): TThemedElementDetails;"
        body,=re.findall(rf'(?ms)^{re.escape(signature)}.*?(?=^end;)',data)
        assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)
        assert f"Result.Element := {row['element']};" in body
        assert row['element']==elements[row['discriminator']]
    seed,=[r for r in manifest['pascal_layers'] if r.get('module')=='vcl-control-alignment']
    sources=[recover/r['path'] for r in seed['sources']]
    inherited=read(SEED/'inputs-sha256.json')
    paths={HERE/'verify.py',contract_file,SEED/'inputs-sha256.json',*sources}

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
    assert any(p.stat().st_size>1024 for p in out.rglob('Themes.dcu'))
    report=prove(native,compiled,(out/CARRIER/'build/VCLProbe142.map').read_text(),rows)
    encoded=vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins()==before
    layer=PROP.core.base.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=MODULE,claim=contract['claim'])
    for row in layer['functions']:
        row['unit']='Themes'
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
