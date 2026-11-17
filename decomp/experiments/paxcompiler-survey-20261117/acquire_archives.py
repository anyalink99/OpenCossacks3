"""Fetch follow-up distribution endpoints established by saved pages/API responses."""
import concurrent.futures
from discover import request, save

queries = [
    ('handyarchive-download', 'https://www.handyarchive.com/download/33909/paxcomp_d7.zip'),
    ('wayback-home-2014', 'https://web.archive.org/web/20140101131609id_/http://paxcompiler.com/'),
    ('wayback-no-www-d7', 'https://archive.org/wayback/available?url=paxcompiler.com/paxcomp_d7.zip&timestamp=20140101'),
    ('wayback-alt-d7', 'https://archive.org/wayback/available?url=www.paxcompiler.com/paxcompd7.zip&timestamp=20140101'),
    ('wayback-demo', 'https://archive.org/wayback/available?url=www.paxcompiler.com/paxtester.zip&timestamp=20140101'),
    ('soft112-download', 'https://paxcompiler.soft112.com/download.html'),
]
rows = []
with concurrent.futures.ThreadPoolExecutor(max_workers=3) as pool:
    for row in pool.map(request, queries):
        rows.append(row)
        print(row['label'], row['http'], row['bytes'], row['error'][:100], flush=True)
        save('discovery-archives.json', {'requests': rows})
