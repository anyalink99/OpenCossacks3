"""Second batch: regenerate installed string fields and challenge the production mixed-build route."""
import argparse
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

from physical import BASE, MODULE, REC, digest, fields, migrate, owners, prior_manifest, require

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PROJECT = ROOT/REC
NATIVE = '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'


def read(path):
    return (ROOT/path).read_bytes()


def write(path, data):
    path.write_bytes((json.dumps(data,indent=2)+'\n').encode())


def challenge(manifest, migrations, objects, blob):
    """Only affected chunks run through the unmodified source_strings emitter."""
    with tempfile.TemporaryDirectory(prefix='installed-ansi2-',dir=ROOT/'.local') as tmp:
        stage = Path(tmp)
        (stage/'asm').mkdir()
        damaged = bytearray(blob)
        for obj in objects:
            lo,hi = obj['file_offset'],obj['file_offset']+obj['size']
            damaged[lo:hi] = bytes(v^255 for v in damaged[lo:hi])
        (stage/'opaque.bin').write_bytes(damaged)
        # Fields of other routes that need installed Pascal neighbours (alignment fill, literal constants, enum
        # typeinfo) are dropped from the staged copies only: their bytes then come from the opaque input, which
        # is poisoned solely at the new string objects.
        keep = lambda k: k in ('source','source_sha256','source_strings') or not (k.startswith('source_') or k.endswith('_proof'))
        chunks = [{k:v for k,v in pair['new'].items() if keep(k)} for pair in migrations]
        for c in chunks:
            (stage/c['source']).parent.mkdir(parents=True,exist_ok=True)
            shutil.copyfile(PROJECT/c['source'],stage/c['source'])
        staged = dict(manifest, pascal=None, pascal_layers=[], chunks=chunks, opaque_sha256=digest(damaged))
        path = stage/'project.json'
        write(path,staged)
        command = [sys.executable, '-B', str(ROOT/'decomp/decomp.py'), 'mixed','build','--project', str(stage),
                   '--nasm',str(PROJECT/'tools/nasm.exe'),'--workers','4']
        run = subprocess.run(command,capture_output=True,text=True,errors='replace')
        require(run.returncode == 0,run.stderr[-3500:] + run.stdout[-600:])
        require((stage/'build/cossacks.exe').read_bytes() == blob, 'Poisoned objects escaped their producers')
        # Rebuild only one affected chunk for the negative: replace one new source character.
        obj = next(q for q in objects if q['size'] > 10)
        c, = [c for c in chunks if c['va'] <= obj['va'] < c['va']+c['size']]
        field, = [f for f in c['source_strings'] if f['offset'] == obj['va']-c['va']]
        old = field['text']
        field['text'] = ('Y' if old[0]=='X' else 'X')+old[1:]
        staged.update(chunks=[c],opaque_sha256=digest(blob))
        (stage/'opaque.bin').write_bytes(blob)
        write(path,staged)
        field['text'] = old
        run = subprocess.run(command,capture_output=True,text=True,errors='replace')
        require(run.returncode != 0 and 'differs from verified baseline' in run.stderr,
                'Changed Pascal literal escaped the baseline guard: '+run.stderr[-800:])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    args = parser.parse_args()
    project_path = PROJECT/'project.json'
    manifest = json.loads(project_path.read_bytes())
    previous = manifest if args.install else prior_manifest(read,manifest)
    blob = read('decomp/game/cossacks.exe')
    require(digest(blob) == NATIVE, 'Wrong executable')
    cases = json.loads(read(BASE+'cases.json'))
    by_chunk,objects = fields(read,previous,blob,cases)
    amount = sum(q['size'] for q in objects)
    require((len(objects),amount,len(by_chunk)) == (2710,57503,51), 'Wrong literal selection')
    migrations = [dict(old=row,new=migrate(row,by_chunk[row['source']])) for row in previous['chunks']
                  if row['source'] in by_chunk]
    challenge(previous,migrations,objects,blob)
    inputs = {BASE+name:digest(read(BASE+name)) for name in ('cases.json','physical.py','verify.py')}
    proof = dict(module=MODULE,reference_sha256=NATIVE,inputs=inputs,chunks=migrations,
                 field_count=len(objects),physical_bytes=amount,
                 slots=[dict(va=q['va'],size=q['size']) for q in objects])
    if args.install:
        require(not (HERE/'proof.json').exists(), 'Existing literal proof')
        replacement = {m['old']['source']:m['new'] for m in migrations}
        manifest['chunks'] = [replacement.get(q['source'],q) for q in manifest['chunks']]
        write(project_path,manifest)
        write(HERE/'proof.json',proof)
        write(HERE/'recovery-targets.json',{'targets':[dict(va=s['va'],ranges=[[s['va'],s['va']+s['size']]]) for s in objects]})
    else:
        require(json.loads((HERE/'proof.json').read_bytes()) == proof, 'Different frozen literal proof')
    require(owners(read,manifest,blob)==objects, 'Physical owner disagreement')
    print(json.dumps(dict(passed=True,fields=len(objects),physical_bytes=amount,challenged_chunks=len(migrations),
                          poisoned_bytes=amount,changed_source_rejected=True)))


if __name__=='__main__':
    main()
