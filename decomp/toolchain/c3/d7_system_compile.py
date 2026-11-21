"""Compile an editable Delphi System unit using the shipped RTL makefile flags."""
from hashlib import sha256
from pathlib import Path
import subprocess

from address_link import load_pe
from fixed_image import inside


COMPILER_PROFILE = 'd7-system-unit-source-v1'
SOURCE_NAMES = {'D7SystemProbe.dpr', 'System.pas', 'SysInit.pas', 'getmem.inc'}
ENTRY = 'D7SystemProbe.dpr'


def compile_pascal(project, settings):
    if settings.get('compiler_profile') != COMPILER_PROFILE:
        raise ValueError('Unexpected compiler profile for the editable Delphi System unit')
    source_dir = settings['source_directory']
    directory = inside(project, source_dir)
    files = {Path(item['path']).name: item for item in settings['sources']}
    if (settings['entry_point'] != ENTRY or settings['output_image'] != 'D7SystemProbe.dll'
            or set(files) != SOURCE_NAMES or len(settings['sources']) != len(files)
            or settings.get('unit_directories')):
        raise ValueError('Unexpected editable System producer inventory')

    def pinned_file(path, expected):
        target = Path(path)
        if not target.is_absolute():
            target = inside(project, path)
        if sha256(target.read_bytes()).hexdigest() != expected:
            raise ValueError('Changed Delphi system producer input: ' + str(path))
        return str(target)

    compiler = pinned_file(settings['compiler'], settings['compiler_sha256'])
    for dependency in [*settings.get('compiler_support', []), *settings.get('libraries', [])]:
        pinned_file(dependency['path'], dependency['sha256'])
    for name, source in files.items():
        if Path(source['path']) != Path(source_dir) / name:
            raise ValueError('Different Delphi System source path')
        pinned_file(source['path'], source['sha256'])
    build = directory/'build'
    build.mkdir(exist_ok=True)
    commands = [
        ['-Q', 'System.pas', '-M', '-Y', '-Z', '-$D+', '-$L+', '-Nbuild'],
        ['-Q', '-GD', '-Ebuild', '-Nbuild', '-Ubuild', '-$O+', '-$D+', '-$L+', ENTRY],
    ]
    receipts = []
    for flags in commands:
        process = subprocess.run([compiler, *flags], cwd=directory, capture_output=True,
                                 text=True, errors='replace')
        receipts.append(process.stdout + process.stderr)
        (build/'compiler.log').write_text('\n'.join(receipts), encoding='utf-8')
        if process.returncode:
            raise ValueError('Editable Delphi System compiler failed:\n' + receipts[-1])
    units_emitted = all(any((base/name).is_file() for base in (directory,build))
                        for name in ('System.dcu','SysInit.dcu'))
    if not units_emitted or not (build/'D7SystemProbe.map').is_file():
        raise ValueError('The source-owned System unit build did not emit both DCUs and the detailed MAP')
    return load_pe((build/settings['output_image']).read_bytes())
