"""Fresh production Pascal/MAP/full CFG/SEH/relocation proof for environment62."""
import sys, json, copy, shutil, tempfile, importlib.util
from pathlib import Path
if sys.flags.optimize: raise RuntimeError('Environment62 requires enabled assertions')
EXP = Path(__file__).resolve().parent; D = EXP.parents[1]; ROOT = D.parent
sp = importlib.util.spec_from_file_location('_environment62_base58', D/'experiments/script-api-58/build.py')
base = importlib.util.module_from_spec(sp); sp.loader.exec_module(base)
sys.path.insert(0, str(EXP))
sys.path.append(str(D/'experiments/regex-62'))
import bitset_finally
from address_link import image_bytes, sha, decode, relocation_types
from graph_link import code_symbols
from rtl_catalog import canonical
UNIT = 'pascal-environment-colours'; MODULE = 'environment-colours-62'
read = lambda name: json.loads((EXP/name).read_bytes())
API = read('api.json'); TARGETS = read('targets.json')
RTL = {'System.@LStrClr': 4215808, 'System.@LStrAsg': 4215892, 'System.@LStrArrayClr': 4215844, 'System.@HandleFinally': 4214044, 'System.TObject.Create': 4212036, 'System.TObject.Free': 4212084, 'SysUtils.StrToInt': 4245880, 'Classes.TStrings.SetCommaText': 4354244, 'EnvironmentNative.NativeReadText': 9005996, 'EnvironmentNative.NativeReadWord': 9006592, 'EnvironmentNative.NativeReadByte': 9005708, 'EnvironmentNative.NativeReadSingle': 9005852, 'EnvironmentNative.NativeResourceExists': 4994584, 'EnvironmentNative.NativeOpenResource': 4993788, 'EnvironmentNative.NativeTextToFloat': 9020884}


def settings(m):
    cfg = copy.deepcopy(m['pascal'])
    for key in ['compiler', 'library_directory']:
        cfg[key] = str((D/'recovered'/cfg[key]).resolve())
    for key in ['libraries', 'compiler_support']:
        for row in cfg.get(key, []): row['path'] = str((D/'recovered'/row['path']).resolve())
    cfg.update(compiler_profile=base.carrier_compile.PROFILE, source_directory=UNIT,
               entry_point='EnvironmentProbe.dpr', output_image='EnvironmentProbe.dll')
    return cfg


def bound(pe, at, upper, spec, finally_handler):
    assert spec['bounds'] == 'ordinary'
    return bitset_finally.bounded(pe, at, upper, finally_handler)


def run():
    n, index, m, pins = base.p.inputs(); cfg = settings(m)
    out = Path(tempfile.mkdtemp(prefix='c3-environment62-'))
    shutil.copytree(D/'recovered'/UNIT, out/UNIT, ignore=shutil.ignore_patterns('build', '__pycache__'))
    c = base.carrier_compile.compile_carrier(out, cfg)
    text = (out/UNIT/'build/EnvironmentProbe.map').read_text()
    entries = base.b.b.b.map_entries(text, c); names = {}
    for row in entries: names.setdefault(row['symbol'], row['address'])
    symbols = code_symbols(text, c, 'EnvironmentColours', allow_methods=True)
    catalog = json.loads((D/'reference/library_matches.json').read_bytes())
    cn = {canonical(k): v for k, v in names.items()}
    bindings = {cn[canonical(row['symbol'])]: int(row['address'], 16)
                for row in catalog['matches'] + catalog['identities'] if canonical(row['symbol']) in cn}
    bindings.update({names[k]: v for k, v in {**TARGETS, **RTL}.items() if k in names})
    cv, = base.meta.vmts(c, 'TStringList'); nv, = base.meta.vmts(n, 'TStringList')
    bindings[cv-76] = nv-76
    constants = []
    native_starts = sorted({q['ea'] for q in index['snapshot']['functions']} | set(TARGETS.values()))
    rows = []
    for spec in API:
        label, va = spec['symbol'], spec['va']; at = names[label]
        upper = min(q for q in native_starts if q > va)
        raw, ng = bound(n, va, upper, spec, 0x404d1c)
        code, graph = bound(c, at, symbols[at]['upper_bound'], spec, names['System.@HandleFinally'])
        spans = []
        patches = base.p.prove_body(code, at, c, raw, va, n, bindings, finally_handlers=[0x404d1c])
        chunks = index['ranges'][str(va)]['chunks']
        indexed = sum(max(0, min(va+len(raw), q['end'])-max(va, q['start'])) for q in chunks)
        rows.append(dict(symbol=label, va=va, compiled_va=at, size=len(code), indexed_bytes=indexed,
                         outside_index_bytes=len(raw)-indexed, code=code.hex(), native=raw.hex(),
                         graph=graph, native_graph=ng, patches=patches, status='MATCH', bounds=spec['bounds']))
    classes = []
    for label, native_vmt, size in [('TEnvironmentColourItemView', 0x584530, 92), ('TEnvironmentColourTableView', 0x584678, 104)]:
        cv, = base.meta.vmts(c, label)
        assert int.from_bytes(image_bytes(c, cv-40, 4), 'little') == int.from_bytes(image_bytes(n, native_vmt-40, 4), 'little') == size
        classes.append(dict(name=label, compiled_vmt=cv, native_vmt=native_vmt, instance_size=size,
                            source_VMT_installed=False, native_owning_lifetime_verified=False))
    boundary = [dict(symbol=k, native_va=v, prefix_sha256=sha(image_bytes(n, v, 16)),
                     body_installed=False, source_credit=0) for k, v in sorted({**TARGETS, **RTL}.items())
                if k in names and v not in {q['va'] for q in rows}]
    print('environment62', len(rows), 'indexed', sum(q['indexed_bytes'] for q in rows), 'full', sum(q['size'] for q in rows), flush=True)
    return dict(functions=rows, constants=constants, classes=classes, native_boundaries=boundary,
                pins={k:v for k,v in pins.items() if k != 'manifest_sha256'}), c, n, index, names, bindings, out, cfg


if __name__ == '__main__':
    r, *_ = run()
    (ROOT/'.local/environment62-draft.json').write_text(json.dumps(r, indent=2, default=vars)+'\n')
