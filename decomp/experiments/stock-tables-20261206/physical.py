"""Replay the source-data ownership records for the two Delphi table prefixes."""
import hashlib
import json

REPORT = 'decomp/experiments/stock-tables-20261206/proof.json'
PREFIX = 'stock-table-data/'


def require(ok, message):
    if not ok:
        raise ValueError(message)


def prior_manifest(read, manifest):
    entries = json.loads(read(REPORT))['tables']
    mine = [r for r in manifest['chunks'] if r['source'].startswith(PREFIX)]
    require(mine == [t['chunk'] for t in entries], 'Installed Delphi table rows differ')
    return dict(manifest, chunks=[r for r in manifest['chunks'] if not r['source'].startswith(PREFIX)])


def owners(read, manifest, blob):
    prior_manifest(read, manifest)
    proof = json.loads(read(REPORT))
    require(hashlib.sha256(blob).hexdigest() == proof['image_sha256'], 'Different physical image')
    for path, digest in proof['inputs'].items():
        require(hashlib.sha256(read(path)).hexdigest() == digest, 'Different proof input ' + path)
    for table in proof['tables']:
        row = table['chunk']
        offset, size = row['file_offset'], row['size']
        require(hashlib.sha256(blob[offset:offset + size]).hexdigest() == row['baseline_sha256'] and
                hashlib.sha256(read('decomp/recovered/' + row['source'])).hexdigest() == row['source_sha256'],
                'Different Delphi table materialization')
        yield dict(kind='source_owned_data', va=row['va'], file_offset=offset, size=size,
                   symbol=table['reader'].split('.')[0] + '.' + table['symbol'],
                   source=table['source'], route='mixed build', evidence=REPORT)
