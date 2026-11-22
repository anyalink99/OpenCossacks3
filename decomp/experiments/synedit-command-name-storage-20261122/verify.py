"""Prove stock SynEdit command names from freshly compiled managed string records."""
import argparse
import importlib.util
from pathlib import Path
import struct
import sys
import tempfile


HERE = Path(__file__).resolve().parent
MODULE = HERE.name
CODE = HERE.parent / 'synedit-keycmds-finalization-20261122'
OPAQUE = HERE.parent / 'opaque-source-audit-20261122'


def load(name, path):
    recipe = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(recipe)
    recipe.loader.exec_module(module)
    return module


code = load('_synedit_keycmds_consumer', CODE / 'verify.py')
ROOT, PROJECT, read, digest, require = code.ROOT, code.PROJECT, code.read, code.digest, code.require

from address_link import ansi_literal, image_bytes, load_pe, relocation_types

BINDER = HERE.parent / 'fixed-map-bindings-127'
sys.path.insert(0, str(BINDER))
from mixed_data_image import opaque_reads


CHUNK = 'asm/00_008a1032.asm'


def fresh_array(project, native, work):
    seed, = [layer for layer in project['pascal_layers']
             if any(row['va'] == code.INITIALIZER for row in layer['functions'])]
    initializer, = [row for row in seed['functions'] if row['va'] == code.INITIALIZER]
    settings, finalizer = code.prove(project, seed, initializer, native, work)
    admitted, = [layer for layer in project['pascal_layers'] if layer.get('module') == CODE.name]
    require(settings == admitted and read(CODE / 'proof.json')['functions'] == [finalizer],
            'Fresh SynEdit compiler output differs from the installed lifecycle proof')
    image = load_pe((work / settings['source_directory'] / 'build' / settings['output_image']).read_bytes())
    array = finalizer['ownership']['compiled_storage']['data']
    return image, array, finalizer['ownership']['entries']


def records(manifest, native, compiled, compiled_array, expected, chunk):
    native_relocations, compiled_relocations = relocation_types(native), relocation_types(compiled)
    closed = opaque_reads(PROJECT / CHUNK, chunk)
    objects = []
    for index, (value, name) in enumerate(expected):
        nrecord = code.ARRAY + 8 * index
        crecord = compiled_array + 8 * index
        ni, np = struct.unpack('<iI', image_bytes(native, nrecord, 8))
        ci, cp = struct.unpack('<iI', image_bytes(compiled, crecord, 8))
        payload = name.encode('ascii')
        generated = struct.pack('<iI', -1, len(payload)) + payload + b'\0'
        require(ni == ci == value and ansi_literal(native, np) == ansi_literal(compiled, cp) == generated,
                f'Different physical Pascal AnsiString entry at slot {index}')
        require(native_relocations.get(nrecord + 4) == compiled_relocations.get(crecord + 4) == 3,
                f'Different pointer storage at slot {index}')
        va, size = np - 8, len(generated)
        off = native.get_offset_from_rva(va - manifest['image_base'])
        rel = off - chunk['file_offset']
        require(va == chunk['va'] + rel and any(a <= rel < rel + size <= b for a, b in closed),
                f'Command name is outside the closed opaque spans at slot {index}')
        require(not any(native_relocations.get(site) for site in range(va, va + size))
                and not any(compiled_relocations.get(site) for site in range(cp - 8, cp - 8 + size)),
                f'Overlapping relocation inside command name at slot {index}')
        objects.append(dict(va=va, offset=off, size=size, sha256=digest(generated), text=name, value=value,
                            array_slot=index, native_pointer_cell=nrecord + 4, compiled_pointer=cp))
    return sorted(objects, key=lambda item: item['va'])


def select_fields(chunk, objects):
    result = [dict(type='AnsiString', text=row['text'], size=row['size'], offset=row['offset'] - chunk['file_offset'])
              for row in objects]
    require(all(a['offset'] + a['size'] <= b['offset'] for a, b in zip(result, result[1:])),
            'Overlapping command-name fields')
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    manifest_path = PROJECT / 'project.json'
    manifest = read(manifest_path)
    native = code.base.engine.load_image()
    native_bytes = bytes(native.__data__)
    require(digest(native_bytes) == code.BASELINE, 'Different pinned native image')
    chunk, = [row for row in manifest['chunks'] if row['source'] == CHUNK]
    with tempfile.TemporaryDirectory(prefix='synstr-', dir=ROOT / '.local') as scratch:
        compiled, address, expected = fresh_array(manifest, native, Path(scratch) / 'carrier')
        objects = records(manifest, native, compiled, address, expected, chunk)
    targets = [dict(va=row['va'], size=row['size']) for row in objects]
    total = sum(row['size'] for row in objects)
    require(len(objects) == code.COUNT and total == 2056 and targets == read(HERE / 'cases.json')['targets'],
            'Different guarded command-name intervals')
    original_proof = read(OPAQUE / 'proof.json')
    prior = [dict(offset=row['offset'] - chunk['file_offset'], size=row['size'], text=row['text'],
                  type='AnsiString' if row['kind'] == 'pascal_ansistring' else 'ShortString')
             for row in original_proof['rows']
             if row['producer'] == CHUNK and row['kind'] in ('pascal_ansistring', 'rtti_shortstring')]
    fields = select_fields(chunk, objects)
    combined = sorted(prior + fields, key=lambda row: row['offset'])
    require(len(prior) == 172 and all(a['offset'] + a['size'] <= b['offset'] for a, b in zip(combined, combined[1:])),
            'The new command-name union overlaps previously installed fields')
    if args.install:
        require(chunk['source_strings'] == prior and 'source_string_proof' not in chunk,
                'Different reserved native data ownership')
        chunk['source_strings'] = combined
        chunk['source_string_proof'] = MODULE
    else:
        require(chunk['source_strings'] == combined and chunk['source_string_proof'] == MODULE,
                'Installed command names differ from the reviewed union')

    sys.path.insert(0, str(OPAQUE))
    poison = load('_synedit_opaque_poison', OPAQUE / 'verify.py')
    chunks = [dict(row, source_strings=fields) if row is chunk else row for row in manifest['chunks']]
    count = poison.poison(dict(manifest, chunks=chunks), {}, [dict(row, producer=CHUNK) for row in objects], native_bytes)
    require(count == 1, 'Expected one affected opaque-reading chunk')
    inputs = (Path(__file__), HERE / 'cases.json', HERE / 'physical.py',
              CODE / 'verify.py', CODE / 'proof.json', CODE / 'inputs-sha256.json',
              PROJECT / code.SOURCE, PROJECT / CHUNK, BINDER / 'mixed_data_image.py',
              OPAQUE / 'storage.py', OPAQUE / 'proof.json', OPAQUE / 'verify.py')
    proof = dict(module=MODULE, functions=[], image_sha256=code.BASELINE, producer=CHUNK,
                 source=f'decomp/recovered/{code.SOURCE}', consumer='SynEditKeyCmds.EditorCommandStrs',
                 native_array=code.ARRAY, native_array_offset=native.get_offset_from_rva(code.ARRAY - manifest['image_base']),
                 compiled_array=address, physical_bytes=total, objects=objects,
                 source_fields=fields, previous_source_fields=prior,
                 substitution=dict(mode='invert persisted template bytes', complete_image_match=True,
                                   candidate_bytes=total, assembled_chunks=count, source_edit_guard=True),
                 inputs={path.relative_to(ROOT).as_posix(): digest(path.read_bytes()) for path in inputs})
    report = HERE / 'proof.json'
    if args.install:
        require(not report.exists(), 'Already installed')
        report.write_bytes(code.base.encode(proof))
        manifest_path.write_bytes(code.base.v.ENC(manifest))
    else:
        require(read(report) == proof, 'Different frozen command-name data proof')
    print(f'{len(objects)} compiled SynEdit command names. All {total:,} inverted source bytes were re-emitted.')


if __name__ == '__main__':
    main()
