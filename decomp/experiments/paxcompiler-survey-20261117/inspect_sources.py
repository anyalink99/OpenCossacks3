"""Compare every exposed source revision and prepare immutable local probe inputs."""
import importlib.util
import json
from pathlib import Path, PurePosixPath
import re
import subprocess
import zipfile
from discover import ROOT, OUT, LOCAL, sha, save

spec = importlib.util.spec_from_file_location('_dws_survey', OUT.parent / 'dwscript-survey-20261117/survey.py')
comparison = importlib.util.module_from_spec(spec)
spec.loader.exec_module(comparison)

repo = LOCAL / 'paxcompiler-git'
git = lambda *args: subprocess.check_output(['git', '--git-dir', str(repo), *args])
history = git('log', '--all', '--format=%H %aI %cI %s').decode()
refs = git('show-ref').decode()
(LOCAL / 'git-history.txt').write_bytes(history.encode())
revisions = git('rev-list', '--all').decode().splitlines()
native_bytes = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
native_metadata = json.loads((ROOT / 'decomp/reference/delphi_metadata.json').read_bytes())
native_names = {c['name'].lower() for c in native_metadata['classes']}
rows = []
for rev in revisions:
    archive = LOCAL / ('pax-' + rev + '.zip')
    if not archive.exists():
        subprocess.run(['git', '--git-dir', str(repo), 'archive', '--format=zip', '--output=' + str(archive), rev], check=True)
    with zipfile.ZipFile(archive) as z:
        files = [(n, z.read(n)) for n in z.namelist() if Path(n).suffix.lower() in ('.pas', '.inc', '.def')]
        observed = comparison.compare(files)
        all_classes = set()
        for name, data in files:
            all_classes.update(n.lower() for n in re.findall(r'(?i)\b(\w+)\s*=\s*class\b', data.decode('latin-1')))
            path = PurePosixPath(name)
            if path.is_absolute() or '..' in path.parts or ':' in name or '\\' in name:
                raise ValueError('Unsafe archive path')
            target = LOCAL / 'source' / rev / Path(*path.parts)
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(data)
        readme = z.read('Readme.txt').decode('latin-1') if 'Readme.txt' in z.namelist() else None
    row = {'commit': rev, 'metadata': git('show', '-s', '--format=%aI %cI %s', rev).decode().strip(),
           'archive_sha256': sha(archive.read_bytes()), 'readme': readme, **observed,
           'whole_game_class_name_overlap': sorted(all_classes & native_names),
           'signature_in_game': b'This is a pax class' in native_bytes}
    rows.append(row)
    print(rev[:12], len(files), 'source files;', len(observed['class_matches']), 'script classes;', len(observed['unit_matches']), 'units;', len(observed['rare_markers']), 'markers', flush=True)
save('source-comparison.json', {'repository': 'https://github.com/cmx8818/PaxCompiler_4.2_D29',
                              'provenance': 'Third-party registered 4.2 source mirror with later D29 modifications; not an authenticated original vendor distribution',
                              'refs': refs.splitlines(), 'history': history.splitlines(), 'candidates': rows})
