"""Acquire every author-host ZIP exposed in the recorded CDX response."""
import base64
import concurrent.futures
import hashlib
import json
import zipfile
from acquire import LOCAL, fetch, save

table = json.loads((LOCAL / 'author-cdx.response').read_bytes())
captures = [dict(zip(table[0], row)) for row in table[1:]]


def acquire(capture):
    label = 'author-' + capture['timestamp']
    target = LOCAL / (label + '.response')
    url = 'https://web.archive.org/web/' + capture['timestamp'] + 'id_/' + capture['original']
    if target.exists():
        from acquire import ROOT, sha
        raw = target.read_bytes()
        row = {'label': label, 'url': url, 'local': target.relative_to(ROOT).as_posix(), 'bytes': len(raw),
               'sha256': sha(raw), 'reused_cached_response': True}
    else:
        row = fetch((label, url))
        raw = target.read_bytes()
    row['capture'] = capture
    row['zip_valid'] = zipfile.is_zipfile(LOCAL / (row['label'] + '.response'))
    row['cdx_digest_verified'] = base64.b32encode(hashlib.sha1(raw).digest()).decode().rstrip('=') == capture['digest']
    row['use_for_authenticated_vendor_comparison'] = row['zip_valid'] and row['cdx_digest_verified']
    if row['zip_valid'] and not row['cdx_digest_verified']:
        row['integrity_gap'] = 'Replay ZIP SHA1 does not match recorded CDX digest; quarantined from authenticated vendor comparisons'
    return row


rows = []
with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
    for row in pool.map(acquire, captures):
        rows.append(row)
        save('author-archives.json', {'packages': rows})
        print(row['capture']['original'], row['bytes'], 'zip', row['zip_valid'], 'digest', row['cdx_digest_verified'], flush=True)
