"""Reproduce the declared source scope of isolated Delphi carrier proofs."""
from pathlib import Path
import shutil
import tempfile

from fixed_image_3ds_material import inside


SCOPED_CARRIERS = {
    ('pascal-vcl-listview-query-and-images', 'ListViewOriginAndImagesProbe.dpr'),
    ('pascal-imagelist-construction', 'ImageListCreationProbe.dpr'),
}


def compile_layer(project, settings, compile_project, compile_fresh):
    directory = settings.get('source_directory')
    entry = settings.get('entry_point')
    scoped_synedit = ((directory, entry) == ('pascal-synedit79', 'SynLocaleProbe.dpr')
                      and settings.get('module') == 'synedit79-restored-20261120')
    if (directory, entry) not in SCOPED_CARRIERS and not scoped_synedit:
        return compile_project(project, settings)

    # Match the original proofs by compiling only their declared files. The
    # SynEdit verifier already builds its own isolated source and resource tree.
    # Isolate the installed layer too, including its source-adjacent DCU outputs.
    scratch = inside(project, '.local')
    scratch.mkdir(exist_ok=True)
    output = inside(project, directory) / 'build'
    output.mkdir(exist_ok=True)
    scoped_settings = dict(settings)

    def tool_path(name):
        path = Path(name)
        return str(path if path.is_absolute() else inside(project, name))

    for key in ('compiler', 'library_directory'):
        scoped_settings[key] = tool_path(settings[key])
    for key in ('libraries', 'compiler_support'):
        scoped_settings[key] = [
            {**item, 'path': tool_path(item['path'])} for item in settings.get(key, [])
        ]

    with tempfile.TemporaryDirectory(prefix='vcl-', dir=scratch) as folder:
        scope = Path(folder)
        for item in settings['sources']:
            source = inside(project, item['path'])
            target = inside(scope, item['path'])
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(source, target)
        compiled = compile_fresh(scope, scoped_settings)
        generated = scope / directory / 'build'
        for name in (settings['output_image'], Path(entry).with_suffix('.map').name, 'compiler.log'):
            shutil.copyfile(generated / name, output / name)
        return compiled
