"""Enumerate archived vendor URLs now that Wayback connectivity has recovered."""
from discover import request, save
from urllib.parse import urlencode

query = {'url': 'paxcompiler.com/', 'matchType': 'domain', 'output': 'json',
         'filter': 'statuscode:200', 'collapse': 'urlkey',
         'fl': 'timestamp,original,mimetype,digest,length'}
row = request(('all-vendor-urls', 'https://web.archive.org/cdx/search/cdx?' + urlencode(query)))
save('all-vendor-url-request.json', row)
print(row['http'], row['bytes'], row['error'][:200], flush=True)
