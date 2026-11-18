"""Identity of the supported VCL142 build and verification inputs."""
import hashlib
import json
import locale
import os
from pathlib import Path
import sys

import capstone
import pefile


def file_hash(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def fingerprint(value):
    return hashlib.sha256(json.dumps(value, sort_keys=True).encode()).hexdigest()


def source_files(folder):
    return {p.relative_to(folder).as_posix():file_hash(p) for p in folder.rglob('*')
            if p.is_file() and 'build' not in p.relative_to(folder).parts and p.suffix.lower() not in ('.dcu','.drc')}


def compilation_context(directory, settings, sources):
    from evidence import v
    original = Path(__file__).resolve().parents[2]/'recovered'/v.UNIT
    copied = source_files(directory/v.UNIT)
    if copied != source_files(original):
        raise ValueError('Saved and current carrier source trees differ')
    for name, expected in sources.items():
        if file_hash(directory/name) != expected:
            raise ValueError('Pinned carrier source changed: '+name)
    compiler = Path(settings['compiler'])
    libraries = Path(settings['library_directory'])
    files = {str(p.resolve()):file_hash(p) for root in (compiler.parent,libraries) for p in root.rglob('*') if p.is_file()}
    for ref in [dict(path=str(compiler),sha256=settings['compiler_sha256']), *settings['libraries'], *settings['compiler_support']]:
        if files.get(str(Path(ref['path']).resolve())) != ref['sha256']:
            raise ValueError('Compiler/library input changed: '+ref['path'])
    keys = ('compiler_profile','compiler','library_directory','source_directory','unit_directories','entry_point','output_image')
    env = {k:v for k,v in os.environ.items() if k.upper() in
           ('PATH','LIB','INCLUDE','TEMP','TMP','SYSTEMROOT','LANG','LC_ALL') or k.upper().startswith(('DCC','BDS'))}
    cap_root = Path(capstone.__file__).parent
    cap_files = {p.relative_to(cap_root).as_posix():file_hash(p) for p in cap_root.rglob('*')
                 if p.is_file() and '__pycache__' not in p.parts}
    return dict(version=1, settings={k:settings[k] for k in keys}, working_directory=str(directory/v.UNIT),
                copied_inputs=copied, compiler_tree_sha256=fingerprint(files), compiler_tree_files=len(files),
                compiler_environment_sha256=fingerprint(env), python=sys.version, python_executable_sha256=file_hash(Path(sys.executable)),
                pefile_sha256=file_hash(Path(pefile.__file__)), capstone_sha256=fingerprint(cap_files),
                map_encoding=locale.getpreferredencoding(False))
