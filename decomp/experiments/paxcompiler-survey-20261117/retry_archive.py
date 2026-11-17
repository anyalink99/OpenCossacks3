"""User-requested retry of Wayback connectivity and discovered vendor snapshots."""
import json
from discover import OUT, LOCAL, request, save

rows = []
queries = [('retry-wayback-home', 'https://web.archive.org/'),
           ('retry-cdx-download', 'https://web.archive.org/cdx/search/cdx?url=www.paxcompiler.com/downloads/paxcomp_d7.zip&output=json&filter=statuscode:200&collapse=digest&fl=timestamp,original,digest,length')]
index = json.loads((OUT / 'historical-index.json').read_bytes())
seen = set()
for row in index['requests']:
    snapshot = row.get('available', {}).get('archived_snapshots', {}).get('closest')
    if snapshot and snapshot['timestamp'] not in seen:
        timestamp = snapshot['timestamp']
        seen.add(timestamp)
        queries.append(('retry-vendor-' + timestamp, 'https://web.archive.org/web/' + timestamp + 'id_/http://www.paxcompiler.com/downloads/paxcomp_d7.zip'))
for query in queries:
    row = request(query)
    rows.append(row)
    save('archive-retry.json', {'requested_by_user': True, 'requests': rows})
    print(row['label'], row['http'], row['bytes'], row['error'][:120], flush=True)
