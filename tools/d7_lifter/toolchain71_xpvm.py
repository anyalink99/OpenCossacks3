"""Toolchain profile delphi71-xpvm: Delphi 7.1 with the deterministic address-space shim.

`delphi71_xpvm(settings)` returns a copy of a layer's Delphi 7.0 or 7.1 compiler set (`compiler`,
`compiler_sha256`, `compiler_support`, `libraries`, `library_directory`) whose compiler and support files come
from decomp/recovered/tools/Delphi71-xpvm/bin (hashes from its pinned manifest, tools/delphi71_xpvm.py) and whose
libraries are the Delphi 7.1 ones (tools/d7_lifter/toolchain71.py). Profiles, flags and sources are not touched.

The profile is approved for the SynEdit LoadNewStyle harness only (owner decision Q-SYNORD4-1 = A, 2026-12-04);
see decomp/recovered/tools/Delphi71-xpvm/README.md. The SHA-pinned toolchain71.py stays unchanged.
"""
import copy
import hashlib
import json
from pathlib import Path

from toolchain71 import NEW as D71, delphi71, is_delphi71

ROOT = Path(__file__).resolve().parents[2]
TREE = ROOT / 'decomp/recovered/tools/Delphi71-xpvm'
MANIFEST = TREE / 'manifest.json'
XPVM = 'tools/Delphi71-xpvm/'
NAME = 'delphi71-xpvm'


def _hashes():
    m = json.loads(MANIFEST.read_text(encoding='utf-8'))
    if m.get('profile') != NAME:
        raise ValueError('Not the delphi71-xpvm manifest')
    return {row['path']: row['sha256'] for row in m['files']}


def _move(path, hashes):
    text = str(path).replace('\\', '/')
    at = text.find(D71 + 'bin/')
    if at < 0:
        raise ValueError('Not a Delphi 7.1 compiler path: ' + str(path))
    rel = text[at + len(D71):]
    if rel not in hashes:
        raise ValueError('delphi71-xpvm tree has no ' + rel)
    moved = text[:at] + XPVM + rel
    return (str(Path(moved)) if Path(text).is_absolute() else moved), hashes[rel]


def delphi71_xpvm(settings):
    hashes = _hashes()
    out = copy.deepcopy(settings if is_delphi71(settings) else delphi71(settings))
    out['compiler'], out['compiler_sha256'] = _move(out['compiler'], hashes)
    for row in out.get('compiler_support', []):
        row['path'], row['sha256'] = _move(row['path'], hashes)
    compiler = Path(out['compiler'])
    compiler = compiler if compiler.is_absolute() else ROOT / 'decomp/recovered' / compiler
    if hashlib.sha256(compiler.read_bytes()).hexdigest() != out['compiler_sha256']:
        raise ValueError('delphi71-xpvm compiler differs from its manifest')
    return out


def is_delphi71_xpvm(settings):
    return XPVM in str(settings.get('compiler', '')).replace('\\', '/')
