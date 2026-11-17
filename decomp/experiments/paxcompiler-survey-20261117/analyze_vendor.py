"""Static comparison of every downloaded vendor package; DCUs are never source credit."""
import importlib.util
import json
from pathlib import Path
import re
import sys
import zipfile
from discover import ROOT, OUT, LOCAL, sha, save
import pefile

sys.path.insert(0, str(OUT.parent / 'script-engine-20261025'))
from inspect_dream import inventory as legacy_inventory
from vmt_inventory import inventory
spec = importlib.util.spec_from_file_location('_dws_compare', OUT.parent / 'dwscript-survey-20261117/survey.py')
compare_module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(compare_module)
native = json.loads((OUT.parent / 'script-engine-20261025/fingerprint.json').read_bytes())
names = {c['name'] for c in native['classes']}
native_check = {c['name']: c for c in inventory((ROOT / 'decomp/game/cossacks.exe').read_bytes())}
for cls in native['classes']:
    observed = native_check[cls['name']]
    assert (observed['vmt'], observed['size'], observed['parent_name']) == (f"{cls['vmt']:08X}", cls['size'], cls['parent_name'])
markers = ['TDSPasTokenizer', 'TDSPasToken', 'TDSTypeArray', 'TDSCompiler', 'TX64_Linker', 'x64 Compiler', 'Zero devision']
packages = json.loads((OUT / 'vendor-downloads.json').read_bytes())['packages']
rows = []
for package in packages:
    path = ROOT / package['local']
    assert sha(path.read_bytes()) == package['sha256']
    with zipfile.ZipFile(path) as z:
        files = [(n, z.read(n)) for n in z.namelist() if Path(n).suffix.lower() in ('.pas', '.inc', '.def')]
        source = compare_module.compare(files)
        readmes = [{'path': n, 'sha256': sha(z.read(n)), 'text': z.read(n).decode('latin-1')}
                   for n in z.namelist() if n.lower() in ('readme.txt', 'readme', 'demos/pascaltester/readme.txt')]
        binaries = []
        for n in z.namelist():
            if Path(n).suffix.lower() not in ('.exe', '.dll', '.bpl'):
                continue
            data = z.read(n)
            row = {'path': n, 'sha256': sha(data), 'bytes': len(data)}
            try:
                pe = pefile.PE(data=data)
                row['machine'] = pe.FILE_HEADER.Machine
                row['sections'] = [s.Name.rstrip(b'\0').decode('ascii', errors='replace') for s in pe.sections]
                row['packed_upx'] = any(s.startswith('UPX') for s in row['sections'])
                row['raw_markers'] = [m for m in markers if m.encode() in data]
                if pe.FILE_HEADER.Machine == 0x14c and not row['packed_upx']:
                    classes = inventory(data)
                    legacy = legacy_inventory(data)
                    if classes and all(c['header_size'] == 76 for c in classes):
                        assert classes == legacy
                    row['classes'] = classes
                    row['vmt_inventory_status'] = 'recognized_profiles' if classes else 'unresolved_no_supported_vmt'
                    row['native_script_class_overlap'] = [c for c in classes if c['name'] in names]
                    row['pax_classes'] = [c for c in classes if 'pax' in c['name'].lower() or c['name'] in ('TKernel', 'TScanner', 'TParser', 'TEmitter', 'TBaseSymbolTable')]
            except Exception as error:
                row['error'] = str(error)
            binaries.append(row)
        row = {'archive': path.name, 'capture': package['capture'], 'archive_sha256': package['sha256'],
               'cdx_digest_verified': package['cdx_digest_verified'], 'entries': len(z.namelist()),
               'source': source, 'dcus': [n for n in z.namelist() if n.lower().endswith('.dcu')],
               'readmes': readmes, 'binaries': binaries}
        rows.append(row)
        save('vendor-comparison.json', {'scope': 'All acquired distinct archived vendor ZIPs; source/metadata evidence, not complete source bodies or proof about absent releases',
                                        'packages': rows})
        print(path.name, len(files), 'source files;', len(row['dcus']), 'DCUs;', len(binaries), 'PEs;',
              'class matches', sum(len(b.get('native_script_class_overlap', [])) for b in binaries), flush=True)
