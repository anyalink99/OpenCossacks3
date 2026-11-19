"""Recompile the manifest consumers of both terrain cell declarations in isolation."""
import copy
import hashlib
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
from time import perf_counter


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
RECOVERED = ROOT/'decomp/recovered'
sys.path[:0] = [str(ROOT/'tools'),str(ROOT/'decomp/toolchain/c3')]
from recovery_declaration import emit
import fixed_image_save_closure as backend

DECLARERS = {'pascal-save-extensions/C3TerrainArchive.pas','pascal-save-state/C3TerrainTypes.pas'}
OLD = b'TCell=packed record A,B,C:Integer;Dirty:Boolean;end;'


def digest(data):
    return hashlib.sha256(data).hexdigest()


def setup(project,layer,mode,shape):
    cfg = copy.deepcopy(layer)
    for directory in [cfg['source_directory'],*cfg.get('unit_directories',[])]:
        (project/directory).mkdir(parents=True,exist_ok=True)
    shared = project/'shared'
    shared.mkdir()
    unit = shared/'TerrainCellShape.pas'
    if mode == 'shared_unit':
        unit.write_text('unit TerrainCellShape;\ninterface\ntype\n'+shape+'\nimplementation\nend.\n')
        cfg.setdefault('unit_directories',[]).append('shared')
    if mode in ('shared_include','narrowed'):
        (shared/'TerrainCell.inc').write_text(shape)
    edits = {}
    for src in cfg['sources']:
        rel = src['path']
        raw = (RECOVERED/rel).read_bytes()
        assert digest(raw) == src['sha256'], rel
        if rel in DECLARERS and mode != 'original':
            assert raw.count(OLD) == 1
            if mode == 'shared_unit':
                assert raw.count(b'interface') == 1
                if b'uses Classes,SysUtils,C3StateHelpers;' in raw:
                    raw = raw.replace(b'uses Classes,SysUtils,C3StateHelpers;',b'uses Classes,SysUtils,C3StateHelpers,TerrainCellShape;')
                else:
                    raw = raw.replace(b'interface',b'interface\r\nuses TerrainCellShape;')
                replacement = b'TCell = TerrainCellShape.TCell;'
            elif mode in ('shared_include','narrowed'):
                replacement = b'{$I ..\\shared\\TerrainCell.inc}'
            else:
                replacement = shape.encode('ascii')
            raw = raw.replace(OLD,replacement)
            src['sha256'] = digest(raw)
            edits[rel] = src['sha256']
        dest = project/rel
        dest.parent.mkdir(parents=True,exist_ok=True)
        dest.write_bytes(raw)
    for dep in shared.iterdir():
        cfg['sources'].append(dict(path=dep.relative_to(project).as_posix(),sha256=digest(dep.read_bytes())))
    for key in ('compiler','library_directory'):
        cfg[key] = str(RECOVERED/cfg[key])
    for item in [*cfg['compiler_support'],*cfg['libraries']]:
        item['path'] = str(RECOVERED/item['path'])
    return cfg,edits


def field_layout(project,cfg,rel):
    unit = Path(rel).stem
    directory = project/cfg['source_directory']
    probe = directory/'CellProbe.dpr'
    # Each exported constant comes from the real declaration as seen by DCC in
    # this carrier. Inspect the return instructions without running game code.
    terms = {'Total': 'SizeOf('+unit+'.TCell)'}
    for field in ('A','B','C','Dirty'):
        ref = unit+'.PCell(nil)^.'+field
        terms['Offset'+field] = 'Integer(@'+ref+')'
        terms['Width'+field] = 'SizeOf('+ref+')'
    path = '..\\'+rel.replace('/','\\')
    src = ["library CellProbe;",f"uses {unit} in '{path}';"]
    src.extend(f'function {name}: Integer; begin Result := {term}; end;' for name,term in terms.items())
    src.extend(['exports '+', '.join(terms)+';', 'begin end.'])
    probe.write_text('\n'.join(src))
    pe = backend.compile_pascal(project,{**cfg,'entry_point':probe.name,'output_image':'CellProbe.dll'})
    result = {}
    for name in terms:
        va = backend.exported_body(pe,name)
        code = pe.get_data(va-pe.OPTIONAL_HEADER.ImageBase,6)
        if code[:3] in (b'\x33\xc0\xc3', b'\x31\xc0\xc3'):
            result[name] = 0
        elif code[0]==0xb8 and code[5]==0xc3:
            result[name] = int.from_bytes(code[1:5],'little')
        elif code[:4] == b'\x33\xc0\x83\xc0' and code[5]==0xc3:
            result[name] = int.from_bytes(code[4:5],'little',signed=True)
        else:
            raise ValueError(f'Unrecognized Delphi constant getter {name}: {code.hex()}')
    return result


def run():
    if not __debug__:
        raise RuntimeError('Strict replay and layout checks require assertions')
    manifest = json.loads((RECOVERED/'project.json').read_bytes())
    layers = [x for x in backend.pascal_sets(manifest) if DECLARERS.intersection(s['path'] for s in x['sources'])]
    assert {x['module'] for x in layers} == {'save-replay-08','save-replay-13','save-replay-37-tail','save-replay-38-closure'}
    native = (ROOT/'decomp/game/cossacks.exe').read_bytes()
    assert digest(native) == backend.TARGET
    shape = emit(json.loads((HERE/'declarations.json').read_bytes())['TCell'])
    results = {}
    expected = dict(Total=13,OffsetA=0,WidthA=4,OffsetB=4,WidthB=4,OffsetC=8,WidthC=4,
                    OffsetDirty=12,WidthDirty=1)
    for mode in ('original','declaration_only','shared_unit','shared_include','narrowed'):
        records = {}
        for layer in layers:
            with TemporaryDirectory(dir=ROOT/'.local') as tmp:
                project = Path(tmp)
                text = shape.replace('A, B, C: Integer;', 'A, B, C: SmallInt;') if mode=='narrowed' else shape
                cfg,edits = setup(project,layer,mode,text)
                start = perf_counter()
                image = bytearray(native)
                scoped = dict(pascal_layers=[cfg], image_base=manifest['image_base'], chunks=[],
                              coverage=manifest['coverage'])
                try:
                    stats = backend.apply_pascal(project,scoped,image,False)
                except (ValueError,RuntimeError) as exc:
                    if mode not in ('narrowed','shared_unit'):
                        raise
                    # Keep a failed consolidation visible. A compilation failure cannot
                    # count as the negative body-proof control.
                    reason = str(exc)
                    if mode=='narrowed' and 'compilation failed' in reason.lower():
                        raise
                    records[layer['module']] = dict(refused=reason[:300],seconds=perf_counter()-start)
                else:
                    assert image == native and stats['pascal_recompiled_bodies'] == len(cfg['functions'])
                    records[layer['module']] = dict(bodies=stats['pascal_recompiled_bodies'],
                        bytes=stats['pascal_recompiled_bytes'],actual_source_hashes=edits,seconds=perf_counter()-start)
                layouts = {rel:field_layout(project,cfg,rel)
                           for rel in sorted(DECLARERS.intersection(x['path'] for x in layer['sources']))}
                records[layer['module']]['layouts'] = layouts
                assert all((layout == expected) == (mode != 'narrowed') for layout in layouts.values())
            print(mode,layer['module'],records[layer['module']].get('refused','passed'),flush=True)
        results[mode] = records
    assert any('refused' in r for r in results['narrowed'].values())
    return results


if __name__ == '__main__':
    (HERE/'terrain-results.json').write_text(json.dumps(run(),indent=2)+'\n')
