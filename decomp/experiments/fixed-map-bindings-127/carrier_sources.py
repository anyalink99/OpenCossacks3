"""Reproduce the declared source scope of the two ListView proofs."""
from pathlib import Path
import shutil
import tempfile

from fixed_image_3ds_material import inside


SOURCE_DIRECTORY = 'pascal-vcl-listview-query-and-images'
ENTRY = 'ListViewOriginAndImagesProbe.dpr'


def compile_layer(project, settings, compile_project, compile_fresh):
    if (settings.get('source_directory'), settings.get('entry_point')) != (SOURCE_DIRECTORY, ENTRY):
        return compile_project(project, settings)

    # The original proofs compiled just these declared paths. Exposing sibling
    # VCL sources such as Menus.pas changes Delphi's order of linked units.
    # Always compile this carrier fresh inside the authenticated project build.
    scratch = inside(project, '.local')
    scratch.mkdir(exist_ok=True)
    output = inside(project, SOURCE_DIRECTORY) / 'build'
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

    with tempfile.TemporaryDirectory(prefix='listview-', dir=scratch) as folder:
        scope = Path(folder)
        for item in settings['sources']:
            source = inside(project, item['path'])
            target = inside(scope, item['path'])
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(source, target)
        compiled = compile_fresh(scope, scoped_settings)
        generated = scope / SOURCE_DIRECTORY / 'build'
        for name in (settings['output_image'], Path(ENTRY).with_suffix('.map').name, 'compiler.log'):
            shutil.copyfile(generated / name, output / name)
        return compiled
