"""Prove texture image callbacks, scene selectors and guarded Delphi switches."""
import argparse
from bisect import bisect_right
from collections import defaultdict
from hashlib import sha256
import importlib.util
import json
import shutil
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
D = EXP.parent


def read(path):
    return json.loads(path.read_bytes())


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def code_name(symbol):
    return symbol.casefold().replace('osw', 'gl')


def verify(work, install, select):
    def load(path, name):
        spec = importlib.util.spec_from_file_location(name, path)
        module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        return module

    shared_path = EXP / 'delphi-file-dialog-20261120/verify.py'
    shared = load(shared_path, '_named_osw_source_build')
    helper = shared.load(shared.RTL, '_named_osw_native_inputs')
    v = helper.v
    require = helper.require
    link_path = D / 'toolchain/c3'
    from address_link import address_fields, prove_body, replay_link
    from graph_link import bounded_body
    import d7_switch_link as switch
    from fixed_image import compile_pascal
    from runtime_slots import slot
    source_path = EXP / 'rtl-probe123-batch-20261120/verify.py'
    syntax = load(source_path, '_named_osw_pascal_syntax')
    finally_path = EXP / 'delphi-vcl-drawing-and-window-finally-20261121/finally_extents.py'
    finally_bounds = load(finally_path, '_named_osw_finally')
    witness_path = EXP / 'delphi-editor-marks-and-socket-lists-20261121/witnesses.py'
    witnesses = load(witness_path, '_named_osw_class_chain')
    sound_path = HERE/'texture_dispatch.py'
    sound = load(sound_path, '_paired_OSW_sound_registration')
    native, index, manifest, pins = v.s.base.p.inputs()
    case_path = HERE / 'cases.json'
    pin_path = HERE / 'inputs-sha256.json'
    proof_path = HERE / 'proof.json'
    cfg = read(case_path)
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    ledger_path = ROOT / 'recovery/accepted.json'
    if install:
        require(not proof_path.exists() and not pin_path.exists(), 'Proof already installed')
        require(digest(ledger_path) == cfg['ledger_sha256']
                and digest(D/'recovered/project-manifest.json') == cfg['manifest_sha256'],
                'Changed local ownership inputs')
    def layer_name(selection,profile):
        name = f'{HERE.name}-{selection["serial"]:02}'
        return name+'-switch' if profile=='guarded_switch' else name
    layer_names = {layer_name(selection,row['profile']) for selection in cfg['carriers']
                   for row in selection['candidates']}
    present = [l for l in layers if l.get('module') in layer_names]
    retained = [l for l in layers if l not in present]
    old = read(ledger_path)
    accepted = {x['va']: x for x in old['functions']
                if proof_path.relative_to(ROOT).as_posix() not in x['proof_sources']}
    owned = [(a,b) for x in accepted.values() for a,b in x['ranges']]
    owned.extend((x['va'], x['va']+x['size']) for l in retained for x in l['functions'])
    indexed = [(q['start'], q['end'], int(va)) for va,p in index['ranges'].items() for q in p['chunks']]
    maps = [ROOT / p for p in cfg['native_maps']]
    native_by_name = defaultdict(set)
    native_by_va = defaultdict(set)
    for path in maps:
        for symbol, va in shared.IDR_LINE.findall(path.read_text(encoding='latin1')):
            native_by_name[code_name(symbol)].add(int(va,16))
            native_by_va[int(va,16)].add(symbol)
    starts = sorted(set(native_by_va) | {int(a) for a in index['ranges']})
    stock_path = D / 'reference/library_matches.json'
    stock = read(stock_path)
    metadata_path = D / 'reference/delphi_metadata.json'
    class_rows = defaultdict(list)
    for r in read(metadata_path)['classes']:
        if r.get('name'):
            class_rows[r['name'].casefold()].append(r)
    reports, additions, selected = [], [], []
    inputs = {Path(__file__), case_path, shared_path, source_path, finally_path, witness_path,
              Path(helper.source_check.vcl.scene.__file__), stock_path, metadata_path, sound_path, *maps}
    inputs.update(link_path/p for p in ('address_link.py','graph_link.py','d7_switch_link.py','d7_switch_install.py'))
    inputs.update(sound.RETAINED)
    inputs.add(Path(compile_pascal.__code__.co_filename).resolve())
    inputs.add(EXP/'sysutils-exception-and-runtime-slots-20261120/runtime_slots.py')
    native_import = helper.import_thunks(native)
    runtime_n = 0x404D1C

    def decode_bound(pe, at, upper, profile, runtime):
        if profile == 'guarded_switch':
            return switch.bounded(pe,at,upper,(runtime,))
        if profile == 'finally':
            code, graph = finally_bounds.bounded(pe, at, upper, runtime)
        else:
            require(profile == 'ordinary', 'Unsupported OSW code shape')
            code, fields = bounded_body(pe, at, upper, profile='recovery')
            graph = dict(entry=at, end=at+len(code), upper_bound=upper,
                         fields=[vars(f) for f in fields])
        ins = v.decode(code, at)
        return code, graph, ins, address_fields(ins, at, pe)

    for selection in cfg['carriers']:
        seed, = [l for l in retained if l.get('module') == selection['seed']]
        options = {k: x for k,x in seed.items() if k not in ('functions','module','claim','skipped')}
        directory = work / str(selection['serial'])
        if options.get('compiler_profile'):
            c,map_text = shared.compile_owned(helper,directory,options)
        else:
            fresh = dict(options)
            project = D/'recovered'
            for item in fresh['sources']:
                source = project/item['path']
                require(digest(source)==item['sha256'],'Different legacy scene source')
                target = directory/item['path']
                target.parent.mkdir(parents=True,exist_ok=True)
                shutil.copyfile(source,target)
            for key in ('compiler','library_directory'):
                fresh[key]=str((project/options[key]).resolve())
            for key in ('libraries','compiler_support'):
                fresh[key]=[dict(q,path=str((project/q['path']).resolve())) for q in options.get(key,[])]
            c=compile_pascal(directory,fresh)
            map_path=directory/fresh['source_directory']/'build'/Path(fresh['entry_point']).with_suffix('.map')
            map_text=map_path.read_text()
        entries = v.s.base.b.b.b.map_entries(map_text,c)
        mapped, _ = helper.symbols(entries)
        compiled_by_name = defaultdict(set)
        compiled_by_va = defaultdict(set)
        for entry in entries:
            if entry['segment'] == 1:
                name, addr = entry['symbol'], entry['address']
                compiled_by_name[code_name(name)].add(addr)
                compiled_by_va[addr].add(name)
        marks = sorted(compiled_by_va)
        compiled_import = helper.import_thunks(c)
        paths = {Path(q['path']).stem.casefold(): Path(q['path']) for q in options['sources']
                 if q['path'].lower().endswith('.pas')}
        aliases = defaultdict(set)
        for q in stock['matches'] + stock['identities']:
            name = q['symbol'].casefold()
            if len(mapped[1,name]) == 1:
                aliases[next(iter(mapped[1,name]))].add(int(q['address'],16))
        runtime_c = next(iter(mapped[1,'system.@handlefinally']), None)
        class_cache, source_cache = {}, {}

        def class_pair(left, right):
            key = left, right
            if key not in class_cache:
                cchain = witnesses.class_chain(v,c,left)
                nchain = witnesses.class_chain(v,native,right)
                require([(code_name(n),s) for n,s in cchain] == [(code_name(n),s) for n,s in nchain],
                        'Unmatched class hierarchy or instance size')
                require(any(x['vmt']==right and x['size']==nchain[0][1]
                            for x in class_rows[nchain[0][0].casefold()]), 'Missing native class metadata')
                class_cache[key] = dict(kind='paired_GLScene_OSW_VMT_hierarchy',
                                        compiled_vmt=left,native_vmt=right,chain=nchain)
            return class_cache[key]

        def peer(a,b):
            left,right = a.target,b.target
            if a.relative or a.kind=='image_immediate':
                ci,ni = compiled_import(left), native_import(right)
                if ci is not None and ci == ni:
                    return dict(kind='same_PE_import',dll=ci[0].decode(),entry=ci[1].decode())
                labels = [symbol for symbol in sorted(compiled_by_va[left])
                          if compiled_by_name[code_name(symbol)] == {left}
                          and native_by_name[code_name(symbol)] == {right}]
                if labels and (a.relative or b.kind=='image_immediate'):
                    if any('.@' in n or n.casefold().startswith(('system.','sysinit.','windows.')) for n in labels):
                        return dict(kind='unique_stock_symbol',symbols=labels)
                    if a.relative:
                        return dict(kind='unique_paired_code_names',symbols=labels,
                                    native_symbols=sorted(native_by_va[right]))
                if a.relative and aliases[left] == {right}:
                    return dict(kind='unique_pinned_library_identity')
            if not a.relative:
                for indirection in (False, True):
                    try:
                        lv,rv=(slot(c,left),slot(native,right)) if indirection else (left+76,right+76)
                        return dict(class_pair(lv,rv), indirect=indirection)
                    except (ValueError, KeyError, IndexError, UnicodeError):
                        continue
            return None

        scoped_bindings, scoped_owners = sound.facts(v,c,native,mapped,native_by_name,
            {n:(directory/paths[n]).read_text(encoding='latin1') for n in ('glgraphics','gltexture','glscene','glmisc','glcrossplatform') if n in paths},
            class_rows,class_pair,witnesses.class_chain,witnesses.paired_fields,require,selection['seed'])
        passed, functions = [], defaultdict(list)
        for row in selection['candidates']:
            va,size,name = (row[k] for k in ('va','size','label'))
            end = va+size
            try:
                require([va,end] in cfg['checked_intervals'] and
                        not any(a<end and va<b for a,b in owned) and
                        not any(a<end and va<b for a,b,owner in indexed if owner!=va), 'Overlapping native ownership')
                require(native_by_name[code_name(row['native_label'])]=={va}
                        and (code_name(row['native_label'])==code_name(name) or va in scoped_owners), 'Different native name identity')
                unit = name.split('.')[0]
                path = paths[unit]
                if unit not in source_cache:
                    source_cache[unit] = (syntax.source_index(directory/path),
                        helper.source_check.vcl.scene.line_table(map_text,c,path.stem))
                syntax_index, lines = source_cache[unit]
                native_upper = starts[bisect_right(starts,va)]
                raw,ng,_,nf = decode_bound(native,va,native_upper,row['profile'],runtime_n)
                require(len(raw)==size, 'Different native body extent')
                alternatives = []
                for ca in sorted(mapped[1,name]):
                    upper = marks[bisect_right(marks,ca)]
                    try:
                        code,cg,ins,cf = decode_bound(c,ca,upper,row['profile'],runtime_c)
                        src = syntax.source_owner(syntax_index,lines,name,ca,len(code))
                        expected = row['declaration'],row['parent']
                        if len(code)==size and (src['declaration'],src['parent'])==expected:
                            alternatives.append((ca,code,cg,ins,cf,src))
                    except (ValueError,KeyError,syntax.Refused):
                        continue
                require(len(alternatives)==1, 'No unique compiled body for full Pascal declaration')
                ca,code,cg,ins,cf,src = alternatives[0]
                label, = {x for x in compiled_by_va[ca] if x.casefold()==name}
                owner = dict(kind='unique_paired_GLScene_OSW_entry_names',compiled=label,native=row['native_label'])
                if va in scoped_owners:
                    owner = scoped_owners[va]
                elif label.count('.')==2:
                    cls, method = label.split('.')[1:]
                    native_cls = row['native_label'].split('.')[-2]
                    cv, = v.s.base.meta.vmts(c,cls)
                    nv, = {r['vmt'] for r in class_rows[native_cls.casefold()]}
                    owner['class_abi'] = class_pair(cv,nv)
                    if method.casefold()=='destroy':
                        require((slot(c,cv-4),slot(native,nv-4))==(ca,va), 'Different class destructor VMT slot')
                        owner['vmt_slot'] = -4
                bindings, evidence = {}, {}
                for a,b in zip(cf,nf):
                    if va<=b.target<end:
                        continue
                    witness = scoped_bindings.get((a.target,b.target)) or peer(a,b)
                    if witness:
                        require(bindings.setdefault(a.target,b.target)==b.target, 'Conflicting relocation target')
                        evidence[a.target] = witness
                if row['profile']=='guarded_switch':
                    require(cg==ng,'Different complete cube face dispatch graph')
                    receipt = switch.prove(code,ca,c,raw,va,native,bindings,
                                           compiled_finally=(runtime_c,),native_finally=(runtime_n,))
                    replayed = switch.replay(code,ca,c,va,receipt)
                    patches = receipt['patches']
                else:
                    handlers = (runtime_n,) if row['profile']=='finally' else ()
                    patches = prove_body(code,ca,c,raw,va,native,bindings,finally_handlers=handlers)
                    receipt = dict(schema=1,native_va=va,compiled_va=ca,size=size,compiled_sha256=v.sha(code),
                                   native_sha256=v.sha(raw),instruction_sizes=[i.size for i in ins],patches=patches,
                                   compiled_finally_handlers=[runtime_c] if handlers else [])
                    replayed = replay_link(code,ca,c,va,receipt)
                require(replayed==raw, 'Different full fixed-slot replay')
                chunks = index['ranges'].get(str(va),{}).get('chunks',[])
                require(all(va<=q['start']<q['end']<=end for q in chunks), 'Incomplete indexed body extent')
                covered = sum(q['end']-q['start'] for q in chunks)
                unit,method = label.split('.',1)
                layer = layer_name(selection,row['profile'])
                functions[layer].append(dict(va=va,size=size,unit=unit,name=method,map_symbol=label,
                    indexed_bytes=covered,file_offset=native.get_offset_from_rva(va-manifest['image_base']),
                    instructions=len(ins),baseline_sha256=receipt['native_sha256'],link_proof=receipt))
                reports.append(dict(va=va,size=size,compiled_va=ca,symbol=label,code=code.hex(),native=raw.hex(),
                    compiled_sha256=receipt['compiled_sha256'],native_sha256=receipt['native_sha256'],
                    source=dict(src,path=path.as_posix()),indexed_bytes=covered,outside_index_bytes=size-covered,
                    native_chunks=chunks,profile=row['profile'],patches=patches,graph=cg,native_graph=ng,
                    ownership=owner,bindings=evidence,status='full_pascal_exact'))
                owned.append((va,end))
                passed.append(row)
                print('PASS',hex(va),size,label,flush=True)
            except (ValueError,KeyError,IndexError,syntax.Refused) as error:
                if not select:
                    raise
                print('DEFER',hex(va),size,name,str(error),flush=True)
        if functions:
            for module,rows in sorted(functions.items()):
                additions.append(dict(options,module=module,origin='recovered_pascal',
                                      claim='Complete paired Pascal entry points.',functions=rows))
            selected.append(dict(selection,candidates=passed))
            inputs.update(D/'recovered'/q['path'] for q in options['sources'])
    require(bool(reports),'No verified Delphi bodies')
    if select:
        cfg['carriers']=selected
        cfg['checked_intervals']=[[q['va'],q['va']+q['size']] for q in reports]
        case_path.write_bytes(v.ENC(cfg))
    data = dict(module=HERE.name,accepted_count=len(reports),functions=reports,
                full_native_bytes=sum(x['size'] for x in reports),indexed_bytes=sum(x['indexed_bytes'] for x in reports),
                outside_index_bytes=sum(x['outside_index_bytes'] for x in reports),
                sources={q['path']:q['sha256'] for l in additions for q in l['sources']},
                pins={k:x for k,x in pins.items() if k!='manifest_sha256'},
                source_edit_completed=False,runtime_tested=False)
    hashes = {'decomp/'+key:x for key,x in helper.inventory().items()}
    hashes.update({p.relative_to(ROOT).as_posix():digest(p) for p in inputs})
    if install:
        manifest['pascal_layers'].extend(additions)
        proof_path.write_bytes(v.ENC(data))
        pin_path.write_bytes(v.ENC(hashes))
        (D/'recovered/project.json').write_bytes(v.ENC(manifest))
    else:
        require(present==additions and proof_path.read_bytes()==v.ENC(data)
                and read(pin_path)==hashes,'Different frozen GLScene proof or inputs')
    print(f'{len(reports)} verified Delphi bodies / {data["full_native_bytes"]} source bytes')


if __name__ == '__main__':
    cli = argparse.ArgumentParser(description=__doc__)
    mode = cli.add_mutually_exclusive_group()
    mode.add_argument('--install',action='store_true')
    mode.add_argument('--select-install',action='store_true')
    args = cli.parse_args()
    with TemporaryDirectory(prefix='d7-osw-') as work:
        verify(Path(work),args.install or args.select_install,args.select_install)
