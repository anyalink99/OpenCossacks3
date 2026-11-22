"""Rebuild Delphi producer workspaces for installed manifest layers, for any supported compiler profile.

`recovery.py scan` needs producer workspaces (copied, hash-checked sources plus
build/*.map and the DLL). The pipeline's archived rebuild recipe only handled the
current carrier profile. This tool reuses the unchanged pinned compilers:

* ``compiler_profile`` absent -> legacy ``fixed_image.compile_pascal``;
* ``d7-save-closure-no-carrier-assert-literals-v1`` -> its audited carrier compiler.

It only produces discovery inputs. Nothing here installs code or grants credit;
every candidate still needs a fresh strict proof in its own experiment.

    python tools/recovery_carriers.py --out .local/carriers --match glscene --workers 3
"""
import argparse
from concurrent.futures import ThreadPoolExecutor
from copy import deepcopy
import hashlib
import json
from pathlib import Path
import shutil
import sys

ROOT = Path(__file__).resolve().parents[1]
RECOVERED = ROOT / 'decomp/recovered'
sys.path.insert(0, str(ROOT / 'tools'))
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
CURRENT = 'd7-save-closure-no-carrier-assert-literals-v1'
EXCLUDED = ('functions', 'module', 'claim', 'skipped')


def digest(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def recipes(project, match=(), modules=()):
    """One settings dict per distinct compiled carrier, keyed by the first layer that uses it."""
    seen = {}
    for layer in project['pascal_layers']:
        if 'module' not in layer or layer.get('origin') != 'recovered_pascal':
            continue
        if modules and layer['module'] not in modules:
            continue
        text = (layer.get('source_directory') or '').lower()
        if match and not any(m.lower() in text for m in match):
            continue
        settings = {k: v for k, v in layer.items() if k not in EXCLUDED}
        key = json.dumps(settings, sort_keys=True)
        seen.setdefault(key, (layer['module'], settings))
    return list(seen.values())


def compile_workspace(home, settings):
    """Copy the layer's pinned sources into a new workspace and compile with its own profile."""
    profile = settings.get('compiler_profile')
    if profile not in (None, CURRENT):
        raise ValueError('Unsupported compiler profile: ' + str(profile))
    if home.exists():
        raise ValueError('Workspace already exists: ' + str(home))
    build = deepcopy(settings)
    for item in build['sources']:
        source = RECOVERED / item['path']
        if digest(source) != item['sha256']:
            raise ValueError('Changed Pascal build input: ' + item['path'])
        target = home / item['path']
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(source, target)
    for name in build.get('unit_directories', []):
        # Search directories are read in place by the real build; a discovery
        # workspace needs them too. Listed sources above were hash-checked.
        if not (home / name).is_dir():
            shutil.copytree(RECOVERED / name, home / name)
    for key in ('compiler', 'library_directory'):
        build[key] = str((RECOVERED / build[key]).resolve())
    for key in ('libraries', 'compiler_support'):
        build[key] = [dict(q, path=str((RECOVERED / q['path']).resolve())) for q in build.get(key, [])]
    if profile is None:
        import fixed_image
        compiled = fixed_image.compile_pascal(home, build)
    else:
        import importlib.util
        spec = importlib.util.spec_from_file_location(
            '_carrier_compile_current', ROOT / 'decomp/experiments/save-replay-38/carrier_compile.py')
        module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        compiled = module.compile_pascal(home, build)
    output = home / build['source_directory'] / 'build' / Path(build['output_image']).with_suffix('.map')
    if not output.is_file():
        raise ValueError('Compiler produced no detailed MAP: ' + str(output))
    return compiled, output


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('--out', type=Path, required=True, help='A new private workspace root')
    parser.add_argument('--match', action='append', default=[], help='Source-directory substring filter')
    parser.add_argument('--module', action='append', default=[], help='Exact manifest module filter')
    parser.add_argument('--workers', type=int, choices=(1, 2, 3, 4), default=2)
    args = parser.parse_args()
    from project_manifest import load
    project = load(RECOVERED)
    selected = recipes(project, args.match, args.module)
    args.out.mkdir(parents=True, exist_ok=False)
    results = {}

    def build(item):
        index, (module, settings) = item
        try:
            compile_workspace(args.out / f'w{index:03}', settings)
            results[module] = 'ok'
        except Exception as error:  # report and continue with other carriers
            results[module] = 'failed: ' + repr(error)[:300]
        print(module, results[module], flush=True)

    with ThreadPoolExecutor(args.workers) as pool:
        list(pool.map(build, enumerate(selected)))
    report = dict(carriers=len(selected), ok=sum(v == 'ok' for v in results.values()), results=results)
    (args.out / 'carriers.json').write_text(json.dumps(report, indent=2, sort_keys=True))
    print(json.dumps({k: v for k, v in report.items() if k != 'results'}))
    return 0 if report['ok'] == len(selected) else 2


if __name__ == '__main__':
    sys.exit(main())
