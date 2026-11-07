"""Fresh production Pascal/MAP/full CFG/SEH/relocation proof for scene_profiles62."""
import sys, json, copy, shutil, tempfile, importlib.util
from pathlib import Path
if sys.flags.optimize: raise RuntimeError('SceneProfiles62 requires enabled assertions')
EXP = Path(__file__).resolve().parent; D = EXP.parents[1]; ROOT = D.parent
sp = importlib.util.spec_from_file_location('_scene_profiles62_base58', D/'experiments/script-api-58/build.py')
base = importlib.util.module_from_spec(sp); sp.loader.exec_module(base)
sys.path.insert(0, str(EXP))
sys.path.append(str(D/'experiments/regex-62'))
import bitset_finally
sys.path.append(str(D/'experiments/render-settings-62'))
import native_bounds
from address_link import image_bytes, sha, decode, relocation_types
from graph_link import code_symbols
from rtl_catalog import canonical
UNIT = 'pascal-scene-profiles'; MODULE = 'scene-profiles-62'
read = lambda name: json.loads((EXP/name).read_bytes())
API = read('api.json'); TARGETS = read('targets.json')
RTL = {'ProfileNative.ReadText': 9005996, 'ProfileNative.ReadSingle': 9005852, 'ProfileNative.ReadInteger': 9005708, 'ProfileNative.ReadBoolean': 9004980, 'ProfileNative.GetStateMachineFileName': 7780300, 'ProfileNative.SetStateMachineFileName': 7780340, 'ProfileNative.TNativeProfileDocument.Create': 9012928, 'ProfileNative.TNativeProfileDocument.LoadStream': 9015676, 'ProfileNative.TNativeProfileDocument.Count': 9015452, 'ProfileNative.TNativeProfileDocument.Item': 9015460, 'ProfileNative.TNativeProfileDocument': 8998504, 'System.TObject.Free': 4212084, 'System.@LStrAsg': 4215892, 'System.@LStrClr': 4215808, 'System.@LStrArrayClr': 4215844, 'System.@HandleFinally': 4214044, 'ProfileNative.FindChild': 9001464, 'ProfileNative.LoadRiverColours': 7446456, 'WaterNameNative.ReadText': 9005996, 'WaterNameNative.ReadNamedFlags': 9011204}


def settings(m):
    cfg = copy.deepcopy(m['pascal'])
    for key in ['compiler', 'library_directory']:
        cfg[key] = str((D/'recovered'/cfg[key]).resolve())
    for key in ['libraries', 'compiler_support']:
        for row in cfg.get(key, []): row['path'] = str((D/'recovered'/row['path']).resolve())
    cfg.update(compiler_profile=base.carrier_compile.PROFILE, source_directory=UNIT,
               entry_point='SceneProfilesProbe.dpr', output_image='SceneProfilesProbe.dll')
    return cfg


def bound(pe, at, upper, spec, finally_handler):
    assert spec['bounds'] == 'ordinary'
    return bitset_finally.bounded(pe, at, upper, finally_handler)


def check_state_names(pe,table):
    from address_link import ansi_literal
    result=[]
    for i,row in enumerate(read('water-state-names.json')):
        cell=table+4*i;assert relocation_types(pe).get(cell)==3
        pointer=int.from_bytes(image_bytes(pe,cell,4),'little');literal=ansi_literal(pe,pointer)
        assert literal is not None, 'Missing complete static ANSI flag name'
        assert literal[8:-1].decode('ascii')==row['text'] and literal[-1:]==b'\0'
        assert int.from_bytes(literal[:4],'little')==0xffffffff
        result.append(dict(index=i,key=row['text'],pointer_cell=cell,literal=pointer,size=len(literal),sha256=sha(literal)))
    return result


def run():
    n, index, m, pins = base.p.inputs(); cfg = settings(m)
    out = Path(tempfile.mkdtemp(prefix='c3-scene_profiles62-'))
    shutil.copytree(D/'recovered'/UNIT, out/UNIT, ignore=shutil.ignore_patterns('build', '__pycache__'))
    c = base.carrier_compile.compile_carrier(out, cfg)
    text = (out/UNIT/'build/SceneProfilesProbe.map').read_text()
    entries = base.b.b.b.map_entries(text, c); names = {}
    for row in entries: names.setdefault(row['symbol'], row['address'])
    symbols = {}
    for unit in ['UIProfiles','MapGenerationProfiles','SceneProfiles','WaterUniformNames']:symbols.update(code_symbols(text,c,unit,allow_methods=True))
    catalog = json.loads((D/'reference/library_matches.json').read_bytes())
    cn = {canonical(k): v for k, v in names.items()}
    bindings = {cn[canonical(row['symbol'])]: int(row['address'], 16)
                for row in catalog['matches'] + catalog['identities'] if canonical(row['symbol']) in cn}
    bindings.update({names[k]: v for k, v in {**TARGETS, **RTL}.items() if k in names})
    cv,=base.meta.vmts(c,'TNativeProfileDocument');nv,=base.meta.vmts(n,'TOSWParserEx')
    assert int.from_bytes(image_bytes(c,cv-40,4),'little')==int.from_bytes(image_bytes(n,nv-40,4),'little')==16
    bindings[cv-76]=nv-76;constants=[];default_evidence=[]
    table=names['WaterUniformNames.WaterStateNames'];state_evidence=check_state_names(c,table)
    bindings[table]=0x8fabb0
    constants.append(dict(symbol='WaterStateNames',compiled_va=table,native_va=0x8fabb0,size=120,hex=image_bytes(c,table,120).hex(),pointer_cell=table,payload=table,payload_size=120))
    default_evidence=state_evidence
    native_starts = sorted({q['ea'] for q in index['snapshot']['functions']} | set(TARGETS.values()))
    rows = []
    for spec in API:
        label, va = spec['symbol'], spec['va']; at = names[label]
        upper = native_bounds.upper(n,va,index,0x404d1c) if spec['native_has_finally'] else next(q['end']for q in index['snapshot']['functions']if q['ea']==va)
        raw, ng = bound(n, va, upper, spec, 0x404d1c)
        code, graph = bound(c, at, symbols[at]['upper_bound'], spec, names['System.@HandleFinally'])
        spans = []
        patches = base.p.prove_body(code, at, c, raw, va, n, bindings, finally_handlers=[0x404d1c])
        for patch in patches:
            owner=next((q for q in constants if patch['compiled_target']==q['compiled_va']),None)
            if owner and not patch['relative']:patch['dependency']=dict(va=owner['compiled_va'],size=owner['size'],sha256=sha(bytes.fromhex(owner['hex'])))
        chunks = index['ranges'][str(va)]['chunks']
        indexed = sum(max(0, min(va+len(raw), q['end'])-max(va, q['start'])) for q in chunks)
        rows.append(dict(symbol=label, va=va, compiled_va=at, size=len(code), indexed_bytes=indexed,
                         outside_index_bytes=len(raw)-indexed, code=code.hex(), native=raw.hex(),
                         graph=graph, native_graph=ng, patches=patches, status='MATCH', bounds=spec['bounds']))
    classes=[]
    for row in read('layouts.json'):
        cv,=base.meta.vmts(c,row['class_name']);size=int.from_bytes(image_bytes(c,cv-40,4),'little');assert size==row['extent']
        classes.append(dict(row,compiled_vmt=cv,source_view_extent=size,source_VMT_installed=False,native_owning_lifetime_verified=False))
    boundary = [dict(symbol=k, native_va=v, prefix_sha256=sha(image_bytes(n, v, 16)),
                     body_installed=False, source_credit=0) for k, v in sorted({**TARGETS, **RTL}.items())
                if k in names and v not in {q['va'] for q in rows}]
    print('scene_profiles62', len(rows), 'indexed', sum(q['indexed_bytes'] for q in rows), 'full', sum(q['size'] for q in rows), flush=True)
    return dict(functions=rows, constants=constants, classes=classes, native_boundaries=boundary, read_only_native_state_table=default_evidence,
                pins={k:v for k,v in pins.items() if k != 'manifest_sha256'}), c, n, index, names, bindings, out, cfg


if __name__ == '__main__':
    r, *_ = run()
    (ROOT/'.local/scene_profiles62-draft.json').write_text(json.dumps(r, indent=2, default=vars)+'\n')
