"""Shorten only authenticated DCC search arguments; preserve resolved paths."""
import hashlib
import json
import os
from pathlib import Path
import runpy
import subprocess
import sys
import uuid
from contextlib import contextmanager

TRANSPORT = 'decomp/experiments/validation-catalog-122/compiler_paths.py'


def transport_inventory(previous, root):
    result = dict(previous)
    if TRANSPORT in result:
        raise ValueError('DCC transport inventory collision')
    result[TRANSPORT] = hashlib.sha256((Path(root) / TRANSPORT).read_bytes()).hexdigest()
    return result


def shorten(args, cwd):
    result = list(args)
    for i, argument in enumerate(result):
        if argument[:2] not in ('-U', '-I', '-R'):
            continue
        paths = argument[2:].split(';')
        if not paths or any(not p for p in paths):
            raise ValueError('Empty DCC search directory')
        replacements = []
        for name in paths:
            original = (Path(cwd) / name).resolve()
            relative = os.path.relpath(original, cwd)
            if (Path(cwd) / relative).resolve() != original:
                raise ValueError('DCC search path identity changed')
            replacements.append(relative)
        result[i] = argument[:2] + ';'.join(replacements)
    return result


@contextmanager
def aliases(args, cwd, root, home_root=None):
    """Owned junctions avoid D7's long absolute source-path access violation."""
    home_root = root if home_root is None else Path(home_root).resolve()
    root.resolve().relative_to(home_root)
    home = home_root / '.local' / ('dp-' + uuid.uuid4().hex[:8])
    home.mkdir(parents=True)
    links = {}

    def link(target):
        target = Path(target).resolve()
        # Canonical-cache95 compiles in its marked workspace beside the detached
        # validation checkout. Both are inside this same owned Git workspace.
        target.relative_to(home_root)
        if not target.is_dir():
            raise ValueError('Missing DCC directory')
        if target not in links:
            alias = home / str(len(links))
            result = subprocess.run(['cmd', '/d', '/c', 'mklink', '/J', str(alias), str(target)],
                                    capture_output=True)
            if result.returncode or alias.resolve() != target:
                raise ValueError('DCC junction identity failed')
            links[target] = alias
        return str(links[target])

    try:
        cwd = Path(cwd).resolve()
        directories = []
        for argument in args:
            if argument[:2] in ('-U', '-I', '-R'):
                paths = argument[2:].split(';')
                if any(not name for name in paths):
                    raise ValueError('Empty DCC search directory')
                # The first -U directory is the authenticated stock DCU library.
                selected = paths[1:] if argument.startswith('-U') else paths
                directories.extend((cwd / name).resolve() for name in selected)
        project = next((parent for parent in [cwd, *cwd.parents]
                        if (parent / 'project.json').is_file()), None)
        if project is None:
            project = Path(os.path.commonpath([cwd, *directories]))
            if project == cwd:
                project = cwd.parent
        project.relative_to(home_root)
        anchor = Path(link(project))

        def mapped(target):
            target = Path(target).resolve()
            if target.is_relative_to(project):
                result = anchor / target.relative_to(project)
            else:
                result = Path(link(target))
            if result.resolve() != target:
                raise ValueError('DCC topology identity failed')
            return str(result)

        changed = list(args)
        new_cwd = mapped(cwd)
        for i, argument in enumerate(changed):
            if argument[:2] in ('-U', '-I', '-R'):
                changed[i] = argument[:2] + ';'.join(mapped(cwd / name)
                    for name in argument[2:].split(';'))
        yield changed, new_cwd
    finally:
        for target, alias in links.items():
            if alias.resolve() != target or alias.parent != home:
                raise ValueError('DCC junction changed during compilation')
            # Remove the owned junction itself, never recursively remove its target.
            alias.rmdir()
        home.rmdir()


def main():
    if sys.flags.optimize or len(sys.argv) < 2:
        raise ValueError('Enabled assertions and target script required')
    root = Path.cwd().resolve()
    manifest = json.loads((root / 'decomp/recovered/project.json').read_bytes())
    identity = manifest['pascal']['compiler_sha256']
    original = subprocess.run
    common = original(['git', 'rev-parse', '--path-format=absolute', '--git-common-dir'],
                      cwd=root, capture_output=True, text=True, check=True)
    home_root = Path(common.stdout.strip()).resolve().parent
    root.relative_to(home_root)

    def run(args, *positional, **kwargs):
        if isinstance(args, (tuple, list)) and Path(str(args[0])).name.lower() == 'dcc32.exe':
            compiler = Path(args[0])
            if hashlib.sha256(compiler.read_bytes()).hexdigest() != identity:
                raise ValueError('Unauthenticated DCC path transport')
            with aliases(args, kwargs.get('cwd', root), root, home_root) as (changed, new_cwd):
                log = root / '.local/compiler-paths.jsonl'
                log.parent.mkdir(exist_ok=True)
                with log.open('a', encoding='utf-8') as stream:
                    stream.write(json.dumps(dict(before=args, after=changed,
                        compiler_sha256=identity, cwd_before=str(kwargs.get('cwd', root)),
                        cwd_after=new_cwd)) + '\n')
                kwargs['cwd'] = new_cwd
                return original(changed, *positional, **kwargs)
        return original(args, *positional, **kwargs)

    subprocess.run = run
    target = Path(sys.argv[1]).resolve()
    target.relative_to(root)
    if target == root / 'decomp/experiments/validation-manifest-121/baseline.py':
        # Strengthen the unchanged cache context with this added build input.
        # Existing implementation entries are preserved, never replaced.
        sys.path.insert(0, str(root / 'decomp/toolchain/c3'))
        import fixed_image_cached
        services = sys.modules['_c3_validation54.backend']
        prior_inventory = services.inputs.implementation
        services.inputs.implementation = lambda directory: transport_inventory(
            prior_inventory(directory), directory)
    sys.argv = sys.argv[1:]
    sys.path.insert(0, str(target.parent))
    runpy.run_path(str(target), run_name='__main__')


if __name__ == '__main__':
    main()
