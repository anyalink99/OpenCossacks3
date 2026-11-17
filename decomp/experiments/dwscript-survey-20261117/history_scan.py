"""Inspect every reachable historical Pascal/include blob, not just yearly samples."""
import json
import re
import subprocess
from collections import defaultdict
from pathlib import Path
from survey import ROOT, OUT, LOCAL, sha, save

repo = LOCAL / 'dwscript'
git = ['git', '--git-dir', str(repo)]
objects = subprocess.check_output(git + ['rev-list', '--objects', '--all']).decode('utf-8', errors='replace')
sources = {}
for line in objects.splitlines():
    oid, _, path = line.partition(' ')
    if Path(path).suffix.lower() in ('.pas', '.inc'):
        sources[oid] = path
native = json.loads((OUT.parent / 'script-engine-20261025/fingerprint.json').read_bytes())
classes = {c['name'].lower() for c in native['classes']}
units = {c['name'].lower() for c in native['units']}
markers = ['TDSPasTokenizer', 'TDSCompilerFuncCall', 'TDSCompileProgInfo', 'TX64_Mnemonic',
           'IDSDebugger', 'f.load.log210', 'Zero devision', 'x64 Compiler',
           'args: gr_32, gr_32  code: $8B']
matches, count, byte_count = [], 0, 0
# A file avoids pipe backpressure from sending all requests before reading outputs.
requests = LOCAL / 'blob-requests.txt'
requests.write_text('\n'.join(sources) + '\n', encoding='ascii')
with requests.open('rb') as inp:
    process = subprocess.Popen(git + ['cat-file', '--batch'], stdin=inp, stdout=subprocess.PIPE)
    for oid, path in sources.items():
        header = process.stdout.readline().decode().split()
        if len(header) != 3 or header[0] != oid or header[1] != 'blob':
            raise ValueError(header)
        raw = process.stdout.read(int(header[2]))
        assert process.stdout.read(1) == b'\n'
        count += 1
        byte_count += len(raw)
        text = raw.decode('latin-1')
        cls = {s.lower() for s in re.findall(r'(?i)\b(\w+)\s*=\s*class\b', text)} & classes
        unt = {s.lower() for s in re.findall(r'(?im)^\s*unit\s+(\w+)\s*;', text)} & units
        found = [m for m in markers if m.lower() in text.replace("''", "'").lower()]
        if cls or unt or found:
            matches.append({'blob': oid, 'path': path, 'sha256': sha(raw),
                            'class_matches': sorted(cls), 'unit_matches': sorted(unt), 'markers': found})
        if count % 10000 == 0:
            print(count, 'historical source blobs;', byte_count, 'bytes;', len(matches), 'matches', flush=True)
    assert process.wait() == 0
save('all-history.json', {'scope': 'All reachable Pascal/include blobs from git rev-list --objects --all; name/marker absence does not exclude a renamed fork',
                         'source_blobs': count, 'source_bytes': byte_count, 'object_listing_sha256': sha(objects.encode()),
                         'head': subprocess.check_output(git + ['rev-parse', 'HEAD']).decode().strip(),
                         'commits': int(subprocess.check_output(git + ['rev-list', '--all', '--count'])),
                         'root_commits': subprocess.check_output(git + ['rev-list', '--max-parents=0', '--all']).decode().splitlines(),
                         'markers': markers, 'matches': matches})
print('DONE', count, 'source blobs;', byte_count, 'bytes;', len(matches), 'matches', flush=True)
