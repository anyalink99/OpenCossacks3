"""Fresh standalone verification of the three observed VMT leaves, also used by the ledger."""
import argparse
from collections import defaultdict
from pathlib import Path
import sys
import tempfile

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
sys.path.insert(0,str(ROOT/'tools'))
from recovery_confirm_vmt import base,confirm_slot
from recovery_scan_inputs import read,digest,PROJECT,BASELINE,names_and_bounds

def verify(install=False):
    observations=read(HERE/'vmt-replay.json')['proved']
    assert len({r['va'] for r in observations})==len(observations)==3
    project=read(PROJECT/'project.json')
    layers=[project['pascal'],*project['pascal_layers']]
    native=base.engine.load_image()
    meta=read(ROOT/'decomp/reference/delphi_metadata.json')
    assert meta['input_sha256']==BASELINE
    _,owners,spans,_=names_and_bounds()
    batches=defaultdict(list)
    for r in observations: batches[r['seed']].append(r)
    report_path=(HERE/'proof.json').relative_to(ROOT).as_posix()
    ledger=read(ROOT/'recovery/accepted.json')
    blocked=[(a,b) for r in ledger['functions'] if report_path not in r['proof_sources'] for a,b in r['ranges']]
    blocked.extend((f['va'],f['va']+f['size']) for l in layers if not l.get('module','').startswith(HERE.name+'-vmt-') for f in l['functions'])
    proofs=[]
    pins=read(HERE.parent/'variants-array-info-owner-20261121/inputs-sha256.json')
    for p in [Path(__file__),HERE/'vmt-replay.json',ROOT/'tools/recovery_confirm_vmt.py',ROOT/'tools/recovery_compile_group.py',
              ROOT/'tools/recovery_scan_strategies.py',ROOT/'decomp/reference/delphi_metadata.json']:
        pins[p.relative_to(ROOT).as_posix()]=digest(p.read_bytes())
    with tempfile.TemporaryDirectory(prefix='v',dir=ROOT/'.local') as temp:
        for num,(seed,rows) in enumerate(sorted(batches.items())):
            orig,=[l for l in layers if l.get('module')==seed]
            layer={k:v for k,v in orig.items() if k not in ('module','functions','skipped','claim')}
            home=Path(temp)/str(num)
            c,text=base.shared.compile_owned(base.helper,home,layer)
            entries=base.map_entries(text,c)
            bounds=base.MapBounds(text,c,entries)
            lines=base.engine.line_tables(text,c)
            functions=[]
            for r in rows:
                va=r['va'];unit,cls,method=r['symbol'].split('.')
                table=bounds.for_unit(unit)
                ca,=[k for k,m in table.items() if m['name'].lower()==cls+'.'+method]
                metadata,=[m for m in meta['classes'] if m['name'].lower()==cls and m['unit'].lower()==unit]
                assert confirm_slot((c,native),cls,r['slot']['offset'],ca,va,metadata)==r['slot']
                code,cg=base.graph(c,ca,table[ca]['upper_bound']);raw,ng=base.graph(native,va,owners[va])
                size=len(code)
                assert size==len(raw)==4 and owners[va]==va+size and code==raw
                assert not any(x<va+size and y>va for x,y in blocked)
                assert not any(x<va+size and y>va and a!=va for x,y,a in spans)
                parsed=base.engine.declarations.source_index(home/r['source'])
                decl=base.engine.declarations.source_owner(parsed,lines[unit],r['symbol'],ca,size)
                source=(home/r['source']).read_bytes()
                assert digest(source)==r['sha256'] and decl==r['declaration']
                charset=source.decode('latin1').splitlines()
                assert r['statement'] in [charset[i-1].strip() for i in decl['map_lines']]
                # Check the declared field width and Delphi return register against the full instruction.
                instructions=base.decode(code,ca);op=instructions[0];abi=r['abi']
                assert [[i.mnemonic,i.op_str] for i in instructions]==abi['instructions'] and len(instructions)==2 and instructions[1].mnemonic=='ret'
                field,=[o for o in op.operands if o.type==base.engine.capstone.x86.X86_OP_MEM]
                assert field.size==abi['width'] and field.mem.disp==abi['offset'] and field.mem.base==base.engine.capstone.x86.X86_REG_EAX and not field.mem.index
                if op.mnemonic=='mov':
                    assert op.operands[0].type==base.engine.capstone.x86.X86_OP_REG and op.reg_name(op.operands[0].reg)=={1:'al',4:'eax'}[field.size]
                    assert r['statement']=='Result := '+abi['field']+';'
                else: assert op.mnemonic=='inc' and field.size==4 and r['statement']=='Inc('+abi['field']+');'
                patches=base.prove_body(code,ca,c,raw,va,native,{})
                proof=dict(schema=1,compiled_va=ca,native_va=va,size=size,compiled_sha256=digest(code),
                    native_sha256=digest(raw),instruction_sizes=[i.size for i in instructions],patches=patches,compiled_finally_handlers=[])
                assert proof==r['link_proof'] and base.replay_link(code,ca,c,va,proof)==raw
                label=metadata['unit']+'.'+table[ca]['name']
                proofs.append(dict(proof,symbol=label,va=va,graph=cg,native_graph=ng,code=code.hex(),native=raw.hex(),
                    ownership=dict(vmt=r['slot'],abi=abi),source=dict(decl,path=r['source']),native_chunks=[dict(start=va,end=va+size)],
                    profile='ordinary',status='full_pascal_exact',indexed_bytes=size,outside_index_bytes=0))
                functions.append(dict(unit=metadata['unit'],name=table[ca]['name'],map_symbol=label,va=va,size=size,indexed_bytes=size,
                    baseline_sha256=digest(raw),file_offset=native.get_offset_from_rva(va-project['image_base']),instructions=len(instructions),link_proof=proof))
            layer.update(module=HERE.name+'-vmt-'+str(num),claim='Short Delphi field methods from paired virtual slots and fresh stock Pascal.',functions=functions)
            present=[l for l in layers if l.get('module')==layer['module']]
            if install:
                assert not present
                project['pascal_layers'].append(layer)
            else: assert present==[layer]
            for s in layer['sources']: pins['decomp/recovered/'+s['path']]=s['sha256']
    report=dict(module=HERE.name,functions=proofs,accepted_count=len(proofs),full_native_bytes=12,indexed_bytes=12,outside_index_bytes=0,
                pins=dict(binary_sha256=BASELINE,index_sha256=digest((ROOT/'decomp/reference/native_ranges.json').read_bytes())),
                source_edit_completed=False,runtime_tested=False)
    if install:
        assert not (HERE/'proof.json').exists()
        (PROJECT/'project.json').write_bytes(base.v.ENC(project))
        (HERE/'proof.json').write_bytes(base.encode(report))
        (HERE/'inputs-sha256.json').write_bytes(base.encode(pins))
    else: assert report==read(HERE/'proof.json') and pins==read(HERE/'inputs-sha256.json')
    print('Verified three VMT leaves, 12 unique bytes.',flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    verify(parser.parse_args().install)
