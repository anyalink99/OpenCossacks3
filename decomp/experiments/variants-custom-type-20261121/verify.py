"""Reproduce custom Variant OLE conversion and removal from the type registry."""
import argparse
import importlib.util
from pathlib import Path
import re
from uuid import uuid4

HERE = Path(__file__).resolve().parent
BASE = HERE.parent/'variants-error-paths-20261121/verify.py'
spec = importlib.util.spec_from_file_location('_custom_variant_producer', BASE)
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
old = base.old
D,ROOT,PROJECT,MODULE = old.D,old.ROOT,base.PROJECT,HERE.name
CLASS,UNIT = 'TCustomVariantType',base.UNIT
META = D/'reference/delphi_metadata.json'
LAYERS = PROJECT/'project-manifest/layers'
RAISE = LAYERS/'0229-pascal-fast-script-98af.json'
FIND = LAYERS/'0225-pascal-fast-script-98af.json'
read, encode, image, sha = base.read,base.encode,base.image,base.sha
TARGETS = (
    ('CastToOle', 0x42065C, 57, 32, 0x420698),
    ('Destroy', 0x420698, 138, -4, 0x420724),
)


def inputs():
    hashes=base.inputs()
    hashes.update({path.relative_to(D).as_posix():sha(path.read_bytes())
                   for path in (BASE,META,RAISE,FIND,Path(__file__).resolve())})
    return hashes


def symbol_for(name):
    return UNIT+'.'+CLASS+'.'+name


def abi(compiled,native,names,entries,accepted):
    bindings,_ = old.stock_bindings(compiled,native,names)
    imports_c,imports_n = old.prior.imports(compiled),old.prior.imports(native)
    reverse = {q['address']:q['symbol'] for q in entries}
    storage,owners = old.native_abi.runtime_storage(compiled,native,names,reverse,imports_c,imports_n)
    for label,va in (('LVarTypeSync',0x8FFCE4),('LVarTypes',0x8FFCE0)):
        ca = names[UNIT+'.'+label]
        assert storage[ca]==va and bindings.setdefault(ca,va)==va
    for symbol,va in (('EnterCriticalSection',0x40818C),('LeaveCriticalSection',0x408364)):
        ca=names['Windows.'+symbol]
        assert old.native_abi.import_identity(compiled,ca,imports_c) == ('kernel32.dll',symbol)
        assert old.native_abi.import_identity(native,va,imports_n) == ('kernel32.dll',symbol)
        assert bindings.setdefault(ca,va)==va

    anchors=[]
    for va,path in ((0x420744,RAISE),(0x4207C4,FIND)):
        row, = [q for q in read(path)['functions'] if q['va']==va]
        at,size,link=names[row['map_symbol']],row['size'],row['link_proof']
        assert accepted[va]['ranges']==[[va,va+size]]
        code,raw=image(compiled,at,size),image(native,va,size)
        assert old.replay_link(code,at,compiled,va,link)==raw
        assert bindings.setdefault(at,va)==va
        for p in link['patches']:
            if p['evidence']=='pinned_symbol_binding':
                a,b=p['compiled_target'],p['native_target']
                assert bindings.setdefault(a,b)==b
        anchors.append(dict(va=va,compiled_va=at,symbol=row['map_symbol'],size=size,native_sha256=sha(raw)))
    sentinel = names[UNIT+'.CInvalidCustomVariantType']
    assert image(compiled,sentinel,4)==image(native,0x8F2FEC,4)==b'\xff'*4
    assert bindings.get(sentinel,0x8F2FEC)==0x8F2FEC
    bindings[sentinel]=0x8F2FEC
    support='System.@ClassDestroy'
    ca=names[support]
    at=0x40493C
    assert re.search(r'\bsystem\.@ClassDestroy_0040493C\s*$',base.IDR.read_text(),re.I|re.M)
    assert base.runtime.normalized(compiled,image(compiled,ca,24),ca)==base.runtime.normalized(native,image(native,at,24),at)
    assert bindings.setdefault(ca,at)==at
    return bindings,owners,anchors


def recover(native,index,manifest,pins,home):
    seed, = [q for q in manifest['pascal_layers'] if q.get('module')==old.MODULE]
    compiled,text,entries=base.compile_sources(home,seed)
    names={q['symbol']:q['address'] for q in entries}
    bounds=old.code_symbols(text,compiled,UNIT,allow_methods=True)
    ledger=read(ROOT/'recovery/accepted.json')['functions']
    accepted={q['va']:q for q in ledger}
    bindings,storage,anchors=abi(compiled,native,names,entries,accepted)
    meta=read(META)
    assert meta['input_sha256']==sha(native.__data__)
    cls, = [q for q in meta['classes'] if q['name']==CLASS]
    nv=cls['vmt']
    cv, = [table for table in old.prior.base.meta.vmts(compiled,CLASS)
           if all(old.prior.ptr(compiled,table+slot)==names[symbol_for(name)] for name,_,_,slot,_ in TARGETS)]
    assert old.prior.ptr(compiled,cv-40)==old.prior.ptr(native,nv-40)==cls['size']
    source=base.SOURCE.read_text(encoding='latin1')
    assert 'CInvalidCustomVariantType: TCustomVariantType = TCustomVariantType($FFFFFFFF);' in source
    assert 'LVarTypes[VarType - CMinVarType] := CInvalidCustomVariantType;' in source
    source=source.splitlines()
    occupied=[(q['va'],q['va']+q['size']) for l in [manifest['pascal'],*manifest['pascal_layers']]
              if l.get('module')!=MODULE for q in l['functions']]
    layer=dict(seed,module=MODULE,origin='recovered_pascal',
               claim='Custom Variant type cleanup and OLE conversion with the registered type ABI.',functions=[])
    proofs=[]
    receipt=(HERE/'proof.json').relative_to(ROOT).as_posix()
    handler,nhandler=names['System.@HandleFinally'],0x404D1C
    line_table=base.scene.line_table(text,compiled,UNIT)
    for name,va,size,slot,upper in TARGETS:
        symbol=symbol_for(name)
        at, = {q['address'] for q in entries if q['symbol']==symbol and q['segment']==1}
        assert [q['symbol'] for q in entries if q['address']==at and q['segment']==1]==[symbol]
        for pe,table,target in ((compiled,cv,at),(native,nv,va)):
            assert old.relocation_types(pe).get(table+slot)==3 and old.prior.ptr(pe,table+slot)==target
        assert bounds[at]['upper_bound']-at==upper-va
        code,cg=old.prior.managed.bounded(compiled,at,bounds[at]['upper_bound'],handler)
        raw,ng=old.prior.managed.bounded(native,va,upper,nhandler)
        assert len(code)==len(raw)==size
        patches=old.prove_body(code,at,compiled,raw,va,native,bindings,finally_handlers=(nhandler,))
        proof=dict(schema=1,native_va=va,compiled_va=at,size=size,compiled_sha256=sha(code),native_sha256=sha(raw),
                   instruction_sizes=[q.size for q in old.decode(code,at)],patches=patches,compiled_finally_handlers=[handler])
        assert old.replay_link(code,at,compiled,va,proof)==raw
        end=va+size
        assert not any(lo<end and va<hi for lo,hi in occupied)
        assert all(q['va']==va and q['ranges']==[[va,end]] and receipt in q['proof_sources']
                   for q in ledger if any(lo<end and va<hi for lo,hi in q['ranges']))
        chunks=index['ranges'].get(str(va),{}).get('chunks',[])
        assert all(va<=q['start']<q['end']<=end for q in chunks)
        assert not any(q['start']<end and va<q['end'] for key,r in index['ranges'].items() if int(key)!=va for q in r['chunks'])
        indexed=sum(q['end']-q['start'] for q in chunks)
        decl, = [i for i,line in enumerate(source,1) if re.match(r'^(?:procedure|function|destructor) '+CLASS+r'\.'+name+r'\b',line)]
        stop=next(i for i,line in enumerate(source,1) if i>decl and line=='end;')
        lines=sorted({line for pos,line in line_table if at<=pos<at+size})
        assert lines and all(decl<=line<=stop for line in lines)
        row=dict(unit=UNIT,name=CLASS+'.'+name,map_symbol=symbol,va=va,size=size,indexed_bytes=indexed,
                 instructions=len(proof['instruction_sizes']),link_proof=proof,baseline_sha256=sha(raw),
                 file_offset=native.get_offset_from_rva(va-manifest['image_base']))
        layer['functions'].append(row)
        proofs.append(dict(**proof,va=va,name=row['name'],symbol=symbol,map_symbol=symbol,source_lines=lines,
                           compiled_graph=cg,native_graph=ng,code=code.hex(),native=raw.hex(),owner_vmt_slot=slot,
                           indexed_bytes=indexed,outside_index_bytes=size-indexed,native_chunks=chunks,status='full_pascal_exact'))
        print(symbol,size,'bytes verified',flush=True)
    total,indexed=(sum(q[key] for q in proofs) for key in ('size','indexed_bytes'))
    doc=dict(module=MODULE,functions=proofs,accepted_count=len(proofs),full_native_bytes=total,indexed_bytes=indexed,
             outside_index_bytes=total-indexed,owner=dict(compiled_vmt=cv,native_vmt=nv,size=cls['size']),storage=storage,
             witnesses=anchors,sources={q['path']:q['sha256'] for q in seed['sources']},
             pins={k:v for k,v in pins.items() if k!='manifest_sha256'},source_edit_tested=False,runtime_tested=False)
    return layer,doc


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    args=parser.parse_args()
    native,index,manifest,pins=old.base.p.inputs()
    before=inputs()
    layer,doc=recover(native,index,manifest,pins,ROOT/'.local'/('varclass-'+uuid4().hex[:6]))
    assert before==inputs()
    proof, inventory=HERE/'proof.json',HERE/'inputs-sha256.json'
    present=[q for q in manifest['pascal_layers'] if q.get('module')==MODULE]
    if args.install:
        assert not present and not proof.exists() and not inventory.exists()
        manifest['pascal_layers'].append(layer)
        (PROJECT/'project.json').write_bytes(encode(manifest))
        proof.write_bytes(encode(doc))
        inventory.write_bytes(encode(before))
    else:
        assert present==[layer] and proof.read_bytes()==encode(doc) and inventory.read_bytes()==encode(before)


if __name__=='__main__':
    main()
