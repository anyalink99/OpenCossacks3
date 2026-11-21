"""Prove and install Delphi 7 file and allocator entry points in their original slots."""
import argparse
from bisect import bisect_right
from collections import defaultdict
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import shutil
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent


def load(path, name):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def read(path):
    return json.loads(path.read_bytes())


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def verify(work, select):
    shared_path = EXP/'delphi-file-dialog-20261120/verify.py'
    shared = load(shared_path, '_delphi_file_allocator')
    helper = shared.load(shared.RTL, '_delphi_file_allocator_inputs')
    v, require = helper.v, helper.require
    batch_path = EXP/'rtl-probe123-batch-20261120/verify.py'
    batch = load(batch_path, '_delphi_file_allocator_source')
    owner_path = EXP/'delphi-system-editable-runtime-20261121/source_owner.py'
    source_owner = load(owner_path, '_delphi_file_allocator_MAP_owner')
    witness_path = HERE/'system_witness.py'
    witness = load(witness_path, '_delphi_file_allocator_ABI')
    from address_link import address_fields, prove_body, replay_link
    from graph_link import bounded_body
    import d7_system_compile as compiler
    import d7_system_install as installer

    native, index, manifest, pins = v.s.base.p.inputs()
    config_path, proof_path, pin_path = (HERE/p for p in ('cases.json','proof.json','inputs-sha256.json'))
    cfg = read(config_path)
    ledger = ROOT/'recovery/accepted.json'
    project = v.D/'recovered'
    layers = manifest['pascal_layers']
    selected = [layer for layer in layers if layer.get('module') == HERE.name]
    if select:
        require(not selected and not proof_path.exists() and not pin_path.exists()
                and digest(ledger) == cfg['ledger_sha256']
                and digest(project/'project-manifest.json') == cfg['manifest_sha256'],
                'Different local ownership snapshot')
    retained = [manifest['pascal'], *(layer for layer in layers if layer not in selected)]
    proof_ref = proof_path.relative_to(ROOT).as_posix()
    owned = [(a,b) for row in read(ledger)['functions']
             if proof_ref not in row['proof_sources'] for a,b in row['ranges']]
    owned.extend((row['va'], row['va']+row['size'])
                 for layer in retained for row in layer['functions'])
    indexed = [(q['start'], q['end'], int(va)) for va, info in index['ranges'].items()
               for q in info['chunks']]
    native_maps = [ROOT/p for p in cfg['native_maps']]
    idr = defaultdict(set)
    for path in native_maps:
        for name, va in shared.IDR_LINE.findall(path.read_text(encoding='latin1')):
            idr[name.casefold()].add(int(va,16))
    native_starts = sorted({at for values in idr.values() for at in values} |
                           {int(va) for va in index['ranges']})
    settings = cfg['settings']
    build = dict(settings)
    for key in ('compiler','library_directory'):
        build[key] = str((project/settings[key]).resolve())
    for key in ('compiler_support','libraries'):
        build[key] = [dict(row,path=str((project/row['path']).resolve())) for row in settings[key]]
    source = work/settings['source_directory']/'System.pas'
    inputs = {Path(__file__),config_path,shared_path,batch_path,owner_path,witness_path,
              Path(compiler.__file__),Path(installer.__file__),*native_maps,
              v.D/'toolchain/c3/address_link.py', v.D/'toolchain/c3/graph_link.py'}
    for row in settings['sources']:
        path = Path(row['path'])
        inputs.add(project/path)
        target = work/path
        target.parent.mkdir(exist_ok=True,parents=True)
        shutil.copyfile(project/path,target)
        if target.suffix.casefold() in ('.pas','.inc'):
            reference = v.D/'reference/delphi7/Source/Rtl/Sys'/path.name
            require(target.read_bytes() == reference.read_bytes(), 'Different Delphi 7 RTL source')
            inputs.add(reference)
    compiled = compiler.compile_pascal(work,build)
    mp = source.parent/'build/D7SystemProbe.map'
    text = mp.read_text()
    entries = v.s.base.b.b.b.map_entries(text,compiled)
    mapped, _ = helper.symbols(entries)
    names = defaultdict(set)
    for row in entries:
        if row['segment'] == 1:
            names[row['address']].add(row['symbol'])
    compiled_starts = sorted(names)
    cimports, nimports = helper.import_thunks(compiled), helper.import_thunks(native)
    scoped, special_owners = witness.bindings(compiled,native,mapped,idr,source.read_text(encoding='latin1'),require)
    source_index = batch.source_index(source)
    lines = source_owner.line_table(text,compiled,source.name)
    reports, functions, passed = [], [], []

    def bound(pe, at, starts):
        upper = starts[bisect_right(starts,at)]
        code, fields = bounded_body(pe,at,upper,profile='recovery')
        instructions = v.decode(code,at)
        graph = dict(entry=at, end=at+len(code), upper_bound=upper, fields=[vars(f) for f in fields])
        return code,graph,instructions,address_fields(instructions,at,pe)

    for row in cfg['candidates']:
        va,size,name = (row[key] for key in ('va','size','label'))
        end = va+size
        try:
            require(row['profile']=='ordinary' and [va,end] in cfg['checked_intervals']
                    and not any(a<end and va<b for a,b in owned)
                    and not any(a<end and va<b for a,b,key in indexed if key!=va),
                    'Overlapping or unsupported complete native extent')
            special = special_owners.get(va)
            typed_overload = special is not None and 'source_type' in special
            require(typed_overload or idr[name]=={va},'Different independent System routine')
            alternatives = []
            for ca in sorted(mapped[1,name]):
                try:
                    code,cg,ins,cf = bound(compiled,ca,compiled_starts)
                    src = batch.source_owner(source_index,lines,name.replace('@','_'),ca,len(code))
                    if len(code)==size and (src['declaration'],src['parent'])==(row['declaration'],row['parent']):
                        alternatives.append((ca,code,cg,ins,cf,src))
                except (ValueError,KeyError,IndexError):
                    continue
            require(len(alternatives)==1,'Different exact sourced MAP declaration')
            ca,code,cg,ins,cf,src = alternatives[0]
            if typed_overload:
                require(special['compiled']==ca and f": {special['source_type']});" in src['declaration'],
                        'Different source callback overload')
            label, = [entry for entry in names[ca] if entry.casefold()==name]
            raw,ng,_,nf = bound(native,va,native_starts)
            require(len(raw)==size and len(cf)==len(nf),'Different full native body extent')
            bindings, evidence = {}, {}
            for a,b in zip(cf,nf):
                if va<=b.target<end:
                    continue
                pair = (a.target,b.target)
                support = scoped.get(pair)
                symbols = [x for x in sorted(names[a.target]) if
                           mapped[1,x.casefold()]=={a.target} and idr[x.casefold()]=={b.target}]
                ci,ni = cimports(a.target),nimports(b.target)
                if support is None and (a.relative or a.kind=='image_immediate') and symbols:
                    support = dict(kind='unique_paired_delphi_identity',symbols=symbols)
                if support is None and a.relative and ci is not None and ci==ni:
                    support = dict(kind='same_PE_import',library=ci[0].decode(),entry=ci[1].decode())
                require(support is not None,f'Unresolved external address {pair[0]:08X} to {pair[1]:08X}')
                require(bindings.setdefault(a.target,b.target)==b.target,'Different relocation binding')
                evidence[a.target] = support
            patches = prove_body(code,ca,compiled,raw,va,native,bindings)
            receipt = dict(schema=1,compiled_va=ca,native_va=va,size=size,
                           compiled_sha256=v.sha(code),native_sha256=v.sha(raw),
                           instruction_sizes=[insn.size for insn in ins],patches=patches,
                           compiled_finally_handlers=[],cfg_profile=installer.PROFILE)
            require(replay_link(code,ca,compiled,va,receipt)==installer.replay(code,ca,compiled,va,receipt)==raw,
                    'Different complete slot replay')
            chunks = index['ranges'].get(str(va),{}).get('chunks',[])
            require(all(va<=q['start']<q['end']<=end for q in chunks),'Unowned indexed remainder')
            credit = sum(q['end']-q['start'] for q in chunks)
            unit,method = label.split('.',1)
            functions.append(dict(va=va,size=size,unit=unit,name=method,map_symbol=label,
                                  indexed_bytes=credit,instructions=len(ins),link_proof=receipt,
                                  file_offset=native.get_offset_from_rva(va-manifest['image_base']),
                                  baseline_sha256=receipt['native_sha256']))
            reports.append(dict(va=va,size=size,compiled_va=ca,symbol=label,code=code.hex(),native=raw.hex(),
                                compiled_sha256=receipt['compiled_sha256'],native_sha256=receipt['native_sha256'],
                                source=dict(src,path=source.relative_to(work).as_posix()),indexed_bytes=credit,
                                outside_index_bytes=size-credit,native_chunks=chunks,profile='ordinary',
                                patches=patches,graph=cg,native_graph=ng,bindings=evidence,
                                ownership=special or dict(kind='unique_paired_System_MAP_entry',symbol=label),
                                status='full_pascal_exact'))
            owned.append((va,end))
            passed.append(row)
            print('PASS',hex(va),size,label,flush=True)
        except (ValueError,KeyError,IndexError) as error:
            if not select:
                raise
            print('DEFER',hex(va),size,name,str(error),flush=True)

    require(bool(reports),'No verified Delphi System bodies')
    report = dict(module=HERE.name,accepted_count=len(reports),functions=reports,
                  full_native_bytes=sum(row['size'] for row in reports),
                  indexed_bytes=sum(row['indexed_bytes'] for row in reports),
                  outside_index_bytes=sum(row['outside_index_bytes'] for row in reports),
                  sources={q['path']:q['sha256'] for q in settings['sources']},
                  pins={k:x for k,x in pins.items() if k!='manifest_sha256'},
                  source_edit_completed=False,runtime_tested=False)
    layer = dict(settings,module=HERE.name,claim='Complete editable Delphi 7 System entry points.',
                 origin='recovered_pascal',functions=functions)
    if select:
        cfg['candidates'] = passed
        cfg['checked_intervals'] = [[q['va'],q['va']+q['size']] for q in reports]
        config_path.write_bytes(v.ENC(cfg))
    hashes = {'decomp/'+key:value for key,value in helper.inventory().items()}
    hashes.update({p.relative_to(ROOT).as_posix():digest(p) for p in inputs})
    if select:
        layers.append(layer)
        proof_path.write_bytes(v.ENC(report))
        pin_path.write_bytes(v.ENC(hashes))
        (project/'project.json').write_bytes(v.ENC(manifest))
    else:
        require(selected==[layer] and proof_path.read_bytes()==v.ENC(report)
                and read(pin_path)==hashes,'Different frozen Delphi System proof')
    print(f'{len(reports)} verified Delphi bodies / {report["full_native_bytes"]} source bytes')


if __name__ == '__main__':
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument('--select-install',action='store_true')
    args = cli.parse_args()
    with TemporaryDirectory(prefix='d7-system-file-') as work:
        verify(Path(work),args.select_install)
