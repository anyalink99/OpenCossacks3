"""Fresh production Pascal/MAP/full CFG/SEH/relocation proof for render62."""
import sys, json, copy, shutil, tempfile, importlib.util
from pathlib import Path
if sys.flags.optimize: raise RuntimeError('RenderSettings62 requires enabled assertions')
EXP = Path(__file__).resolve().parent; D = EXP.parents[1]; ROOT = D.parent
sp = importlib.util.spec_from_file_location('_render62_base58', D/'experiments/script-api-58/build.py')
base = importlib.util.module_from_spec(sp); sp.loader.exec_module(base)
sys.path.insert(0, str(EXP))
sys.path.append(str(D/'experiments/regex-62'))
import bitset_finally
import native_bounds
from address_link import image_bytes, sha, decode, relocation_types
from graph_link import code_symbols
from rtl_catalog import canonical
UNIT = 'pascal-render-settings'; MODULE = 'render-settings-62'
read = lambda name: json.loads((EXP/name).read_bytes())
API = read('api.json'); TARGETS = read('targets.json')
RTL = {'ShaderNative.ReadText': 9005996, 'ShaderNative.ReadResourceText': 9021284, 'ShaderNative.TNativeDefinitionDocument.Create': 9012928, 'ShaderNative.TNativeDefinitionDocument.LoadFile': 9015500, 'ShaderNative.TNativeDefinitionDocument.Count': 9015452, 'ShaderNative.TNativeDefinitionDocument.Item': 9015460, 'System.@LStrAsg': 4215892, 'System.@LStrArrayClr': 4215844, 'System.@LStrClr': 4215808, 'System.@HandleFinally': 4214044, 'System.TObject.Free': 4212084, 'HDRNative.ReadText': 9005996, 'HDRNative.ReadSingle': 9005852, 'HDRNative.ReadInteger': 9005708, 'HDRNative.ReadBoolean': 9004980, 'HDRNative.ReadColor4': 9006292, 'HDRNative.ReadColor3': 9008372, 'HDRNative.MakeColor4Reversed': 4858344, 'HDRNative.NativeSetGammaTextureName': 6117100, 'PropertyNative.ReadText': 9005996, 'PropertyNative.ReadSingle': 9005852, 'PropertyNative.ReadInteger': 9005708, 'PropertyNative.ReadBoolean': 9004980, 'PropertyNative.ReadWord': 9006592}


def settings(m):
    cfg = copy.deepcopy(m['pascal'])
    for key in ['compiler', 'library_directory']:
        cfg[key] = str((D/'recovered'/cfg[key]).resolve())
    for key in ['libraries', 'compiler_support']:
        for row in cfg.get(key, []): row['path'] = str((D/'recovered'/row['path']).resolve())
    cfg.update(compiler_profile=base.carrier_compile.PROFILE, source_directory=UNIT,
               entry_point='RenderSettingsProbe.dpr', output_image='RenderSettingsProbe.dll')
    return cfg


def bound(pe, at, upper, spec, finally_handler):
    assert spec['bounds'] == 'ordinary'
    return bitset_finally.bounded(pe, at, upper, finally_handler)


def run():
    n, index, m, pins = base.p.inputs(); cfg = settings(m)
    out = Path(tempfile.mkdtemp(prefix='c3-render62-'))
    shutil.copytree(D/'recovered'/UNIT, out/UNIT, ignore=shutil.ignore_patterns('build', '__pycache__'))
    c = base.carrier_compile.compile_carrier(out, cfg)
    text = (out/UNIT/'build/RenderSettingsProbe.map').read_text()
    entries = base.b.b.b.map_entries(text, c); names = {}
    for row in entries: names.setdefault(row['symbol'], row['address'])
    symbols = {}
    for unit in ['ShaderResources','HDRParameters','ScenePropertySchemas']:symbols.update(code_symbols(text,c,unit,allow_methods=True))
    catalog = json.loads((D/'reference/library_matches.json').read_bytes())
    cn = {canonical(k): v for k, v in names.items()}
    bindings = {cn[canonical(row['symbol'])]: int(row['address'], 16)
                for row in catalog['matches'] + catalog['identities'] if canonical(row['symbol']) in cn}
    bindings.update({names[k]: v for k, v in {**TARGETS, **RTL}.items() if k in names})
    cv,=base.meta.vmts(c,'TNativeDefinitionDocument');nv,=base.meta.vmts(n,'TOSWParserEx')
    assert int.from_bytes(image_bytes(c,cv-40,4),'little')==int.from_bytes(image_bytes(n,nv-40,4),'little')==16
    bindings[cv-76]=nv-76;constants=[];default_evidence=[]
    for row in read('hdr-defaults.json')['vector_defaults']:
        ptr=names['HDRNative.'+row['name']];value=bytes.fromhex(row['hex'])
        assert image_bytes(c,ptr,row['size'])==image_bytes(n,row['native_data'],row['size'])==value
        assert relocation_types(n).get(row['native_slot'])==3 and int.from_bytes(image_bytes(n,row['native_slot'],4),'little')==row['native_data']
        cells=[a for a,t in relocation_types(c).items()if t==3 and int.from_bytes(image_bytes(c,a,4),'little')==ptr and not c.get_section_by_rva(a-c.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000]
        slot,=cells;bindings[slot]=row['native_slot'];bindings[ptr]=row['native_data']
        lo,hi=min(slot,ptr),max(slot+4,ptr+row['size'])
        assert hi-lo<=512 and not c.get_section_by_rva(lo-c.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000
        constants.append(dict(symbol=row['name'],compiled_va=lo,native_va=row['native_data'],size=hi-lo,hex=image_bytes(c,lo,hi-lo).hex(),pointer_cell=slot,payload=ptr,payload_size=row['size']))
        default_evidence.append(dict(row,compiled_pointer_cell=slot,compiled_payload=ptr,reference_cell_HIGHLOW=True,complete_typed_vector_equal=True))
    native_starts = sorted({q['ea'] for q in index['snapshot']['functions']} | set(TARGETS.values()))
    rows = []
    for spec in API:
        label, va = spec['symbol'], spec['va']; at = names[label]
        upper = native_bounds.upper(n,va,index,0x404d1c)
        raw, ng = bound(n, va, upper, spec, 0x404d1c)
        code, graph = bound(c, at, symbols[at]['upper_bound'], spec, names['System.@HandleFinally'])
        spans = []
        patches = base.p.prove_body(code, at, c, raw, va, n, bindings, finally_handlers=[0x404d1c])
        for patch in patches:
            owner=next((q for q in constants if patch['compiled_target']==q['pointer_cell']),None)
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
    print('render62', len(rows), 'indexed', sum(q['indexed_bytes'] for q in rows), 'full', sum(q['size'] for q in rows), flush=True)
    return dict(functions=rows, constants=constants, classes=classes, native_boundaries=boundary, default_vectors=default_evidence,
                pins={k:v for k,v in pins.items() if k != 'manifest_sha256'}), c, n, index, names, bindings, out, cfg


if __name__ == '__main__':
    r, *_ = run()
    (ROOT/'.local/render62-draft.json').write_text(json.dumps(r, indent=2, default=vars)+'\n')
