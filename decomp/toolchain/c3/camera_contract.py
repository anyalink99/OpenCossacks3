"""Compile the real camera types and inventory their installed/native boundaries.

Run from the repository root with the recovery Python. This is a developer
contract check, not a game runtime test or additional source coverage proof.
"""
import argparse
from collections import Counter
import copy
import json
from pathlib import Path
import re
import shutil
import subprocess
import tempfile

from camera_edit import check_interface
from fixed_image import ROOT, compile_pascal, digest, inside, pascal_sets, write_json
from address_link import load_pe

# Independently observed native offsets, not parsed from Pascal comments. The
# executable probe asks Delphi for actual field addresses and widths. The
# shortened Motion preset view deliberately ends at Flag74 (117 vs 120 bytes):
# it must never be allocated/copied/finalized as the owned Presets record.
SHARED_CAMERA = {
    'Transform': (0x44, 4), 'Direction': (0x48, 4), 'Up': (0x4C, 4),
    'FocalLength': (0xA0, 4), 'DepthOfView': (0xA4, 4), 'TargetObject': (0xB4, 4),
    'RelativeDestination': (0x14C, 12), 'TargetDestination': (0x158, 12),
    'Moving': (0x164, 1), 'Factor1C0': (0x1C0, 4), 'Step1C4': (0x1C4, 4),
    'Mode1C9': (0x1C9, 1), 'Mode1CA': (0x1CA, 1), 'Mode1CB': (0x1CB, 1),
    'PropertyA': (0x1E4, 4), 'PropertyB': (0x1E8, 4),
}
MOTION_FRAME = {
    'Presets': (0xE8, 4), 'Name': (0xEC, 21), 'Elapsed': (0x130, 4),
    'SmoothRelative': (0x300, 12), 'SmoothTarget': (0x30C, 12),
    'Bounded': (0x31C, 1), 'Elastic': (0x31F, 1), 'Bounds': (0x334, 4),
    'BoundInset': (0x344, 4),
}
PRESET_FIELDS = {
    'Name': (0, 21), 'Target': (0x18, 12), 'RelativePosition': (0x24, 12),
    'PropertyA': (0x6C, 4), 'PropertyB': (0x70, 4), 'Flag74': (0x74, 1),
}
LAYOUTS = {
    'CameraPresets.TLiveCamera': (0x35C+4, SHARED_CAMERA),
    'CameraMotion.TCamera': (0x3B4, {**SHARED_CAMERA, **MOTION_FRAME}),
    'CameraFrame.TCameraFrame': (0x3D4, {**SHARED_CAMERA, **MOTION_FRAME,
        'Timer2E8': (0x2E8, 8), 'SkipHeight': (0x31D, 1),
        'ProgressEnabled': (0x31E, 1), 'FollowTime': (0x228, 4)}),
    'CameraPresets.TCameraPreset': (0x78, PRESET_FIELDS),
    'CameraMotion.TCameraPreset': (0x75, PRESET_FIELDS),
    'CameraPresets.TPresetManager': (0x120, {
        'Items': (4, 4), 'Count': (8, 4), 'Capacity': (12, 4),
        'Fallback': (0x14, 0x78), 'Previous': (0x8C, 0x78),
        'Smoothing': (0x110, 1), 'SmoothingTime': (0x114, 4), 'Camera': (0x11C, 4)}),
    'CameraMotion.TPresetManager': (0x118, {'SmoothingTime': (0x114, 4)}),
    'CameraFrame.TMotionManager': (0x118, {'Context': (0x10C, 4),
        'Smoothing': (0x110, 1), 'SmoothingTime': (0x114, 4)}),
    'CameraFrame.TProgressTime': (16, {'DeltaTime': (0, 8), 'NewTime': (8, 8)}),
}


def probe_source():
    lines = ['program CameraLayout;', '{$APPTYPE CONSOLE}',
             'uses CameraPresets, CameraMotion, CameraFrame;', 'var']
    for n, typename in enumerate(LAYOUTS):
        lines.append('  V%d: %s;' % (n, typename))
    lines.append('begin')
    for n, (typename, (_, fields)) in enumerate(LAYOUTS.items()):
        lines.append("  Writeln('%s=',SizeOf(V%d));" % (typename, n))
        for field in fields:
            lines.append("  Writeln('%s.%s=',Integer(@V%d.%s)-Integer(@V%d),':',SizeOf(V%d.%s));" %
                         (typename, field, n, field, n, n, field))
    lines.append('end.')
    return '\n'.join(lines) + '\n'


def check_layout_output(output):
    observed = dict(line.split('=', 1) for line in output.splitlines() if line)
    expected = {}
    for typename, (size, fields) in LAYOUTS.items():
        expected[typename] = str(size)
        expected.update({typename+'.'+name: '%d:%d' % dimensions
                         for name, dimensions in fields.items()})
    if observed != expected:
        differences = {k: {'expected': expected.get(k), 'actual': observed.get(k)}
                       for k in expected.keys() | observed.keys() if expected.get(k) != observed.get(k)}
        raise ValueError('camera_native_layout_changed: ' + json.dumps(differences))
    return {'checks': len(expected), 'observed': observed}


def boundary_inventory(manifest, native):
    installed = {}
    for layer in pascal_sets(manifest):
        for row in layer['functions']:
            if row['va'] in installed:
                raise ValueError('Duplicate installed Pascal entry')
            installed[row['va']] = {'name': row['name'], 'unit': row.get('unit')}
    layers = []
    for layer in pascal_sets(manifest):
        if layer.get('module') != 'camera':
            continue
        bindings = []
        for binding in layer['camera_bindings']:
            va = binding['native_va']
            section = native.get_section_by_rva(va - native.OPTIONAL_HEADER.ImageBase)
            if section is None:
                raise ValueError('Camera binding outside native image: ' + binding['symbol'])
            owner = installed.get(va)
            # CODE also contains VMTs, e.g. UnitClass. Section membership alone
            # must not present every external binding as an unrecovered function.
            kind = 'installed_pascal' if owner else ('native_executable_section' if section.Characteristics & 0x20000000 else 'native_nonexecutable_section')
            callers = [row['name'] for row in layer['functions'] if any(
                patch['native_target'] == va and patch.get('evidence') == 'pinned_symbol_binding'
                for patch in row['link_proof']['patches'])]
            bindings.append({**binding, 'kind': kind, 'installed': owner,
                             'accepted_body_callers': callers})
        layers.append({'unit': layer['camera_unit'],
                       'installed_functions': [{k: row[k] for k in ('name', 'va', 'size')}
                                               for row in layer['functions']],
                       'binding_counts': dict(Counter(r['kind'] for r in bindings)),
                       'bindings': bindings})
    return layers


def verify(project, output):
    manifest = json.loads((project/'project.json').read_text(encoding='utf-8'))
    camera = [s for s in pascal_sets(manifest) if s.get('module') == 'camera']
    if {s['camera_unit'] for s in camera} != {'CameraPresets', 'CameraMotion', 'CameraFrame'}:
        raise ValueError('Camera module composition changed')
    sources = []
    for settings in camera:
        check_interface(project, settings)
        source = inside(project, settings['source_directory'])/(settings['camera_unit']+'.pas')
        sources.append((source, source.relative_to(project).as_posix()))
    data = (ROOT/'game/cossacks.exe').read_bytes()
    if digest(data) != manifest['original_sha256']:
        raise ValueError('Native reference changed')
    layers = boundary_inventory(manifest, load_pe(data))
    preset_source = next(p for p, _ in sources if p.stem == 'CameraPresets')
    interface = preset_source.read_text(encoding='utf-8').split('\nimplementation\n', 1)[0]
    api = []
    preset_layer = next(s for s in camera if s['camera_unit'] == 'CameraPresets')
    for declaration in re.findall(r'(?m)^(?:function|procedure)\s+[^\n]+;\s*stdcall;', interface):
        name = re.match(r'(?:function|procedure)\s+(\w+)', declaration).group(1)
        row = next((r for r in preset_layer['functions'] if r['name'] == name), None)
        if row is None:
            raise ValueError('Script API is not installed from Pascal: '+name)
        api.append({'name': name, 'declaration': declaration, 'native_va': row['va']})
    if len(api) != 18:
        raise ValueError('Camera script API scope changed')
    local = ROOT/'.local'
    local.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='camera-contract-', dir=local) as folder:
        temporary = Path(folder)
        for source, _ in sources:
            shutil.copyfile(source, temporary/source.name)
        (temporary/'CameraLayout.dpr').write_text(probe_source(), encoding='ascii')
        settings = copy.deepcopy(camera[0])
        for key in ('compiler', 'library_directory'):
            settings[key] = str(inside(project, settings[key]))
        for key in ('libraries', 'compiler_support'):
            for item in settings.get(key, []):
                item['path'] = str(inside(project, item['path']))
        # compile_pascal checks the pinned compiler, DCUs and support hashes.
        settings.update(source_directory='.', entry_point='CameraLayout.dpr', output_image='CameraLayout.exe')
        compile_pascal(temporary, settings)
        executable = temporary/'build/CameraLayout.exe'
        result = subprocess.run([str(executable)], capture_output=True, text=True, check=True, timeout=15)
        layout = check_layout_output(result.stdout)
        probe_hash = digest(executable.read_bytes())
        archive = output.parent/(output.stem+'-probe')
        archive.mkdir(parents=True, exist_ok=True)
        artifacts = {}
        for source in [temporary/'CameraLayout.dpr', executable,
                       temporary/'build/CameraLayout.map', temporary/'build/compiler.log']:
            target = archive/source.name
            shutil.copyfile(source, target)
            artifacts[target.name] = digest(target.read_bytes())
    report = {'schema': 1, 'status': 'passed', 'native_sha256': digest(data),
              'sources': [{'path': name, 'sha256': digest(path.read_bytes())} for path, name in sources],
              'layout': layout, 'probe_sha256': probe_hash, 'probe_artifacts': artifacts,
              'script_api': api, 'layers': layers,
              'ownership': {
                  'camera_views': 'Borrowed engine-owned storage; never allocate/free/copy whole view records.',
                  'preset_owner': 'CameraPresets.TCameraPreset only: manager-owned 120-byte allocation; delete invalidates borrowed pointers.',
                  'motion_preset': '117-byte borrowed prefix view; not interchangeable with the owning 120-byte record.',
                  'managed_fields': 'PropertyA/PropertyB are Delphi AnsiString, requiring compiler/RTL lifetime operations.',
                  'fallback': 'PresetByName/Index misses return embedded Fallback; not nil and not a named allocated item.',
                  'time': 'SmoothingTime milliseconds; DeltaTime and NewTime seconds.'},
              'runtime_tested': False,
              'claim': 'Real-source compiler layout and manifest dependency inventory; no game behavior or new recovery credit. Bindings are declared capabilities, not a runtime call trace.'}
    write_json(output, report)
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--project', type=Path, default=ROOT/'recovered')
    parser.add_argument('--output', type=Path, default=ROOT/'.local/camera-contract-verification.json')
    options = parser.parse_args()
    report = verify(options.project.resolve(), options.output.resolve())
    print(json.dumps({'status': report['status'], 'layout_checks': report['layout']['checks'],
                      'units': len(report['layers']), 'report': str(options.output)}, indent=2))


if __name__ == '__main__':
    main()
