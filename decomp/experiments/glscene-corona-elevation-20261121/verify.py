"""Verify GLScene's published corona elevation setter and retained math boundaries."""
import argparse
import dataclasses
import importlib.util
from pathlib import Path
import shutil
from uuid import uuid4

HERE = Path(__file__).resolve().parent
OLD = HERE.parent/'fast-behaviours-156'
spec = importlib.util.spec_from_file_location('_elevation_behaviours156', OLD/'verify.py')
old = importlib.util.module_from_spec(spec)
spec.loader.exec_module(old)
from graph_link import bounded_body
from geometry_catalog import linked_body

D, ROOT = old.D, old.ROOT
PROJECT = D/'recovered'
META = D/'reference/delphi_metadata.json'
ACTIONS = HERE.parent/'action-dispatch-20261117/verify.py'
SOURCE = PROJECT/old.UNIT/'GLImposter.pas'
VECTOR_2003 = PROJECT/'pascal-glscene-scene/svn-2003-12-31-GLObjects'
VECTOR_UNITS = ('VectorGeometry.pas', 'VectorTypes.pas', 'GLScene.inc')
CLAMP_SIGNATURE = 'function ClampValue(const aValue, aMin, aMax : Single) : Single;'
VA, SIZE = 0x55E5E0, 63
SYMBOL = 'GLImposter.TGLStaticImposterBuilderCorona.SetElevation'
NOTIFY = 'GLImposter.TGLStaticImposterBuilderCoronas.NotifyChange'
CLAMP, SIMD, CAST = 0x4A6E64, 0x8F4C08, 0x404730
ptr, image = old.prior.ptr, old.image_bytes


def graph(value):
    return value if isinstance(value, dict) else [dataclasses.asdict(row) for row in value]


def inputs():
    pins = old.input_hashes()
    for path in (OLD/'proof.json', OLD/'inputs-sha256.json', ACTIONS, Path(__file__).resolve(),
                 *(VECTOR_2003/file for file in VECTOR_UNITS)):
        pins[path.relative_to(D).as_posix()] = old.sha(path.read_bytes())
    return pins


def compile_sources(manifest, seed, home):
    for row in seed['sources']:
        target = home/row['path']
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(PROJECT/row['path'], target)
        assert old.sha(target.read_bytes()) == row['sha256']
    cfg = old.prior.settings(manifest)
    assert cfg['compiler_profile'] == seed['compiler_profile']
    for key in ('source_directory', 'unit_directories', 'entry_point', 'output_image'):
        cfg[key] = seed[key]
    compiled = old.prior.base.carrier_compile.compile_carrier(home, cfg)
    text = (home/old.UNIT/'build'/f'{old.ENTRY}.map').read_text()
    return compiled, text, old.prior.base.b.b.b.map_entries(text, compiled)


def compile_clamp_witness(manifest, home):
    source = home/'clamp'
    source.mkdir(parents=True)
    for filename in VECTOR_UNITS:
        shutil.copyfile(VECTOR_2003/filename, source/filename)
    (source/'ClampWitness.dpr').write_text(
        'library ClampWitness;\nuses VectorGeometry;\n'
        'function CallClamp(Value, Lo, Hi: Single): Single;\n'
        'begin Result := ClampValue(Value, Lo, Hi); end;\n'
        'exports CallClamp;\nbegin end.\n', encoding='ascii')
    cfg = old.prior.settings(manifest)
    cfg.update(source_directory='clamp', unit_directories=['clamp'], entry_point='ClampWitness.dpr',
               output_image='ClampWitness.dll')
    compiled = old.prior.base.carrier_compile.compile_carrier(home, cfg)
    text = (source/'build/ClampWitness.map').read_text()
    entries = old.prior.base.b.b.b.map_entries(text, compiled)
    return compiled, text, entries


def math_boundary(compiled, native, text, names, entries, index):
    c_simd = names['VectorGeometry.vSIMD']
    for pe, state in ((compiled, c_simd), (native, SIMD)):
        section = pe.get_section_by_rva(state-pe.OPTIONAL_HEADER.ImageBase)
        assert section.Characteristics & 0x80000000 and state not in old.relocation_types(pe)
        assert image(pe, state, 1) == bytes(1)
    bounds = old.code_symbols(text, compiled, 'VectorGeometry', allow_methods=True)
    size = 99
    assert index['ranges'][str(CLAMP)]['chunks'] == [dict(start=CLAMP, end=CLAMP+size)]
    # The retained native dependency contains 3DNow instructions. The existing
    # geometry decoder proves both bounded branches before strict byte replay.
    raw = linked_body(native, CLAMP, CLAMP+size)
    assert raw is not None and len(raw) == size
    candidates = {q['address'] for q in entries if q['symbol'] == 'VectorGeometry.ClampValue'}
    matches = []
    for at in sorted(candidates):
        if image(compiled, at, 6) != raw[:6]:
            continue
        code = linked_body(compiled, at, bounds[at]['upper_bound'])
        if code is not None and len(code) == size:
            matches.append((at, code))
    (at, code), = matches
    assert old.decode(code, at)[-1].op_str == old.decode(raw, CLAMP)[-1].op_str == '0xc'
    patches = old.prove_body(code, at, compiled, raw, CLAMP, native, {c_simd: SIMD})
    link = dict(schema=1, native_va=CLAMP, compiled_va=at, size=size, compiled_sha256=old.sha(code),
                native_sha256=old.sha(raw), instruction_sizes=[q.size for q in old.decode(code,at)],
                compiled_finally_handlers=[], patches=patches)
    assert old.replay_link(code, at, compiled, CLAMP, link) == raw
    return at, dict(**link, compiled_code=code.hex(), native_code=raw.hex(),
                    compiled_simd=c_simd, native_simd=SIMD, source_credit=0)


def recover(native, index, manifest, pins, home):
    seed, = [s for s in manifest['pascal_layers'] if s.get('module') == old.MODULE]
    compiled, text, entries = compile_sources(manifest, seed, home)
    names = {q['symbol']: q['address'] for q in entries}
    at, = {q['address'] for q in entries if q['symbol'] == SYMBOL}
    bounds = old.code_symbols(text, compiled, 'GLImposter', allow_methods=True)
    past = bounds[at]['upper_bound']
    published = old.load('_elevation_published_property', ACTIONS)
    meta = old.read(META)
    assert meta['input_sha256'] == old.sha(native.__data__)
    cls = meta['classes']
    cv, nv, metadata, _ = old.class_pair(compiled, native, cls, 'TGLStaticImposterBuilderCorona',
                                         'TOSWStaticImposterBuilderCorona')
    cp, np, _, _ = old.class_pair(compiled, native, cls, 'TCollectionItem', 'TCollectionItem')
    assert metadata['size'] == 24 and metadata['parent_name'] == 'TCollectionItem'
    props = [published.properties(pe, vmt)['Elevation'] for pe, vmt in ((compiled, cv), (native, nv))]
    for pe, vmt, parent, prop, setter in ((compiled, cv, cp, props[0], at), (native, nv, np, props[1], VA)):
        rel = old.relocation_types(pe)
        assert rel.get(vmt-36) == rel.get(prop['address']+8) == 3
        assert ptr(pe, ptr(pe, vmt-36)) == parent
        assert prop['type'] == 'Single' and prop['get'] == 0xFF000010
        actual_setter = ptr(pe, prop['address']+8)
        assert actual_setter == setter
        prop['setter'] = actual_setter
    assert props[1]['address'] == old.property_field(metadata, 'Elevation', 16, 'Single')['address']
    co, no, _, _ = old.class_pair(compiled, native, cls, 'TGLStaticImposterBuilderCoronas',
                                    'TOSWStaticImposterBuilderCoronas')
    c_notify, n_notify = old.slot(compiled, co, 40), old.slot(native, no, 40)
    witness, = [row for row in old.read(OLD/'proof.json')['functions'] if row['symbol'] == NOTIFY]
    assert c_notify == names[NOTIFY] and n_notify == witness['va']
    assert old.sha(image(native, n_notify, witness['size'])) == witness['native_sha256']
    assert old.sha(image(compiled, c_notify, witness['size'])) == witness['compiled_sha256']
    for pe, table in ((compiled, co), (native, no)):
        assert old.relocation_types(pe).get(table-76) == 3 and ptr(pe, table-76) == table
    cast = names['System.@AsClass']
    samples, = [row for row in old.read(OLD/'proof.json')['functions']
                if row['symbol'] == 'GLImposter.TGLStaticImposterBuilderCorona.SetSamples']
    sample_at = names[samples['symbol']]
    witness_code = image(compiled,sample_at,samples['size'])
    witness_native = image(native,samples['va'],samples['size'])
    assert sample_at == samples['compiled_va'] and old.sha(witness_code) == samples['compiled_sha256']
    assert old.replay_link(witness_code,sample_at,compiled,samples['va'],old.link_proof(samples)) == witness_native
    cast_patch, = [patch for patch in samples['patches'] if patch['native_target'] == CAST]
    assert cast_patch['compiled_target'] == cast and cast_patch['kind'] == 'relative_branch'
    production_vector = PROJECT/old.HISTORY/'VectorGeometry.pas'
    for path in (production_vector, VECTOR_2003/'VectorGeometry.pas'):
        assert CLAMP_SIGNATURE in path.read_text(encoding='latin1')
    clamp, = {row['address'] for row in entries if row['symbol'] == 'VectorGeometry.ClampValue'}
    clamp_bounds = old.code_symbols(text,compiled,'VectorGeometry',allow_methods=True)
    production_math = linked_body(compiled,clamp,clamp_bounds[clamp]['upper_bound'])
    assert len(production_math)==42 and old.decode(production_math,clamp)[-1].op_str=='0xc'
    alternate, alternate_text, alternate_entries = compile_clamp_witness(manifest,home)
    alternate_names = {row['symbol']:row['address'] for row in alternate_entries}
    _, clamp_proof = math_boundary(alternate,native,alternate_text,alternate_names,alternate_entries,index)
    clamp_proof['production_entry'] = clamp
    clamp_proof['production_sha256'] = old.sha(production_math)
    bindings = {clamp: CLAMP, co-76: no-76, cast: CAST}
    code, cg = bounded_body(compiled, at, past, profile='recovery')
    raw, ng = bounded_body(native, VA, VA+SIZE, profile='recovery')
    assert len(code)==len(raw)==SIZE and past-at==64
    trace = [(q.mnemonic, q.op_str) for q in old.decode(raw, VA)]
    assert ('mov', 'eax, dword ptr [ebx + 4]') in trace
    assert ('call', 'dword ptr [edx + 0x28]') in trace and trace[-1] == ('ret','4')
    patches = old.prove_body(code,at,compiled,raw,VA,native,bindings)
    link = dict(schema=1, native_va=VA, compiled_va=at, size=SIZE, compiled_sha256=old.sha(code),
                native_sha256=old.sha(raw), instruction_sizes=[q.size for q in old.decode(code,at)],
                compiled_finally_handlers=[], patches=patches)
    assert old.replay_link(code,at,compiled,VA,link)==raw
    declarations = SOURCE.read_text(encoding='latin1').splitlines()
    decl, = [i for i,line in enumerate(declarations,1)
             if line.startswith('procedure TGLStaticImposterBuilderCorona.SetElevation(')]
    assert 'FElevation:=ClampValue(val, -89, 89);' in declarations[decl+2].strip()
    graphic = old.load('_elevation_source_line_helper', HERE.parent/'glscene-scene-batch-20261025/build.py')
    lines = sorted({line for pos,line in graphic.line_table(text,compiled,'GLImposter') if at<=pos<at+SIZE})
    assert lines and all(decl<=line<=decl+7 for line in lines)
    chunks = index['ranges'][str(VA)]['chunks']
    end = VA+SIZE
    assert chunks == [dict(start=VA,end=end)]
    assert not any(q['start']<end and VA<q['end'] for key,row in index['ranges'].items()
                   if key!=str(VA) for q in row['chunks'])
    assert not any(q['va']<end and VA<q['va']+q['size'] for layer in [manifest['pascal'], *manifest['pascal_layers']]
                   if layer.get('module') != HERE.name for q in layer.get('functions', []))
    receipt = (HERE/'proof.json').relative_to(ROOT).as_posix()
    assert all(q['va']==VA and q['ranges']==[[VA,end]] and receipt in q['proof_sources']
               for q in old.read(ROOT/'recovery/accepted.json')['functions']
               if any(lo<end and VA<hi for lo,hi in q['ranges']))
    row = dict(name='TGLStaticImposterBuilderCorona.SetElevation', map_symbol=SYMBOL, unit='GLImposter',
               va=VA, size=SIZE, indexed_bytes=SIZE, link_proof=link, baseline_sha256=old.sha(raw),
               instructions=len(link['instruction_sizes']), file_offset=native.get_offset_from_rva(VA-manifest['image_base']))
    layer = dict(seed, module=HERE.name, origin='recovered_pascal',
                 claim='Original GLScene published imposter corona elevation setter.', functions=[row])
    proof = dict(**link, va=VA, name=row['name'], symbol=SYMBOL, map_symbol=SYMBOL, indexed_bytes=SIZE,
                 outside_index_bytes=0, native_chunks=chunks, status='full_pascal_exact', code=code.hex(),
                 native=raw.hex(), compiled_graph=graph(cg), native_graph=graph(ng), source_lines=lines,
                 owner_vmt=dict(compiled=cv,native=nv), properties=props, clamp=clamp_proof,
                 notify=dict(compiled=c_notify,native=n_notify,slot=40,source_credit=0),
                 cast=dict(compiled=cast,native=CAST,witness=samples['va'],source_credit=0))
    doc = dict(module=HERE.name, functions=[proof], accepted_count=1, full_native_bytes=SIZE,
               indexed_bytes=SIZE, outside_index_bytes=0, sources={q['path']:q['sha256'] for q in seed['sources']},
               pins={k:v for k,v in pins.items() if k!='manifest_sha256'}, source_edit_tested=False, runtime_tested=False)
    print(SYMBOL, SIZE, 'bytes verified', flush=True)
    return layer,doc


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    native,index,manifest,pins = old.prior.base.p.inputs()
    before = inputs()
    layer, doc = recover(native,index,manifest,pins,ROOT/'.local'/('elv-'+uuid4().hex[:7]))
    assert before == inputs()
    proof, inventory = HERE/'proof.json', HERE/'inputs-sha256.json'
    current = [q for q in manifest['pascal_layers'] if q.get('module') == HERE.name]
    if args.install:
        assert not current and not proof.exists() and not inventory.exists()
        manifest['pascal_layers'].append(layer)
        (PROJECT/'project.json').write_bytes(old.encode(manifest))
        proof.write_bytes(old.encode(doc))
        inventory.write_bytes(old.encode(before))
    else:
        assert current == [layer] and old.encode(doc) == proof.read_bytes() and old.encode(before) == inventory.read_bytes()


if __name__ == '__main__':
    main()
