"""Inventory all archived compiled/source payloads and version statements, including FPC."""
import json
from pathlib import Path
import re
import zipfile
from discover import ROOT, OUT, LOCAL, sha, save

native = json.loads((OUT.parent / 'script-engine-20261025/fingerprint.json').read_bytes())
markers = [c['name'] for c in native['classes']] + [u['name'] for u in native['units']]
markers += ['x64 Compiler', 'IDSDebugger', 'Zero devision', 'f.load.log210']
extensions = {'.pas', '.inc', '.def', '.dcu', '.ppu', '.o', '.dll', '.exe', '.bpl', '.obj', '.lib'}
rows = []
for package in json.loads((OUT / 'vendor-downloads.json').read_bytes())['packages']:
    archive = ROOT / package['local']
    files, versions, matches, fpc = [], [], [], []
    with zipfile.ZipFile(archive) as z:
        for name in z.namelist():
            path = Path(name)
            if path.name.lower() in ('readme.txt', 'readme'):
                data = z.read(name)
                text = data.decode('latin-1')
                versions.append({'file': name, 'sha256': sha(data),
                                 'version_lines': [s.strip() for s in text.splitlines() if s.strip().lower().startswith(('version:', 'build:', 'status:'))],
                                 'text': text})
            if path.suffix.lower() not in extensions:
                continue
            data = z.read(name)
            files.append({'file': name, 'bytes': len(data), 'sha256': sha(data)})
            lower = data.lower()
            found = [m for m in markers if m.lower().encode() in lower]
            if found:
                matches.append({'file': name, 'markers': found})
            if path.suffix.lower() == '.o':
                strings = re.findall(rb'[A-Za-z_][A-Za-z0-9_$]{7,}', data)
                symbols = sorted({s.decode('ascii') for s in strings if any(word in s.upper() for word in (b'TKERNEL', b'TPARSER', b'TEMITTER', b'TPAXCOMPILER'))})
                fpc.append({'file': name, 'header_hex': data[:20].hex(), 'compiler_family_symbols': symbols})
    row = {'archive': archive.name, 'archive_sha256': package['sha256'], 'versions': versions,
           'files': files, 'marker_hits': matches, 'fpc_object_evidence': fpc}
    rows.append(row)
    print(archive.name, 'payloads', len(files), 'marker files', len(matches),
          'versions', [v['version_lines'] for v in versions if len(Path(v['file']).parts) <= 2], flush=True)
save('package-markers.json', {'scope': 'Case-insensitive raw marker scan including compiled payloads; absence is not renamed-ancestry proof or complete code matching',
                            'markers': markers, 'packages': rows})
