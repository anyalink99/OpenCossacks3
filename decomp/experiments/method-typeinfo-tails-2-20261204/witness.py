"""Fresh DCC32 witness of version 2's name sources (pinned compiler and accepted sources, no game bytes compiled in).

1. Version 1's fixture (witness.py of method-typeinfo-tails-20261130, unchanged): tail layout, TCallConv 0 and
   references to the declared types' records.
2. The typeless names: the accepted layer that declares them (typeless.json `layer`, the manifest layer of
   pascal-glscene-native-render-context: GLTexture.pas of that layer plus the GLScene 1000714 units it lists) is
   compiled with witness/MethodTails2.dpr, which declares the three game event types with their GLScene
   signatures (TColorVector, TTexPoint, TRenderContextInfo, Single, TObject, Boolean). Required:
   * each typeless.json name is declared (`Name =`) in its pinned source and no TypeInfo record of that name is
     linked into the witness;
   * every reference to a typeless type is nil, every other reference names the record of its type (Single,
     TObject, Boolean);
   * the compiled parameter lists equal the declared signatures (returned for verify.py's native comparison).
"""
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path
import re
import shutil
import struct
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
_spec = spec_from_file_location('method_tails32_v1_witness', HERE.parent / 'method-typeinfo-tails-20261130' / 'witness.py')
v1 = module_from_spec(_spec)
_spec.loader.exec_module(v1)
require = v1.require
LAYER = 'decomp/recovered/project-manifest/layers/0936-pascal-glscene-native-render-context.json'
PROBE = 'witness/MethodTails2.dpr'
METHODS = (b'THeightFieldGetHeightEvent', b'THeightFieldGetHeight2Event', b'TOSWVisibilityDeterminationEvent')


def image_of(root, typeless, probe=None, extra=None):
    """Compile the accepted layer's sources with the probe; returns the DLL bytes."""
    rec = root / 'decomp/recovered'
    layer = json.loads((root / LAYER).read_bytes())
    with tempfile.TemporaryDirectory(prefix='methodtail2-') as temp:
        work = Path(temp)
        for s in layer['sources']:
            if s['path'].lower().endswith('.dpr'):
                continue
            src = rec / s['path']
            require(v1_digest(src.read_bytes()) == s['sha256'], 'Changed accepted layer source: ' + s['path'])
            shutil.copyfile(src, work / Path(s['path']).name)
        for name, entry in typeless.items():
            text = (root / entry['source']).read_text(encoding='latin-1')
            require(re.search(r'^\s*%s\s*=' % re.escape(name), text, re.M | re.I),
                    'Typeless type not declared in its source: ' + name)
            require(Path(entry['source']).stem.lower() == entry['unit'].lower(), 'Unit of ' + name)
            require(any(Path(s['path']).name.lower() == Path(entry['source']).name.lower()
                        and rec / s['path'] == root / entry['source'] for s in layer['sources']),
                    'Typeless source is not a source of the accepted layer: ' + name)
        if extra:
            for name, text in extra.items():
                (work / name).write_text(text, encoding='latin-1', newline='\n')
        (work / 'MethodTails2.dpr').write_bytes(probe if probe is not None else (HERE / PROBE).read_bytes())
        subprocess.run([str(rec / 'tools/Delphi7/bin/DCC32.EXE'), '-B', '-Q', '-U' + str(rec / 'tools/Delphi7/lib'),
                        'MethodTails2.dpr'], cwd=work, check=True, capture_output=True)
        return (work / 'MethodTails2.dll').read_bytes()


def v1_digest(data):
    import hashlib
    return hashlib.sha256(data).hexdigest()


def records(image, typeless):
    pe = struct.unpack_from('<I', image, 0x3c)[0]
    base = struct.unpack_from('<I', image, pe + 52)[0]
    opt = struct.unpack_from('<H', image, pe + 20)[0]
    _, _, rva, size, raw = struct.unpack_from('<8sIIII', image, pe + 24 + opt)
    delta = base + rva - raw

    def heads():
        for k in range(raw + 4, raw + size - 64):
            n = image[k + 1]
            if 0 < image[k] < 22 and n and struct.unpack_from('<I', image, k - 4)[0] == k + delta:
                yield k, image[k + 2:k + 2 + n]

    def name_of_cell(cell):
        rec = struct.unpack_from('<I', image, cell - delta)[0] - delta
        return image[rec + 2:rec + 2 + image[rec + 1]]
    names = {}
    for k, name in heads():
        names.setdefault(name, []).append(k)
    for name in typeless:
        require(name.encode() not in names, 'Typeless type has a TypeInfo record in the witness: ' + name)
    out = {}
    for method in METHODS:
        hits = [k for k in names.get(method, []) if image[k] == 8]
        require(len(hits) == 1, 'Witness method record ' + method.decode())
        rec = hits[0]
        r, cc, refs = v1.tail(image, rec)
        require(image[cc] == 0, 'Calling convention of a declaration without a directive is not register')
        start = rec + 2 + image[rec + 1]
        got = []
        for x in ([r] if r else []) + refs:
            cell = struct.unpack_from('<I', image, x)[0]
            got.append(None if cell == 0 else name_of_cell(cell).decode())
        out[method.decode()] = dict(signature=image[start:(r if r else cc)].hex(), refs=got)
    return out


def check(root, typeless_path='decomp/experiments/method-typeinfo-tails-2-20261204/typeless.json', probe=None, extra=None):
    root = Path(root)
    fixture = v1.check(root / 'decomp/recovered/tools/Delphi7')
    typeless = json.loads((root / typeless_path).read_bytes())
    image = image_of(root, typeless, probe, extra)
    out = records(image, typeless)
    for method, rec in out.items():
        for ref in rec['refs']:
            require(ref is None or ref not in typeless, 'Typeless type referenced by a record: %s' % ref)
    return dict(v1=fixture, methods=out)


if __name__ == '__main__':
    import sys
    print(json.dumps(check(sys.argv[1] if len(sys.argv) > 1 else HERE.parents[2]), indent=1))
