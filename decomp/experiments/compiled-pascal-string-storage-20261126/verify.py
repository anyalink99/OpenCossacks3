"""Verify accepted Pascal expressions, their compiled relocations and poisoned production output."""
import argparse
import json
import sys
from pathlib import Path
import physical as p

sys.path[:0] = [str(p.ROOT/'tools'), str(p.ROOT/'decomp/toolchain/c3'), str(p.HERE.parent/'fixed-map-bindings-127')]
from project_manifest import encode, pack
from mixed_data_image import emit_source_strings, opaque_reads


def read(name):
    return (p.ROOT/name).read_bytes()


def main(install=False):
    project = p.ROOT/'decomp/recovered'
    native = read('decomp/game/cossacks.exe')
    current = json.loads((project/'project.json').read_bytes())
    prior = current if install else p.prior_manifest(read,current)
    fields, objects = p.evidence(read, prior, native)
    latest, changes = p.compose(prior, fields)
    for chunk in latest['chunks']:
        if chunk['source'] not in fields:
            continue
        assembly = project/chunk['source']
        p.require(p.sha256(assembly.read_bytes()).hexdigest()==chunk['source_sha256'],'Changed assembly producer')
        start = chunk['file_offset']
        original = native[start:start+chunk['size']]
        damaged = bytearray(original)
        for row in fields[chunk['source']]:
            lo, size = row['offset'],row['size']
            damaged[lo:lo+size] = bytes(v ^ 255 for v in damaged[lo:lo+size])
        replay = emit_source_strings(chunk, damaged, opaque_reads(assembly,chunk))
        p.require(replay == original, 'Poisoned literal bytes escaped the production emitter')
    paths = [p.PREVIOUS, p.HERE/'physical.py', p.HERE/'verify.py', p.HERE/'cases.json',p.HERE/'recovery-targets.json']
    pins = {path.relative_to(p.ROOT).as_posix():p.sha256(path.read_bytes()).hexdigest() for path in paths}
    report = dict(native_sha256=p.sha256(native).hexdigest(),fields=len(objects),
                  physical_bytes=sum(o['size'] for o in objects),inputs=pins,chunks=changes)
    path = p.HERE/'proof.json'
    if install:
        p.require(not path.exists(), 'Publication proof already exists')
        path.write_bytes(encode(report))
        (project/'project.json').write_bytes(encode(latest))
        pack(project)
    else:
        p.require(report == json.loads(path.read_bytes()) and current['chunks']==latest['chunks'],'Changed proof or manifest')
    print(json.dumps({k:report[k] for k in ('fields','physical_bytes')},ensure_ascii=True),flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    main(parser.parse_args().install)
