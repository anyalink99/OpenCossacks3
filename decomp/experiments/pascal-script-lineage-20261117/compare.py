"""Compare historical IFPS sources and RemObjects history against the pinned game fingerprint."""
import importlib.util
import json
from pathlib import Path, PurePosixPath
import re
import subprocess
import zipfile
from acquire import ROOT, OUT, LOCAL, sha, save

spec = importlib.util.spec_from_file_location('_ps_compare', OUT.parent / 'dwscript-survey-20261117/survey.py')
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)
REPO = LOCAL / 'remobjects.git'
git = lambda *args: subprocess.check_output(['git', '--git-dir', str(REPO), *args])


def unpack_source(archive, destination):
    with zipfile.ZipFile(archive) as z:
        files = []
        for n in z.namelist():
            p = PurePosixPath(n.replace('\\', '/'))
            if p.is_absolute() or '..' in p.parts or ':' in n:
                raise ValueError('Unsafe path')
            if p.suffix.lower() not in ('.pas', '.inc', '.def', '.dcr', '.res', '.txt'):
                continue
            raw = z.read(n)
            target = destination.joinpath(*p.parts)
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(raw)
            if p.suffix.lower() in ('.pas', '.inc', '.def'):
                files.append((n, raw))
    return files


def main():
    rows = []
    tool = Path('C:/Program Files/7-Zip/7z.exe')
    archive = LOCAL / 'antp-source-rar.response'
    antp = LOCAL / 'sources/antp-ifps2'
    antp.mkdir(parents=True, exist_ok=True)
    # Flatten only selected IFPS source/text members into our owned directory.
    result = subprocess.run([str(tool), 'e', '-y', '-o' + str(antp), str(archive), 'ifps/*.pas', 'ifps/*.inc', 'ifps/*.txt'], capture_output=True, check=True)
    (LOCAL / 'antp-extraction.log').write_bytes(result.stdout + result.stderr)
    files = [(p.name, p.read_bytes()) for p in sorted(antp.iterdir()) if p.suffix.lower() in ('.pas', '.inc')]
    rows.append({'label': 'Innerfuse 2 redistributed/modified by Ant Movie Catalog', 'kind': 'antp_ifps2',
                 'source_dir': antp.relative_to(ROOT).as_posix(), 'archive_sha256': sha(archive.read_bytes()),
                 'extractor_sha256': sha(tool.read_bytes()), **module.compare(files),
                 'readme': (antp / 'readme.txt').read_text(encoding='latin-1')})
    author = json.loads((OUT / 'author-archives.json').read_bytes())
    for record in author['packages']:
        if not record['zip_valid']:
            continue
        archive = ROOT / record['local']
        destination = LOCAL / 'sources' / record['label']
        files = unpack_source(archive, destination)
        rows.append({'label': record['capture']['original'], 'kind': 'author_archive',
                     'source_dir': destination.relative_to(ROOT).as_posix(), 'archive_sha256': sha(archive.read_bytes()),
                     'capture': record['capture'], 'cdx_digest_verified': record['cdx_digest_verified'],
                     'provenance_limit': record.get('integrity_gap'),
                     'identity_proof_eligible': record['cdx_digest_verified'], **module.compare(files)})
    picks = [('HEAD', git('rev-parse', 'HEAD').decode().strip())]
    for year in (2006, 2009, 2012, 2013, 2014, 2015, 2016, 2020):
        rev = git('rev-list', '-1', '--before=' + str(year) + '-12-31T23:59:59Z', 'HEAD').decode().strip()
        if rev:
            picks.append((str(year), rev))
    seen = set()
    for label, rev in picks:
        if rev in seen:
            continue
        seen.add(rev)
        archive = LOCAL / ('remobjects-' + rev + '.zip')
        if not archive.exists():
            subprocess.run(['git', '--git-dir', str(REPO), 'archive', '--format=zip', '--output=' + str(archive), rev], check=True)
        destination = LOCAL / 'sources' / ('remobjects-' + rev)
        files = unpack_source(archive, destination)
        rows.append({'label': 'RemObjects ' + label, 'kind': 'remobjects_snapshot', 'commit': rev,
                     'commit_metadata': git('show', '-s', '--format=%aI %cI %s', rev).decode().strip(),
                     'source_dir': destination.relative_to(ROOT).as_posix(), 'archive_sha256': sha(archive.read_bytes()),
                     **module.compare(files)})
    save('source-comparison.json', {'scope': 'Lexical comparison with 37 game classes/28 units/rare markers; no source identity or credit', 'candidates': rows})
    for row in rows:
        print(row['label'], len(row['files']), 'files;', len(row['class_matches']), 'classes;', len(row['unit_matches']), 'units;', len(row['rare_markers']), 'markers', flush=True)
    # Inspect each unique reachable historical Pascal/include blob once.
    objects = git('rev-list', '--objects', '--all').decode('utf-8', errors='replace')
    source_objects = {line.split(' ', 1)[0]: line.split(' ', 1)[1] for line in objects.splitlines()
                      if ' ' in line and Path(line.split(' ', 1)[1]).suffix.lower() in ('.pas', '.inc')}
    requests = LOCAL / 'history-objects.txt'
    requests.write_bytes(('\n'.join(source_objects) + '\n').encode())
    markers = ['TDSPasToken', 'TDSTypeArray', 'TDSCompiler', 'TDSManager', 'dsPasTokenizer', 'TX64_Linker', 'x64 Compiler', 'Zero devision']
    matches, total = [], 0
    with requests.open('rb') as inp:
        p = subprocess.Popen(['git', '--git-dir', str(REPO), 'cat-file', '--batch'], stdin=inp, stdout=subprocess.PIPE)
        for oid, name in source_objects.items():
            fields = p.stdout.readline().decode().split()
            assert fields[0] == oid and fields[1] == 'blob'
            raw = p.stdout.read(int(fields[2])); assert p.stdout.read(1) == b'\n'
            total += len(raw)
            found = [m for m in markers if m.lower().encode() in raw.lower()]
            if found:
                matches.append({'blob': oid, 'file': name, 'markers': found, 'sha256': sha(raw)})
        assert p.wait() == 0
    save('all-history.json', {'commits': int(git('rev-list', '--all', '--count')), 'source_blobs': len(source_objects),
                              'source_bytes': total, 'object_listing_sha256': sha(objects.encode()), 'refs': git('show-ref').decode().splitlines(),
                              'markers': markers, 'matches': matches})
    print('History:', len(source_objects), 'source blobs;', total, 'bytes;', len(matches), 'marker matches', flush=True)


if __name__ == '__main__':
    main()
