"""Fresh original Pascal networking proof with named class and BSS boundaries."""
import argparse
import importlib.util
import json
import re
import sys
from pathlib import Path

if sys.flags.optimize:
    raise RuntimeError('Network source proof requires assertions')
EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
ROOT = D.parent
sys.path.insert(0, str(D / 'toolchain/c3'))
spec = importlib.util.spec_from_file_location('network_prior', D / 'experiments/network-sockets-20261115/verify.py')
v = importlib.util.module_from_spec(spec)
spec.loader.exec_module(v)
from address_link import image_bytes, relocation_types, sha

def read(path):
    return json.loads(path.read_bytes())

def encoded(value):
    return (json.dumps(value, indent=2, sort_keys=True) + '\n').encode()

def inputs():
    paths = [EXP / 'selection.json', EXP / 'verify.py',
             D / 'reference/delphi_metadata.json',
             D / 'experiments/network-sockets-20261115/verify.py',
             D / 'experiments/network-sockets-20261115/selection.json',
             D / 'experiments/network-sockets-20261115/reused.json',
             D / 'experiments/network-sockets-20261115/native-identities.map',
             D / 'experiments/network-sockets-20261115/provenance.json']
    for kind in ('indy', 'sckt'):
        paths.extend(p for p in v.source_dir(kind).iterdir() if p.is_file() and p.suffix.lower() in ('.pas', '.dpr', '.inc', '.res'))
    return {p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in sorted(paths)}

def class_header_boundary(metadata, c, n, a, b, relc, reln, slots, names, bindings, fallback):
    ca, na = a.target, b.target
    if a.kind != 'image_memory' or b.kind != 'image_memory':
        return fallback(c, n, a, b, relc, reln, slots, names, bindings)
    if relocation_types(c).get(ca) != relocation_types(n).get(na) or relocation_types(c).get(ca) != 3:
        return fallback(c, n, a, b, relc, reln, slots, names, bindings)
    cv, nv = ca + 76, na + 76
    if int.from_bytes(image_bytes(c, ca, 4), 'little') != cv or int.from_bytes(image_bytes(n, na, 4), 'little') != nv:
        return fallback(c, n, a, b, relc, reln, slots, names, bindings)
    def identity(pe, at):
        size = int.from_bytes(image_bytes(pe, at - 40, 4), 'little')
        ptr = int.from_bytes(image_bytes(pe, at - 44, 4), 'little')
        length = image_bytes(pe, ptr, 1)[0]
        name = image_bytes(pe, ptr + 1, length).decode('ascii')
        return name, size, sha(image_bytes(pe, at - 76, 76))
    cn, cs, ch = identity(c, cv)
    nn, ns, nh = identity(n, nv)
    if cn != nn or not re.fullmatch(r'EId[A-Za-z0-9_]+', cn) or cs != ns:
        return fallback(c, n, a, b, relc, reln, slots, names, bindings)
    matches = [q for q in metadata['classes'] if q['name'] == nn and q['vmt'] == nv and q['size'] == ns]
    assert len(matches) == 1 and matches[0]['parent_name'] == 'EIdSocketHandleError'
    source = (v.source_dir('indy') / 'IdSocketHandle.pas').read_text(encoding='latin1')
    assert re.search(r'\b' + re.escape(cn) + r'\s*=\s*class\s*\(EIdSocketHandleError\)', source, re.I)
    return dict(kind='native_named_exception_class_header', name=cn,
                compiled_vmt=cv, native_vmt=nv, size=cs,
                compiled_header_sha256=ch, native_header_sha256=nh,
                metadata='decomp/reference/delphi_metadata.json')

def typed_network_boundaries(c, n, names, original):
    bindings, evidence = original(c, n, names)
    if 'ScktComp.WSAData' in names:
        at, va = names['ScktComp.WSAData'], 0x903FA8
        source = (v.source_dir('sckt') / 'ScktComp.pas').read_text(encoding='latin1')
        assert re.search(r'(?m)^\s*WSAData\s*:\s*TWSAData\s*;', source)
        assert 'WSAStartup($0101, WSAData)' in source
        # TWSAData is a 400-byte D7 WinSock output record. Both destinations
        # are writable BSS, and the strict caller proof checks the real address.
        for pe, address in ((c, at), (n, va)):
            sections = [s for s in pe.sections if
                        pe.OPTIONAL_HEADER.ImageBase + s.VirtualAddress <= address and
                        address + 400 <= pe.OPTIONAL_HEADER.ImageBase + s.VirtualAddress + s.Misc_VirtualSize]
            assert len(sections) == 1 and sections[0].Name.rstrip(b'\0') == b'BSS' and sections[0].SizeOfRawData == 0
        bindings[at] = va
        evidence.append(dict(kind='typed_WSAStartup_output_storage', symbol='ScktComp.WSAData',
                             compiled_va=at, native_va=va, type='TWSAData', size=400,
                             source_credit=0))
    return bindings, evidence

def produce(selection, frozen):
    native, index, manifest, pins = v.indy.base.p.inputs()
    metadata = read(D / 'reference/delphi_metadata.json')
    assert metadata['input_sha256'] == sha(native.__data__)
    original_read, original_indirect, original_terminals = v.read, v.indy.bind_indirection, v.vcl.terminals
    try:
        v.indy.bind_indirection = lambda c, n, a, b, relc, reln, slots, names, bindings: class_header_boundary(
            metadata, c, n, a, b, relc, reln, slots, names, bindings, original_indirect)
        v.vcl.terminals = lambda c, n, names: typed_network_boundaries(c, n, names, original_terminals)
        reports = []
        for kind in ('indy', 'sckt'):
            one = {kind: selection[kind]}
            v.read = lambda path, one=one: one if Path(path) == v.EXP / 'selection.json' else original_read(path)
            reports.append(v.compile_group(kind, native, index, manifest))
    finally:
        v.read, v.indy.bind_indirection, v.vcl.terminals = original_read, original_indirect, original_terminals
    rows = sorted((r for group in reports for r in group['functions']), key=lambda q: q['va'])
    assert len(rows) == 2
    assert sum(r['indexed_bytes'] for r in rows) == 413
    assert sum(r['size'] for r in rows) == 437
    selected = {r['va'] for r in rows}
    accepted = {r['va']: r for r in read(ROOT / 'recovery/accepted.json')['functions']}
    installed = {r['va']: r for layer in [manifest['pascal'], *manifest['pascal_layers']] for r in layer['functions']}
    for row in rows:
        va, end = row['va'], row['va'] + row['size']
        assert index['ranges'][str(va)]['chunks'] == [{'start': va, 'end': va + row['indexed_bytes']}]
        assert va not in accepted if frozen else va in accepted
        assert va not in installed if frozen else va in installed
        next_owner = min(int(k) for k in index['ranges'] if int(k) > va)
        assert end <= next_owner
        assert all(not any(va < old_hi and old_lo < end for old_lo, old_hi in q['ranges'])
                   for q in accepted.values() if q['va'] not in selected)
        assert all(not (va < q['va'] + q['size'] and q['va'] < end)
                   for q in installed.values() if q['va'] not in selected)
    return dict(schema=1, module='network-more-20261117', groups=reports,
                functions=rows, indexed_bytes=413, full_native_bytes=437,
                pins={k: value for k, value in pins.items() if k != 'manifest_sha256'},
                inputs=inputs(), source_edit_tested=False, runtime_tested=False)

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--freeze', action='store_true')
    parser.add_argument('--refresh-uncommitted', action='store_true')
    args = parser.parse_args()
    assert not (args.freeze and args.refresh_uncommitted)
    selection = read(EXP / 'selection.json')
    before = inputs()
    if not (args.freeze or args.refresh_uncommitted):
        assert before == read(EXP / 'inputs-sha256.json')
    report = json.loads(encoded(produce(selection, args.freeze)))
    assert inputs() == before
    if args.freeze:
        assert not (EXP / 'proof.json').exists()
        (EXP / 'proof.json').write_bytes(encoded(report))
        (EXP / 'inputs-sha256.json').write_bytes(encoded(before))
    elif args.refresh_uncommitted:
        assert (EXP / 'proof.json').exists()
        (EXP / 'proof.json').write_bytes(encoded(report))
        (EXP / 'inputs-sha256.json').write_bytes(encoded(before))
    else:
        assert report == read(EXP / 'proof.json')
    print(json.dumps({'status': 'passed', 'indexed_bytes': 413, 'full_native_bytes': 437}), flush=True)

if __name__ == '__main__':
    main()
