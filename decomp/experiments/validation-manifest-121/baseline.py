"""Run unchanged baseline95 with owned JPEG side-output cleanup.

cache54 conservatively rejects JPEG's inactive Linux .o include. Its fallback
then cannot classify the three source-adjacent D7 outputs. Remove only those
newly created outputs after fresh compilation, keeping its entire before/after
input comparison intact. No compiler, proof checker or cache acceptance changes.
"""
import importlib.util
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
spec = importlib.util.spec_from_file_location(
    '_manifest121_baseline95', ROOT / 'decomp/experiments/validation-baseline-95/baseline.py')
baseline = importlib.util.module_from_spec(spec)
spec.loader.exec_module(baseline)
services = baseline.services
original_compile = services.compile_pascal
DIRECTORY = 'pascal-fast-script-98aa'
PAIRS = {'JConsts.dcu': 'JConsts.pas', 'jpeg.dcu': 'jpeg.pas',
         'ScriptProbe98aa.drc': 'ScriptProbe98aa.dpr'}


def owned_compile(project, settings, compile_fn=original_compile):
    if settings.get('source_directory') != DIRECTORY:
        return compile_fn(project, settings)
    project = Path(project).resolve()
    directory = project / DIRECTORY
    baseline.require(directory.is_dir() and not directory.is_symlink(), 'Linked/missing JPEG source directory')
    baseline.require(settings.get('entry_point') == 'ScriptProbe98aa.dpr', 'Unexpected JPEG entry point')
    declared = {row['path']: row['sha256'] for row in settings['sources']}
    before = services.inputs.files(directory)
    for output, source in PAIRS.items():
        baseline.require(output not in before and not (directory / output).exists(),
                         'JPEG side output must be absent before compilation: ' + output)
        baseline.require(DIRECTORY + '/' + output not in declared, 'JPEG output declared as input')
        baseline.require(source in before and before[source] == declared.get(DIRECTORY + '/' + source),
                         'JPEG source pin mismatch: ' + source)
    result = compile_fn(project, settings)
    after = services.inputs.files(directory)
    baseline.require(all(after.get(name) == digest for name, digest in before.items()),
                     'JPEG compiler changed an input')
    added = after.keys() - before.keys()
    baseline.require(added <= PAIRS.keys(), 'Unexpected JPEG compiler output')
    # Exact owned files only; no glob, recursive deletion or extension exclusion.
    for name in added:
        path = directory / name
        baseline.require(path.is_file() and not path.is_symlink()
                         and path.resolve().parent == directory.resolve(), 'Linked JPEG output')
        path.unlink()
    baseline.require(services.inputs.files(directory) == before, 'JPEG input inventory changed')
    return result


def main():
    services.compile_pascal = owned_compile
    try:
        baseline.main()
    finally:
        services.compile_pascal = original_compile


if __name__ == '__main__':
    main()
