"""DCC path transport v2: the validation-catalog-122 transport, also for the pinned Delphi 7.1 Update compiler.

The v1 transport (decomp/experiments/validation-catalog-122/compiler_paths.py, unchanged and still pinned) shortens
the search arguments of a DCC32 call through owned junctions, after authenticating the compiler against the one
identity of the manifest's Pascal set (`project.json` `pascal.compiler_sha256`, Delphi 7.0). Rounds built with
TOOLCHAIN=delphi71 (tools/d7_lifter/toolchain71.py) call the Delphi 7.1 Update compiler of
decomp/recovered/tools/Delphi71, so v1 refuses them ('Unauthenticated DCC path transport') before compiling.

v2 admits exactly two identities: the manifest's Delphi 7.0 compiler (as v1) and the `bin/DCC32.EXE` row of the
tracked Delphi71 manifest. That manifest is itself pinned by this route's inputs-sha256.json (checked here and by the
route's audit step), so no other compiler passes. Junctions, path identity checks and the target run are v1's own
functions; the log line also records the admitted toolchain.

The whole-image build (build.py: the iteration-149 chain with this transport in place of v1) runs
validation-manifest-121/baseline.py through it. v1's cache-context special case is kept for that target: the transport
identity enters the builder's implementation inventory, here both files (v1, whose junction code runs, and v2, whose
admission runs), each refused on collision, so the authenticated canonical cache is keyed by the exact transport.
"""
import hashlib
import importlib.util
import json
from pathlib import Path
import runpy
import subprocess
import sys

HERE = Path(__file__).resolve().parent
V1 = HERE.parent / 'validation-catalog-122/compiler_paths.py'
DELPHI71 = 'decomp/recovered/tools/Delphi71/manifest.json'
BASELINE = 'decomp/experiments/validation-manifest-121/baseline.py'
_spec = importlib.util.spec_from_file_location('_compiler_paths_v1', V1)
v1 = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(v1)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def identities(root):
    """{compiler sha256: toolchain} admitted by the transport."""
    manifest = json.loads((root / 'decomp/recovered/project.json').read_bytes())
    pins = json.loads((HERE / 'inputs-sha256.json').read_bytes())
    data = (root / DELPHI71).read_bytes()
    if pins.get(DELPHI71) != sha(data):
        raise ValueError('Delphi 7.1 manifest differs from the route pin')
    # The manifest spells it bin/DCC32.EXE (the installer's name); Windows paths compare without case.
    rows = [row for row in json.loads(data)['files'] if row['path'].lower() == 'bin/dcc32.exe']
    if len(rows) != 1:
        raise ValueError('Delphi 7.1 manifest has no single bin/dcc32.exe row')
    result = {manifest['pascal']['compiler_sha256']: 'delphi7', rows[0]['sha256']: 'delphi71'}
    if len(result) != 2:
        raise ValueError('Delphi 7.0 and 7.1 compiler identities coincide')
    return result


def transport_inventory(previous, root):
    """v1's inventory entry (its own file) plus this file, for the builder's cache context."""
    result = v1.transport_inventory(previous, root)
    name = Path(__file__).resolve().relative_to(Path(root).resolve()).as_posix()
    if name in result:
        raise ValueError('DCC transport inventory collision')
    result[name] = sha((Path(root) / name).read_bytes())
    return result


def main():
    if sys.flags.optimize or len(sys.argv) < 2:
        raise ValueError('Enabled assertions and target script required')
    root = Path.cwd().resolve()
    admitted = identities(root)
    original = subprocess.run
    common = original(['git', 'rev-parse', '--path-format=absolute', '--git-common-dir'],
                      cwd=root, capture_output=True, text=True, check=True)
    home_root = Path(common.stdout.strip()).resolve().parent
    root.relative_to(home_root)

    def run(args, *positional, **kwargs):
        if isinstance(args, (tuple, list)) and Path(str(args[0])).name.lower() == 'dcc32.exe':
            identity = sha(Path(args[0]).read_bytes())
            if identity not in admitted:
                raise ValueError('Unauthenticated DCC path transport')
            with v1.aliases(args, kwargs.get('cwd', root), root, home_root) as (changed, new_cwd):
                log = root / '.local/compiler-paths.jsonl'
                log.parent.mkdir(exist_ok=True)
                with log.open('a', encoding='utf-8') as stream:
                    stream.write(json.dumps(dict(before=args, after=changed, compiler_sha256=identity,
                                                 toolchain=admitted[identity], transport='v2',
                                                 cwd_before=str(kwargs.get('cwd', root)), cwd_after=new_cwd)) + '\n')
                kwargs['cwd'] = new_cwd
                return original(changed, *positional, **kwargs)
        return original(args, *positional, **kwargs)

    subprocess.run = run
    target = Path(sys.argv[1]).resolve()
    target.relative_to(root)
    if target == root / BASELINE:
        # As v1: strengthen the unchanged cache context with the transport that runs; existing implementation
        # entries are preserved, never replaced.
        sys.path.insert(0, str(root / 'decomp/toolchain/c3'))
        import fixed_image_cached  # noqa: F401
        services = sys.modules['_c3_validation54.backend']
        prior_inventory = services.inputs.implementation
        services.inputs.implementation = lambda directory: transport_inventory(prior_inventory(directory), directory)
    sys.argv = sys.argv[1:]
    sys.path.insert(0, str(target.parent))
    runpy.run_path(str(target), run_name='__main__')


if __name__ == '__main__':
    main()
