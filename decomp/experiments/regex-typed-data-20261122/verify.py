"""Produce Delphi RegExpr sets and strings independently of the opaque template."""
import argparse
from contextlib import redirect_stdout
from functools import partial
import importlib.util
import io
from pathlib import Path
import shutil
import sys
import tempfile


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
REC = ROOT / 'decomp/recovered'
C3 = ROOT / 'decomp/toolchain/c3'
MODULE = HERE.name
CHUNK = 'asm/00_004a1002_pascal_strings.asm'
FIRST = EXP / 'regex-first-set-20261122'
ERROR = EXP / 'regex-error-raise-20261122'
SETS = ((0x4AEB58, [[0, 256]], 'All characters'),
        (0x4AEB78, [[ord('0'), ord('9') + 1]], 'ASCII digits'),
        (0x4AEB98, [[0, ord('0')], [ord('9') + 1, 256]], 'Characters except ASCII digits'))

sys.path[:0] = [str(C3), str(ROOT / 'tools'), str(EXP / 'fixed-map-bindings-127')]
from address_link import ansi_literal, image_bytes, load_pe, sha
from fixed_image import assemble
from mixed_data_image import build_project, opaque_reads
from project_manifest import encode, ensure
from recovery_opaque_audit import dependencies, full
from typed_opaque_fields import KEY, char_set_bytes
from typed_opaque_install import extend_builder


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    result = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(result)
    return result


first = load('_regex_typed_data_first_set', FIRST / 'verify.py')
error = load('_regex_typed_data_error', ERROR / 'verify.py')
read, require = first.read, first.require


def fresh_owner(layer_recipe, report_path, manifest, stage):
    _, compiled, detail = layer_recipe(manifest, stage)
    row, = read(report_path)['functions']
    require(row['status'] == 'full_pascal_exact'
            and sha(image_bytes(compiled, row['compiled_va'], row['size'])) == row['compiled_sha256'],
            'Fresh consumer body differs from the pinned Pascal proof')
    return row, compiled, detail


def produce(manifest, native, chunk, stage):
    first_report = read(FIRST / 'proof.json')
    _, sets_image, _ = fresh_owner(first.compile_layer, FIRST / 'proof.json', manifest, stage / 's')
    error_code, error_image, _ = fresh_owner(error.common.compile_layer, ERROR / 'proof.json', manifest, stage / 'e')
    require(set(row['native_va'] for row in first_report['set_literals']) == {va for va, _, _ in SETS},
            'Different set literal owners')
    fields, objects = [], []

    def put(address, payload, kind, declarative, compiled_address):
        offset = native.get_offset_from_rva(address - manifest['image_base'])
        require(chunk['file_offset'] <= offset < offset + len(payload) <= chunk['file_offset'] + chunk['size']
                and address == chunk['va'] + offset - chunk['file_offset'], 'Typed data is outside the owned chunk')
        fields.append(dict(offset=offset - chunk['file_offset'], size=len(payload), type=kind, **declarative))
        objects.append(dict(va=address, offset=offset, size=len(payload), sha256=sha(payload),
                            type=kind, compiled_va=compiled_address))

    for va, ranges, name in SETS:
        witness, = [row for row in first_report['set_literals'] if row['native_va'] == va]
        code = char_set_bytes(ranges)
        require(code == image_bytes(sets_image, witness['va'], witness['size'])
                == image_bytes(native, va, len(code)) and sha(code) == witness['sha256'],
                'Different independently compiled byte-set representation')
        put(va, code, 'ByteCharSet', dict(ranges=ranges, name=name), witness['va'])
    for patch in error_code['patches']:
        if not patch['evidence'].startswith('immortal_ansi_string_'):
            continue
        at, va = patch['compiled_target'], patch['native_target']
        payload = ansi_literal(error_image, at)
        require(payload is not None and payload == ansi_literal(native, va), 'Different Delphi ANSI string object')
        put(va - 8, payload, 'AnsiString', dict(text=payload[8:-1].decode('ascii')), at - 8)
    require(len(objects) == 5 and sum(item['size'] for item in objects) == 121,
            'Different physical RegExpr data extent')
    expected = [[0x4AEB58, 0x4AEBB8], [0x4AF01C, 0x4AF02B], [0x4AF02C, 0x4AF036]]
    require(read(HERE / 'cases.json')['targets'] == [dict(va=lo, ranges=[[lo, hi]]) for lo, hi in expected],
            'Different explicit data claim intervals')
    bytes_used = {address for row in objects for address in range(row['va'], row['va'] + row['size'])}
    require(bytes_used == {address for lo, hi in expected for address in range(lo, hi)}, 'Different proved data intervals')
    return fields, objects


def check_placement(project, manifest, chunk, objects, native, folder):
    source = folder / CHUNK
    source.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(project / CHUNK, source)
    opaque = bytearray(native)
    for owner in objects:
        for index in range(owner['offset'], owner['offset'] + owner['size']):
            opaque[index] ^= 255
    (folder / 'opaque.bin').write_bytes(opaque)
    fixture = dict(manifest, chunks=[chunk], pascal=None, pascal_layers=[], opaque_sha256=sha(opaque))
    (folder / 'project.json').write_bytes(encode(fixture))
    closed = opaque_reads(source, chunk)
    require(all(any(lo <= item['offset'] and item['offset'] + item['size'] <= hi for lo, hi in closed)
                for item in chunk[KEY]), 'Source-owned data is outside the original opaque reads')

    def empty_pascal(_root, data, _image, edits):
        require(not edits and not data['pascal_layers'], 'Unexpected code in the scoped data placement check')
        return {}, None

    def unexpected_compile(*_args, **_kwargs):
        raise AssertionError('Only the scoped assembly chunk should be built')

    builder = extend_builder(partial(build_project, apply_pascal=empty_pascal, assemble=assemble), unexpected_compile)
    output = folder / 'stage.exe'
    with redirect_stdout(io.StringIO()):
        result = builder(folder, project / 'tools/nasm.exe', output, workers=1)
    require(result['whole_file_byte_exact'] and result['assembly_chunks_built'] == 1
            and output.read_bytes() == native, 'Production assembly did not replace all poisoned typed bytes')


def physical(manifest, before, native, objects):
    prior, _ = dependencies(before, native, workers=1, validate=False)
    following, _ = dependencies(manifest, native, workers=1, validate=False)
    for item in objects:
        start, size = item['offset'], item['size']
        require(full(prior, start, size) and not any(following[start:start + size]),
                'Data credit overlaps a prior producer or is still opaque')
    require(sum(prior) - sum(following) == 121, 'Different physical source-byte gain')
    return len(native) - sum(following)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    ensure(REC)
    manifest_path = REC / 'project.json'
    manifest = read(manifest_path)
    native_path = ROOT / 'decomp/game/cossacks.exe'
    raw = native_path.read_bytes()
    native = load_pe(raw)
    require(sha(raw) == manifest['original_sha256'], 'Different pinned image')
    old_chunk, = [item for item in manifest['chunks'] if item['source'] == CHUNK]
    with tempfile.TemporaryDirectory(prefix='retd-', dir=ROOT / '.local') as folder:
        stage = Path(folder)
        fields, objects = produce(manifest, native, old_chunk, stage)
        before = dict(manifest, chunks=[{k: v for k, v in item.items() if k != KEY} if item is old_chunk else item
                                      for item in manifest['chunks']])
        new = dict(old_chunk, **{KEY: fields, 'source_typed_proof': MODULE})
        candidate = dict(manifest, chunks=[new if item is old_chunk else item for item in manifest['chunks']])
        require(args.install or old_chunk == new, 'Typed data manifest differs from the proof')
        check_placement(REC, candidate, new, objects, raw, stage / 'p')
        physical(candidate, before, raw, objects)
    inputs = (Path(__file__), HERE / 'cases.json', FIRST / 'verify.py', FIRST / 'proof.json', FIRST / 'inputs-sha256.json',
              ERROR / 'verify.py', ERROR / 'proof.json', ERROR / 'inputs-sha256.json', REC / CHUNK,
              REC / 'pascal-regex/RegExpr.pas', REC / 'pascal-regex-first-set/RegExpr.pas',
              C3 / 'typed_opaque_fields.py', C3 / 'typed_opaque_install.py', C3 / 'address_link.py',
              EXP / 'fixed-map-bindings-127/mixed_data_image.py')
    report = dict(module=MODULE, functions=[], producer=CHUNK, image_sha256=sha(raw), physical_bytes=121,
                  objects=objects, source_fields=fields, install_key=KEY,
                  substitution=dict(inverted_bytes=121, ordinary_assembly_chunks=1, image_match=True),
                  inputs={path.relative_to(ROOT).as_posix(): sha(path.read_bytes()) for path in inputs})
    proof = HERE / 'proof.json'
    if args.install:
        require(KEY not in old_chunk and not proof.exists(), 'Typed data already installed')
        manifest_path.write_bytes(encode(candidate))
        proof.write_bytes(encode(report))
    else:
        require(read(proof) == report, 'Frozen RegExpr data proof differs')
    print('Five source-generated Delphi objects restored all 121 inverted bytes')


if __name__ == '__main__':
    main()
