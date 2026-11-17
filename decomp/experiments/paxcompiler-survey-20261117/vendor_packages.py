"""Acquire every distinct available archived vendor ZIP, validating CDX body digests."""
import base64
import concurrent.futures
import hashlib
import json
from pathlib import Path
import subprocess
import zipfile
from urllib.parse import urlencode
from discover import ROOT, OUT, LOCAL, request, save, sha

url = 'https://web.archive.org/cdx/search/cdx?' + urlencode([
    ('url', 'www.paxcompiler.com/downloads/*'), ('output', 'json'),
    ('filter', 'statuscode:200'), ('filter', 'original:.*\\.zip'),
    ('collapse', 'digest'), ('fl', 'timestamp,original,mimetype,digest,length')])
request_row = request(('package-cdx', url))
save('package-cdx-request.json', request_row)
raw = (LOCAL / 'package-cdx.response').read_bytes()
table = json.loads(raw)
rows = [dict(zip(table[0], values)) for values in table[1:]]
save('package-cdx.json', {'scope': 'All status-200 ZIP captures exposed by this vendor downloads CDX query; not all historical releases',
                          'url': url, 'response_sha256': sha(raw), 'captures': rows})
unique = {}
for row in rows:
    unique.setdefault(row['digest'], row)
print(len(rows), 'capture rows;', len(unique), 'distinct archived payload digests', flush=True)


def acquire(row):
    timestamp = row['timestamp']
    name = Path(row['original']).name
    label = 'package-' + timestamp + '-' + name
    cached = LOCAL / ('retry-vendor-' + timestamp + '.response')
    target = LOCAL / (label + '.response')
    if cached.exists():
        target.write_bytes(cached.read_bytes())
        observed = {'label': label, 'url': row['original'], 'local': str(target.relative_to(ROOT)), 'reused_from': cached.name}
    else:
        observed = request((label, 'https://web.archive.org/web/' + timestamp + 'id_/' + row['original']))
    data = target.read_bytes() if target.exists() else b''
    digest = base64.b32encode(hashlib.sha1(data).digest()).decode().rstrip('=')
    observed.update(capture=row, sha256=sha(data), bytes=len(data), cdx_digest_verified=digest == row['digest'], zip_valid=zipfile.is_zipfile(target))
    if observed['zip_valid'] and not observed['cdx_digest_verified']:
        raise ValueError('ZIP body differs from CDX digest: ' + label)
    return observed


results = []
with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
    for observed in pool.map(acquire, unique.values()):
        results.append(observed)
        save('vendor-downloads.json', {'query_sha256': sha(raw), 'packages': results})
        print(observed['label'], observed['bytes'], 'ZIP', observed['zip_valid'], 'CDX', observed['cdx_digest_verified'], flush=True)
