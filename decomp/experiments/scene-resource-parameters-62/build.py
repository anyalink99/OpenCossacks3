"""Fresh production Pascal/MAP/full CFG/SEH/relocation proof for scene_resource_parameters62."""
import sys, json, copy, shutil, tempfile, importlib.util
from pathlib import Path
if sys.flags.optimize: raise RuntimeError('SceneResourceParameters62 requires enabled assertions')
EXP = Path(__file__).resolve().parent; D = EXP.parents[1]; ROOT = D.parent
sp = importlib.util.spec_from_file_location('_scene_resource_parameters62_base58', D/'experiments/script-api-58/build.py')
base = importlib.util.module_from_spec(sp); sp.loader.exec_module(base)
sys.path.insert(0, str(EXP))
sys.path.append(str(D/'experiments/regex-62'))
import bitset_finally
sys.path.append(str(D/'experiments/render-settings-62'))
import native_bounds
from address_link import image_bytes, sha, decode, relocation_types
from graph_link import code_symbols
from rtl_catalog import canonical
UNIT = 'pascal-scene-resource-parameters'; MODULE = 'scene-resource-parameters-62'
read = lambda name: json.loads((EXP/name).read_bytes())
API = read('api.json'); TARGETS = read('targets.json')
RTL = {'ResourceNative.GetBrushMaterialLibraryFileName': 7682924, 'ResourceNative.SetBrushMaterialLibraryFileName': 7682948, 'ResourceNative.GetPFXMaterialLibraryFileName': 7683812, 'ResourceNative.SetPFXMaterialLibraryFileName': 7683836, 'ResourceNative.GetUserStateMachineFileName': 7683064, 'ResourceNative.SetUserStateMachineFileName': 7682960, 'ResourceNative.GetPHDRMaterialLibraryFileName': 7683848, 'ResourceNative.SetPHDRMaterialLibraryFileName': 7683884, 'ResourceNative.GetPHDRShaderLibFileName': 7684040, 'ResourceNative.SetPHDRShaderLibFileName': 7684076, 'ResourceNative.GetMapStateMachineFileName': 7660556, 'ResourceNative.SetMapStateMachineFileName': 7660420, 'ResourceNative.GetMapInitState': 7660668, 'ResourceNative.SetMapInitState': 7660584, 'ResourceNative.GetMapSaveState': 7660780, 'ResourceNative.SetMapSaveState': 7660696, 'ResourceNative.GetMapLoadState': 7660892, 'ResourceNative.SetMapLoadState': 7660808, 'ResourceNative.GetMapLoadFullState': 7661004, 'ResourceNative.SetMapLoadFullState': 7660920, 'ResourceNative.SetSelectionBrushFileName': 7682740, 'ResourceNative.SetStretchBrushFileName': 7682828, 'ResourceNative.SetArrowBrushFileName': 7682784, 'ResourceNative.SetCameraElasticFileName': 7682872, 'ResourceNative.SetLocaleTableFileName': 7683260, 'ResourceNative.SetWideTableFileName': 7683588, 'ResourceNative.SetLightShaderFileName': 7683752, 'ResourceNative.SetLocaleTableListFileName': 7683096, 'ResourceNative.SetWideTableListFileName': 7683424, 'ResourceNative.ReadText': 9005996, 'ResourceNative.ReadBoolean': 9004980, 'ResourceNative.GetScriptRoot': 7362884, 'ResourceNative.GetWorldContext': 7682104, 'ResourceNative.GetEnvironmentContext': 7682156, 'ResourceNative.ExecuteScriptFile': 7384224, 'ResourceNative.LoadTrackPoints': 8857484, 'ResourceNative.LoadAnimations': 8847544, 'ResourceNative.GetMapStateMachineStore': 7661044, 'ResourceNative.SetMapStateMachineStore': 7661032, 'ResourceNative.GetMapStackStore': 7661068, 'ResourceNative.SetMapStackStore': 7661056, 'ResourceNative.GetMapStateMachineReset': 7661092, 'ResourceNative.SetMapStateMachineReset': 7661080, 'ResourceNative.GetMapInfoStructStore': 7661120, 'ResourceNative.SetMapInfoStructStore': 7661104, 'ResourceNative.GetMapInfoStructReset': 7661152, 'ResourceNative.SetMapInfoStructReset': 7661136, 'ResourceNative.NameIndex': 8999768, 'ResourceNative.GetRuntimeContext': 7682060, 'ResourceNative.GetControllerContext': 7682092, 'ResourceNative.GetMapContext': 7661168, 'ResourceNative.GetUIContext': 7682080, 'ResourceNative.LoadCliffMaterials': 8720924, 'ResourceNative.LoadCliffBlocks': 8720772, 'ResourceNative.LoadWaterLibrary': 8724460, 'ResourceNative.LoadCoverManager': 5727904, 'ResourceNative.LoadBloomCollection': 6119936, 'ResourceNative.LoadTerrainLibrary': 8579400, 'ResourceNative.LoadSeasonLibrary': 5731148, 'ResourceNative.LoadRaces': 5713712, 'ResourceNative.LoadMaterials': 8850300, 'ResourceNative.LoadDecals': 8437916, 'ResourceNative.LoadEnvironment': 5890152, 'ResourceNative.LoadGUITextureLibrary': 5187292, 'ResourceNative.LoadButtons': 5761296, 'ResourceNative.LoadCursors': 5925268, 'ResourceNative.LoadFonts': 5916788, 'ResourceNative.LoadWideFonts': 5920448, 'ResourceNative.LoadProgressBars': 6146836, 'ResourceNative.LoadSoundManager': 8607044, 'ResourceNative.LoadSoundLibraries': 8790208, 'ResourceNative.LoadParticles': 7736548, 'ResourceNative.LoadParticleSources': 7740468, 'ResourceNative.LoadInterfaceMaterials': 8853136, 'ResourceNative.LoadActorRules': 5669800, 'ResourceNative.LoadActorLibrary': 5669040, 'ResourceNative.LoadMinimap': 7821684, 'ResourceNative.LoadBaseControl': 7793640, 'ResourceNative.LoadTileCollision': 6148992, 'ResourceNative.LoadAngleCollision': 6149628, 'ResourceNative.LoadPatterns': 7721424, 'ResourceNative.LoadTileSeasons': 6158032, 'ResourceNative.LoadDecalSets': 8416704, 'ResourceNative.LoadRiverDecals': 8419712, 'ResourceNative.LoadCastleTypes': 7644608, 'ResourceNative.LoadCastleVariations': 7646132, 'ResourceNative.LoadGeneratorGlobal': 7458300, 'ResourceNative.LoadGeneratorLocal': 7534936, 'ResourceNative.LoadGeneratorCover': 7542868, 'ResourceNative.LoadLightPatterns': 8298076, 'ResourceNative.LoadGlobalMapSettings': 7448268, 'ResourceNative.SetAmbientSoundName': 7656348, 'ResourceNative.SetVolumeSoundName': 7656408, 'ResourceNative.SetTerrainCliffs': 8578536, 'ResourceNative.SetTerrainMaterials': 8578524, 'ResourceNative.SetSeasonTerrain': 5730204, 'ResourceNative.SetRuntimeSeason': 7574120, 'ResourceNative.SetWorldDecals': 8440280, 'ResourceNative.LoadTileBlocks': 5523792, 'ResourceNative.GetSeasonValue': 5730192, 'ResourceNative.ApplyActorRules': 5670116, 'ResourceNative.FindProgressBar': 6147108, 'ResourceNative.FontAt': 5916768, 'ResourceNative.TNativeResourceDocument.Create': 9012928, 'ResourceNative.TNativeResourceDocument.LoadStream': 9015676, 'ResourceNative.TNativeResourceDocument.Item': 9015460, 'System.@LStrAsg': 4215892, 'System.@LStrCat3': 4216588, 'System.@LStrArrayClr': 4215844, 'System.@HandleFinally': 4214044, 'System.TObject.Free': 4212084, 'SysUtils.Trim': 4243768, 'ParameterNative.ReadText': 9005996, 'ParameterNative.ReadSingle': 9005852, 'ParameterNative.ReadInteger': 9005708, 'ParameterNative.ReadBoolean': 9004980, 'ParameterNative.FindChild': 9001464, 'ParameterNative.ResetTerrainStamp': 7688020, 'ParameterNative.DecodeSeason': 5728532, 'ParameterNative.LoadLocalZones': 7537436, 'ParameterNative.LoadCastleVariations': 7509124, 'ParameterNative.ClearNode': 9001080, 'ParameterNative.CopyNode': 9011824, 'ParameterNative.LoadQueries': 6167300, 'System.@LStrClr': 4215808, 'VectorParameterNative.ReadText': 9005996, 'VectorParameterNative.ReadSingle': 9005852, 'VectorParameterNative.ReadInteger': 9005708, 'VectorParameterNative.ReadBoolean': 9004980, 'VectorParameterNative.ReadFloat3': 9008372, 'VectorParameterNative.ReadFloat4': 9006292, 'SkyParameterNative.GetSceneContext': 7406120, 'SkyParameterNative.FindChild': 9001464, 'SkyParameterNative.TransformVector3': 8981800, 'SkyParameterNative.MakeFloat4Reversed': 4858344, 'SkyParameterNative.ClearLightSources': 8285836, 'SkyParameterNative.NodeCount': 9001392, 'SkyParameterNative.NodeItem': 9002332, 'SkyParameterNative.AddLightSource': 8285784, 'SkyParameterNative.NameIndex': 8999768, 'WaterParameterNative.ReadVector4': 9005268, 'WaterParameterNative.ReadVector2': 9008864, 'WaterParameterNative.MakeFloat4Reversed': 4858344, 'WaterParameterNative.MakeFloat2Reversed': 4858140, 'WaterParameterNative.ReadMultilineText': 9009808, 'WaterParameterNative.FindChild': 9001464, 'WaterParameterNative.LoadCustomUniforms': 8753220, 'WaterParameterNative.LoadWaterUniformNames': 8733592, 'WaterParameterNative.NameIndex': 8999768}


def settings(m):
    cfg = copy.deepcopy(m['pascal'])
    for key in ['compiler', 'library_directory']:
        cfg[key] = str((D/'recovered'/cfg[key]).resolve())
    for key in ['libraries', 'compiler_support']:
        for row in cfg.get(key, []): row['path'] = str((D/'recovered'/row['path']).resolve())
    cfg.update(compiler_profile=base.carrier_compile.PROFILE, source_directory=UNIT,
               entry_point='SceneResourceParametersProbe.dpr', output_image='SceneResourceParametersProbe.dll')
    return cfg


def bound(pe, at, upper, spec, finally_handler):
    assert spec['bounds'] == 'ordinary'
    return bitset_finally.bounded(pe, at, upper, finally_handler)


def pin_globals(c,n,names):
    globals=read('global-abi.json');by_value={}
    for at,kind in relocation_types(c).items():
        if kind==3 and not c.get_section_by_rva(at-c.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000:
            by_value.setdefault(int.from_bytes(image_bytes(c,at,4),'little'),[]).append(at)
    constants=[];evidence=[];bindings={}
    for row in globals:
        pointer=names[row['symbol']];cell,=by_value[pointer];native_cell=row['native_cell']
        assert relocation_types(c).get(cell)==relocation_types(n).get(native_cell)==3
        native_pointer=int.from_bytes(image_bytes(n,native_cell,4),'little')
        if 'native_variable'in row:assert native_pointer==row['native_variable']
        assert not c.get_section_by_rva(pointer-c.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000
        assert not n.get_section_by_rva(native_pointer-n.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000
        bindings[cell]=native_cell;bindings[pointer]=native_pointer
        lo,hi=cell,cell+4
        if row['kind']=='typed_vector':
            payload=bytes.fromhex(row['hex']);assert len(payload)==row['width']
            assert image_bytes(c,pointer,row['width'])==image_bytes(n,native_pointer,row['width'])==payload
            lo,hi=min(cell,pointer),max(cell+4,pointer+row['width'])
            assert c.get_section_by_rva(lo-c.OPTIONAL_HEADER.ImageBase)==c.get_section_by_rva(hi-1-c.OPTIONAL_HEADER.ImageBase)
            assert hi-lo<=65536
        constants.append(dict(symbol=row['symbol'],compiled_va=lo,native_va=native_pointer,size=hi-lo,hex=image_bytes(c,lo,hi-lo).hex(),pointer_cell=cell,payload=pointer,payload_size=row['width'],kind=row['kind']))
        evidence.append(dict(row,compiled_cell=cell,compiled_variable=pointer,native_variable=native_pointer,source_variable_installed=False,complete_typed_payload_verified=row['kind']=='typed_vector'))
    return constants,evidence,bindings


def run():
    n, index, m, pins = base.p.inputs(); cfg = settings(m)
    out = Path(tempfile.mkdtemp(prefix='c3-scene_resource_parameters62-'))
    shutil.copytree(D/'recovered'/UNIT, out/UNIT, ignore=shutil.ignore_patterns('build', '__pycache__'))
    c = base.carrier_compile.compile_carrier(out, cfg)
    text = (out/UNIT/'build/SceneResourceParametersProbe.map').read_text()
    entries = base.b.b.b.map_entries(text, c); names = {}
    for row in entries: names.setdefault(row['symbol'], row['address'])
    symbols = {}
    for unit in ['ResourceProfile','TerrainUIProfiles','MaterialPlacementProfiles','SkyParameters','WaterParameters']:symbols.update(code_symbols(text,c,unit,allow_methods=True))
    catalog = json.loads((D/'reference/library_matches.json').read_bytes())
    cn = {canonical(k): v for k, v in names.items()}
    bindings = {cn[canonical(row['symbol'])]: int(row['address'], 16)
                for row in catalog['matches'] + catalog['identities'] if canonical(row['symbol']) in cn}
    bindings.update({names[k]: v for k, v in {**TARGETS, **RTL}.items() if k in names})
    cv,=base.meta.vmts(c,'TNativeResourceDocument');nv,=base.meta.vmts(n,'TOSWParserEx')
    assert int.from_bytes(image_bytes(c,cv-40,4),'little')==int.from_bytes(image_bytes(n,nv-40,4),'little')==16
    bindings[cv-76]=nv-76;constants=[];default_evidence=[]
    constants,default_evidence,global_bindings=pin_globals(c,n,names)
    bindings.update(global_bindings)
    native_starts = sorted({q['ea'] for q in index['snapshot']['functions']} | set(TARGETS.values()))
    rows = []
    for spec in API:
        label, va = spec['symbol'], spec['va']; at = names[label]
        upper = native_bounds.upper(n,va,index,0x404d1c) if spec['native_has_finally'] else next(q['end']for q in index['snapshot']['functions']if q['ea']==va)
        raw, ng = bound(n, va, upper, spec, 0x404d1c)
        code, graph = bound(c, at, min(symbols[at]['upper_bound'],at+8192), spec, names['System.@HandleFinally'])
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
    print('scene_resource_parameters62', len(rows), 'indexed', sum(q['indexed_bytes'] for q in rows), 'full', sum(q['size'] for q in rows), flush=True)
    return dict(functions=rows, constants=constants, classes=classes, native_boundaries=boundary, native_global_ABI=default_evidence,
                pins={k:v for k,v in pins.items() if k != 'manifest_sha256'}), c, n, index, names, bindings, out, cfg


if __name__ == '__main__':
    r, *_ = run()
    (ROOT/'.local/scene_resource_parameters62-draft.json').write_text(json.dumps(r, indent=2, default=vars)+'\n')
