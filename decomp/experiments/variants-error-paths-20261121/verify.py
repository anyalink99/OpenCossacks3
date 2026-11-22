"""Reproduce typed Delphi Variant array and conversion error paths."""
import argparse
import importlib.util
from pathlib import Path
import re
import shutil
import sys
from uuid import uuid4

HERE = Path(__file__).resolve().parent
OLD = HERE.parent/'fast-script-98af'
sys.path.insert(0, str(OLD))


def load(name,path):
    spec = importlib.util.spec_from_file_location(name,path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


old = load('_variant_errors_old', OLD/'verify.py')
D,ROOT,MODULE = old.D,old.ROOT,HERE.name
PROJECT = D/'recovered'
SOURCE = PROJECT/old.UNIT/'VariantView98af.pas'
SYS_CONST = D/'reference/delphi7/Source/Rtl/Sys/SysConst.pas'
SYSTEM = D/'reference/delphi7/Source/Rtl/Sys/System.pas'
IDR = HERE.parent/'ui-synedit-20261116c/native-identities.map'
SCENE = HERE.parent/'glscene-scene-batch-20261025/build.py'
RUNTIME = HERE.parent/'save-replay-01/runtime_identity.py'
META = D/'reference/delphi_metadata.json'
scene = load('_variant_error_classes',SCENE)
runtime = load('_variant_error_runtime_shape',RUNTIME)
read,encode,image,sha = old.read,old.encoded,old.image_bytes,old.sha
UNIT = 'VariantView98af'
TARGETS = (
    ('VarArrayCreateError',0x419494,84,0x4194E8,'variants.sub_00419494'),
    ('HandleConversionException',0x41977C,132,0x419800,'variants.HandleConversionException'),
)


def inputs():
    inventory = OLD/'inputs-sha256.json'
    values = read(inventory)
    for path,digest in values.items():
        assert sha((D/path).read_bytes()) == digest
    values.update({path.relative_to(D).as_posix():sha(path.read_bytes())
                   for path in (inventory,SYS_CONST,SYSTEM,IDR,SCENE,RUNTIME,META,Path(__file__).resolve())})
    return values


def compile_sources(home,seed):
    home.mkdir()
    cfg = dict(seed)
    for key in ('compiler','library_directory'):
        cfg[key] = str((PROJECT/cfg[key]).resolve())
    for key in ('libraries','compiler_support'):
        cfg[key] = [dict(item,path=str((PROJECT/item['path']).resolve())) for item in cfg.get(key,[])]
    for row in seed['sources']:
        target = home/row['path']
        target.parent.mkdir(parents=True,exist_ok=True)
        shutil.copyfile(PROJECT/row['path'],target)
        assert sha(target.read_bytes()) == row['sha256']
    compiled = old.base.carrier_compile.compile_carrier(home,cfg)
    text = (home/old.UNIT/'build/VariantProbe98af.map').read_text()
    return compiled,text,old.base.b.b.b.map_entries(text,compiled)


def services(compiled,native,entries,idr,bindings):
    result = []
    symbol, va = 'System.AcquireExceptionObject', 0x402FD0
    assert idr[symbol.casefold()] == {va} and idr['_unit1.@gettls'] == {0x407D4C}
    at, = {q['address'] for q in entries if q['symbol'] == symbol and q['segment'] == 1}
    system = SYSTEM.read_text(encoding='latin1')
    assert 'Result := PRaiseFrame(RaiseListPtr)^.ExceptObject;' in system
    assert 'PRaiseFrame(RaiseListPtr)^.ExceptObject := nil;' in system
    # The executable uses a stack result and the DLL uses EBX. Match the
    # same TLS access sequence, object field, clearing store and nil return.
    code, raw = image(compiled,at,49), image(native,va,60)
    for pe,start,data,positions,tls in ((compiled,at,code,(2,16,30),0x405080),
                                       (native,va,raw,(1,15,32),0x407D4C)):
        calls = [q for q in old.decode(data,start) if q.mnemonic == 'call']
        assert tuple(q.address-start for q in calls) == positions
        assert {q.operands[0].imm for q in calls} == {tls}
    assert code[27:30] == bytes.fromhex('8b5e08') and code[35:49] == bytes.fromhex('33c0894608eb0233db8bc35e5bc3')
    assert raw[26:32] == bytes.fromhex('8b4008890424') and raw[43:60] == bytes.fromhex('33d2895008eb0533c08904248b04245ac3')
    assert bindings.setdefault(at,va) == va
    result.append(dict(symbol=symbol,compiled_va=at,native_va=va,size=len(raw),native_sha256=sha(raw)))

    symbol, va, size = UNIT+'.VarResultCheck', 0x419748, 51
    assert va in idr['variants.varresultcheck']
    raw = image(native,va,size)
    at, = {q['address'] for q in entries if q['symbol'] == symbol and q['segment'] == 1
           and image(compiled,q['address'],7) == raw[:7]}
    code = image(compiled,at,size)
    assert runtime.normalized(compiled,code,at) == runtime.normalized(native,raw,va)
    assert bindings.setdefault(at,va) == va
    result.append(dict(symbol=symbol,compiled_va=at,native_va=va,size=size,native_sha256=sha(raw)))
    return result


def error_data(compiled,native,names,bindings):
    text, = re.findall(r"^\s*SVarArrayCreate\s*=\s*'([^']+)';", SYS_CONST.read_text(encoding='latin1'),re.M)
    resource = []
    for pe,at,module in ((compiled,0x4145B0,names['SysInit.HInstance']),(native,0x8FC180,0x8FD668)):
        assert old.relocation_types(pe).get(at) == 3
        descriptor = old.prior.ptr(pe,at)
        assert old.resource_string_identity(pe,descriptor) == (module,{0:text})
        resource.append(dict(slot=at,descriptor=descriptor,module=module,text=text))
    bindings[resource[0]['slot']] = resource[1]['slot']
    metadata = read(META)
    assert metadata['input_sha256'] == sha(native.__data__)
    classes = []
    for name,a,b in (('ERangeError',0x40586C,0x40B26C),('EOverflow',0x405A28,0x40B428),
                     ('EConvertError',0x405B90,0x40B590),('EVariantArrayCreateError',0x40E098,0x418FFC)):
        owners = []
        for pe,cell in ((compiled,a),(native,b)):
            relocs = old.relocation_types(pe)
            table = old.prior.ptr(pe,cell)
            assert relocs.get(cell) == relocs.get(table-76) == 3 and old.prior.ptr(pe,table-76) == table
            string = old.prior.ptr(pe,table-44)
            assert image(pe,string,1+len(name)) == bytes([len(name)])+name.encode('ascii')
            owners.append(dict(cell=cell,vmt=table,size=old.prior.ptr(pe,table-40)))
        original, = [q for q in metadata['classes'] if q['name']==name and q['vmt']==owners[1]['vmt']]
        assert owners[0]['size']==owners[1]['size']==original['size']
        assert bindings.setdefault(a,b)==b
        classes.append(dict(name=name,owners=owners))
    return resource,classes


def recover(native,index,manifest,pins,home):
    seed, = [q for q in manifest['pascal_layers'] if q.get('module')==old.MODULE]
    compiled,text,entries = compile_sources(home,seed)
    names = {q['symbol']:q['address'] for q in entries}
    idr = {}
    for label,va in re.findall(r'^\s*0001:[0-9A-Fa-f]+\s+(\S+)_([0-9A-Fa-f]{8})\s*$', IDR.read_text(),re.M):
        idr.setdefault(label.casefold(),set()).add(int(va,16))
    bindings,_ = old.stock_bindings(compiled,native,names)
    svc = services(compiled,native,entries,idr,bindings)
    resource,classes = error_data(compiled,native,names,bindings)
    bounds = old.code_symbols(text,compiled,UNIT,allow_methods=True)
    ledger = read(ROOT/'recovery/accepted.json')['functions']
    occupied = [(q['va'],q['va']+q['size']) for l in [manifest['pascal'],*manifest['pascal_layers']]
                if l.get('module')!=MODULE for q in l['functions']]
    src = SOURCE.read_text(encoding='latin1').splitlines()
    layer = dict(seed,module=MODULE,claim='Preserve the typed Delphi Variant error and conversion paths.',
                 origin='recovered_pascal',functions=[])
    rows = []
    cf,nf = names['System.@HandleFinally'],0x404D1C
    receipt = (HERE/'proof.json').relative_to(ROOT).as_posix()
    for label,va,size,upper,native_label in TARGETS:
        symbol = UNIT+'.'+label
        assert idr[native_label.casefold()] == {va}
        at, = {q['address'] for q in entries if q['symbol']==symbol and q['segment']==1}
        assert bounds[at]['upper_bound']-at == upper-va
        code,cg = old.prior.managed.bounded(compiled,at,bounds[at]['upper_bound'],cf)
        raw,ng = old.prior.managed.bounded(native,va,upper,nf)
        assert len(code)==len(raw)==size
        patches = old.prove_body(code,at,compiled,raw,va,native,bindings,finally_handlers=(nf,))
        proof = dict(schema=1,native_va=va,compiled_va=at,size=size,compiled_sha256=sha(code),native_sha256=sha(raw),
                     instruction_sizes=[q.size for q in old.decode(code,at)],patches=patches,compiled_finally_handlers=[cf])
        assert old.replay_link(code,at,compiled,va,proof)==raw
        decl = max(i for i,line in enumerate(src,1) if re.match(r'^procedure '+label+r'\b',line))
        stop = next(i for i,line in enumerate(src,1) if i>decl and line=='end;')
        lines = sorted({line for pos,line in scene.line_table(text,compiled,UNIT) if at<=pos<at+size})
        assert lines and all(decl<=line<=stop for line in lines)
        assert not any(line.strip().casefold()=='asm' for line in src[decl-1:stop])
        end=va+size
        assert not any(lo<end and va<hi for lo,hi in occupied)
        assert all(q['va']==va and q['ranges']==[[va,end]] and receipt in q['proof_sources']
                   for q in ledger if any(lo<end and va<hi for lo,hi in q['ranges']))
        chunks = index['ranges'].get(str(va),{}).get('chunks',[])
        assert all(va<=q['start']<q['end']<=end for q in chunks)
        assert not any(q['start']<end and va<q['end'] for owner,r in index['ranges'].items() if int(owner)!=va for q in r['chunks'])
        indexed = sum(q['end']-q['start'] for q in chunks)
        layer['functions'].append(dict(unit=UNIT,name=label,map_symbol=symbol,va=va,size=size,indexed_bytes=indexed,
                                       instructions=len(proof['instruction_sizes']),link_proof=proof,baseline_sha256=sha(raw),
                                       file_offset=native.get_offset_from_rva(va-manifest['image_base'])))
        rows.append(dict(**proof,va=va,name=label,symbol=symbol,map_symbol=symbol,native_label=native_label,
                         code=code.hex(),native=raw.hex(),compiled_graph=cg,native_graph=ng,source_lines=lines,
                         indexed_bytes=indexed,outside_index_bytes=size-indexed,native_chunks=chunks,status='full_pascal_exact'))
        print(symbol,size,'bytes verified',flush=True)
    total,indexed = (sum(row[key] for row in rows) for key in ('size','indexed_bytes'))
    doc = dict(module=MODULE,functions=rows,accepted_count=len(rows),full_native_bytes=total,indexed_bytes=indexed,
               outside_index_bytes=total-indexed,retained_services=svc,resource=resource,exception_classes=classes,
               sources={q['path']:q['sha256'] for q in seed['sources']},pins={k:v for k,v in pins.items() if k!='manifest_sha256'},
               source_edit_tested=False,runtime_tested=False)
    return layer,doc


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    args=parser.parse_args()
    native,index,manifest,pins = old.base.p.inputs()
    before=inputs()
    layer,doc=recover(native,index,manifest,pins,ROOT/'.local'/('varerr-'+uuid4().hex[:6]))
    assert inputs()==before
    saved,inventory=HERE/'proof.json',HERE/'inputs-sha256.json'
    current=[q for q in manifest['pascal_layers'] if q.get('module')==MODULE]
    if args.install:
        assert not current and not saved.exists() and not inventory.exists()
        manifest['pascal_layers'].append(layer)
        (PROJECT/'project.json').write_bytes(encode(manifest))
        saved.write_bytes(encode(doc))
        inventory.write_bytes(encode(before))
    else:
        assert current==[layer] and saved.read_bytes()==encode(doc) and inventory.read_bytes()==encode(before)


if __name__=='__main__':
    main()
