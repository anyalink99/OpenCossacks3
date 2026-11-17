"""Attempt each distinct discovered vendor snapshot once; retain HTTP failures as gaps."""
import concurrent.futures
import json
from discover import OUT, request, save

index = json.loads((OUT / 'historical-index.json').read_bytes())
seen, queries = set(), []
for row in index['requests']:
    snapshot = row.get('available', {}).get('archived_snapshots', {}).get('closest')
    if not snapshot or snapshot['timestamp'] in seen:
        continue
    seen.add(snapshot['timestamp'])
    timestamp = snapshot['timestamp']
    queries.append(('vendor-' + timestamp, 'https://web.archive.org/web/' + timestamp + 'id_/http://www.paxcompiler.com/downloads/paxcomp_d7.zip'))
queries += [('apponic-download', 'https://paxcompiler.apponic.com/download/'),
            ('shareapp-download', 'https://shareapp.net/paxcompiler_download/'),
            ('icm-share-list', 'https://delphi.icm.edu.pl/ftp/d50share/')]
rows = []
with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
    for row in pool.map(request, queries):
        rows.append(row)
        save('snapshot-downloads.json', {'requests': rows})
        print(row['label'], row['http'], row['bytes'], row['error'][:120], flush=True)
