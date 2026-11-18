"""Authenticated derived inputs for the six installed VCL142 retry bodies."""
from contextlib import contextmanager
from hashlib import sha256
import json
from pathlib import Path
import struct
import sys
from time import perf_counter

import pefile
import run as shared

sys.path.insert(0, str(shared.HERE.parent/'validation-cache-54'))
from store import Store


@contextmanager
def timer(timings, label):
    start = perf_counter()
    try:
        yield
    finally:
        timings[label] = perf_counter() - start


def verified_bytes(path, expected):
    data = path.read_bytes()
    shared.require(sha256(data).hexdigest() == expected, 'Saved input changed: '+str(path))
    return data


class RetryPE(pefile.PE):
    """Keep the normal raw relocation directory available for direct consumers."""
    def __getattr__(self, name):
        if name == 'DIRECTORY_ENTRY_BASERELOC':
            self.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_BASERELOC']])
            if name in vars(self):
                return vars(self)[name]
        raise AttributeError(name)


def prepared_images(store, key, native_bytes, dll_bytes):
    from address_link import load_pe, relocation_types
    record = struct.Struct('<IB')
    def derive():
        files = {}
        for name, data in [('native', native_bytes), ('dll', dll_bytes)]:
            types = relocation_types(load_pe(data))
            files[name] = b''.join(record.pack(va, typ) for va, typ in sorted(types.items()))
        return {}, files
    _, files, hit = store.get('retry-relocations', key, derive)
    def restore(data, packed):
        pe = RetryPE(data=data, fast_load=True)
        pe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_'+d]
                                               for d in ('IMPORT', 'EXPORT')])
        pe._c3_relocation_types = dict(record.iter_unpack(packed))
        pe._c3_relocation_addresses = sorted(pe._c3_relocation_types)
        return pe
    return restore(native_bytes, files['native']), restore(dll_bytes, files['dll']), hit


def prepare(directory, receipt, receipt_hash, spec, oracles, timings):
    from evidence import forms, v
    from store import __file__ as store_file
    pins = receipt['pins']
    root = shared.D
    folder = directory/v.UNIT
    image = folder/'build'/(v.ENTRY+'.dll')
    map_path = image.with_suffix('.map')
    with timer(timings, 'read_verified_inputs'):
        native_data = verified_bytes(root/'game/cossacks.exe', pins['binary_sha256'])
        index = json.loads(verified_bytes(root/'reference/native_ranges.json', pins['index_sha256']))
        dll = verified_bytes(image, receipt['artifacts'][image.relative_to(directory).as_posix()])
        map_data = verified_bytes(map_path, receipt['artifacts'][map_path.relative_to(directory).as_posix()])
        pilot = v.s.base.p
        paths = dict(checker_sha256='toolchain/c3/address_link.py', bounds_checker_sha256='toolchain/c3/graph_link.py',
                     recovery_gate_sha256='toolchain/c3/recovery_gate.py', abi_helper_sha256='toolchain/c3/delphi_abi.py',
                     seh_checker_sha256='toolchain/c3/recovery_seh.py', seh_shape_sha256='toolchain/c3/seh_supplement.py',
                     runtime_catalog_sha256='reference/library_matches.json')
        expected = {name:shared.digest(root/path) for name,path in paths.items()}
        shared.require(dict(expected, ghidra_rpc_revision=pilot.UPSTREAM, binary_sha256=pilot.TARGET,
                            index_sha256=pins['index_sha256']) == pins, 'Native or verifier pins changed')
    store = Store(directory/'retry-input-cache')
    key = dict(receipt=receipt_hash, parser=shared.digest(Path(__file__)), store=shared.digest(Path(store_file)),
               pefile=shared.digest(Path(pefile.__file__)), runtime=sys.version)
    with timer(timings, 'images_and_relocations'):
        native, built, reloc_hit = prepared_images(store, key, native_data, dll)
    def project_view():
        path = root/'recovered/project.json'
        manifest = json.loads(verified_bytes(path, receipt['inputs'][path.relative_to(shared.ROOT).as_posix()]))
        seed, = [layer for layer in manifest['pascal_layers'] if layer.get('module') == spec['carrier']]
        # Ownership examines every intersecting installed row, including other modules and aliases.
        spans = [(r['va'], r['va']+r['size']) for o in oracles.values() for r in o['functions']]
        def relevant(layer):
            return dict(module=layer.get('module'), functions=[
                f for f in layer.get('functions', []) if any(f['va'] < hi and lo < f['va']+f['size'] for lo,hi in spans)])
        view = dict(image_base=manifest['image_base'], pascal=relevant(manifest['pascal']),
                    pascal_layers=[relevant(layer) for layer in manifest['pascal_layers']])
        settings = v.settings(manifest)
        fields = (*receipt['compilation_context']['settings'], 'compiler_sha256', 'libraries', 'compiler_support')
        return dict(manifest=view, settings={field:settings[field] for field in fields},
                    sources={s['path']:s['sha256'] for s in seed['sources']}), {}
    with timer(timings, 'installed_project_view'):
        project, _, project_hit = store.get('retry-project', key, project_view)
    def map_view():
        # Match Path.read_text universal newline and the producer's pinned encoding.
        import io
        text = io.TextIOWrapper(io.BytesIO(map_data), encoding=receipt['compilation_context']['map_encoding']).read()
        entries = v.s.base.b.b.b.map_entries(text, built)
        bounds = {u:list(v.code_symbols(text, built, u, allow_methods=True).items()) for u in oracles}
        return {}, {'map.json':json.dumps([entries,bounds], separators=(',',':')).encode()}
    with timer(timings, 'map_entries_and_bounds'):
        _, artifact, map_hit = store.get('retry-map', key, map_view)
        entries, bounds = json.loads(artifact['map.json'])
    with timer(timings, 'ownership_and_boundaries'):
        ctx = shared.Context(built,native,index,project['manifest'],folder,entries,
                             {u:dict(rows) for u,rows in bounds.items()},
                             shared.read(forms.FROZEN)['native_boundaries'],shared.read(shared.ROOT/'recovery/accepted.json'))
    return ctx, project['settings'], project['sources'], dict(relocations=reloc_hit, project=project_hit, map=map_hit)
