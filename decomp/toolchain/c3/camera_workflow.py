"""Create, inspect and build an isolated editable camera module.

Paths passed to this command are relative to decomp/, like mixed and batch.
Only camera implementation sources may change; the strict placement backend
still decides whether each compiled edit is supported.
"""
import argparse
import json
from pathlib import Path
import shutil

from address_link import LinkFailure
from camera_edit import check_interface, verify_image
from batch_recovery import job_lock
from fixed_image import (ROOT, build_project, digest, inside, nasm_path,
                         pascal_sets, write_json)

COSINE = '-Cos(A^.Elapsed/(A^.Presets^.SmoothingTime/1000)*Pi)/2+0.5'
NORMALIZED_TIME = '(A^.Elapsed/(A^.Presets^.SmoothingTime/1000))'
CUBIC = '*'.join([NORMALIZED_TIME] * 3)
MOTION_SOURCE = 'pascal-camera-motion/CameraMotion.pas'


def read_manifest(project):
    return json.loads((project / 'project.json').read_text(encoding='utf-8'))


def inspect_project(project):
    """Report source changes and reject drift outside the camera contract early."""
    manifest = read_manifest(project)
    if manifest != read_manifest(ROOT / 'recovered'):
        raise ValueError('Camera project manifest changed; create a fresh copy from recovered')
    layers = []
    protected = [(row['source'], row['source_sha256']) for row in manifest['chunks']]
    for settings in pascal_sets(manifest):
        if settings.get('module') != 'camera':
            protected.extend((s['path'], s['sha256']) for s in settings['sources'])
            continue
        errors = []
        try:
            check_interface(project, settings)
        except (LinkFailure, ValueError) as error:
            errors.append(str(error))
        sources = [{'path': s['path'],
                    'changed': digest(inside(project, s['path']).read_bytes()) != s['sha256']}
                   for s in settings['sources']]
        layers.append({'unit': settings['camera_unit'], 'sources': sources,
                       'abi_valid': not errors, 'errors': errors,
                       'accepted_functions': [r['name'] for r in settings['functions']]})
    outside = [name for name, expected in protected
               if digest(inside(project, name).read_bytes()) != expected]
    return {'project': str(project), 'layers': layers,
            'changed_sources': [s['path'] for layer in layers for s in layer['sources'] if s['changed']],
            'outside_camera_changes': outside,
            'ready_for_compile': not outside and all(layer['abi_valid'] for layer in layers),
            'claim': 'Source preflight only; successful compilation and strict placement are still required.'}


def initialize(project, example=None):
    source = ROOT / 'recovered'
    if project == source.resolve() or source.resolve() in project.parents:
        raise ValueError('Camera destination must be outside recovered')
    if project.exists() and (not project.is_dir() or any(project.iterdir())):
        raise ValueError('Camera destination is not empty; existing edits are preserved')
    # Validate the example before creating anything. Never transform arbitrary
    # user text or silently reapply a recipe to an existing edited project.
    edited = None
    if example == 'cubic':
        original = (source / MOTION_SOURCE).read_bytes()
        if original.count(COSINE.encode()) != 2:
            raise ValueError('Cubic example source changed; review the recipe against recovered')
        edited = original.replace(COSINE.encode(), CUBIC.encode())
    elif example is not None:
        raise ValueError('Unknown camera example: ' + example)
    shutil.copytree(source, project, dirs_exist_ok=True,
                    ignore=shutil.ignore_patterns('build', '__pycache__', 'batch.lock'))
    if edited is not None:
        (project / MOTION_SOURCE).write_bytes(edited)
    report = inspect_project(project)
    return {'status': 'camera_project_created', 'example': example, **report}


def build(project, workers=4):
    if not 1 <= workers <= 32:
        raise ValueError('workers must be between 1 and 32')
    source = (ROOT / 'recovered').resolve()
    if project == source or source in project.parents:
        raise ValueError('Create an isolated project with camera init before building edits')
    with job_lock(project):
        inspection = inspect_project(project)
        if not inspection['ready_for_compile']:
            raise ValueError('Camera source preflight failed: ' + json.dumps(inspection))
        bundled = project / 'tools/nasm.exe'
        report = build_project(project, nasm_path(bundled if bundled.exists() else None),
                               allow_changes=True, workers=workers)
        placement_path = project / 'build/camera-edit-report.json'
        placement = json.loads(placement_path.read_text(encoding='utf-8'))
        output = Path(report['output'])
        if placement['changed_bodies']:
            # Confirm that only declared entry thunks, placed code/constants and
            # loader fixups account for the complete edited executable.
            verify_image(output.read_bytes(), placement, (ROOT / 'game/cossacks.exe').read_bytes())
        elif not report['whole_file_byte_exact']:
            raise ValueError('Unchanged camera did not produce the exact baseline')
        summary = {'status': placement['status'], 'output': str(output),
                   'sha256': report['sha256'], 'whole_file_byte_exact': report['whole_file_byte_exact'],
                   'changed_sources': inspection['changed_sources'],
                   'changed_bodies': [{'name': p['name'], 'old_size': p['old_size'],
                                       'new_size': p['new_size']} for p in placement.get('placements', [])],
                   'unchanged_bodies': placement['unchanged_bodies'],
                   'build_report': str(project / 'build/report.json'),
                   'placement_report': str(placement_path), 'runtime_tested': False}
        write_json(project / 'build/camera-workflow-report.json', summary)
        return summary


def main(args=None):
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest='command', required=True)
    init = commands.add_parser('init', help='Copy recovered sources, preserving existing edits')
    init.add_argument('--example', choices=['cubic'])
    inspect = commands.add_parser('inspect', help='List camera sources, accepted functions and ABI preflight')
    compile_command = commands.add_parser('build', help='Build and verify an intentional camera edit')
    compile_command.add_argument('--workers', type=int, default=4)
    for command in (init, inspect, compile_command):
        command.add_argument('--project', type=Path, required=True)
    options = parser.parse_args(args)
    project = options.project.resolve()
    if options.command == 'init':
        result = initialize(project, options.example)
    elif options.command == 'inspect':
        result = inspect_project(project)
    else:
        result = build(project, options.workers)
    print(json.dumps(result, ensure_ascii=False, indent=2), flush=True)
    return 0
