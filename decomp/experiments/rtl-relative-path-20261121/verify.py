"""Reproduce the nested SysUtils path helper with the pinned Delphi 7 carrier."""

import argparse
import importlib.util
from pathlib import Path
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
SHARED = EXP / 'delphi-file-dialog-20261120'
BATCH = EXP / 'rtl-probe123-batch-20261120/verify.py'
NAME = 'SysUtils.ExtractFilePathNoDrive'
PARENT = 'function ExtractRelativePath(const BaseName, DestName: string): string;'
DECLARATION = 'function ExtractFilePathNoDrive(const FileName: string): string;'
VA = 0x40D27C


def verify(work, install):
    spec = importlib.util.spec_from_file_location('_relative_path_shared', SHARED / 'verify.py')
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    helper = shared.load(shared.RTL, '_relative_path_maps')
    v, require, read = helper.v, helper.require, helper.read
    batch = v.load('_relative_path_source', BATCH)
    native, index, manifest, pins = v.s.base.p.inputs()
    layer = shared.configuration(helper, manifest, 'rtl-relative-path', 'RTLRelativePathProbe.dpr')
    compiled, text = shared.compile_owned(helper, work, layer)
    entries = v.s.base.b.b.b.map_entries(text, compiled)
    mapped, idr = helper.symbols(entries)
    for path in helper.IDR:
        for name, address in shared.IDR_LINE.findall(path.read_text()):
            idr[name.casefold()].add(int(address, 16))
    key = NAME.casefold()
    ca, = mapped[1, key]
    require(idr[key] == {VA}, 'Native nested helper identity differs')
    chunk, = index['ranges'][str(VA)]['chunks']
    end = chunk['end']
    size = end - VA
    named_entries = {address for values in idr.values() for address in values}
    require(chunk['start'] == VA and not any(VA < address < end for address in named_entries),
            'Native helper extent differs')
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    occupied = [(r['va'], r['va'] + r['size']) for layer_item in layers if layer_item.get('module') != HERE.name
                for r in layer_item['functions']]
    require(not any(lo < end and VA < hi for lo, hi in occupied), 'Installed body overlaps the helper')
    report_path = HERE / 'proof.json'
    pinned_path = HERE / 'inputs-sha256.json'
    relative = report_path.relative_to(ROOT).as_posix()
    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        if any(lo < end and VA < hi for lo, hi in row['ranges']):
            require(row['va'] == VA and row['ranges'] == [[VA, end]] and relative in row['proof_sources'],
                    'Another ledger owner overlaps the helper')

    source_file = work / helper.CARRIER / 'SysUtils.pas'
    source_lines = helper.source_check.vcl.scene.line_table(text, compiled, 'SysUtils')
    source = batch.source_owner(batch.source_index(source_file), source_lines, key, ca, size)
    require(source['declaration'] == DECLARATION and source['parent'] == PARENT,
            'Nested helper or enclosing procedure differs')
    bounds = v.code_symbols(text, compiled, 'SysUtils', allow_methods=True)
    bodies = {NAME: (ca, v.image_bytes(compiled, ca, size), VA, v.image_bytes(native, VA, size))}
    dependencies = {a: (b, info) for a,b,info in shared.named_calls(
        helper, entries, mapped, idr, compiled, native, bodies)}
    target = dict(symbol=NAME, va=VA, size=size, native_chunks=[chunk], native_bound=end)
    row = helper.reg.prove_owner(target, compiled, native, ca, bounds, mapped, index,
                                 {a: item[0] for a,item in dependencies.items()})
    row['source'] = dict(source, path=f'{helper.CARRIER}/SysUtils.pas')
    used = {patch['compiled_target'] for patch in row['patches'] if patch['evidence'] == 'pinned_symbol_binding'}
    report = dict(module=HERE.name, functions=[row], accepted_count=1, full_native_bytes=size,
                  indexed_bytes=size, outside_index_bytes=0,
                  sources={q['path']:q['sha256'] for q in layer['sources']},
                  bindings={a:dict(dependencies[a][1], compiled=a, native=dependencies[a][0]) for a in sorted(used)},
                  pins={name:digest for name,digest in pins.items() if name != 'manifest_sha256'},
                  source_edit_completed=False, runtime_tested=False)
    layer.update(module=HERE.name, claim='Delphi relative-path nested AnsiString helper.',
                 functions=[dict(unit='SysUtils', name=row['name'], map_symbol=NAME, va=VA,
                                 size=size, indexed_bytes=size, baseline_sha256=row['native_sha256'],
                                 link_proof=v.proof(row), instructions=len(row['instruction_sizes']),
                                 file_offset=native.get_offset_from_rva(VA - manifest['image_base']))])
    hashes = {'decomp/'+name: digest for name,digest in helper.inventory().items()}
    inputs = (Path(__file__), SHARED/'verify.py', BATCH, *(v.D/'recovered'/item['path'] for item in layer['sources']))
    hashes.update({path.relative_to(ROOT).as_posix(): helper.digest(path) for path in inputs})
    existing = [item for item in layers if item.get('module') == HERE.name]
    if install:
        require(not existing and not report_path.exists() and not pinned_path.exists(), 'Already installed')
        manifest['pascal_layers'].append(layer)
        (v.D/'recovered/project.json').write_bytes(v.ENC(manifest))
        report_path.write_bytes(v.ENC(report))
        pinned_path.write_bytes(v.ENC(hashes))
    else:
        require(existing == [layer] and report_path.read_bytes() == v.ENC(report), 'Fresh proof differs')
        require(read(pinned_path) == hashes, 'Pinned inputs differ')
    print(f'{NAME}: {size} exact native bytes')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--work', type=Path)
    args = parser.parse_args()
    if args.work:
        verify(args.work.resolve(), args.install)
    else:
        with tempfile.TemporaryDirectory(prefix='d7paths-') as folder:
            verify(Path(folder)/'p', args.install)


if __name__ == '__main__':
    main()
