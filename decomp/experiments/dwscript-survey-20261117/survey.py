"""Historical DWScript candidates. No match here establishes source identity."""
import argparse
import hashlib
import html
import json
import re
import subprocess
import sys
import zipfile
from pathlib import Path
from urllib.parse import quote

ROOT = Path(__file__).resolve().parents[3]
OUT = Path(__file__).resolve().parent
LOCAL = ROOT / '.local/dwscript-survey-20261117'


def sha(data):
    return hashlib.sha256(data).hexdigest()


def save(name, value):
    (OUT / name).write_bytes((json.dumps(value, indent=2) + '\n').encode('utf-8'))


def fetch(url, target):
    target.parent.mkdir(parents=True, exist_ok=True)
    if not target.exists():
        subprocess.run(['curl.exe', '-fLsS', '--max-time', '55', url, '-o', str(target)], check=True, timeout=60)
    return target.read_bytes()


def compare(files):
    fp = json.loads((OUT.parent / 'script-engine-20261025/fingerprint.json').read_bytes())
    classes, units, literals, hashes = set(), set(), set(), []
    markers = ['TDSPasTokenizer', 'TDSCompilerFuncCall', 'TDSCompileProgInfo',
               'TX64_Mnemonic', 'IDSDebugger', 'f.load.log210',
               'Syntax error: Line: %d, Column: %d: Zero devision', 'x64 Compiler',
               'args: gr_32, gr_32  code: $8B']
    hits = []
    for name, raw in files:
        text = raw.decode('utf-8-sig', errors='replace') if raw.startswith(b'\xef\xbb\xbf') else raw.decode('latin-1')
        hashes.append({'path': name, 'sha256': sha(raw)})
        classes.update(s.lower() for s in re.findall(r'(?i)\b(\w+)\s*=\s*class\b', text))
        units.update(s.lower() for s in re.findall(r'(?im)^\s*unit\s+(\w+)\s*;', text))
        literals.update(s.replace("''", "'") for s in re.findall(r"'((?:[^'\r\n]|'')*)'", text))
        hits.extend({'path': name, 'marker': m} for m in markers if m.lower() in text.replace("''", "'").lower())
    native_literals = {r['text'] for r in fp['permanent_ansi_literals_in_window']}
    overlap = sorted(s for s in native_literals & literals if len(s) >= 15)
    return dict(files=hashes, class_count=len(classes), unit_count=len(units),
                class_matches=sorted(classes & {c['name'].lower() for c in fp['classes']}),
                unit_matches=sorted(units & {u['name'].lower() for u in fp['units']}),
                rare_markers=hits, exact_literals_15plus=overlap)


def sourceforge():
    base = 'https://sourceforge.net/projects/dws/files/'
    pending = ['DWSII - Stable/', 'OldFiles/', 'DWSII - Stuff/']
    rows, folders = [], []
    while pending:
        folder = pending.pop(0)
        page = LOCAL / 'pages' / (sha(folder.encode())[:16] + '.html')
        try:
            raw = fetch(base + quote(folder, safe='/'), page)
            match = re.search(rb'net\.sf\.files\s*=\s*(\{[^\r\n]+\});', raw)
            if not match:
                raise ValueError('No file listing in response')
            entries = json.loads(match[1])
            folders.append({'folder': folder, 'sha256': sha(raw), 'entries': entries})
            for entry in entries.values():
                path = entry['full_path']
                if entry['type'] == 'd':
                    pending.append(path.rstrip('/') + '/')
                elif path.lower().endswith('.zip'):
                    archive = LOCAL / 'archives' / Path(path).name
                    row = {'source': 'SourceForge', 'path': path, 'metadata_sha256': entry.get('sha256')}
                    try:
                        data = fetch('https://downloads.sourceforge.net/project/dws/' + quote(path, safe='/'), archive)
                        row['archive_sha256'] = sha(data)
                        if entry.get('sha256') and entry['sha256'] != sha(data):
                            raise ValueError('SourceForge hash mismatch')
                        with zipfile.ZipFile(archive) as z:
                            files = [(n, z.read(n)) for n in z.namelist() if Path(n).suffix.lower() in ('.pas', '.inc')]
                            row.update(compare(files))
                        print(Path(path).name, len(files), 'source files;', len(row['rare_markers']), 'rare markers', flush=True)
                    except Exception as error:
                        row['error'] = str(error)
                        print(path, 'ERROR', str(error), flush=True)
                    rows.append(row)
                    save('sourceforge.json', {'folders': folders, 'candidates': rows})
        except Exception as error:
            folders.append({'folder': folder, 'error': str(error)})
            print(folder, 'ERROR', str(error), flush=True)
        save('sourceforge.json', {'folders': folders, 'candidates': rows})


def github_fetch():
    repo = LOCAL / 'dwscript'
    if not repo.exists():
        subprocess.run(['git', 'clone', '--bare', 'https://github.com/EricGrange/dwscript.git', str(repo)], check=True)
    git = lambda *args: subprocess.check_output(['git', '--git-dir', str(repo), *args])
    history = git('log', '--all', '--format=%H %aI %cI %s').decode('utf-8', errors='replace')
    (LOCAL / 'github-history.txt').write_text(history, encoding='utf-8')
    refs = git('show-ref').decode()
    (LOCAL / 'github-refs.txt').write_text(refs, encoding='utf-8')
    rows = []
    # Quarterly samples across 2013-2015, annual context, plus every tag and HEAD.
    selections = [('HEAD', git('rev-parse', 'HEAD').decode().strip())]
    for year in range(2009, 2027):
        months = (3, 6, 9, 12) if 2013 <= year <= 2015 else (12,)
        for month in months:
            date = f'{year}-{month:02d}-28T23:59:59Z'
            rev = git('rev-list', '-1', '--before=' + date, 'HEAD').decode().strip()
            if rev:
                selections.append((date, rev))
    for tag in git('tag').decode().splitlines():
        selections.append(('tag:' + tag, git('rev-parse', tag + '^{commit}').decode().strip()))
    seen = set()
    for label, rev in selections:
        if rev in seen:
            continue
        seen.add(rev)
        archive = LOCAL / 'archives' / ('github-' + rev + '.zip')
        if not archive.exists():
            subprocess.run(['git', '--git-dir', str(repo), 'archive', '--format=zip', '--output=' + str(archive), rev], check=True)
        with zipfile.ZipFile(archive) as z:
            files = [(n, z.read(n)) for n in z.namelist() if Path(n).suffix.lower() in ('.pas', '.inc')]
        comparison = compare(files)
        manifest = comparison.pop('files')
        comparison.update(source_files=len(manifest), source_manifest_sha256=sha(json.dumps(manifest, sort_keys=True).encode()))
        row = {'label': label, 'commit': rev, 'commit_metadata': git('show', '-s', '--format=%aI %cI %s', rev).decode().strip(),
               'archive_sha256': sha(archive.read_bytes()), **comparison}
        rows.append(row)
        print(label, rev[:10], len(files), 'files;', len(row['class_matches']), 'classes;', len(row['rare_markers']), 'markers', flush=True)
        save('github-snapshots.json', {'repository': 'https://github.com/EricGrange/dwscript', 'history_sha256': sha(history.encode()),
                                      'refs': refs.splitlines(), 'candidates': rows})


if __name__ == '__main__':
    LOCAL.mkdir(parents=True, exist_ok=True)
    {'sourceforge': sourceforge, 'github': github_fetch}[sys.argv[1]]()
