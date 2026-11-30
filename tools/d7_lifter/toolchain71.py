"""Delphi 7.1 Update compiler set for a Pascal layer (decomp/recovered/tools/Delphi71).

`delphi71(settings)` returns a copy of a layer's Delphi 7.0 compiler set (`compiler`, `compiler_sha256`,
`compiler_support`, `libraries`, `library_directory`) with every `tools/Delphi7/` path moved to `tools/Delphi71/` and
its hash taken from the pinned Delphi71 manifest (tools/delphi71_update.py). The file list is unchanged: the 7.1 tree
holds the same files, 39 of them patched by the official update. Paths may be project-relative or absolute (a round's
build settings); absolute paths stay absolute. Profiles and flags are not touched.
"""
import copy
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
TREE = ROOT / 'decomp/recovered/tools/Delphi71'
MANIFEST = TREE / 'manifest.json'
OLD, NEW = 'tools/Delphi7/', 'tools/Delphi71/'
NAME = 'delphi71-update1'


def _hashes():
    m = json.loads(MANIFEST.read_text(encoding='utf-8'))
    return {row['path']: row['sha256'] for row in m['files']}


def _move(path, hashes):
    text = str(path).replace('\\', '/')
    at = text.find(OLD)
    if at < 0:
        raise ValueError('Not a Delphi 7.0 toolchain path: ' + str(path))
    rel = text[at + len(OLD):]
    if rel not in hashes and rel.rstrip('/') not in ('bin', 'lib'):
        raise ValueError('Delphi 7.1 tree has no ' + rel)
    moved = text[:at] + NEW + rel
    return (str(Path(moved)) if Path(text).is_absolute() else moved), hashes.get(rel)


def delphi71(settings):
    hashes = _hashes()
    out = copy.deepcopy(settings)
    out['compiler'], out['compiler_sha256'] = _move(settings['compiler'], hashes)
    out['library_directory'] = _move(settings['library_directory'], hashes)[0]
    for key in ('compiler_support', 'libraries'):
        for row in out.get(key, []):
            row['path'], row['sha256'] = _move(row['path'], hashes)
    for key in ('compiler', 'library_directory'):
        p = Path(out[key])
        p = p if p.is_absolute() else ROOT / 'decomp/recovered' / p
        if not p.exists():
            raise ValueError('Missing Delphi 7.1 input ' + str(p))
    compiler = Path(out['compiler'])
    compiler = compiler if compiler.is_absolute() else ROOT / 'decomp/recovered' / compiler
    if hashlib.sha256(compiler.read_bytes()).hexdigest() != out['compiler_sha256']:
        raise ValueError('Delphi 7.1 compiler differs from its manifest')
    return out


def is_delphi71(settings):
    return NEW in str(settings.get('compiler', '')).replace('\\', '/')
