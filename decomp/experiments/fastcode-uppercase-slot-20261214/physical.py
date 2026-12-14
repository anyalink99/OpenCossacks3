"""Replay source-data ownership records for FastcodeUpperCaseIA32 and its import cell."""
import hashlib
import json

REPORT = 'decomp/experiments/fastcode-uppercase-slot-20261214/proof.json'
PREFIX = 'fastcode-uppercase-data/'


def require(ok, message):
    if not ok:
        raise ValueError(message)


def prior_manifest(read, manifest):
    entries = json.loads(read(REPORT))['cells']
    mine = [r for r in manifest['chunks'] if r['source'].startswith(PREFIX)]
    require(mine == [c['chunk'] for c in entries], 'Installed FastcodeUpperCaseSlot rows differ')
    return dict(manifest, chunks=[r for r in manifest['chunks'] if not r['source'].startswith(PREFIX)])


def owners(read, manifest, blob):
    prior_manifest(read, manifest)
    proof = json.loads(read(REPORT))
    require(hashlib.sha256(blob).hexdigest() == proof['image_sha256'], 'Different physical image')
    for path, digest in proof['inputs'].items():
        require(hashlib.sha256(read(path)).hexdigest() == digest, 'Different proof input ' + path)
    for cell in proof['cells']:
        row = cell['chunk']
        offset, size = row['file_offset'], row['size']
        require(hashlib.sha256(blob[offset:offset + size]).hexdigest() == row['baseline_sha256'] and
                hashlib.sha256(read('decomp/recovered/' + row['source'])).hexdigest() == row['source_sha256'],
                'Different FastcodeUpperCaseSlot materialization')
        yield dict(kind='source_owned_data', va=row['va'], file_offset=offset, size=size,
                   symbol=cell['symbol'], source='decomp/recovered/' + row['source'],
                   route='mixed build', evidence=REPORT)
