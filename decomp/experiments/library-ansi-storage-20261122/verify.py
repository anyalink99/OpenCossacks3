"""Rebuild and install immutable AnsiString operands from accepted library consumers."""
import argparse
from collections import defaultdict
from pathlib import Path
import sys
import tempfile


HERE = Path(__file__).resolve().parent
MODULE = HERE.name
SYNEDIT = HERE.parent / 'synedit-command-name-storage-20261122'
sys.path.insert(0, str(SYNEDIT))
from verify import (BINDER, OPAQUE, PROJECT, ROOT, ansi_literal, code, digest, image_bytes,
                    load, opaque_reads, read, relocation_types, require)

from address_link import replay_link
import d7_except_link
import d7_except_link_v4
import d7_switch_link
from map_binding import MapBindings


REPLAYS = {
    None: replay_link,
    d7_except_link.PROFILE: d7_except_link.replay,
    d7_except_link_v4.PROFILE: d7_except_link_v4.replay,
    d7_switch_link.PROFILE: d7_switch_link.replay,
}
RESOURCE_DIRECTORY = 'pascal-glscene-scene/svn-2004-06-30-GLScene'
RESOURCE_PINS = {
    'BUTTONS.RES': 'dbe02d91846d0469cd271167f073ab681b9ec2c48615e7a6e5ff81e3dfdd835d',
    'CONTROLS.RES': '0510a80da4958c1992f29cfc8c39c194326b10dd02b6c424ff7bdce0b710d067',
    'EXTDLGS.RES': '3d8fc38dcc9e61f08eb21592656dbfe09cddb632ff8112f4d3bfbaf6ed761353',
}


def by_carrier(manifest, cases):
    grouped = {}
    layers = {layer.get('module'): layer for layer in manifest['pascal_layers']}
    for case in cases:
        layer = layers[case['module']]
        consumer, = [row for row in layer['functions'] if row['va'] == case['consumer']]
        settings = {key: value for key, value in layer.items() if key not in ('module', 'functions', 'claim', 'skipped')}
        key = code.base.encode(settings)
        grouped.setdefault(key, (settings, []))[1].append((case, consumer))
    return grouped.values()


def check_consumer(native, image, mapped, function):
    proof = function['link_proof']
    ca, va, size = mapped.resolve(function), function['va'], function['size']
    require((ca, va, size) == (proof['compiled_va'], proof['native_va'], proof['size']), 'Different installed MAP bound')
    compiled, baseline = image_bytes(image, ca, size), image_bytes(native, va, size)
    require(digest(compiled) == proof['compiled_sha256'] and digest(baseline) == function['baseline_sha256'],
            'Different installed library body')
    replay = REPLAYS[proof.get('cfg_profile')]
    require(replay(compiled, ca, image, va, proof) == baseline, 'Different live library CFG/ABI replay')
    return ca, compiled, baseline, proof


def collect(manifest, cases, work, native, chunks):
    pinned_source = {}
    objects = []
    native_relocations = relocation_types(native)
    for number, (settings, group) in enumerate(by_carrier(manifest, cases)):
        scoped = dict(settings)
        if RESOURCE_DIRECTORY in settings.get('unit_directories', ()):
            # The archived carrier resolves these Delphi resources through
            # its explicit -R path while its Pascal sources stay in scope.
            scoped['sources'] = settings['sources'] + [
                dict(path=f'{RESOURCE_DIRECTORY}/{name}', sha256=value) for name, value in RESOURCE_PINS.items()
            ]
        # Retain the per-carrier nesting used for the verified MAP receipts.
        compiled, detail = code.base.shared.compile_owned(code.base.helper, work / str(number) / '0', scoped)
        mapped = MapBindings(detail, compiled)
        compiled_relocations = relocation_types(compiled)
        source_names = defaultdict(list)
        for item in scoped['sources']:
            path = Path(item['path'])
            if path.suffix.casefold() == '.pas':
                source_names[path.stem.casefold()].append(path.as_posix())
            pinned_source[(PROJECT / path).relative_to(ROOT).as_posix()] = item['sha256']

        consumers = {}
        for case, function in group:
            va, size, consumer = case['va'], case['size'], function['va']
            chunk = chunks[case['chunk']]
            if consumer not in consumers:
                consumers[consumer] = check_consumer(native, compiled, mapped, function)
            ca, source_body, native_body, proof = consumers[consumer]
            prefix, _, _ = function['map_symbol'].partition('.')
            source, = source_names[prefix.casefold()]
            offsets = []
            for patch in proof['patches']:
                if (patch['native_target'] != va + 8
                        or not patch['evidence'].startswith('immortal_ansi_string_')):
                    continue
                position, target = patch['offset'], patch['compiled_target']
                value = ansi_literal(compiled, target)
                dependency = dict(va=target - 8, size=size, sha256=digest(value)) if value else None
                require(value and dependency == patch.get('dependency') and len(value) == size
                        and value == ansi_literal(native, va + 8), f'Different fresh compiler literal at {va:#x}')
                require(patch['kind'] == 'image_immediate' and not patch['relative'] and patch['width'] == 4
                        and native_relocations.get(consumer + position) == compiled_relocations.get(ca + position) == 3
                        and int.from_bytes(source_body[position:position + 4], 'little') == target
                        and int.from_bytes(native_body[position:position + 4], 'little') == va + 8,
                        f'Different original or compiled operand at {va:#x}')
                require(not any(native_relocations.get(i) for i in range(va, va + size))
                        and not any(compiled_relocations.get(i) for i in range(target - 8, target - 8 + size)),
                        f'Unexpected relocation within literal {va:#x}')
                offsets.append(dict(offset=position, compiled_target=target, digest=dependency['sha256']))
            require(bool(offsets), f'Missing independently verified literal {va:#x}')
            offset = native.get_offset_from_rva(va - manifest['image_base'])
            rel = offset - chunk['file_offset']
            closed = opaque_reads(PROJECT / chunk['source'], chunk)
            require(va == chunk['va'] + rel and any(a <= rel < rel + size <= b for a, b in closed),
                    f'Literal {va:#x} is outside its assembler opaque input')
            value = ansi_literal(native, va + 8)
            text = value[8:-1].decode('ascii')
            objects.append(dict(case, offset=offset, text=text, sha256=digest(value),
                                source=f'decomp/recovered/{source}', symbol=function['map_symbol'], operands=offsets))
    return sorted(objects, key=lambda row: row['va']), pinned_source


def organize(objects, chunks, installing):
    grouped = defaultdict(list)
    for obj in objects:
        grouped[obj['chunk']].append(obj)
    result = {}
    for source, rows in sorted(grouped.items()):
        chunk = chunks[source]
        fields = [dict(offset=row['offset'] - chunk['file_offset'], size=row['size'],
                       type='AnsiString', text=row['text']) for row in rows]
        if installing:
            require('source_string_proof' not in chunk, f'Existing scoped source-string proof for {source}')
            prior = chunk.get('source_strings', [])
        else:
            require(chunk['source_string_proof'] == MODULE and all(field in chunk['source_strings'] for field in fields),
                    f'Expected installed source-string fields for {source}')
            prior = [row for row in chunk['source_strings'] if row not in fields]
        combined = sorted(prior + fields, key=lambda row: row['offset'])
        require(all(a['offset'] + a['size'] <= b['offset'] for a, b in zip(combined, combined[1:])),
                f'Overlapping source strings for {source}')
        result[source] = dict(source_fields=fields, previous_source_fields=prior)
        if installing:
            chunk['source_strings'] = combined
            chunk['source_string_proof'] = MODULE
        else:
            require(chunk['source_strings'] == combined, f'Different installed order in {source}')
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    manifest_path = PROJECT / 'project.json'
    project = read(manifest_path)
    image = code.base.engine.load_image()
    native = bytes(image.__data__)
    require(digest(native) == code.BASELINE, 'Different pinned native input')
    spec = read(HERE / 'cases.json')
    by_source = {row['source']: row for row in project['chunks']}
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    installed = {span for row in ledger for span in map(tuple, row['ranges'])}
    occupied = [(row['va'], row['va'] + row['size']) for layer in (project['pascal'], *project['pascal_layers'])
                for row in layer['functions']]
    for row in spec['cases']:
        lo, hi = row['va'], row['va'] + row['size']
        require(not any(lo < end and start < hi for start, end in occupied)
                and not any(lo < end and start < hi for start, end in installed),
                f'Literal overlaps an installed code owner: {lo:#x}')
    with tempfile.TemporaryDirectory(prefix='lib-ansi-diag-', dir=ROOT / '.local') as stage:
        objects, source_hashes = collect(project, spec['cases'], Path(stage), image, by_source)
    require([dict(va=row['va'], size=row['size']) for row in objects] == spec['targets'],
            'Fresh compiler emitted a different reserved interval set')
    require(all(a['va'] + a['size'] <= b['va'] for a, b in zip(objects, objects[1:])), 'Duplicate source-data bytes')
    groups = organize(objects, by_source, args.install)
    sys.path.insert(0, str(OPAQUE))
    runner = load('_library_ansi_opaque_substitution', OPAQUE / 'verify.py')
    chunks = [dict(row, source_strings=groups[row['source']]['source_fields']) if row['source'] in groups else row
              for row in project['chunks']]
    rows = [dict(item, producer=item['chunk']) for item in objects]
    changed = runner.poison(dict(project, chunks=chunks), {}, rows, native)
    require(changed == len(groups), 'Different affected opaque assembly set')

    dependencies = (Path(__file__), HERE / 'physical.py', HERE / 'cases.json', SYNEDIT / 'verify.py',
                    OPAQUE / 'verify.py', BINDER / 'mixed_data_image.py', BINDER / 'map_binding.py')
    dependencies += tuple(PROJECT / source for source in groups)
    dependencies += tuple(Path(sys.modules[replay.__module__].__file__) for replay in REPLAYS.values())
    sources = dict(source_hashes, **{path.relative_to(ROOT).as_posix(): digest(path.read_bytes())
                                    for path in dependencies})
    total = sum(row['size'] for row in objects)
    proof = dict(module=MODULE, functions=[], image_sha256=code.BASELINE, physical_bytes=total, objects=objects,
                 chunks=groups, inputs=sources,
                 substitution=dict(mode='invert persisted template bytes', complete_image_match=True,
                                   candidate_bytes=total, assembled_chunks=changed, source_edit_guard=True))
    out = HERE / 'proof.json'
    if args.install:
        require(not out.exists(), 'Already installed')
        out.write_bytes(code.base.encode(proof))
        manifest_path.write_bytes(code.base.v.ENC(project))
    else:
        require(read(out) == proof, 'Different frozen library string proof')
    print(f'{len(objects)} fresh Pascal AnsiStrings. All {total} inverted bytes re-emitted across {changed} chunks.')


if __name__ == '__main__':
    main()
