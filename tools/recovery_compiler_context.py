"""Build the v1 verification receipt for a saved VCL carrier with one compiler-tree walk."""
import locale
import os
from pathlib import Path
import sys

import capstone
import pefile
from carrier_context import file_hash, fingerprint, source_files
from evidence import v


def compiler_tree(settings, pascal, project):
    compiler = Path(settings['compiler'])
    aliases = {}
    files = {}
    for root in (compiler.parent, Path(settings['library_directory'])):
        for path in root.rglob('*'):
            if path.is_file():
                resolved = path.resolve()
                aliases[str(path)] = str(resolved)
                files[str(resolved)] = file_hash(resolved)

    def check(path, expected):
        # Reuse only an exact spelling from this walk. Relative components, case variants
        # and aliases absent from the walk go through the original platform resolver.
        name = aliases.get(str(path))
        if name is None:
            name = str(path.resolve())
        if files.get(name) != expected:
            raise ValueError('Compiler/library input changed: '+str(path))

    check(compiler,settings['compiler_sha256'])
    for field in ('libraries','compiler_support'):
        for ref in pascal[field]:
            check(project/ref['path'],ref['sha256'])
    return files


def saved_context(directory, manifest, sources):
    project = v.D/'recovered'
    pascal = manifest['pascal']
    # v.settings supplies the historical root, entry and profile semantics. Individual ref
    # paths are consumed only by compiler_tree, which already has their resolved identities.
    settings = v.settings({'pascal':dict(pascal,libraries=[],compiler_support=[])})
    copied = source_files(directory/v.UNIT)
    if copied != source_files(project/v.UNIT):
        raise ValueError('Saved and current carrier source trees differ')
    for name, expected in sources.items():
        if file_hash(directory/name) != expected:
            raise ValueError('Pinned carrier source changed: '+name)
    files = compiler_tree(settings,pascal,project)

    # Keep the producer's v1 context format for its other inputs, including the interpreter
    # and libraries. The archive comparison checks the complete context, not only this tree.
    keys = ('compiler_profile','compiler','library_directory','source_directory','unit_directories','entry_point','output_image')
    environment = {k:value for k,value in os.environ.items() if k.upper() in
                   ('PATH','LIB','INCLUDE','TEMP','TMP','SYSTEMROOT','LANG','LC_ALL') or k.upper().startswith(('DCC','BDS'))}
    cap_root = Path(capstone.__file__).parent
    cap_files = {p.relative_to(cap_root).as_posix():file_hash(p) for p in cap_root.rglob('*')
                 if p.is_file() and '__pycache__' not in p.parts}
    return dict(version=1,settings={k:settings[k] for k in keys},working_directory=str(directory/v.UNIT),
                copied_inputs=copied,compiler_tree_sha256=fingerprint(files),compiler_tree_files=len(files),
                compiler_environment_sha256=fingerprint(environment),python=sys.version,
                python_executable_sha256=file_hash(Path(sys.executable)),pefile_sha256=file_hash(Path(pefile.__file__)),
                capstone_sha256=fingerprint(cap_files),map_encoding=locale.getpreferredencoding(False))
