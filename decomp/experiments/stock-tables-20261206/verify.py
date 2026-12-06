"""Recompile the declarations and challenge the two installed chunks on poisoned input."""
import argparse
import json
import subprocess
import tempfile
from pathlib import Path

import producer as p
import physical


def check(refresh=False):
    manifest = json.loads((p.REC / 'project.json').read_bytes())
    native = (p.ROOT / 'decomp/game/cossacks.exe').read_bytes()
    program = p.sources()
    with tempfile.TemporaryDirectory() as work:
        stage = Path(work)
        objects, compiler = p.compile_tables(stage / 'stock', program)
        rows = p.bind(objects, manifest, native)
        damaged = bytearray(native)
        for row, _, _ in rows:
            i = row['file_offset']
            damaged[i:i + row['size']] = bytes(b ^ 255 for b in damaged[i:i + row['size']])
        for row, asm, _ in rows:
            source = p.REC / row['source']
            p.require(row in manifest['chunks'] and source.read_bytes() == asm, 'Installed emission differs')
            output = stage / 'chunk.bin'
            subprocess.run([str(p.REC / 'tools/nasm.exe'), '-O0', '-f', 'bin', source.name, '-o', str(output)],
                           cwd=source.parent, check=True)
            payload = output.read_bytes()
            p.require(len(payload) == row['size'], 'Wrong chunk extent')
            at = row['file_offset']
            damaged[at:at + len(payload)] = payload
        p.require(damaged == native, 'Poisoned inputs were not fully replaced')
        edits = ((b'(varInteger, varError,', b'(varWord, varError,'),
                 (b'{ imAlpha:  } IME_CMODE_ALPHANUMERIC', b'{ imAlpha:  } IME_CMODE_NATIVE'))
        for old, new in edits:
            p.require(program.count(old) == 1, 'Ambiguous test edit')
            program = program.replace(old, new)
        changed, _ = p.compile_tables(stage / 'edited', program)
        differences = [(pos, i, b) for pos, ((_, baseline), (_, edited)) in enumerate(zip(objects, changed))
                       for i, (a, b) in enumerate(zip(baseline, edited)) if a != b]
        p.require(differences == [(0, 0, 18), (1, 1, 9)], 'Delphi declaration edits landed elsewhere')
    paths = ['decomp/reference/delphi7/Source/Rtl/Sys/Variants.pas', 'decomp/reference/delphi7/Source/Vcl/Controls.pas']
    inputs = paths + [p.HERE.relative_to(p.ROOT).as_posix() + '/' + name for name in
                      ('producer.py', 'verify.py', 'physical.py', 'cases.json')]
    report = dict(image_sha256=p.sha(native), compiler_sha256=compiler['compiler_sha256'],
                  declaration_probe_sha256=compiler['dpr_sha256'], physical_bytes=16,
                  inputs={s: p.sha((p.ROOT / s).read_bytes()) for s in inputs},
                  tables=[dict(e, source=source, chunk=row) for (row, _, e), source in zip(rows, paths)],
                  poisoned_replay_exact=True, declaration_edit_changes=differences)
    frozen = p.HERE / 'proof.json'
    if refresh:
        with frozen.open('xb') as f:
            f.write((json.dumps(report, indent=2) + '\n').encode())
    p.require(json.loads(frozen.read_bytes()) == json.loads(json.dumps(report)), 'Frozen stock table proof differs')
    owners = list(physical.owners(lambda s: (p.ROOT / s).read_bytes(), manifest, native))
    p.require(sum(o['size'] for o in owners) == 16, 'Wrong physical total')
    print(json.dumps(owners))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--freeze', action='store_true')
    check(parser.parse_args().freeze)
