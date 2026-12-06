"""Build the full byte-exact game, regenerating the stock Delphi DATA chunks first."""
import argparse
import json
import subprocess
import sys
import tempfile
import uuid
from pathlib import Path

from project_manifest import atomic_write, ensure

ROOT = Path(__file__).resolve().parents[1]
EXP = ROOT / 'decomp/experiments'
sys.path.insert(0, str(EXP / 'stock-tables-20261206'))
import producer


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cache', type=Path, default=ROOT / '.local/validation-cache')
    parser.add_argument('--workers', type=int, choices=range(1, 5), default=1)
    args = parser.parse_args()
    project = producer.REC
    ensure(project)
    manifest = json.loads((project / 'project.json').read_bytes())
    target = json.loads((EXP / 'drm-free-reference-20261127/target.json').read_bytes())
    native = (ROOT / target['historical']['path']).read_bytes()
    runs = ROOT / '.local/stock-table-builds'
    runs.mkdir(parents=True, exist_ok=True)
    job = Path(tempfile.mkdtemp(prefix='build-', dir=runs))
    objects, proof = producer.compile_tables(job / 'delphi', producer.sources())
    rows = producer.bind(objects, manifest, native)
    for row, asm, _ in rows:
        installed = [r for r in manifest['chunks'] if r['source'] == row['source']]
        producer.require(installed == [row], 'Manifest differs for ' + row['source'])
        path = project / row['source']
        producer.require(not path.exists() or path.read_bytes() == asm, 'Locally edited ' + str(path))
    for row, asm, _ in rows:
        atomic_write(project / row['source'], asm)
    del manifest
    nonce = uuid.uuid4().hex
    # The canonical builder requires the output directly in the project build directory.
    historical = project / 'build' / ('historical-' + nonce + '.exe')
    subprocess.run([sys.executable, str(EXP / 'run-20261205-publication-17/build.py'),
                    '--cache', str(args.cache.resolve()), '--workers', str(args.workers),
                    '--nonce', nonce, '--output', str(historical)], cwd=ROOT, check=True)
    historical = historical.replace(job / 'historical.exe')
    built = historical.read_bytes()
    producer.require(built == native, 'Whole historical image differs')
    import importlib.util
    spec = importlib.util.spec_from_file_location('primary_target', EXP / 'drm-free-reference-20261127/verify.py')
    primary = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(primary)
    image, _ = primary.strip_wrapper(built)
    producer.require(len(image) == target['primary']['size'] and
                     producer.sha(image) == target['primary']['sha256'] and
                     image == (ROOT / target['primary']['path']).read_bytes(), 'Whole primary image differs')
    for row, _, evidence in rows:
        lo = row['file_offset']
        producer.require(image[lo:lo + row['size']].hex() == evidence['installed_bytes'],
                         'Final image differs from Delphi output')
    proof.update(tables=[r[2] for r in rows], nonce=nonce, primary_sha256=producer.sha(image),
                 historical_sha256=producer.sha(built), primary_size=len(image), whole_file_byte_exact=True)
    atomic_write(job / 'proof.json', (json.dumps(proof, indent=2) + '\n').encode())
    # Keep the canonical builder's historical output distinct from the primary game.
    atomic_write(job / 'cossacks.exe', image)
    print(job / 'cossacks.exe', flush=True)


if __name__ == '__main__':
    main()
