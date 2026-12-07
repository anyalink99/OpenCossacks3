"""Fresh DCC32 witness of the described enumeration subranges (pinned compiler, accepted sources, no game bytes).

For each subranges.json entry: its declaration occurs verbatim (whitespace-normalized) in the pinned declaring source,
that source belongs to the named accepted layer manifest (every non-dpr source of the layer is SHA-checked and copied),
and the entry's probe (version 2: one probe per declaring layer, witness/SubrangeWitness<Unit>.dpr, TypeInfo of
the subrange) is compiled with the layer's sources. The compiled record
must be a tkEnumeration whose BaseType is the parent enumeration (not itself), followed directly by the EnumUnitName;
returns the compiled description (ordinal type, bounds, parent name, unit) for verify.py.
"""
import hashlib
import json
from pathlib import Path
import re
import shutil
import struct
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
PROBE = 'witness/SubrangeWitnessForms.dpr'
ORD = ('otSByte', 'otUByte', 'otSWord', 'otUWord', 'otSLong', 'otULong')


def require(test, message):
    if not test:
        raise ValueError(message)


def normalized(text):
    return re.sub(r'\s+', ' ', text).strip().lower()


def compile_layer(root, layer_path, probe, extra=None):
    rec = root / 'decomp/recovered'
    layer = json.loads((root / layer_path).read_bytes())
    with tempfile.TemporaryDirectory(prefix='subrange-') as temp:
        work = Path(temp)
        for s in layer['sources']:
            if s['path'].lower().endswith('.dpr'):
                continue
            src = rec / s['path']
            require(hashlib.sha256(src.read_bytes()).hexdigest() == s['sha256'], 'Changed accepted layer source: ' + s['path'])
            shutil.copyfile(src, work / Path(s['path']).name)
        for name, text in (extra or {}).items():
            (work / name).write_text(text, encoding='latin-1', newline='\r\n')
        (work / 'SubrangeWitness.dpr').write_bytes(probe)
        done = subprocess.run([str(rec / 'tools/Delphi7/bin/DCC32.EXE'), '-B', '-Q', '-U' + str(rec / 'tools/Delphi7/lib'),
                               'SubrangeWitness.dpr'], cwd=work, capture_output=True,
                              creationflags=getattr(subprocess, 'CREATE_NO_WINDOW', 0))
        require(done.returncode == 0, 'Witness compile failed: ' + layer_path)
        return (work / 'SubrangeWitness.dll').read_bytes(), layer


def check(root, subranges_path='decomp/experiments/enum-subrange-typeinfo-2-20261207/subranges.json', probe=None, extra=None):
    root = Path(root)
    described = json.loads((root / subranges_path).read_bytes())
    out = {}
    layers = {(d['layer'], d['probe']) for d in described.values()}
    for layer_path, probe_path in sorted(layers):
        image, layer = compile_layer(root, layer_path, probe if probe is not None else (HERE / probe_path).read_bytes(), extra)
        pe = struct.unpack_from('<I', image, 0x3c)[0]
        base = struct.unpack_from('<I', image, pe + 52)[0]
        opt = struct.unpack_from('<H', image, pe + 20)[0]
        _, _, rva, size, raw = struct.unpack_from('<8sIIII', image, pe + 24 + opt)
        delta = base + rva - raw
        for key, d in described.items():
            if (d['layer'], d['probe']) != (layer_path, probe_path):
                continue
            name = key.split('.', 1)[1].encode('ascii')
            text = (root / d['source']).read_text(encoding='latin-1')
            require(normalized(d['declaration']) in normalized(text), 'Declaration not in its source: ' + key)
            require(any('decomp/recovered/' + s['path'] == d['source'] for s in layer['sources']),
                    'Declaring source is not a source of the accepted layer: ' + key)
            hits = [k for k in range(raw + 4, raw + size - 64) if image[k] == 3
                    and image[k + 1:k + 2 + len(name)] == bytes([len(name)]) + name
                    and struct.unpack_from('<I', image, k - 4)[0] == k + delta]
            require(len(hits) == 1, 'Witness subrange record ' + key)
            p = hits[0] + 2 + len(name)
            ordinal, lo, hi, cell = image[p], *struct.unpack_from('<iiI', image, p + 1)
            parent = struct.unpack_from('<I', image, cell - delta)[0] - delta
            require(parent != hits[0], 'Not a subrange (BaseType is the type itself): ' + key)
            require(image[parent] == 3, 'Parent is not an enumeration: ' + key)
            pname = image[parent + 2:parent + 2 + image[parent + 1]].decode('ascii')
            q = p + 13
            unit = image[q + 1:q + 1 + image[q]].decode('ascii')
            out[key] = dict(ordinal_type=ORD[ordinal], minimum=lo, maximum=hi, base_type='tkEnumeration.' + pname, unit=unit)
    return out


if __name__ == '__main__':
    import sys
    print(json.dumps(check(sys.argv[1] if len(sys.argv) > 1 else HERE.parents[2]), indent=1))
