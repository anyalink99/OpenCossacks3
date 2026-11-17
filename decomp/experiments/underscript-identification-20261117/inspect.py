"""Inspect a user-supplied source candidate; lexical similarity is not native identity."""
import hashlib
import importlib.util
import json
import difflib
from pathlib import Path
import re
import subprocess
import zipfile

ROOT = Path(__file__).resolve().parents[3]
OUT = Path(__file__).resolve().parent
LOCAL = ROOT / '.local/underscript-identification-20261117'
REPO = LOCAL / 'repo'
git = lambda *args: subprocess.check_output(['git', '--git-dir', str(REPO), *args])
sha = lambda data: hashlib.sha256(data).hexdigest()
spec = importlib.util.spec_from_file_location('_underscript_compare', OUT.parent / 'dwscript-survey-20261117/survey.py')
compare_module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(compare_module)


def main():
    commit = git('rev-parse', 'HEAD').decode().strip()
    archive = LOCAL / (commit + '.zip')
    if not archive.exists():
        subprocess.run(['git', '--git-dir', str(REPO), 'archive', '--format=zip', '--output=' + str(archive), commit], check=True)
    with zipfile.ZipFile(archive) as z:
        files = [(n, z.read(n)) for n in z.namelist() if Path(n).suffix.lower() in ('.pas', '.inc')]
        comparison = compare_module.compare(files)
        dws = [(n, raw) for n, raw in files if n.startswith('src/thirdparty/pascal/')]
        rem = [(n, raw) for n, raw in files if n.startswith('src/thirdparty/pascal_rem/')]
        groups = {'whole_repository': comparison,
                  'bundled_dwscript': compare_module.compare(dws),
                  'bundled_remobjects': compare_module.compare(rem)}
        evidence = []
        for name, marker in [('src/thirdparty/pascal/dws2Comp.pas', 'function TDelphiWebScriptII.GetVersion'),
                             ('src/thirdparty/pascal/dws2Exprs.pas', 'TProgram = class(TInterfacedObject)'),
                             ('src/uPascal_DWS.pas', 'obj.FPrg := obj.dws1.Compile(script)')]:
            text = z.read(name).decode('latin-1')
            pos = text.index(marker)
            excerpt = text[pos:pos + 180]
            evidence.append({'file': name, 'sha256': sha(z.read(name)), 'line': text[:pos].count('\n') + 1, 'excerpt': excerpt})
    prior_archive = ROOT / '.local/dwscript-survey-20261117/archives/dws2src20-20030907.zip'
    correspondence = []
    if prior_archive.exists():
        with zipfile.ZipFile(prior_archive) as z:
            prior = {Path(n).name.lower(): (n, z.read(n)) for n in z.namelist()
                     if n.lower().startswith('dws2rel/source/') and Path(n).suffix.lower() in ('.pas', '.inc')}
        for name, raw in dws:
            if Path(name).name.lower() not in prior:
                correspondence.append({'file': name, 'previous': None})
                continue
            old_name, old = prior[Path(name).name.lower()]
            normalize = lambda b: b.replace(b'\r\n', b'\n').replace(b'\r', b'\n')
            correspondence.append({'file': name, 'previous': old_name, 'raw_identical': raw == old,
                                   'lf_normalized_identical': normalize(raw) == normalize(old),
                                   'new_sha256': sha(raw), 'previous_sha256': sha(old)})
            if normalize(raw) != normalize(old):
                correspondence[-1]['diff'] = '\n'.join(difflib.unified_diff(old.decode('latin-1').splitlines(), raw.decode('latin-1').splitlines(),
                                                                         fromfile=old_name, tofile=name, n=3))
    objects = git('rev-list', '--objects', '--all').decode('utf-8', errors='replace')
    blobs = {}
    for line in objects.splitlines():
        oid, _, path = line.partition(' ')
        if Path(path).suffix.lower() in ('.pas', '.inc'):
            blobs[oid] = path
    markers = ['TDSPasTokenizer', 'TDSPasToken', 'TDSTypeArray', 'TDSCompiler', 'TDSManager', 'TX64_Linker', 'x64 Compiler', 'Zero devision']
    matches = []
    for oid, path in blobs.items():
        raw = git('cat-file', 'blob', oid)
        found = [m for m in markers if m.lower().encode() in raw.lower()]
        if found:
            matches.append({'blob': oid, 'path': path, 'sha256': sha(raw), 'markers': found})
    report = {'scope': 'User-supplied repository identification, not accepted source or proof about renamed ancestry',
              'repository': 'https://github.com/ForwardDelphi/underscript', 'commit': commit,
              'commit_metadata': git('show', '-s', '--format=%aI %cI %s', commit).decode().strip(),
              'archive_sha256': sha(archive.read_bytes()), 'groups': groups, 'evidence': evidence,
              'previous_archive_sha256': sha(prior_archive.read_bytes()) if prior_archive.exists() else None,
              'prior_source_correspondence': correspondence,
              'history': {'commits': int(git('rev-list', '--all', '--count')), 'source_blobs': len(blobs),
                          'object_listing_sha256': sha(objects.encode()), 'markers': markers, 'matches': matches},
              'new_accepted_bytes': 0}
    inputs = [Path(__file__), OUT.parent / 'dwscript-survey-20261117/survey.py',
              OUT.parent / 'script-engine-20261025/fingerprint.json']
    report['inputs'] = [{'path': p.relative_to(ROOT).as_posix(), 'sha256': sha(p.read_bytes())} for p in inputs]
    (OUT / 'report.json').write_bytes((json.dumps(report, indent=2) + '\n').encode())
    for name, group in groups.items():
        print(name, len(group['files']), 'files;', len(group['class_matches']), 'classes;', len(group['unit_matches']), 'units;', len(group['rare_markers']), 'markers')
    print('History:', report['history']['commits'], 'commits;', len(blobs), 'source blobs;', len(matches), 'marker matches')
    print('Prior source matches:', sum(r.get('raw_identical', False) for r in correspondence), 'raw;',
          sum(r.get('lf_normalized_identical', False) for r in correspondence), 'LF-normalized;', len(correspondence), 'bundled files')


if __name__ == '__main__':
    main()
