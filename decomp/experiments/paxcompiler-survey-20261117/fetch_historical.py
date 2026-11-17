"""Resolve actual vendor download paths in the independent Wayback availability index."""
import concurrent.futures
import json
from urllib.parse import urlencode
from discover import request, save, LOCAL

paths = [('d7-2006', 'downloads/paxcomp_d7.zip', '20060601'),
         ('d7-2008', 'downloads/paxcomp_d7.zip', '20080601'),
         ('d7-2010', 'downloads/paxcomp_d7.zip', '20100601'),
         ('d7-2012', 'downloads/paxcomp_d7.zip', '20120601'),
         ('d7-2014', 'downloads/paxcomp_d7.zip', '20140601'),
         ('d7-2016', 'downloads/paxcomp_d7.zip', '20160601'),
         ('tester-2010', 'downloads/paxtester.zip', '20100601'),
         ('tester-2014', 'downloads/paxtester.zip', '20140601')]
queries = [(label, 'https://archive.org/wayback/available?' + urlencode({'url': 'www.paxcompiler.com/' + path, 'timestamp': timestamp})) for label, path, timestamp in paths]
rows = []
with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
    for row in pool.map(request, queries):
        rows.append(row)
        try:
            row['available'] = json.loads((LOCAL / (row['label'] + '.response')).read_bytes())
        except (ValueError, FileNotFoundError):
            pass
        print(row['label'], row.get('available', row['http']), flush=True)
        save('historical-index.json', {'requests': rows})
