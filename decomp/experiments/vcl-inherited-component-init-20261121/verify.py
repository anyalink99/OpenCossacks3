"""Prove the nested Classes.InitComponent Pascal body and retained DFM services."""
import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
D = ROOT / 'decomp'
PROJECT = D / 'recovered'
MODULE = HERE.name
PRIOR = HERE.parent / 'fast-rtl-123'
RUNTIME = HERE.parent / 'save-replay-01/runtime_identity.py'
IDR = HERE.parent / 'ui-synedit-20261116c/native-identities.map'
SOURCE = PROJECT / 'pascal-fast-rtl-123/Classes.pas'
SYSTEM = D / 'reference/delphi7/Source/Rtl/Sys/System.pas'
SYMBOL, PARENT = 'Classes.InitComponent', 'Classes.InitInheritedComponent'
VA, SIZE, OUTER = 0x42488C, 165, 0x424934


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


b = load('_inherited_classes_123', PRIOR / 'build.py')
runtime = load('_classes_retained_runtime', RUNTIME)
from address_link import prove_body

image, sha, encode = b.image_bytes, b.sha, b.ENC


def read(path):
    return json.loads(path.read_bytes())


def input_hashes():
    old = PRIOR / 'inputs-sha256.json'
    pins = read(old)
    for path, digest in pins.items():
        assert sha((D / path).read_bytes()) == digest
    pins.update({path.relative_to(D).as_posix(): sha(path.read_bytes())
                 for path in (Path(__file__).resolve(), old, IDR, RUNTIME, SYSTEM)})
    return pins


def compile_sources(home, seed, manifest):
    home.mkdir()
    for row in seed['sources']:
        target = home / row['path']
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(PROJECT / row['path'], target)
        assert sha(target.read_bytes()) == row['sha256']
    cfg = b.settings(manifest)
    for key in ('source_directory', 'compiler_profile', 'entry_point', 'output_image', 'compiler_sha256'):
        assert cfg[key] == seed[key]
    compiled = b.base.carrier_compile.compile_carrier(home, cfg)
    text = (home / b.UNIT / 'build/RTLProbe123.map').read_text()
    return compiled, text, b.base.b.b.b.map_entries(text, compiled)


def owned_states(compiled, native, names, at, idr):
    """Bind the Pascal static link to the uniquely named enclosing function."""
    root = names[PARENT]
    assert idr[PARENT.casefold()] == {OUTER}
    source = SOURCE.read_text(encoding='latin1')
    assert 'Result := InitComponent(Instance.ClassType);' in source
    assert 'Result := InitComponent(ClassType.ClassParent);' in source
    owners = []
    for pe, parent, child, class_type in ((compiled, root, at, names['System.TObject.ClassType']),
                                          (native, OUTER, VA, 0x4044B8)):
        call = parent + 98
        instructions = b.decode(image(pe, call - 9, 15), call - 9)
        assert [(q.mnemonic, q.op_str) for q in instructions] == [
            ('push', 'ebp'), ('mov', 'eax, dword ptr [ebp - 4]'), ('call', f'{class_type:#x}'),
            ('call', f'{child:#x}'), ('pop', 'ecx')]
        owners.append(dict(parent=parent, call=call, callee=child, bound_prefix_sha256=sha(image(pe, parent, 143))))
    assert runtime.normalized(compiled, image(compiled, root, 143), root) == runtime.normalized(native, image(native, OUTER, 143), OUTER)
    return owners


def retained_services(compiled, native, names, idr):
    source = SYSTEM.read_text(encoding='latin1')
    assert 'function FindClassHInstance(ClassType: TClass): LongWord;' in source
    assert 'function FindResourceHInstance(Instance: LongWord): LongWord;' in source
    for symbol, va, size in (('System.FindClassHInstance', 0x406F14, 6),
                             ('Classes.InternalReadComponentRes', 0x424724, 131)):
        at = names[symbol]
        assert idr[symbol.casefold()] == {va}
        code, raw = image(compiled, at, size), image(native, va, size)
        assert runtime.normalized(compiled, code, at) == runtime.normalized(native, raw, va)
        yield dict(symbol=symbol, compiled_va=at, native_va=va, size=size, native_sha256=sha(raw), source_credit=0)
    symbol, va = 'System.FindResourceHInstance', 0x406F64
    at = names[symbol]
    assert idr[symbol.casefold()] == {va}
    # The native RTL spells the iterator differently. Check the LongWord
    # register ABI, three module fields and untouched-input fallback on each side.
    contracts = []
    for pe, start, size, compare, base in ((compiled, at, 40, 'eax', 'edx'), (native, va, 72, 'ebx', 'eax')):
        raw = image(pe, start, size)
        code = b.decode(raw, start)
        assert [(q.mnemonic, q.op_str) for q in code if q.mnemonic == 'cmp' and q.op_str.startswith(compare + ',')] == [
            ('cmp', f'{compare}, dword ptr [{base} + {offset}]') for offset in (4, 8, '0xc')]
        assert code[-1].mnemonic == 'ret' and not code[-1].op_str
        if pe is compiled:
            assert code[-3].op_str == 'edx, edx' and code[-2].mnemonic == 'jne'
        else:
            assert [(q.mnemonic, q.op_str) for q in code[4:6]] == [('mov', 'ebx, eax'), ('mov', 'esi, esp')]
            assert [(q.mnemonic, q.op_str) for q in code[-7:-5]] == [('mov', 'edi, ebx'), ('mov', 'eax, edi')]
        contracts.append(dict(size=size, sha256=sha(raw), input_register='EAX', output_register='EAX'))
    yield dict(symbol=symbol, compiled_va=at, native_va=va, compiler_and_native_abi=contracts, source_credit=0)


def recover(native, index, manifest, pins, home):
    seed, = [l for l in manifest['pascal_layers'] if l.get('module') == b.MODULE]
    compiled, text, entries = compile_sources(home, seed, manifest)
    names = {row['symbol']:row['address'] for row in entries}
    at, = {row['address'] for row in entries if row['symbol'] == SYMBOL and row['segment'] == 1}
    assert [row['symbol'] for row in entries if row['address'] == at and row['segment'] == 1] == [SYMBOL]
    idr = {}
    for name, va in re.findall(r'^\s*0001:[0-9a-fA-F]+\s+(\S+)_([0-9a-fA-F]{8})\s*$', IDR.read_text(), re.M):
        idr.setdefault(name.casefold(), set()).add(int(va, 16))
    parent = owned_states(compiled, native, names, at, idr)
    terminals = list(retained_services(compiled, native, names, idr))
    bindings, _ = b.terminals(compiled, native, names)
    for row in terminals:
        ca, va = row['compiled_va'], row['native_va']
        assert bindings.get(ca, va) == va
        bindings[ca] = va
    comp = b.scene.class_cell(compiled, 0x4173B4, native, 0x4233A8)
    assert comp['native_class']['name'] == 'TComponent' and bindings[0x4173B4] == 0x4233A8
    bounds = b.code_symbols(text, compiled, 'Classes', allow_methods=True)
    assert bounds[at]['upper_bound'] == names[PARENT]
    cf, nf = names['System.@HandleFinally'], 0x404D1C
    code, cg = b.prior.managed.bounded(compiled, at, names[PARENT], cf)
    raw, ng = b.prior.managed.bounded(native, VA, OUTER, nf)
    assert len(code) == len(raw) == SIZE
    patches = prove_body(code, at, compiled, raw, VA, native, bindings, finally_handlers=(nf,))
    link = dict(schema=1, native_va=VA, compiled_va=at, size=SIZE, compiled_sha256=sha(code),
                native_sha256=sha(raw), instruction_sizes=[q.size for q in b.decode(code, at)],
                patches=patches, compiled_finally_handlers=[cf])
    assert b.replay_link(code, at, compiled, VA, link) == raw
    lines = sorted({line for pos, line in b.scene.line_table(text, compiled, 'Classes') if at <= pos < at + SIZE})
    unit = SOURCE.read_text(encoding='latin1').splitlines()
    decl, = [i for i, line in enumerate(unit, 1) if line.strip() == 'function InitComponent(ClassType: TClass): Boolean;']
    upper = next(i for i, line in enumerate(unit, 1) if i > decl and line.strip() == 'end;')
    assert lines and all(decl <= line <= upper for line in lines)
    assert 'InternalReadComponentRes(ClassType.ClassName, FindResourceHInstance(' in '\n'.join(unit[decl-1:upper])
    end = VA + SIZE
    assert not any(q['va'] < end and VA < q['va'] + q['size'] for item in [manifest['pascal'], *manifest['pascal_layers']]
                   if item.get('module') != MODULE for q in item['functions'])
    proof_path = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    assert all(q['va'] == VA and q['ranges'] == [[VA, end]] and proof_path in q['proof_sources']
               for q in read(ROOT/'recovery/accepted.json')['functions'] if any(a < end and VA < z for a,z in q['ranges']))
    chunks = index['ranges'][str(VA)]['chunks']
    assert not any(q['start'] < end and VA < q['end'] for va,r in index['ranges'].items()
                   if int(va) != VA for q in r['chunks'])
    indexed = sum(min(q['end'], end) - max(q['start'], VA) for q in chunks)
    row = dict(unit='Classes', name='InitComponent', map_symbol=SYMBOL, va=VA, size=SIZE, indexed_bytes=indexed,
               instructions=len(link['instruction_sizes']), link_proof=link, baseline_sha256=sha(raw),
               file_offset=native.get_offset_from_rva(VA - manifest['image_base']))
    layer = dict(seed, module=MODULE, claim='Editable VCL inherited component initialization helper.',
                 origin='recovered_pascal', functions=[row])
    body = dict(**link, va=VA, symbol=SYMBOL, map_symbol=SYMBOL, name=row['name'], code=code.hex(), native=raw.hex(),
                source_lines=lines, native_graph=ng, compiled_graph=cg, owning_calls=parent, retained_services=terminals,
                component_class=comp, indexed_bytes=indexed, outside_index_bytes=SIZE-indexed,
                native_chunks=chunks, status='full_pascal_exact')
    doc = dict(module=MODULE, functions=[body], accepted_count=1, full_native_bytes=SIZE,
               indexed_bytes=indexed, outside_index_bytes=SIZE-indexed,
               sources={q['path']:q['sha256'] for q in seed['sources']},
               pins={k:v for k,v in pins.items() if k != 'manifest_sha256'},
               source_edit_tested=False, runtime_tested=False)
    print(SYMBOL, SIZE, 'bytes verified', flush=True)
    return layer, doc


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, pins = b.base.p.inputs()
    pinned = input_hashes()
    layer, document = recover(native, index, manifest, pins, ROOT / '.local' / ('class-' + uuid4().hex[:7]))
    assert pinned == input_hashes()
    frozen, inventory = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    old = [q for q in manifest['pascal_layers'] if q.get('module') == MODULE]
    if args.install:
        assert not old and not frozen.exists() and not inventory.exists()
        manifest['pascal_layers'].append(layer)
        (PROJECT / 'project.json').write_bytes(encode(manifest))
        frozen.write_bytes(encode(document))
        inventory.write_bytes(encode(pinned))
    else:
        assert old == [layer] and frozen.read_bytes() == encode(document) and inventory.read_bytes() == encode(pinned)


if __name__ == '__main__':
    main()
