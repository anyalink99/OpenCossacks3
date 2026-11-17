"""Fresh D7 source probes; literal/structural findings are candidates, not proofs."""
import hashlib
import json
from pathlib import Path, PurePosixPath
import re
import subprocess
import sys
import zipfile

from survey import ROOT, OUT, LOCAL, save, sha

sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
from geometry_catalog import literal_hits, structural_hits
from inventory import image, TARGET
from rtl_catalog import map_symbols
import pefile


def main(group):
    compiler = ROOT / 'decomp/recovered/tools/Delphi7/bin/DCC32.EXE'
    lib = ROOT / 'decomp/recovered/tools/Delphi7/lib'
    native, _ = image()
    index = json.loads((ROOT / 'decomp/reference/native_ranges.json').read_bytes())
    assert index['snapshot']['sha256'] == TARGET
    rows = []
    archives = sorted((LOCAL / 'archives').glob('github-*.zip' if group == 'github' else '*.zip'))
    if group != 'github':
        archives = [p for p in archives if not p.name.startswith('github-')]
    if group.startswith('sourceforge-compat'):
        archives = [p for p in archives if p.name in ('dws161src.zip', 'dws2s10.zip', 'dws2l10.zip')]
    if group.endswith('-novcl'):
        archives = [p for p in archives if p.name == 'dws161src.zip']
    for archive in archives:
        folder = LOCAL / 'probes' / (archive.stem + ('-' + group if group.startswith('sourceforge-compat') else ''))
        source = folder / 'source'
        source.mkdir(parents=True, exist_ok=True)
        with zipfile.ZipFile(archive) as z:
            for member in z.infolist():
                path = PurePosixPath(member.filename)
                if path.is_absolute() or '..' in path.parts or ':' in member.filename or '\\' in member.filename:
                    raise ValueError('Unsafe archive path')
                if path.suffix.lower() not in ('.pas', '.inc', '.dfm', '.dcr', '.res'):
                    continue
                target = source.joinpath(*path.parts)
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_bytes(z.read(member))
        pascal = list(source.rglob('*.pas'))
        patches = []
        if group.startswith('sourceforge-compat'):
            for path in pascal:
                raw = path.read_bytes()
                needed = (re.search(rb'(?i)\b(?:VarToStr|VarType|VarArrayCreate|VarArrayHighBound|Unassigned)\b', raw)
                          and not re.search(rb'(?i)\bVariants\b', raw)) if group.endswith('-all') else path.stem.lower() in ('dwsfunctions', 'dws2symbols', 'dwsutilslib', 'dws2compiler')
                if group.endswith(('-d7', '-novcl')):
                    needed = archive.name == 'dws161src.zip' and re.search(rb'(?i)\b(?:VarToStr|VarType|VarArrayCreate|VarArrayHighBound|Unassigned)\b', raw) and not re.search(rb'(?i)\bVariants\b', raw)
                if needed:
                    patched, n = re.subn(rb'(?i)\buses\b', b'uses Variants,', raw, count=1)
                    assert n == 1
                    path.write_bytes(patched)
                    patches.append({'path': str(path.relative_to(source)), 'before_sha256': sha(raw),
                                    'after_sha256': sha(patched), 'change': 'Add Delphi 7 Variants to first uses clause'})
            if group.endswith(('-d7', '-novcl')) and archive.name == 'dws161src.zip':
                path = next(p for p in pascal if p.stem.lower() == 'complib')
                raw = path.read_bytes()
                patched = raw.replace(b'Sysutils.TMethod', b'System.TMethod')
                assert patched != raw
                path.write_bytes(patched)
                patches.append({'path': str(path.relative_to(source)), 'before_sha256': sha(raw),
                                'after_sha256': sha(patched), 'change': 'Delphi 7 System.TMethod qualification'})
        component = next((p for p in pascal if p.stem.lower() in ('dws2comp', 'dwscomp', 'dwscomp')), None)
        if component is None:
            component = next((p for p in pascal if p.stem.lower() == 'dwscomp'), None)
        if component is None:
            continue
        text = component.read_text(encoding='latin-1')
        classes = re.findall(r'(?i)\b(TDelphiWebScript\w*)\s*=\s*class\s*\(', text)
        if not classes:
            print(archive.name, 'no component constructor', flush=True)
            continue
        unit = re.search(r'(?im)^\s*unit\s+(\w+)\s*;', text)[1]
        dpr = folder / 'DwsProbe.dpr'
        dpr.write_text(f'library DwsProbe;\nuses {unit};\nfunction CreateScript: Pointer;\nbegin\nResult := {classes[0]}.Create(nil);\nend;\nexports CreateScript;\nbegin end.\n')
        # Source/library directories only; omit demos to avoid duplicate unit names.
        directories = sorted({p.parent for p in pascal if not any(s.lower() in ('demos', 'test', 'tests', 'tools') for s in p.relative_to(source).parts)})
        directories = [component.parent] + [p for p in directories if p != component.parent] + [lib]
        command = [str(compiler), '-B', '-Q', '-GD', '-$O+', '-$R-', '-$Q-', '-$B-',
                   '-U' + ';'.join(map(str, directories)), '-I' + ';'.join(map(str, directories)),
                   '-N' + str(folder), '-E' + str(folder), str(dpr)]
        if group.endswith('-d7') and archive.name != 'dws161src.zip':
            command.insert(1, '-DNEWVARIANTS')
        if group.endswith('-novcl'):
            command.insert(1, '-DDWS_NO_VCL')
        result = subprocess.run(command, cwd=folder, capture_output=True, timeout=50)
        log = (result.stdout + result.stderr).decode('latin-1')
        (folder / 'compiler.log').write_text(log, encoding='utf-8')
        row = {'archive': archive.name, 'archive_sha256': sha(archive.read_bytes()),
               'compiler_sha256': sha(compiler.read_bytes()), 'dpr': dpr.read_text(),
               'command': command, 'compiler_exit_code': result.returncode, 'compiler_log': log}
        row['compatibility_patches'] = patches
        if not result.returncode:
            dll = dpr.with_suffix('.dll')
            probe = pefile.PE(str(dll))
            symbols = map_symbols(dpr.with_suffix('.map').read_text(), probe)
            selected = [s for s in symbols if s['unit'].lower().startswith('dws')]
            row.update(probe_sha256=sha(dll.read_bytes()), map_sha256=sha(dpr.with_suffix('.map').read_bytes()),
                       linked_symbols=len(selected),
                       literal=literal_hits(native, probe, index['snapshot']['functions'], selected, symbols),
                       structural=structural_hits(native, probe, index['snapshot']['functions'], selected, symbols))
            large = [r for r in row['structural'] if r['size'] > 10]
            print(archive.name, len(selected), 'symbols;', len(row['literal']), 'literal;', len(large), 'structural >10 bytes', flush=True)
        else:
            print(archive.name, 'compile failed:', log[-250:].strip(), flush=True)
        rows.append(row)
        save('compiled-' + group + '.json', {'scope': 'D7 constructor-retention probes, no execution; matches are candidates only; original source unmodified',
                                           'binary_sha256': TARGET, 'index_sha256': sha((ROOT / 'decomp/reference/native_ranges.json').read_bytes()), 'candidates': rows})


if __name__ == '__main__':
    main(sys.argv[1])
