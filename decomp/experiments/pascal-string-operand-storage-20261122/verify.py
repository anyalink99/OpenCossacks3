"""Prove stock PsAPI PAnsiChar and SynEdit AnsiString operand storage."""
import argparse
from collections import defaultdict
import importlib.util
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile


HERE = Path(__file__).resolve().parent
MODULE = HERE.name
PSAPI = HERE.parent / 'delphi-psapi-20261122'
LIBRARY = HERE.parent / 'library-ansi-storage-20261122'
recipe = importlib.util.spec_from_file_location('_verified_library_string_operands', LIBRARY / 'verify.py')
library = importlib.util.module_from_spec(recipe)
recipe.loader.exec_module(library)
BINDER, PROJECT, ROOT = library.BINDER, library.PROJECT, library.ROOT
REPLAYS, collect, code = library.REPLAYS, library.collect, library.code
digest, load, opaque_reads, read, require = library.digest, library.load, library.opaque_reads, library.read, library.require

from mixed_data_image import validate_string_ownership
import operand_storage_fields as storage


PSAPI_SOURCE = 'asm/00_004a1002_pascal_strings.asm'
NATIVE_IMAGE = ROOT / 'decomp/game/cossacks.exe'
PSAPI_PROOF = PSAPI / 'proof.json'
PSAPI_PINS = PSAPI / 'inputs-sha256.json'


def psapi_objects(manifest, image, chunks, stage):
    proof = load('_operand_psapi_code', PSAPI / 'verify.py')
    cfg = proof.settings(manifest)
    layers, bodies = proof.measure(manifest, cfg, image, stage / 'psapi')
    admitted = [layer for layer in manifest['pascal_layers'] if layer.get('module', '').startswith(PSAPI.name+'-')]
    require(admitted == layers and read(PSAPI_PROOF)['functions'] == bodies, 'Different fresh PsAPI MAP/CFG ABI proof')
    result = {}
    chunk = chunks[PSAPI_SOURCE]
    closed = opaque_reads(PROJECT / PSAPI_SOURCE, chunk)
    for row in bodies[0]['ownership']['literal_objects']:
        va, size, text = row['va'], row['size'], row['text']
        offset = image.get_offset_from_rva(va - manifest['image_base'])
        local = offset - chunk['file_offset']
        payload = storage.payload(dict(type='PAnsiChar', text=text))
        require(len(payload) == size and chunk['va'] + local == va
                and any(a <= local < local + size <= b for a, b in closed),
                'PsAPI PAnsiChar extent differs from its closed opaque slot')
        actual = dict(row, type='PAnsiChar', offset=offset, chunk=PSAPI_SOURCE, sha256=digest(payload),
                      symbol='PsAPI.CheckPSAPILoaded', source=f'decomp/recovered/{proof.SOURCE}')
        require(result.setdefault(va, actual) == actual, 'Different compiled PsAPI literal alias')
    require(len(result) == 19 and sum(row['size'] for row in result.values()) == 381,
            'Different PsAPI string count')
    return list(result.values())


def groups(manifest, objects, install, *, module=MODULE):
    chunks = {row['source']: row for row in manifest['chunks']}
    by_chunk = defaultdict(list)
    for row in objects:
        chunk = chunks[row['chunk']]
        field = dict(offset=row['offset'] - chunk['file_offset'], size=row['size'], type=row['type'], text=row['text'])
        require(len(storage.payload(field)) == row['size'], 'Different measured string operand width')
        by_chunk[row['chunk']].append(field)
    for source, fields in by_chunk.items():
        chunk = chunks[source]
        fields.sort(key=lambda field: field['offset'])
        if install:
            require(not chunk.get(storage.KEY) and 'source_operand_proof' not in chunk, 'Existing operand owner')
            chunk[storage.KEY] = fields
            chunk['source_operand_proof'] = module
        else:
            require(chunk.get(storage.KEY) == fields and chunk.get('source_operand_proof') == module,
                    'Different installed operand ownership')
        storage.check(chunk)
    return dict(by_chunk)


def poison(manifest, objects, fields, native):
    with tempfile.TemporaryDirectory(prefix='op-place-', dir=ROOT/'.local') as folder:
        stage = Path(folder)
        template = bytearray(native)
        for row in objects:
            lo, hi = row['offset'], row['offset'] + row['size']
            template[lo:hi] = bytes(value ^ 255 for value in template[lo:hi])
        chunks = [dict(row, **{storage.KEY: fields[row['source']]})
                  for row in manifest['chunks'] if row['source'] in fields]
        for row in chunks:
            dest = stage / row['source']
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(PROJECT / row['source'], dest)
        private = dict(manifest, pascal=None, pascal_layers=[], chunks=chunks, opaque_sha256=digest(template))
        (stage/'opaque.bin').write_bytes(template)
        staged_manifest = stage/'project.json'
        staged_manifest.write_bytes(code.base.v.ENC(private))
        args = [sys.executable,'-B',str(ROOT/'decomp/decomp.py'),'mixed','build','--project',str(stage),
                '--nasm',str(PROJECT/'tools/nasm.exe'),'--workers','2']

        def build():
            return subprocess.run(args,capture_output=True,text=True,errors='replace')

        result = build()
        require(result.returncode == 0, (result.stderr + result.stdout)[-2500:])
        require((stage/'build/cossacks.exe').read_bytes() == native, 'Operand poison changed the complete image')
        for kind in sorted({row['type'] for row in objects}):
            field = next(row for rows in fields.values() for row in rows if row['type'] == kind)
            old = field['text']
            field['text'] = ('X' if old[0] != 'X' else 'Y') + old[1:]
            staged_manifest.write_bytes(code.base.v.ENC(private))
            field['text'] = old
            negative = build()
            require(negative.returncode != 0 and 'differs from verified baseline' in negative.stderr,
                    f'Changed {kind} escaped the ordinary baseline guard')
    return len(chunks)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    manifest_path = PROJECT / 'project.json'
    manifest = read(manifest_path)
    image = code.base.engine.load_image()
    native = NATIVE_IMAGE.read_bytes()
    require(digest(native) == code.BASELINE, 'Different pinned native image')
    case = read(HERE/'cases.json')
    chunks = {row['source']: row for row in manifest['chunks']}
    with tempfile.TemporaryDirectory(prefix='lib-ansi-diag-',dir=ROOT/'.local') as scratch:
        stage = Path(scratch)
        ansi, pins = collect(manifest, case['ansi_cases'], stage, image, chunks)
        require(len(ansi) == 23 and sum(row['size'] for row in ansi) == 561,
                'Different freshly measured SynEdit objects')
        pchars = psapi_objects(manifest, image, chunks, stage)
    objects = sorted([*pchars, *[dict(row,type='AnsiString') for row in ansi]],key=lambda row:row['va'])
    require([dict(va=row['va'],size=row['size']) for row in objects] == case['targets'],
            'Different freshly measured guarded string objects')
    require(all(a['va']+a['size']<=b['va'] for a,b in zip(objects,objects[1:])), 'Overlapping compiled string intervals')
    fields = groups(manifest, objects, args.install)
    storage.validate(manifest, validate_string_ownership)
    count = poison(manifest, objects, fields, native)
    deps = (Path(__file__), HERE/'cases.json', HERE/'physical.py',
            PSAPI/'verify.py', PSAPI_PROOF, PSAPI_PINS, LIBRARY/'verify.py',
            BINDER/'map_binding.py', BINDER/'mixed_data_image.py',
            ROOT/'decomp/toolchain/c3/operand_storage_fields.py',
            ROOT/'decomp/toolchain/c3/operand_storage_install.py',
            PROJECT/'pascal-psapi-20261122/PsAPI.pas',PROJECT/'pascal-psapi-20261122/PsAPIProbe.dpr')
    deps += tuple(PROJECT/source for source in fields)
    deps += tuple(Path(sys.modules[replay.__module__].__file__) for replay in REPLAYS.values())
    pins.update({path.relative_to(ROOT).as_posix():digest(path.read_bytes()) for path in deps})
    total = sum(row['size'] for row in objects)
    proof = dict(module=MODULE, functions=[], image_sha256=code.BASELINE,
                 physical_bytes=total, objects=objects, operand_fields=fields,
                 inputs=pins, substitution=dict(mode='invert persisted template bytes',
                 complete_image_match=True, candidate_bytes=total, assembled_chunks=count,
                 changed_PAnsiChar_rejected=True, changed_AnsiString_rejected=True))
    proof_path = HERE/'proof.json'
    if args.install:
        require(not proof_path.exists(), 'Already installed')
        proof_path.write_bytes(code.base.encode(proof))
        manifest_path.write_bytes(code.base.v.ENC(manifest))
    else:
        require(read(proof_path) == proof, 'Different frozen operand-storage proof')
    print(f'{len(objects)} fresh Delphi operand objects. All {total} inverted bytes restored.')


if __name__ == '__main__':
    main()
