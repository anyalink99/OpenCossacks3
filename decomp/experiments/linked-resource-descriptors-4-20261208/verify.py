"""linked-resource-descriptors-4-20261208: re-derive, challenge, install.

python verify.py [--install]
Re-derives the selection without an inventory (discover.derive: rule.import_cell on the native image, the installed
manifest and the accepted ledger; this batch's own rows are ignored), checks every cell is outside every other chunk
row, Pascal body and excluded reservation, inverts the selected bytes and requires the NASM-assembled appended rows to
restore them exactly. --install appends the rows, writes proof.json and packs the manifest; without it the committed
proof must be reproduced. inputs-sha256.json pins the rule, the adapter, the descriptor selections and proofs of
versions 1 and 2, append_chunks.py and the image reader modules.
"""
import argparse
import json
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import discover  # noqa: E402
import physical as p  # noqa: E402

ROOT = p.ROOT
sys.path.insert(0, str(ROOT / 'tools'))
from project_manifest import encode, pack  # noqa: E402


def main(install):
    p.pins(discover.read)
    native_img, current, ledger, reservations = discover.inputs()
    native = native_img.image.data
    p.require(p.digest(native) == current['original_sha256'], 'Wrong game image')
    installed = any(c['source'].startswith(p.PREFIX) for c in current['chunks'])
    before = p.prior_manifest(discover.read, current) if installed else current
    rows, refused = discover.derive(native_img, before, ledger, reservations)
    p.require(rows == json.loads(discover.read(p.EXP + 'selection.json')), 'Selection not reproduced')
    p.require(rows, 'Empty selection')
    added = p.plan(discover.read, before)
    challenge = bytearray(native)
    for row, _, data in added:
        a = row['file_offset']
        challenge[a:a + row['size']] = bytes(b ^ 255 for b in data)
    with tempfile.TemporaryDirectory(prefix='lrd4-') as tmp:
        for row, source, data in added:
            src = Path(tmp) / 'chunk.asm'
            src.write_bytes(source)
            subprocess.run([str(ROOT / p.REC / 'tools/nasm.exe'), '-O0', '-f', 'bin', str(src), '-o', str(Path(tmp) / 'c.bin')],
                           check=True, capture_output=True)
            out = (Path(tmp) / 'c.bin').read_bytes()
            p.require(out == data == native[row['file_offset']:row['file_offset'] + row['size']], 'Assembled row differs')
            challenge[row['file_offset']:row['file_offset'] + row['size']] = out
    p.require(bytes(challenge) == native, 'Assembled rows do not restore the native image')
    report = dict(native_sha256=p.digest(native), physical_bytes=sum(len(f[3]) for f in p.fields(discover.read)),
                  cells=[dict(cell='%08x' % r['cell'], descriptor='%08x' % r['descriptor'], label=r['label'],
                              reader='%08x' % r['instruction']) for r in rows],
                  added_chunks=[row for row, _, _ in added])
    proof = HERE / 'proof.json'
    if install:
        p.require(not installed, 'linked-resource-descriptors-4 already installed')
        for row, source, _ in added:
            path = ROOT / p.REC / row['source']
            path.parent.mkdir(exist_ok=True)
            p.require(not path.exists(), 'Existing source ' + row['source'])
            path.write_bytes(source)
        current = dict(before, chunks=before['chunks'] + report['added_chunks'])
        (ROOT / p.REC / 'project.json').write_bytes(encode(current))
        pack(ROOT / p.REC)
        proof.write_bytes(encode(report))
    p.require(json.loads(proof.read_bytes()) == json.loads(encode(report)), 'Different proof')
    current = json.loads(discover.read('decomp/recovered/project.json'))
    owned = list(p.owners(discover.read, current, native))
    p.require(sum(r['size'] for r in owned) == report['physical_bytes'], 'Physical total differs')
    print(json.dumps(dict(bytes=report['physical_bytes'], cells=report['cells'])))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--install', action='store_true')
    main(ap.parse_args().install)
