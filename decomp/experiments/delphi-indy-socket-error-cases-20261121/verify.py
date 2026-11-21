"""Verify the complete Delphi socket error translation table and its resources."""
import argparse
from collections import defaultdict
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
SLUG = 'pascal-network-indy-20261115'
VA = 0x5AF184
TOP = VA + 1032
LABEL = 'IdStack.TIdStack.WSTranslateSocketErrorMsg'
FINALLY = 0x404D1C


def read(path):
    return json.loads(path.read_bytes())


def verify(work, install, producer):
    spec = importlib.util.spec_from_file_location('_exact_delphi_source', EXP/'delphi-file-dialog-20261120/verify.py')
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    h = shared.load(shared.RTL, '_delphi_indy_proof')
    v, require = h.v, h.require
    batch = v.load('_source_signatures', EXP/'rtl-probe123-batch-20261120/verify.py')
    previous = v.load('_resource_loader_abi', EXP/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
    import d7_case_link as dense
    from address_link import image_bytes, relocation_types, resource_string_identity
    from runtime_slots import slot

    case_path = HERE/'case.json'
    config = read(case_path)
    n, index, manifest, pins = v.s.base.p.inputs()
    all_layers = [manifest['pascal'], *manifest['pascal_layers']]
    seed = next(q for q in all_layers if q.get('module') == config['seed'])
    layer = {k: b for k, b in seed.items() if k not in ('functions', 'module', 'claim', 'skipped')}
    saved_manifest = v.D/'recovered/project-manifest.json'
    ledger_path = ROOT/'recovery/accepted.json'
    if install:
        require(sha256(saved_manifest.read_bytes()).hexdigest() == config['manifest_sha256']
                and sha256(ledger_path.read_bytes()).hexdigest() == config['ledger_sha256'],
                'Different local installation ownership base')
    if producer:
        require(install, 'Only the initial installation may reuse this fresh probe output')
        work = producer
        base = work/SLUG/'build'/Path(layer['output_image']).stem
        for suffix, digest in config['producer'].items():
            require(sha256(base.with_suffix(suffix).read_bytes()).hexdigest() == digest, 'Different fresh Indy probe')
        for row in layer['sources']:
            p = row['path']
            require(sha256((work/p).read_bytes()).hexdigest() == row['sha256']
                    == sha256((v.D/'recovered'/p).read_bytes()).hexdigest(), 'Different editable probe input')
        c = v.load_pe(base.with_suffix('.dll').read_bytes())
        text = base.with_suffix('.map').read_text()
    else:
        c, text = shared.compile_owned(h, work, layer)
    entries = v.s.base.b.b.b.map_entries(text, c)
    m, _ = h.symbols(entries)
    idr = defaultdict(set)
    maps = [ROOT/p for p in config['native_maps']]
    for path in maps:
        for label, at in shared.IDR_LINE.findall(path.read_text(encoding='latin1')):
            idr[label.casefold()].add(int(at, 16))
    ca, = m[1, LABEL.casefold()]
    hc, = m[1, 'system.@handlefinally']
    cv, nv = v.s.class_identity(c, n, 'TIdStack')
    metadata_path = v.D/'reference/delphi_metadata.json'
    metadata = read(metadata_path)
    owner, = (q for q in metadata['classes'] if q['name'] == 'TIdStack' and q['vmt'] == nv)
    require(metadata['input_sha256'] == v.sha(n.__data__) and owner['size'] == v.s.ptr(c, cv-40)
            and any(q['address'] == VA and q['offset'] == 104 for q in owner['virtual_methods'])
            and slot(c, cv+104) == ca and slot(n, nv+104) == VA, 'Different Indy virtual slot or receiver')
    require(min(at for vals in idr.values() for at in vals if at > VA) == TOP,
            'Different independent native MAP upper bound')
    source_path = work/SLUG/'IdStack.pas'
    sources = batch.source_index(source_path)
    lines = h.source_check.vcl.scene.line_table(text, c, 'IdStack')
    ct = v.code_symbols(text, c, 'IdStack', allow_methods=True)[ca]['upper_bound']
    source = batch.source_owner(sources, lines, LABEL.casefold(), ca, ct-ca)
    require(source['declaration'].casefold() ==
            'function tidstack.wstranslatesocketerrormsg(const aerr: integer): string;', 'Different Indy string-result ABI')
    code, graph, ins, fields = dense.bounded(c, ca, ct, (hc,))
    raw, native_graph, _, native_fields = dense.bounded(n, VA, TOP, (FINALLY,))
    size = len(code)
    end = VA + size
    chunks = index['ranges'].get(str(VA), {}).get('chunks', [])
    require(size == len(raw) == 1031 and all(VA <= r['start'] < r['end'] <= end for r in chunks),
            'Different dense case extent')
    proof_path = HERE/'proof.json'
    proof_ref = proof_path.relative_to(ROOT).as_posix()
    present = [l for l in all_layers if l.get('module') == HERE.name]
    occupied = [(q['va'], q['va']+q['size']) for l in all_layers if l not in present for q in l['functions']]
    occupied.extend((a,b) for q in read(ledger_path)['functions'] if proof_ref not in q['proof_sources'] for a,b in q['ranges'])
    occupied.extend((r['start'], r['end']) for key,q in index['ranges'].items() if int(key)!=VA for r in q['chunks'])
    occupied.extend(config['active_intervals'])
    require(not any(a < end and VA < b for a,b in occupied), 'Different local ownership covering the dense case body')

    pairs, bindings = {}, {}
    for label in ('System.@HandleFinally', 'System.@LStrClr', 'System.@LStrArrayClr', 'System.@LStrAsg', 'SysUtils.Format'):
        a, = m[1, label.casefold()]
        b, = idr[label.casefold()]
        pairs[a] = b
        bindings[a] = dict(kind='paired_unique_map_and_native_runtime_signature', symbol=label)
    a,b,abi = previous.retained_resource_loader(v, EXP, c, n, m, idr, index)
    pairs[a] = b
    bindings[a] = dict(kind='retained_ansi_resource_loader', abi=abi)

    a, = m[2, 'sysinit.hinstance']
    module = a, 0x8FD668
    section_names = tuple(im.get_section_by_rva(at-im.OPTIONAL_HEADER.ImageBase).Name.rstrip(b'\0')
                          for im,at in zip((c,n),module))
    require(section_names == (b'BSS', b'BSS'), 'Different PE module handle cell')
    matched = set()
    for a,b in zip(fields,native_fields):
        if a.relative or ca <= a.target < ca + size:
            continue
        require(a.kind == b.kind == 'image_memory' and a.read_width == b.read_width == 4,
                'Unexpected relocation outside socket case table')
        descriptors = slot(c,a.target), slot(n,b.target)
        x, y = (resource_string_identity(im, ptr) for im,ptr in zip((c,n),descriptors))
        require(x and y and x[1] == y[1] and (x[0],y[0]) == module,
                'Different module or translations for a socket error')
        require(pairs.setdefault(a.target,b.target) == b.target, 'Conflicting resource slot mapping')
        bindings[a.target] = dict(kind='paired_socket_error_resource_cell', native=b.target,
                                  descriptors=descriptors, text=x[1], module=module)
        matched.add(a.target)
    require(len(matched) == 39, 'Incomplete Indy socket error resource mapping')

    patches, graph, native_graph = dense.prove(code, ca, c, raw, VA, n, pairs, finally_handlers=(FINALLY,))
    indexed = sum(r['end']-r['start'] for r in chunks)
    row = dict(va=VA, compiled_va=ca, size=size, symbol=LABEL, map_symbol=LABEL, native_chunks=chunks,
               indexed_bytes=indexed, outside_index_bytes=size-indexed, source=dict(source,path=SLUG+'/IdStack.pas'),
               graph=graph, native_graph=native_graph, native_top=TOP, patches=patches, profile='dense_case',
               code=code.hex(), native=raw.hex(), compiled_sha256=v.sha(code), native_sha256=v.sha(raw),
               compiled_finally_handlers=[hc], instruction_sizes=[i.size for i in ins], bindings=bindings,
               owner=dict(kind='paired_indy_vmt_slot', compiled_vmt=cv, native_vmt=nv, offset=104, size=owner['size']),
               status='full_pascal_exact')
    link = v.proof(row)
    require(dense.replay(code, ca, c, VA, link) == raw, 'Different linked socket translation table')
    rec = dict(unit='IdStack', name='TIdStack.WSTranslateSocketErrorMsg', map_symbol=LABEL, va=VA, size=size,
               indexed_bytes=indexed, instructions=len(ins), baseline_sha256=row['native_sha256'],
               file_offset=n.get_offset_from_rva(VA-manifest['image_base']), link_proof=link)
    layer.update(module=HERE.name, claim='Full guarded D7 error translation case table and resource bindings.',
                 functions=[rec])
    report = dict(module=HERE.name, accepted_count=1, functions=[row], full_native_bytes=size,
                  indexed_bytes=indexed, outside_index_bytes=size-indexed,
                  sources={q['path']:q['sha256'] for q in layer['sources']},
                  pins={key:value for key,value in pins.items() if key!='manifest_sha256'},
                  source_edit_completed=False, runtime_tested=False)
    files = [Path(__file__), case_path, metadata_path, *maps, Path(dense.__file__),
             EXP/'delphi-file-dialog-20261120/verify.py', EXP/'rtl-probe123-batch-20261120/verify.py',
             Path(previous.__file__), EXP/'vcl-listbox-text-20261119/listbox.py']
    hashes = {'decomp/'+key:value for key,value in h.inventory().items()}
    hashes.update({p.relative_to(ROOT).as_posix():sha256(p.read_bytes()).hexdigest() for p in files})
    pin_path = HERE/'inputs-sha256.json'
    if install:
        require(not present and not proof_path.exists() and not pin_path.exists(), 'The Indy case body already exists')
        manifest['pascal_layers'].append(layer)
        (v.D/'recovered/project.json').write_bytes(v.ENC(manifest))
        proof_path.write_bytes(v.ENC(report))
        pin_path.write_bytes(v.ENC(hashes))
    else:
        require(present == [layer] and proof_path.read_bytes() == v.ENC(report) and read(pin_path) == hashes,
                'Frozen Indy case proof differs')
    print(f'1 verified Delphi body / {size} source bytes / {size-indexed} outside the frozen index')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--producer', type=Path)
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='d7indy-') as work:
        verify(Path(work)/'probe', args.install, args.producer)
