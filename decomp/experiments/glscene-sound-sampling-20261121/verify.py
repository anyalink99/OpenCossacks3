"""Prove GLScene sampling assignment and its inherited destructor ABI."""
import argparse
import dataclasses
import importlib.util
from pathlib import Path
import re
import shutil
from uuid import uuid4

HERE = Path(__file__).resolve().parent
OLD = HERE.parent / 'fast-sound-159/verify.py'
spec = importlib.util.spec_from_file_location('_sound_sampling_159', OLD)
old = importlib.util.module_from_spec(spec)
spec.loader.exec_module(old)
D, ROOT, MODULE = old.D, old.ROOT, HERE.name
PROJECT = D/'recovered'
META = D/'reference/delphi_metadata.json'
RTL = D/'reference/library_matches.json'
IDR = HERE.parent/'ui-synedit-20261116c/native-identities.map'
RUNTIME = HERE.parent/'save-replay-01/runtime_identity.py'
runtime = old.load('_sound_destructor_abi', RUNTIME)
SOURCE = PROJECT/old.UNIT/'GLSoundFileObjects.pas'
UNIT, CLASS = 'GLSoundFileObjects', 'TGLSoundSampling'
read, encode, image, sha = old.read, old.encode, old.image_bytes, old.sha
from graph_link import bounded_body

TARGETS = (
    ('Destroy', 0x5130B8, 37, -4, 0x5130E0, 'Assign'),
    ('Assign', 0x5130E0, 58, 8, 0x51311C, 'GetOwner'),
)


def inputs():
    pins = old.input_hashes()
    pins.update({path.relative_to(D).as_posix():sha(path.read_bytes())
                 for path in (RTL, IDR, RUNTIME, OLD, Path(__file__).resolve())})
    return pins


def compiler(home, seed):
    home.mkdir()
    cfg = dict(seed)
    for key in ('compiler', 'library_directory'):
        cfg[key] = str((PROJECT/cfg[key]).resolve())
    for key in ('libraries', 'compiler_support'):
        cfg[key] = [dict(q,path=str((PROJECT/q['path']).resolve())) for q in cfg.get(key,[])]
    for row in seed['sources']:
        target = home/row['path']
        target.parent.mkdir(parents=True,exist_ok=True)
        shutil.copyfile(PROJECT/row['path'],target)
        assert sha(target.read_bytes()) == row['sha256']
    c = old.prior.base.carrier_compile.compile_carrier(home,cfg)
    text = (home/old.UNIT/'build/SoundProbe159.map').read_text()
    return c,text,old.prior.base.b.b.b.map_entries(text,c)


def cfg_rows(value):
    return value if isinstance(value,dict) else [dataclasses.asdict(row) for row in value]


def recover(native, index, manifest, pins, home):
    seed, = [q for q in manifest['pascal_layers'] if q.get('module') == old.MODULE]
    compiled,text,entries = compiler(home,seed)
    names = {q['symbol']:q['address'] for q in entries}
    bounds = old.code_symbols(text,compiled,UNIT,allow_methods=True)
    classes = read(META)['classes']
    cv,nv,owner,extent = old.class_pair(compiled,native,classes,CLASS,'TOSWSoundSampling')
    cp,np,parent,_ = old.class_pair(compiled,native,classes,'TPersistent','TPersistent')
    assert extent == 20 and owner['parent_name'] == parent['name']
    assert all(old.prior.ptr(pe, old.prior.ptr(pe, table-36)) == parent_table
               for pe,table,parent_table in ((compiled,cv,cp),(native,nv,np)))
    properties = [old.property_field(owner,name,offset,'Integer')
                  for name,offset in (('Frequency',8),('NbChannels',12),('BitsPerSample',16))]
    bindings = {cv-76:nv-76}
    for pe,table in ((compiled,cv),(native,nv)):
        assert old.slot(pe,table,-76) == table
    rtl = read(RTL)
    assert rtl['input_sha256'] == sha(native.__data__)
    for label,va in (('@BeforeDestruction',0x404954),('@ClassDestroy',0x40493C),('@IsClass',0x40470C)):
        name = 'System.'+label
        at = names[name]
        if label == '@ClassDestroy':
            labels = re.findall(r'\bSystem\.@ClassDestroy_([0-9A-Fa-f]{8})\s*$', IDR.read_text(), re.I | re.M)
            assert {int(x, 16) for x in labels} == {va}
            size = max(q['end'] for q in index['ranges'][str(va)]['chunks']) - va
            code, raw = image(compiled,at,size),image(native,va,size)
            assert runtime.normalized(compiled,code,at) == runtime.normalized(native,raw,va)
        else:
            assert {int(q['address'],16) for q in rtl['matches']+rtl['identities'] if q['symbol'] == name} == {va}
        bindings[at] = va
    for label,slot in (('Destroy',-4),('Assign',8)):
        at,va = old.slot(compiled,cp,slot),old.slot(native,np,slot)
        assert at == names['Classes.TPersistent.'+label]
        bindings[at] = va
    source = SOURCE.read_text(encoding='latin1').splitlines()
    table, = re.findall(r'(?is)Line numbers for GLSoundFileObjects\([^\n]+\).*?(?=\nLine numbers for |\Z)',text)
    origin = compiled.OPTIONAL_HEADER.ImageBase+next(s.VirtualAddress for s in compiled.sections if s.Characteristics&0x20)
    line_pairs = [(origin+int(p,16),int(n)) for n,p in re.findall(r'(\d+)\s+0001:([0-9a-fA-F]{8})',table)]
    ledger = read(ROOT/'recovery/accepted.json')['functions']
    occupied = [(q['va'],q['va']+q['size']) for layer in [manifest['pascal'],*manifest['pascal_layers']]
                if layer.get('module') != MODULE for q in layer['functions']]
    layer = dict(seed,module=MODULE,claim='Typed GLScene sound-sampling assignment and destructor override.',
                 origin='recovered_pascal',functions=[])
    rows = []
    receipt = (HERE/'proof.json').relative_to(ROOT).as_posix()
    for name,va,size,slot,upper,following in TARGETS:
        symbol = f'{UNIT}.{CLASS}.{name}'
        at, next_at = names[symbol], names[f'{UNIT}.{CLASS}.{following}']
        assert bounds[at]['upper_bound'] == next_at and next_at-at == upper-va
        assert old.slot(compiled,cv,slot) == at and old.slot(native,nv,slot) == va
        assert [q['symbol'] for q in entries if q['segment']==1 and q['address']==at] == [symbol]
        code,cg = bounded_body(compiled,at,next_at,profile='recovery')
        raw,ng = bounded_body(native,va,upper,profile='recovery')
        assert len(code)==len(raw)==size
        patches = old.prove_body(code,at,compiled,raw,va,native,bindings)
        link = dict(schema=1,native_va=va,compiled_va=at,size=size,compiled_sha256=sha(code),native_sha256=sha(raw),
                    instruction_sizes=[q.size for q in old.decode(code,at)],patches=patches,compiled_finally_handlers=[])
        assert old.replay_link(code,at,compiled,va,link) == raw
        decl, = [i for i,line in enumerate(source,1) if re.match(r'^(?:destructor|procedure) '+CLASS+r'\.'+name+r'\b',line)]
        stop = next(i for i,line in enumerate(source,1) if i>decl and line=='end;')
        lines = sorted({line for pos,line in line_pairs if at<=pos<at+size})
        assert lines and all(decl <= line <= stop for line in lines)
        end = va+size
        assert not any(lo<end and va<hi for lo,hi in occupied)
        assert not any(q['start']<end and va<q['end'] for row in index['ranges'].values() for q in row['chunks'])
        assert all(q['va']==va and q['ranges']==[[va,end]] and receipt in q['proof_sources']
                   for q in ledger if any(lo<end and va<hi for lo,hi in q['ranges']))
        row = dict(unit=UNIT,name=CLASS+'.'+name,map_symbol=symbol,va=va,size=size,indexed_bytes=0,
                   instructions=len(link['instruction_sizes']),link_proof=link,baseline_sha256=sha(raw),
                   file_offset=native.get_offset_from_rva(va-manifest['image_base']))
        layer['functions'].append(row)
        rows.append(dict(**link,va=va, name=row['name'],symbol=symbol,map_symbol=symbol,source_lines=lines,
                         code=code.hex(),native=raw.hex(),compiled_graph=cfg_rows(cg),native_graph=cfg_rows(ng),
                         owner_slot=slot, indexed_bytes=0,outside_index_bytes=size,native_chunks=[],status='full_pascal_exact'))
        print(symbol,size,'bytes verified',flush=True)
    total = sum(q['size'] for q in rows)
    doc = dict(module=MODULE,functions=rows,accepted_count=len(rows),full_native_bytes=total,indexed_bytes=0,
               outside_index_bytes=total,owner=dict(compiled_vmt=cv,native_vmt=nv,instance_size=extent,properties=properties),
               parent=dict(compiled_vmt=cp,native_vmt=np),sources={q['path']:q['sha256'] for q in seed['sources']},
               pins={k:v for k,v in pins.items() if k!='manifest_sha256'},source_edit_tested=False,runtime_tested=False)
    return layer,doc


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    args = parser.parse_args()
    native,index,manifest,pins = old.prior.base.p.inputs()
    pinned = inputs()
    layer,doc = recover(native,index,manifest,pins,ROOT/'.local'/('snd-'+uuid4().hex[:7]))
    assert pinned == inputs()
    saved,inventory = HERE/'proof.json',HERE/'inputs-sha256.json'
    current = [l for l in manifest['pascal_layers'] if l.get('module') == MODULE]
    if args.install:
        assert not current and not saved.exists() and not inventory.exists()
        manifest['pascal_layers'].append(layer)
        (PROJECT/'project.json').write_bytes(encode(manifest))
        saved.write_bytes(encode(doc))
        inventory.write_bytes(encode(pinned))
    else:
        assert current == [layer] and saved.read_bytes() == encode(doc) and inventory.read_bytes() == encode(pinned)


if __name__ == '__main__':
    main()
