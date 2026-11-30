"""DCC path transport v2: the validation-catalog-122 transport, also for the pinned Delphi 7.1 Update compiler.

The v1 transport (decomp/experiments/validation-catalog-122/compiler_paths.py, unchanged and still pinned) shortens
the search arguments of a DCC32 call through owned junctions, after authenticating the compiler against the one
identity of the manifest's Pascal set (`project.json` `pascal.compiler_sha256`, Delphi 7.0). Rounds built with
TOOLCHAIN=delphi71 (tools/d7_lifter/toolchain71.py) call the Delphi 7.1 Update compiler of
decomp/recovered/tools/Delphi71, so v1 refuses them ('Unauthenticated DCC path transport') before compiling.

v2 admits exactly two identities: the manifest's Delphi 7.0 compiler (as v1) and the `bin/DCC32.EXE` row of the
tracked Delphi71 manifest. That manifest is itself pinned by this route's inputs-sha256.json (checked here and by the
route's audit step), so no other compiler passes. Junctions, path identity checks, the log line and the target run are
v1's own functions; the only other difference is that v2 does not serve validation-manifest-121/baseline.py (v1's
cache-context special case), which this route never runs through the transport.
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
    if target == root / 'decomp/experiments/validation-manifest-121/baseline.py':
        raise ValueError('baseline.py runs through the v1 transport only')
    sys.argv = sys.argv[1:]
    sys.path.insert(0, str(target.parent))
    runpy.run_path(str(target), run_name='__main__')


if __name__ == '__main__':
    main()
