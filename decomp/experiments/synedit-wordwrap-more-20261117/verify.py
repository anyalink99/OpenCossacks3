"""Fresh Pascal, MAP, CFG, ABI and exact replay proof for SynEdit word wrap."""
import argparse
import dataclasses
import importlib.util
import json
import re
import shutil
import sys
import tempfile
from pathlib import Path

if sys.flags.optimize:
    raise RuntimeError('Proof assertions must remain enabled')
EXP = Path(__file__).resolve().parent
D, ROOT = EXP.parents[1], EXP.parents[2]
sys.path.insert(0, str(D / 'toolchain/c3'))
spec = importlib.util.spec_from_file_location('synedit_prior_more', D / 'experiments/synedit-editing-20261115/verify.py')
v = importlib.util.module_from_spec(spec)
spec.loader.exec_module(v)
spec = importlib.util.spec_from_file_location('scene_class_cell_more', D / 'experiments/glscene-scene-batch-20261025/build.py')
scene = importlib.util.module_from_spec(spec)
spec.loader.exec_module(scene)
from address_link import address_fields, decode, image_bytes, prove_body, replay_link, sha
from fixed_image import compile_pascal
from graph_link import bounded_body, code_symbols
from library_batch import map_entries


def read(path):
    return json.loads(Path(path).read_bytes())


def encoded(value):
    return (json.dumps(value, indent=2, sort_keys=True) + '\n').encode()


def stable_report(report):
    """Ignore only Delphi's four-byte carrier placement choice after strict replay."""
    clone = json.loads(encoded(report))
    row, = [x for x in clone['functions'] if x['source'] == 'adapted']
    for key in ('compiled_va','code','compiled_sha256','compiled_graph','link_proof'):
        row.pop(key)
    for boundary in row['boundaries']:
        for key in ('compiled_va','compiled_cell','compiled_vmt'):
            boundary.pop(key,None)
    return clone


def inputs():
    paths = [EXP / 'selection.json', EXP / 'verify.py', EXP / 'install.py',
             D / 'experiments/synedit-editing-20261115/verify.py',
             D / 'experiments/synedit-editing-20261115/accepted-boundaries.json',
             D / 'experiments/synedit-editing-20261115/native-identities.map',
             D / 'experiments/glscene-scene-batch-20261025/build.py',
             D / 'reference/delphi_metadata.json']
    paths += [D / 'recovered' / p for p in v.sources()]
    paths += [p for p in (D / 'recovered/pascal-synedit-wordwrap-20261117').glob('*')
              if p.suffix.lower() in ('.pas','.dpr','.md') or p.name == '.gitattributes']
    return {p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in sorted(set(paths)) if p.is_file()}


def source_owner(symbol, at, size, text, pe, source_path):
    unit, method = symbol.split('.', 1)
    source = source_path.read_text(encoding='latin1')
    clean = re.sub(r'\{.*?\}|\(\*.*?\*\)|//[^\n]*', lambda m: '\n' * m[0].count('\n'), source, flags=re.S)
    impl = clean.lower().index('implementation')
    heads = list(re.finditer(r'(?im)^\s*(?:class\s+)?(?:procedure|function|constructor|destructor)\s+([\w.]+)', clean[impl:]))
    candidates = []
    for i, h in enumerate(heads):
        if h[1].lower() != method.lower():
            continue
        lo = impl + h.start()
        following = next((other for other in heads[i+1:] if len(other[1]) <= len(h[1])), None)
        hi = impl + following.start() if following else len(clean)
        piece = clean[lo:hi]
        if re.search(r'\bbegin\b', piece, re.I) and not re.search(r'\b(?:asm|assembler|external)\b', piece, re.I):
            candidates.append((clean.count('\n', 0, lo)+1, clean.count('\n', 0, hi)+1, piece))
    table = v.b.scene.line_table(text, pe, unit)
    owned = sorted({line for address, line in table if at <= address < at+size})
    matching = [(lo, hi, piece) for lo, hi, piece in candidates if owned and all(lo <= line < hi for line in owned)]
    assert len(matching) == 1, (symbol, owned, [(a,b) for a,b,_ in candidates])
    lo, hi, piece = matching[0]
    assert re.search(r'\bend\s*;', piece, re.I)
    return dict(file=source_path.relative_to(D / 'recovered').as_posix(), line_start=lo,
                line_end=hi, map_lines=owned, source_sha256=sha(source_path.read_bytes()))


def bound(name, ca, na, bindings, boundaries):
    assert ca not in bindings or bindings[ca] == na, name
    bindings[ca] = na
    boundaries.append(dict(kind='named_retained_service', symbol=name, compiled_va=ca,
                           native_va=na, source_credit=0))


def prove(frozen):
    selection = read(EXP / 'selection.json')
    native, index, manifest, pins = v.b.base.p.inputs()
    accepted = {r['va']: r for r in read(ROOT / 'recovery/accepted.json')['functions']}
    installed = {r['va']: r for layer in [manifest['pascal'], *manifest['pascal_layers']]
                 for r in layer['functions']}
    selected = {r['va'] for r in selection}
    assert len(selected) == len(selection) == 4
    original = D / 'recovered/pascal-synedit78/upstream/SynEditWordWrap.pas'
    adapted = D / 'recovered/pascal-synedit-wordwrap-20261117/SynEditWordWrap.pas'
    before = original.read_bytes()
    assert before.count(b'Owner of TSynWordWrapPlugin must be a TCustomSynEdit') == 1
    expected = before.replace(b'Owner of TSynWordWrapPlugin must be a TCustomSynEdit',
        b'TSynWordWrapPlugin must be owned by TCustomSynEdit')
    assert expected.count(b'unit SynEditWordWrap;\r\n') == 1
    expected = expected.replace(b'unit SynEditWordWrap;\r\n', b'unit SynEditWordWrap;\r\n{$C-}\r\n')
    assert adapted.read_bytes() == expected
    old_probe = (D/'recovered/pascal-synedit78/SynProbe.dpr').read_bytes()
    new_probe = (D/'recovered/pascal-synedit-wordwrap-20261117/SynProbe.dpr').read_bytes()
    assert old_probe.count(b'uses SynEdit,') == 1
    assert new_probe == old_probe.replace(b'uses SynEdit,', b'uses SynEditWordWrap,SynEdit,')
    rows = []
    # DCC32 can exit silently when nested validator snapshot paths exceed its
    # internal path buffer. The carrier inputs are copied from this snapshot.
    with tempfile.TemporaryDirectory(prefix='synedit-wordwrap-', dir=tempfile.gettempdir()) as temp:
        scratch = Path(temp)
        c, text, entries = v.compiler(scratch, manifest)
        carriers = {'original': (c, text, entries)}
        shutil.rmtree(scratch / v.b.UNIT / 'build')
        overlay = D / 'recovered/pascal-synedit-wordwrap-20261117'
        dest = scratch / overlay.name
        shutil.copytree(overlay, dest, ignore=shutil.ignore_patterns('build', '*.dcu', '*.drc'))
        cfg = v.b.settings(manifest)
        cfg['source_directory'] = overlay.name
        compile_pascal(scratch, cfg)
        pe = v.b.base.p.load_pe((dest / 'build/SynProbe.dll').read_bytes())
        overlay_text = (dest / 'build/SynProbe.map').read_text(errors='replace')
        carriers['adapted'] = (pe, overlay_text, map_entries(overlay_text, pe))
        names0, bindings0, spans0, evidence0, idr = v.binding_inventory(c, native, entries, text, manifest)
        for q in selection:
            symbol, va, size, kind = q['symbol'], q['va'], q['size'], q['source']
            pe, maptext, maprows = carriers[kind]
            names = {r['symbol']: r['address'] for r in maprows}
            at = names[symbol]
            syms = code_symbols(maptext, pe, symbol.split('.')[0], allow_methods=True)
            if symbol.endswith('.Create'):
                code, cg = v.b.ctor.constructor_body(pe, at, syms[at]['upper_bound'],
                    (names['System.@ClassCreate'], names['System.@AfterConstruction']))
                raw, ng = v.b.ctor.constructor_body(native, va, va+size, (0x4048EC, 0x404944))
                bindings, spans, boundaries = {}, [], []
                for service, nv in [('System.@ClassCreate',0x4048EC),('System.TObject.Create',0x404544),
                                    ('SysUtils.Exception.Create',0x410DD4),('System.@RaiseExcept',0x404D54),
                                    ('SynEditWordWrap.TSynWordWrapPlugin.Reset',0x8A9274),
                                    ('System.@AfterConstruction',0x404944)]:
                    bound(service, names[service], nv, bindings, boundaries)
                pairs = list(zip(address_fields(decode(code,at),at,pe), address_fields(decode(raw,va),va,native)))
                cells = [(a.target,b.target) for a,b in pairs if b.target == 0x40AF14]
                assert len(cells) == 1
                ca,na = cells[0]
                cv,nv = scene.pointer(pe,ca),scene.pointer(native,na)
                metadata = read(D/'reference/delphi_metadata.json')
                assert metadata['input_sha256'] == sha(native.__data__)
                found = [x for x in metadata['classes'] if x['name']=='Exception' and
                         x['vmt_header']==na and x['vmt']==nv and x['size']==12 and
                         x['parent_name']=='TObject']
                assert len(found)==1 and cv==ca+76 and nv==na+76
                assert scene.pointer(pe,cv-76)==cv and scene.pointer(native,nv-76)==nv
                assert scene.pointer(pe,cv-40)==scene.pointer(native,nv-40)==12
                for image,vmt in ((pe,cv),(native,nv)):
                    name_at=scene.pointer(image,vmt-44)
                    assert image_bytes(image,name_at,10)==b'\x09Exception'
                cell=dict(kind='native_exception_class_header',compiled_cell=ca,native_cell=na,
                          compiled_vmt=cv,native_vmt=nv,size=12,name='Exception',source_credit=0)
                bindings[cells[0][0]] = cells[0][1]
                boundaries.append(cell)
                source = adapted
            else:
                code, cg = bounded_body(pe, at, syms[at]['upper_bound'], profile='recovery')
                raw, ng = bounded_body(native, va, va+size, profile='recovery')
                bindings, spans, boundaries = dict(bindings0), list(spans0), []
                source = D / 'recovered/pascal-synedit78/upstream' / (symbol.split('.')[0]+'.pas')
                if symbol.endswith('.Reset'):
                    bound('SynEditWordWrap.TSynWordWrapPlugin.WrapLines',
                          names['SynEditWordWrap.TSynWordWrapPlugin.WrapLines'],0x8A95A4,bindings,boundaries)
                    bound('SynEdit.TCustomSynEdit.IdentChars',names['SynEdit.TCustomSynEdit.IdentChars'],
                          0x8BC400,bindings,boundaries)
                    bound('System.@SetSub',names['System.@SetSub'],0x403F88,bindings,boundaries)
                    sc, sn = (at+size+3)&~3, (va+size+3)&~3
                    assert image_bytes(pe,sc,32) == image_bytes(native,sn,32) == bytes([255])*32
                    assert '[#0..#255] - Editor.IdentChars' in source.read_text(encoding='latin1')
                    spans.append(dict(rebuilt=sc,native=sn,size=32))
                    boundaries.append(dict(kind='typed_set_literal',source='[#0..#255] - Editor.IdentChars',
                                           compiled_va=sc,native_va=sn,size=32,source_credit=0))
                elif symbol.endswith('.LinesInserted'):
                    bound('SynEditWordWrap.TSynWordWrapPlugin.ReWrapLine',
                          names['SynEditWordWrap.TSynWordWrapPlugin.ReWrapLine'],0x8A9310,bindings,boundaries)
                elif symbol.endswith('.SetWordWrap'):
                    bound('SynEditWordWrap.TSynWordWrapPlugin.Create',
                          names['SynEditWordWrap.TSynWordWrapPlugin.Create'],0x8A8DEC,bindings,boundaries)
                    bound('SynEdit.TCustomSynEdit.EnsureCursorPosVisible',
                          names['SynEdit.TCustomSynEdit.EnsureCursorPosVisible'],0x8B5574,bindings,boundaries)
                    pairs = list(zip(address_fields(decode(code,at),at,pe), address_fields(decode(raw,va),va,native)))
                    cells = [(a.target,b.target) for a,b in pairs if b.target == 0x8A8CD8]
                    assert len(cells) == 1
                    cell = scene.class_cell(pe,cells[0][0],native,cells[0][1])
                    assert cell and cell['native_class']['name'] == 'TSynWordWrapPlugin'
                    assert cell['native_class']['instance_size'] == 76
                    bindings[cells[0][0]] = cells[0][1]
                    boundaries.append(cell)
            assert len(code) == len(raw) == size
            owner = source_owner(symbol,at,size,maptext,pe,source)
            patches = prove_body(code,at,pe,raw,va,native,bindings,spans=spans)
            link = dict(schema=1,native_va=va,compiled_va=at,size=size,
                        compiled_sha256=sha(code),native_sha256=sha(raw),
                        instruction_sizes=[i.size for i in decode(code,at)],patches=patches,
                        compiled_finally_handlers=[])
            assert replay_link(code,at,pe,va,link) == raw
            chunks = index['ranges'][str(va)]['chunks']
            indexed = sum(max(0,min(va+size,ch['end'])-max(va,ch['start'])) for ch in chunks)
            assert indexed == size, (symbol,indexed,size)
            assert va not in accepted if frozen else va in accepted
            assert va not in installed if frozen else va in installed
            rows.append(dict(symbol=symbol,name=symbol.split('.',1)[1],map_symbol=symbol,
                             va=va,size=size,indexed_bytes=indexed,compiled_va=at,
                             source=kind,source_owner=owner,code=code.hex(),native=raw.hex(),
                             compiled_sha256=sha(code),native_sha256=sha(raw),
                             compiled_graph=cg if isinstance(cg,dict) else [dataclasses.asdict(x) for x in cg],
                             native_graph=ng if isinstance(ng,dict) else [dataclasses.asdict(x) for x in ng],
                             boundaries=boundaries,link_proof=link,status='full_pascal_exact'))
    rows.sort(key=lambda x:x['va'])
    intervals = [(r['va'],r['va']+r['size']) for r in rows]
    assert all(a[1] <= b[0] for a,b in zip(intervals,intervals[1:]))
    assert all(not any(a < hi and lo < b for a,b in intervals for lo,hi in r['ranges'])
               for r in accepted.values() if r['va'] not in selected)
    assert all(not any(a < r['va']+r['size'] and r['va'] < b for a,b in intervals)
               for r in installed.values() if r['va'] not in selected)
    return json.loads(encoded(dict(schema=1,module='synedit-wordwrap-more-20261117',functions=rows,
                 indexed_bytes=sum(r['indexed_bytes'] for r in rows),full_native_bytes=sum(r['size'] for r in rows),
                 pins={k:value for k,value in pins.items() if k!='manifest_sha256'},
                 inputs=inputs(),source_edit_tested=False,runtime_tested=False)))


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--freeze',action='store_true')
    parser.add_argument('--refresh-uncommitted',action='store_true')
    args=parser.parse_args()
    before=inputs()
    assert not (args.freeze and args.refresh_uncommitted)
    if not (args.freeze or args.refresh_uncommitted):
        assert before == read(EXP/'inputs-sha256.json')
    report=prove(args.freeze)
    assert inputs()==before
    assert len(report['functions'])==4 and report['indexed_bytes']==619
    if args.freeze:
        assert not (EXP/'proof.json').exists()
        (EXP/'proof.json').write_bytes(encoded(report))
        (EXP/'inputs-sha256.json').write_bytes(encoded(before))
    elif args.refresh_uncommitted:
        assert (EXP/'proof.json').exists()
        (EXP/'proof.json').write_bytes(encoded(report))
        (EXP/'inputs-sha256.json').write_bytes(encoded(before))
    else:
        assert stable_report(report)==stable_report(read(EXP/'proof.json'))
    print(json.dumps(dict(status='passed',functions=4,indexed_bytes=619)),flush=True)


if __name__=='__main__':
    main()
