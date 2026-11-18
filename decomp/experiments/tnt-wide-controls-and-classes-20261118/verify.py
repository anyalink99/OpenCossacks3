"""Prove groups of named methods from a pinned TNT or Delphi RTL carrier."""
import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
MULTI = HERE.parent / 'vcl-winapi-dispatch-20261118'
UNICODE = HERE.parent / 'unicode-menu-captions-20261118'
CLASSES = HERE.parent / 'fast-classes-141'

def load(name, path):
    spec = importlib.util.spec_from_file_location(name,path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module

multi = load('_tnt_method_groups',MULTI/'verify.py')
unicode = load('_tnt_menu_carrier',UNICODE/'verify.py')
D, ROOT, vcl, read, sha = multi.D, multi.ROOT, multi.vcl, multi.read, multi.sha
tnt = unicode.tnt


def carrier_contract(source_directory):
    if source_directory == tnt.UNIT:
        upstream = D/'recovered'/tnt.UNIT/'upstream.json'
        return tnt, UNICODE, upstream
    rtl = load('_rtl_classes_carrier',CLASSES/'build.py')
    assert source_directory == rtl.UNIT
    return rtl, CLASSES, None


def source_bodies(source):
    code = re.split(r'(?im)^implementation\s*$',source.read_text(encoding='latin1'))[1]
    heads = list(re.finditer(r'(?im)^(?:class\s+)?(?:procedure|function|constructor|destructor)\s+([\w.]+)',code))
    bodies = {}
    for i,m in enumerate(heads):
        upper = heads[i+1].start() if i+1 < len(heads) else len(code)
        bodies.setdefault(m[1],[]).append(code[m.start():upper])
    return bodies


def main(here=HERE):
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence',type=Path)
    phase.add_argument('--freeze-install',action='store_true')
    args = parser.parse_args()
    contract_file = here/'contract.json'
    contract = read(contract_file)
    native,index,manifest,_ = vcl.base.p.inputs()
    metadata = multi.base.carrier.base.menu.routing.parent.metadata(native)
    batches = list(multi.native_batches(here,contract,native,index,manifest,metadata))
    if args.native_evidence:
        with args.native_evidence.open('xb') as out:
            out.write(vcl.ENC([row for _,rows in batches for row in rows]))
        return
    source_dir = contract['source_directory']
    carrier, carrier_proof, upstream = carrier_contract(source_dir)
    unit_dir = D/'recovered'/source_dir
    origin = read(upstream)['sources'] if upstream else None
    units = sorted({group['unit'] for group,_ in batches})
    seed, = [row for row in manifest['pascal_layers'] if row.get('module') == carrier.MODULE]
    pinned_units = {r['path']:r['sha256'] for r in seed['sources']}
    parsed = {}
    paths = {HERE/'verify.py',here/'verify.py',contract_file,
             MULTI/'inputs-sha256.json',carrier_proof/'inputs-sha256.json'}
    if upstream:
        paths.add(upstream)
    for unit in units:
        filename = unit+'.pas'
        source = unit_dir/filename
        digest = sha(source.read_bytes())
        assert digest == pinned_units[f'{source_dir}/{filename}']
        if origin:
            assert not origin[filename]['modified'] and digest == origin[filename]['sha256']
        else:
            original = D/'reference/delphi7/Source/Rtl/Common'/filename
            assert source.read_bytes() == original.read_bytes()
            paths.add(original)
        parsed[unit] = source_bodies(source)
        paths.add(source)
    for group,rows in batches:
        paths.update(ROOT/r['args'][1] for r in group['bindings'] if r['kind'] == 'historical')
        for row in rows:
            body, = parsed[group['unit']][row['method']]
            assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)

    inherited = {}
    for proof in (MULTI,carrier_proof):
        for path,digest in read(proof/'inputs-sha256.json').items():
            assert path not in inherited or inherited[path]==digest, path
            inherited[path]=digest
    def pins():
        for path,digest in inherited.items():
            assert sha((D/path).read_bytes())==digest,path
        return {**inherited,**{p.relative_to(D).as_posix():sha(p.read_bytes()) for p in paths}}
    before = pins()
    if not args.freeze_install:
        assert before==read(here/'inputs-sha256.json')
    archives = ROOT/'.local'/contract['module']
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-',dir=archives))
    shutil.copytree(unit_dir,out/source_dir,ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
    settings = carrier.settings(manifest)
    compiled = carrier.base.carrier_compile.compile_carrier(out,settings)
    for unit in units:
        assert any(path.stat().st_size > 1024 for path in out.rglob(unit+'.dcu'))
    map_text = (out/source_dir/'build'/Path(settings['entry_point']).with_suffix('.map')).read_text()
    report = multi.prove_batches(compiled,native,map_text,manifest,contract['module'],batches)
    assert report['matched_count']==len(contract['methods'])
    encoded = vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins()==before
    layer = multi.base.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=contract['module'],claim=contract['claim'])
    for row,body in zip(layer['functions'],report['functions']):
        row['unit']=body['unit']
    installed = [r for r in manifest['pascal_layers'] if r.get('module')==contract['module']]
    if args.freeze_install:
        assert not installed
        for filename,data in [('inputs-sha256.json',vcl.ENC(before)),('proof.json',encoded)]:
            with (here/filename).open('xb') as output:
                output.write(data)
        manifest['pascal_layers'].append(layer)
        (D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert installed==[json.loads(vcl.ENC(layer))]
        assert (here/'proof.json').read_bytes()==encoded
    print(json.dumps(dict(passed=True,bodies=report['matched_count'],bytes=report['full_native_bytes'],archive=str(out))))


if __name__=='__main__':
    main()
