"""Compare pinned source archives to rare native identifiers; never execute them."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import subprocess
import zipfile

OUT = Path(__file__).resolve().parent
MARKERS = ['TDSPasTokenizer', 'TDSCompilerFuncCall', 'TDSCompileProgInfo',
           'TX64_Mnemonic', 'IDSDebugger', 'f.load.log210',
           'Syntax error: Line: %d, Column: %d: Zero devision',
           'args: gr_32, gr_32  code: $8B']


def compare(directory):
    native = json.loads((OUT / 'fingerprint.json').read_bytes())
    native_classes = {c['name'].lower() for c in native['classes']}
    native_units = {u['name'].lower() for u in native['units']}
    rows = []
    for candidate in json.loads((OUT / 'candidates.lock.json').read_bytes())['candidates']:
        archive = directory / candidate['file']
        data = archive.read_bytes()
        if hashlib.sha256(data).hexdigest() != candidate['sha256']:
            raise ValueError('Archive SHA mismatch: ' + str(archive))
        classes, units, markers, files = set(), set(), [], []
        with zipfile.ZipFile(archive) as contents:
            for member in contents.infolist():
                if Path(member.filename).suffix.lower() not in ('.pas', '.inc'):
                    continue
                if member.file_size > 5_000_000:
                    raise ValueError('Unexpected source member size')
                raw = contents.read(member)
                source = raw.decode('latin-1')
                files.append({'name': member.filename, 'sha256': hashlib.sha256(raw).hexdigest()})
                classes.update(n.lower() for n in re.findall(r'(?i)\b(\w+)\s*=\s*class\b', source))
                units.update(n.lower() for n in re.findall(r'(?im)^unit\s+(\w+)\s*;', source))
                for marker in MARKERS:
                    if marker.lower() in source.replace("''", "'").lower():
                        markers.append({'file': member.filename, 'marker': marker})
        rows.append({
            'name': candidate['name'], 'revision': candidate['revision'], 'archive_sha256': candidate['sha256'],
            'pas_inc_files': files, 'declared_class_identifiers': len(classes), 'declared_unit_identifiers': len(units),
            'native_class_name_matches': sorted(classes & native_classes),
            'native_unit_name_matches': sorted(units & native_units), 'rare_marker_matches': markers,
        })
    return {'scope': 'Case-insensitive lexical comparison including comments/forward declarations; no source or binary identity proof', 'candidates': rows}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--archives', type=Path, required=True)
    parser.add_argument('--fetch', action='store_true')
    parser.add_argument('--verify', action='store_true')
    args = parser.parse_args()
    args.archives.mkdir(parents=True, exist_ok=True)
    if args.fetch:
        for candidate in json.loads((OUT / 'candidates.lock.json').read_bytes())['candidates']:
            archive = args.archives / candidate['file']
            if not archive.exists():
                subprocess.run(['curl.exe', '--fail', '--silent', '--show-error', '--location', '--max-time', '40',
                                '--output', str(archive), candidate['url']], check=True, timeout=45)
    result = compare(args.archives)
    path = OUT / 'candidate-comparison.json'
    if args.verify:
        if json.loads(path.read_bytes()) != result:
            raise ValueError('Fresh source comparison differs')
    else:
        path.write_text(json.dumps(result, indent=2) + '\n')
    for row in result['candidates']:
        print(row['name'], 'source files:', len(row['pas_inc_files']), 'class matches:', row['native_class_name_matches'],
              'unit matches:', row['native_unit_name_matches'], 'rare markers:', len(row['rare_marker_matches']))


if __name__ == '__main__':
    main()
