"""Compile, verify, and optionally install FastcodeUpperCaseIA32 (0x8F2C9C) and its import cell (0x8FC01C)."""
import argparse
import json
import subprocess
import tempfile
from pathlib import Path

import physical
import producer as p


def check(install=False):
    manifest_path = p.REC / 'project.json'
    manifest = json.loads(manifest_path.read_bytes())
    native = (p.ROOT / 'decomp/game/cossacks.exe').read_bytes()
    program = p.sources()
    with tempfile.TemporaryDirectory() as work:
        stage = Path(work)
        objects, info = p.compile_slots(stage / 'base', program)
        rows = p.bind(objects, info, manifest, native)
        if install:
            for row, asm, _ in rows:
                dest = p.REC / row['source']
                dest.parent.mkdir(parents=True, exist_ok=True)
                dest.write_bytes(asm)
            existing = [r for r in manifest['chunks'] if not r['source'].startswith(p.PREFIX)]
            manifest['chunks'] = existing + [row for row, _, _ in rows]
            manifest_path.write_text(json.dumps(manifest, indent=2) + '\n', encoding='utf-8', newline='\n')
        damaged = bytearray(native)
        for row, _, _ in rows:
            i = row['file_offset']
            damaged[i:i + row['size']] = bytes(b ^ 255 for b in damaged[i:i + row['size']])
        for row, asm, _ in rows:
            source = p.REC / row['source']
            p.require(row in manifest['chunks'] and source.read_bytes() == asm, 'Installed emission differs')
            output = stage / (Path(row['source']).stem + '.bin')
            subprocess.run([str(p.REC / 'tools/nasm.exe'), '-O0', '-f', 'bin', source.name, '-o', str(output)],
                           cwd=source.parent, check=True)
            payload = output.read_bytes()
            p.require(len(payload) == row['size'], 'Wrong chunk extent')
            at = row['file_offset']
            damaged[at:at + len(payload)] = payload
        p.require(damaged == native, 'Poisoned inputs were not fully replaced')
        old = b'FastcodeUpperCaseIA32: FastcodeUpperCaseFunction = UpperCase;'
        new = b'FastcodeUpperCaseIA32: FastcodeUpperCaseFunction = AltUpperCase;'
        p.require(program.count(old) == 1, 'Ambiguous test edit')
        edited_objects, edited_info = p.compile_slots(stage / 'edited', program.replace(old, new))
        p.require(edited_objects['FastcodeUpperCaseIA32']['target'] == edited_info['alt_va'],
                  'Edited slot did not redirect to AltUpperCase')
        p.require(edited_objects['FastcodeUpperCaseIA32']['target'] != edited_info['upper_va'],
                  'Edited slot target did not change')
        p.require(edited_objects['dep_008F2C9C']['target'] == edited_objects['FastcodeUpperCaseIA32']['address'],
                  'Import cell stopped targeting FastcodeUpperCaseIA32 after edit')
    inputs = [p.HERE.relative_to(p.ROOT).as_posix() + '/' + name for name in ('producer.py', 'verify.py', 'physical.py')]
    report = dict(
        image_sha256=p.sha(native),
        compiler_sha256=info['compiler_sha256'],
        declaration_probe_sha256=info['dpr_sha256'],
        physical_bytes=8,
        inputs={s: p.sha((p.ROOT / s).read_bytes()) for s in inputs},
        cells=[dict(meta, chunk=row) for row, _, meta in rows],
        poisoned_replay_exact=True,
        declaration_edit_redirected_slot=True,
    )
    frozen = p.HERE / 'proof.json'
    if install:
        frozen.write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8', newline='\n')
    p.require(json.loads(frozen.read_bytes()) == json.loads(json.dumps(report)), 'Frozen proof differs')
    owners = list(physical.owners(lambda s: (p.ROOT / s).read_bytes(), manifest, native))
    p.require(sum(o['size'] for o in owners) == 8, 'Wrong physical total')
    print(json.dumps(owners))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    check(parser.parse_args().install)
