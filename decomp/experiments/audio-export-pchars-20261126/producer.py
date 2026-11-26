"""Build C strings from the Pascal dynamic-loader sources and their accepted link proofs."""
from collections import defaultdict
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import re

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = 'decomp/recovered/'
EXP = 'decomp/experiments/' + HERE.name + '/'
PREFIX = 'audio_export_names/chunk_'
FMOD = 'decomp/experiments/audio-loader-62/'
VORBIS = 'decomp/experiments/game-template-bodies-VorbisDispatch-20261124/'
OPENAL = 'decomp/experiments/game-template-bodies-OpenALDispatch-20261125/'
FMOD_SOURCE = REC + 'pascal-audio-loader/fmod.pas'
VORBIS_SOURCE = REC + 'pascal-game-template-bodies-VorbisDispatch-20261124/VorbisDispatch.pas'
OPENAL_SOURCE = REC + 'pascal-game-template-bodies-OpenALDispatch-20261125/OpenALDispatch.pas'


def read(path):
    return (ROOT / path).read_bytes()


def digest(data):
    return sha256(data).hexdigest()


def require(condition, reason):
    if not condition:
        raise ValueError(reason)


def fields(reader):
    result = []

    def add(group, va, spelling):
        require(re.fullmatch(r'[A-Za-z_][A-Za-z0-9_@.]*', spelling), 'Unexpected export spelling')
        raw = spelling.encode('ascii') + b'\0'
        # Fixed PE CODE mapping; verify.py checks this against the actual PE headers.
        result.append((va - 0x401000 + 0x400, group + '.' + spelling, group, raw, f'db "{spelling}", 0'))

    def load(name):
        return json.loads(reader(name))

    def patch_map(function):
        return {function['va'] + p['offset']: p for p in function['patches']}

    def patch_at(patches, site, va, kind):
        patch = patches[site]
        require(patch['kind'] == kind and patch['native_target'] == va and patch['width'] == 4,
                'Changed loader operand at ' + hex(site))
        return patch

    proof = load(FMOD + 'proof.json')
    loader, = (f for f in proof['functions'] if f['name'] == 'FMOD_Load')
    patches = patch_map(loader)
    by_target = defaultdict(list)
    for site, patch in patches.items():
        by_target[patch['native_target']].append(site)
    constants = {r['symbol']: r for r in proof['constants']}
    fmod_source = reader(FMOD_SOURCE).decode('latin1')
    assignments = re.findall(r"^\s*(\w+) := GetAddress\(FMODHandle, '([^']+)'\);", fmod_source, re.M)
    exports = proof['exports']
    require(len(assignments) == len(exports) == 226, 'Unexpected FMOD declaration count')
    for (name, spelling), registration in zip(assignments, exports):
        require((name, spelling) == (registration['symbol'], registration['export']), 'Wrong FMOD declaration')
        constant = constants[name + '.ExportName']
        va = constant['native_va']
        site, = by_target[va]
        source_patch = patch_at(patches, site, va, 'image_immediate')
        store_patch = patch_at(patches, site + 12, registration['native_slot'], 'image_memory')
        require((source_patch['compiled_target'], store_patch['compiled_target']) ==
                (constant['compiled_va'], registration['compiled_slot']), 'Changed FMOD carrier operands')
        require(bytes.fromhex(constant['hex']) == spelling.encode('ascii') + b'\0', 'Changed FMOD compiled spelling')
        add('FMOD', va, spelling)
    dll, = re.findall(r"^\s*FMOD_DLL\s*=\s*'([^']+\.dll)';", fmod_source, re.I | re.M)
    c = constants['DefaultLibraryName']
    site, = by_target[c['native_va']]
    patch = patch_at(patches, site, c['native_va'], 'image_immediate')
    require(patch['compiled_target'] == c['compiled_va'] and bytes.fromhex(c['hex']) == dll.encode() + b'\0', 'Different default FMOD DLL')
    add('FMOD', c['native_va'], dll)

    vorbis_source = reader(VORBIS_SOURCE).decode('ascii')
    vorbis_functions = {f['va']: f for f in load(VORBIS + 'proof.json')['functions']}
    for loader in load(VORBIS + 'loader-exports.json'):
        group = loader['lib']
        pattern = r"^    Entry_(\w+) := Windows.GetProcAddress\(" + re.escape(group) + r"Module, '(\w+)'\);$"
        assignments = re.findall(pattern, vorbis_source, re.M)
        require(len(assignments) == len(loader['exports']), 'Changed codec declaration count')
        patches = patch_map(vorbis_functions[loader['va']])
        for (name, spelling), export in zip(assignments, loader['exports']):
            require(name == spelling == export['export'], 'Changed codec export')
            site = export['store']
            patch_at(patches, site + 1, export['slot'], 'image_memory')
            patch_at(patches, site - (15 if group == 'VorbisEnc' else 12), export['literal'], 'image_immediate')
            add(group, export['literal'], spelling)

    openal_source = reader(OPENAL_SOURCE).decode('ascii')
    assignments = re.findall(r"^      Entry(\w+) := ResolveExport\('(\w+)'\);$", openal_source, re.M)
    registrations = load(OPENAL + 'registrations.json')
    require(len(assignments) == len(registrations) == 89, 'Changed OpenAL declaration count')
    patches = {}
    for function in load(OPENAL + 'proof.json')['functions']:
        patches.update(patch_map(function))
    for (name, spelling), registration in zip(assignments, registrations):
        require(name == spelling == registration['name'], 'Changed OpenAL export')
        site = registration['site']
        patch_at(patches, site + 1, registration['string'], 'image_immediate')
        patch_at(patches, site + 11, registration['slot'], 'image_memory')
        add('OpenAL', registration['string'], spelling)
    result.sort()
    require(len(result) == 416 and sum(len(r[3]) for r in result) == 8777, 'Incorrect export coverage')
    require(all(a[0] + len(a[3]) <= b[0] for a, b in zip(result, result[1:])), 'Overlapping export names')
    return result


# Reuse the verified opaque-span splitter in a private module instance. The loader
# supplies this experiment's paths; calls from other storage stages keep their own module.
_shared_path = HERE.parent / 'editor-published-schema-20261126/producer.py'
_spec = importlib.util.spec_from_file_location('_audio_export_span_writer', _shared_path)
_shared = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_shared)
_shared.EXP = EXP
_shared.PREFIX = PREFIX
compose = _shared.compose
prior_manifest = _shared.prior_manifest
pins = _shared.pins
