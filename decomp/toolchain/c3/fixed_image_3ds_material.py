"""Versioned mixed builder for strictly proved D7 case + record-copy bodies.

Every older compiler/checker stays immutable. The only added apply dispatch is
the separately versioned material typed-except profile; compatibility audits all old paths.
"""
import hashlib
from fixed_image_3ds_payload import *
import fixed_image_3ds_payload as previous
if sys.flags.optimize:raise RuntimeError('3DS50 requires enabled assertions')
PRIOR_SHA256='7ef3674818af4ced073fbe45516491e7e919983fe20ec188cb0eb2ad116f53dc'
def legacy_pin():
 if hashlib.sha256(Path(previous.__file__).read_bytes()).hexdigest()!=PRIOR_SHA256:
  raise ValueError('3DS payload builder requires its pinned prior backend')
 previous.legacy_pin()
legacy_pin()


def apply_pascal(project, manifest, rebuilt, allow_changes):
    # Only edited camera sources need the camera placement backend. Untouched
    # camera layers keep their normal pinned replay proofs when another module
    # is edited; reinterpreting them as camera edits can reject valid SEH bodies.
    camera_layers = [s for s in pascal_sets(manifest) if s.get('module')=='camera']
    camera_changed = allow_changes and any(
        digest(inside(project, source['path']).read_bytes()) != source['sha256']
        for settings in camera_layers for source in settings['sources'])
    if camera_changed:
        ordinary={**manifest,'pascal_layers':[s for s in manifest.get('pascal_layers',[])if s.get('module')!='camera']}
        coverage=apply_pascal(project,ordinary,rebuilt,allow_changes)
        from camera_edit import apply_camera
        return apply_camera(project,manifest,rebuilt,coverage)
    settings_list = pascal_sets(manifest)
    if not settings_list:
        return dict(manifest['coverage'])
    total, instructions, opaque_bytes, opaque_instructions, bodies = 0, 0, 0, 0, 0
    stock_bytes, stock_bodies = 0, 0
    owned = []
    layout = pefile.PE(data=bytes(rebuilt), fast_load=True)
    for settings in settings_list:
        layer_allow_changes = allow_changes and settings.get('module') != 'camera'
        for source in settings['sources']:
            if not layer_allow_changes and digest(inside(project, source['path']).read_bytes()) != source['sha256']:
                raise ValueError('Pascal source changed: pass --allow-changes')
        compiled = compile_pascal(project, settings)
        mapped = None
        if any('map_symbol' in r for r in settings['functions']):
            from library_batch import map_entries, unique_names
            from rtl_catalog import canonical
            directory = inside(project, settings.get('source_directory', 'pascal'))
            map_path = directory / 'build' / (Path(settings.get('entry_point', 'Cossacks.dpr')).stem + '.map')
            mapped = unique_names(map_entries(map_path.read_text(encoding='utf-8'), compiled))
        for row in settings['functions']:
            offset, end = row['file_offset'], row['file_offset'] + row['size']
            if offset < 0 or end > len(rebuilt) or end <= offset:
                raise ValueError('Invalid Pascal output range')
            if any(offset < b and end > a for a, b in owned):
                raise ValueError('Pascal layers have overlapping output ranges')
            # The file offset must represent this VA in the pinned PE layout,
            # not an arbitrary header/data overwrite selected by a manifest.
            expected = layout.get_offset_from_rva(row['va'] - manifest['image_base'])
            if expected != offset:
                raise ValueError('Pascal VA/file offset mismatch')
            owned.append((offset, end))
            if 'map_symbol' in row:
                target = mapped.get(canonical(row['map_symbol']))
                if target is None:
                    raise ValueError('Linked library symbol no longer unique: ' + row['name'])
            else:
                try:
                    target = exported_body(compiled, row['name'])
                except ValueError:
                    if 'link_proof' not in row:
                        raise
                    target = row['link_proof']['compiled_va']
            code = compiled.get_data(target - compiled.OPTIONAL_HEADER.ImageBase, row['size'])
            if 'link_proof' in row:
                if row['link_proof'].get('cfg_profile') == 'd7-3ds-material-typed-except-finally-v1':
                    from d7_material_typed_link import replay as replay_material
                    code = replay_material(code, target, compiled, row['va'], row['link_proof'], layer_allow_changes)
                elif row['link_proof'].get('cfg_profile') == 'd7-guarded-dense-case-copy-v1':
                    from d7_case_copy_link import replay as replay_copy_case
                    code = replay_copy_case(code, target, compiled, row['va'], row['link_proof'], layer_allow_changes)
                elif row['link_proof'].get('cfg_profile') in ('d7-single-empty-except-save-tail-v1','d7-player-managed-constructor-finally-bounds-v1'):
                    from importlib import import_module
                    import types
                    package='_c3_save_replay_38'
                    if package not in sys.modules:
                        namespace=types.ModuleType(package)
                        namespace.__path__=[str(ROOT/'experiments/save-replay-38')]
                        sys.modules[package]=namespace
                    which='empty_except' if row['link_proof']['cfg_profile']=='d7-single-empty-except-save-tail-v1' else 'managed_constructor_bounds'
                    checker=import_module(package+'.'+which)
                    native_layout=pefile.PE(data=bytes(rebuilt),fast_load=True)
                    native_layout.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_BASERELOC']])
                    code=checker.replay(code,target,compiled,row['va'],row['link_proof'],native_layout,layer_allow_changes)
                elif row['link_proof'].get('cfg_profile') == 'd7-guarded-dense-case-finally-v1':
                    from importlib import import_module
                    import types
                    package='_c3_save_replay_19'
                    if package not in sys.modules:
                        namespace=types.ModuleType(package)
                        namespace.__path__=[str(ROOT/'experiments/save-replay-19')]
                        sys.modules[package]=namespace
                    checker=import_module(package+'.case_finally')
                    code=checker.replay(code,target,compiled,row['va'],row['link_proof'],layer_allow_changes)
                elif row['link_proof'].get('cfg_profile') == 'd7-guarded-dense-case-v1':
                    from d7_case_link import replay as replay_case
                    code = replay_case(code, target, compiled, row['va'], row['link_proof'], layer_allow_changes)
                elif 'cfg_profile' in row['link_proof']:
                    from nested_save_link import replay as replay_nested
                    native_layout=pefile.PE(data=bytes(rebuilt),fast_load=True)
                    native_layout.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_BASERELOC']])
                    code = replay_nested(code, target, compiled, row['va'], row['link_proof'], native_layout, layer_allow_changes)
                else:
                    from address_link import replay_link
                    code = replay_link(code, target, compiled, row['va'], row['link_proof'], layer_allow_changes)
            elif not reference_free(code, target, compiled):
                raise ValueError('Pascal edit introduces unproven external references: ' + row['name'])
            if not layer_allow_changes and digest(code) != row['baseline_sha256']:
                raise ValueError('Pascal function differs from verified baseline: ' + row['name'])
            # A fixed-slot edit cannot grow/shrink a function; CFG and reference
            # validation reject overflow or an unproven new dependency.
            rebuilt[offset:end] = code
            total += row['size']
            instructions += row['instructions']
            bodies += 1
            if settings.get('origin') == 'stock_dcu':
                stock_bytes += row['size']
                stock_bodies += 1
            for chunk in manifest['chunks']:
                for fallback in chunk['fallbacks']:
                    if row['va'] <= fallback['va'] < row['va'] + row['size']:
                        opaque_bytes += fallback['size']
                        opaque_instructions += 1
    result = dict(manifest['coverage'])
    result['pascal_recompiled_bodies'] = bodies - stock_bodies
    result['pascal_recompiled_bytes'] = total - stock_bytes
    result['stock_dcu_linked_bodies'] = stock_bodies
    result['stock_dcu_linked_bytes'] = stock_bytes
    result['nasm_reassembled_bytes'] -= total - opaque_bytes
    result['nasm_reassembled_instructions'] -= instructions - opaque_instructions
    result['opaque_indexed_instruction_bytes'] -= opaque_bytes
    return result

def build_project(project, nasm, output=None, allow_changes=False, workers=4):
    manifest = json.loads((project / 'project.json').read_text(encoding='utf-8'))
    if manifest['schema'] != SCHEMA or manifest['kind'] != 'fixed-address-mixed-source':
        raise ValueError('Unsupported mixed project schema')
    template = inside(project, 'opaque.bin').read_bytes()
    if digest(template) != manifest['opaque_sha256'] or len(template) != manifest['original_size']:
        raise ValueError('Opaque material was changed or truncated')
    # Validate every source and output range before launching any assembler.
    ranges = []
    for row in manifest['chunks']:
        source = inside(project, row['source'])
        if not allow_changes and digest(source.read_bytes()) != row['source_sha256']:
            raise ValueError('Assembly source changed: pass --allow-changes to build intentional edits')
        start, end = row['file_offset'], row['file_offset'] + row['size']
        if start < 0 or end > len(template) or end <= start:
            raise ValueError('Invalid assembly output range')
        ranges.append((start, end))
    ordered = sorted(ranges)
    if any(left[1] > right[0] for left, right in zip(ordered, ordered[1:])):
        raise ValueError('Assembly output ranges overlap')
    (project / 'build').mkdir(exist_ok=True)
    def run(row):
        source = inside(project, row['source'])
        target = project / 'build' / (source.stem + '.bin')
        code, error = assemble(nasm, source, target)
        if code:
            raise RuntimeError(error)
        data = target.read_bytes()
        if len(data) != row['size']:
            raise ValueError('Modified assembly changed fixed-address chunk size')
        if not allow_changes and digest(data) != row['baseline_sha256']:
            raise ValueError('Assembler output differs from verified baseline')
        return row, data
    rebuilt = bytearray(template)
    with ThreadPoolExecutor(max_workers=workers) as pool:
        for row, data in pool.map(run, manifest['chunks']):
            rebuilt[row['file_offset']:row['file_offset'] + row['size']] = data
    final_coverage = apply_pascal(project, manifest, rebuilt, allow_changes)
    exact = digest(rebuilt) == manifest['original_sha256']
    if not allow_changes and not exact:
        raise ValueError('Whole-file byte identity failed; no EXE written')
    # Parse, but do not rewrite, headers. No loader/import/SEH/address layout changes.
    pe = pefile.PE(data=bytes(rebuilt), fast_load=True)
    if pe.OPTIONAL_HEADER.ImageBase != manifest['image_base']:
        raise ValueError('Image base changed')
    output = (output or project / 'build/cossacks.exe').resolve()
    protected = [(ROOT / 'game/cossacks.exe').resolve(),
                 Path(manifest.get('reference_path', ROOT / 'game/cossacks.exe')).resolve()]
    if output in protected:
        raise ValueError('Refusing to overwrite reference EXE')
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_bytes(rebuilt)
    report = {'schema': SCHEMA, 'output': str(output), 'sha256': digest(rebuilt), 'size': len(rebuilt),
              'whole_file_byte_exact': exact, 'source_edits_allowed': allow_changes,
              'assembly_chunks_built': len(manifest['chunks']), 'coverage': final_coverage,
              'runtime_tested': False, 'claim': manifest['claim'],
              'tool': {'version': subprocess.check_output([str(nasm), '-v'], text=True).strip(),
                       'sha256': digest(nasm.read_bytes())}}
    write_json(project / 'build/report.json', report)
    print(json.dumps(report, ensure_ascii=False, indent=2), flush=True)
    return report

def main(args=None):
 legacy_pin()
 values=list(sys.argv[1:]if args is None else args)
 if not values or values[0]!='build':return legacy.main(values)
 parser=argparse.ArgumentParser(description=__doc__)
 parser.add_argument('command',choices=['build']);parser.add_argument('--project',type=Path,default=DEFAULT_PROJECT)
 parser.add_argument('--output',type=Path);parser.add_argument('--allow-changes',action='store_true')
 parser.add_argument('--nasm',type=Path);parser.add_argument('--workers',type=int,default=4)
 options=parser.parse_args(values)
 if not 1<=options.workers<=32:parser.error('--workers must be between 1 and 32')
 project=options.project.resolve();bundled=project/'tools/nasm.exe';nasm=nasm_path(options.nasm or(bundled if bundled.exists()else None))
 build_project(project,nasm,options.output,options.allow_changes,options.workers)

if __name__=='__main__':main()
