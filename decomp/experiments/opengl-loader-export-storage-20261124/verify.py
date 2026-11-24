"""Check retained GL literals against source, proved operands, and fresh poisoned NASM assembly."""
import argparse
import json
from pathlib import Path
import subprocess
import tempfile

from physical import (BASE, CODE_PROOF, MODULE, REC, ROOT, SOURCE, STEAM, digest, owners, render,
                      require, slots_from_pascal)

HERE = Path(__file__).resolve().parent
PROJECT = ROOT/REC
OLD = 'asm/00_004b1005_pascal_strings.asm'
NEW = 'asm/00_004b1005_gl_exports.asm'
TEMPLATE = 'b0f1362adb0ce54dd84e35a473004949d8278240c957d5979be7eb6204df3315'
NATIVE = '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'


def read(path):
    return (ROOT/path).read_bytes()


def write(path, data):
    path.write_bytes((json.dumps(data, indent=2)+'\n').encode())


def challenge(blob, slots, asm, baseline, nasm):
    with tempfile.TemporaryDirectory(prefix='gl-name-', dir=ROOT/'.local') as tmp:
        stage = Path(tmp)
        directory = stage/'asm'
        directory.mkdir()
        damaged = bytearray(blob)
        for row in slots:
            lo, size = row['file_offset'], row['size']
            damaged[lo:lo+size] = bytes(v^255 for v in damaged[lo:lo+size])
        (stage/'opaque.bin').write_bytes(damaged)
        source = directory/'producer.asm'
        def assemble(text):
            source.write_bytes(text)
            subprocess.run([str(nasm), '-f', 'bin', '-o', 'out.bin', source.name],
                           check=True, cwd=directory, capture_output=True)
            return (directory/'out.bin').read_bytes()
        require(assemble(asm) == baseline, 'Poisoned GL producer differs from the whole baseline chunk')
        marker = b"    db 'glBlendColor', 0"
        require(asm.count(marker) == 1, 'Changed-name control missing')
        edited = assemble(asm.replace(marker, marker.replace(b'Blend', b'blend')))
        differences = [i for i, (a,b) in enumerate(zip(baseline,edited,strict=True)) if a != b]
        return differences


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    project = PROJECT/'project.json'
    manifest = json.loads(project.read_bytes())
    row, = [c for c in manifest['chunks'] if c['source'] in (OLD,NEW)]
    old = dict(row, source=OLD, source_sha256=TEMPLATE)
    template = read(REC+OLD)
    require(digest(template) == TEMPLATE, 'Historical GL assembly changed')
    blob = read('decomp/game/cossacks.exe')
    require(digest(blob) == NATIVE, 'Wrong GL baseline')
    slots, consumers = slots_from_pascal(read, manifest, blob, old)
    asm = render(template, old, slots)
    new = dict(old, source=NEW, source_sha256=digest(asm))
    nasm = PROJECT/'tools/nasm.exe'
    require(digest(nasm.read_bytes()) == manifest['nasm_sha256'], 'Wrong assembler')
    baseline = blob[row['file_offset']:row['file_offset']+row['size']]
    require(digest(baseline) == row['baseline_sha256'], 'Wrong assembly chunk')
    changed = challenge(blob, slots, asm, baseline, nasm)
    control, = [s for s in slots if s['name']=='glBlendColor']
    require(changed == [control['va']-old['va']+2], 'GL edit changed unexpected bytes')
    inputs = {p: digest(read(p)) for p in [BASE+'verify.py', BASE+'physical.py', CODE_PROOF, SOURCE, STEAM]}
    count = sum(s['size'] for s in slots)
    require(count == 23346, 'Different GL name coverage')
    proof = dict(module=MODULE, reference_sha256=NATIVE, inputs=inputs, chunks=[dict(old=old,new=new)],
                 slots=slots, consumers=consumers, physical_bytes=count, edit_offset=changed[0])
    if args.install:
        require(row == old and not (HERE/'proof.json').exists(), 'Wrong initial GL state')
        (PROJECT/NEW).write_bytes(asm)
        manifest['chunks'][manifest['chunks'].index(row)] = new
        write(project, manifest)
        write(HERE/'proof.json', proof)
        write(HERE/'recovery-targets.json', {'targets': [dict(va=s['va'],ranges=[[s['va'],s['va']+s['size']]]) for s in slots]})
    else:
        require(row == new and (PROJECT/NEW).read_bytes() == asm, 'Different installed GL producer')
        require(json.loads((HERE/'proof.json').read_bytes()) == proof, 'Different GL proof')
    require(len(owners(read,manifest,blob)) == len(slots), 'Different physical owners')
    print(json.dumps(dict(passed=True, fields=len(slots), uses=len(consumers), bytes=count,
                          poison_recovered=True, changed_source_bytes=len(changed))))


if __name__=='__main__':
    main()
