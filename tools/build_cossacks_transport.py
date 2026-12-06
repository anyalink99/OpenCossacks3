"""Use NTFS short names for the existing route 17 Delphi search directories."""
import ctypes
import hashlib
import importlib.util
import subprocess
import sys
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch

SELF = Path(__file__).resolve()
ROOT = SELF.parents[1]
ROUTE = ROOT / 'decomp/experiments/run-20261205-publication-17'
BASELINE = ROOT / 'decomp/experiments/validation-manifest-121/baseline.py'


def load(path):
    path = Path(path)
    spec = importlib.util.spec_from_file_location('_stock_tables_' + path.stem, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def short_name(directory):
    buf = ctypes.create_unicode_buffer(32768)
    size = ctypes.windll.kernel32.GetShortPathNameW(str(directory), buf, len(buf))
    if not 0 < size < len(buf) or not Path(directory).samefile(buf.value):
        raise ValueError('Cannot authenticate the short Delphi directory name: ' + str(directory))
    return buf.value


def select_synedit_layout(mixed, existing_selector):
    """Apply the installed layout proof to the exception-frame layer omitted by route 17's selector."""
    def select(compile_fresh):
        ordinary = existing_selector(compile_fresh)

        def compile_layer(project, settings):
            if (settings.get('module'), settings.get('source_directory'), settings.get('entry_point')) != (
                    'delphi-except-multiframe-20261121-04', 'pascal-synedit79', 'SynLocaleProbe.dpr'):
                return ordinary(project, settings)
            rows = settings['functions']
            if not rows or any(r['link_proof']['cfg_profile'] != 'd7-except-complete-multiframe-v1' for r in rows):
                raise ValueError('Unexpected SynEdit exception proof profile')
            map_path = project / settings['source_directory'] / 'build/SynLocaleProbe.map'
            for attempt in range(5):
                image = ordinary(project, settings)
                bindings = mixed.MapBindings(map_path.read_text(), image)
                try:
                    addresses = [bindings.resolve(row) for row in rows]
                except ValueError:
                    addresses = []
                if addresses and all(
                        mixed.legacy.digest(image.get_data(at - image.OPTIONAL_HEADER.ImageBase, row['size']))
                        == row['link_proof']['compiled_sha256'] for at, row in zip(addresses, rows)):
                    return image
                print(f'SynEdit exception layer: fresh layout {attempt + 1}/5 differs from the proof', flush=True)
            raise ValueError('Five fresh SynEdit layouts failed the installed MAP and body proofs')

        return compile_layer
    return select


def run_transport(path, run_name):
    if Path(path).resolve() != ROUTE / 'compiler_paths_v3.py' or run_name != '__main__':
        raise ValueError('Unexpected route 17 compiler transport')
    v3 = load(path)
    inventory = v3.v2.transport_inventory
    original_run = subprocess.run

    def run(command, *args, **kwargs):
        result = original_run(command, *args, **kwargs)
        if (not isinstance(command, (list, tuple)) or not command or
                Path(command[0]).name.lower() != 'dcc32.exe' or
                result.returncode & 0xFFFFFFFF != 0xC0000005 or result.stdout or result.stderr):
            return result
        # Route 17 authenticated the compiler and holds its directory junctions
        # until this call returns. Retry the specific silent long-path crash once.
        cmd = list(command)
        for i, flag in enumerate(cmd):
            if str(flag)[:2] in ('-U', '-I', '-R'):
                cmd[i] = flag[:2] + ';'.join(short_name(p) for p in flag[2:].split(';'))
        return original_run(cmd, *args, **dict(kwargs, cwd=short_name(kwargs['cwd'])))

    def authenticated_inventory(previous, root):
        result = inventory(previous, root)
        name = SELF.relative_to(root).as_posix()
        if name in result:
            raise ValueError('Short-name transport already registered')
        result[name] = hashlib.sha256(SELF.read_bytes()).hexdigest()
        return result

    v3.v2.transport_inventory = authenticated_inventory
    subprocess.run = run
    try:
        v3.main()
    finally:
        subprocess.run = original_run


if __name__ == '__main__':
    if len(sys.argv) > 1 and Path(sys.argv[1]).resolve() == BASELINE:
        cache = load(ROUTE / 'cache_inputs.py')
        cache.runpy = SimpleNamespace(run_path=run_transport)
        cache.main()
    else:
        sys.path.insert(0, str(ROOT / 'decomp/experiments/fixed-map-bindings-127'))
        import mixed
        build = load(ROUTE / 'build.py')
        build.build13.TRANSPORT = SELF
        with patch.object(mixed, 'synedit_artifact', select_synedit_layout(mixed, mixed.synedit_artifact)):
            build.main()
