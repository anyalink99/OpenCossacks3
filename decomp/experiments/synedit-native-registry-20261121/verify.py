"""Compile and verify the native strings and registry readers of the Pascal highlighter."""
import argparse
from copy import deepcopy
import importlib.util
from pathlib import Path
import re
import shutil
import sys
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PROJECT = ROOT / 'decomp/recovered'
OBSERVATION = HERE.parent / 'synedit-module-20261120'
sys.path.insert(0, str(OBSERVATION))
spec = importlib.util.spec_from_file_location('_synedit_module_observation', OBSERVATION/'verify.py')
observation = importlib.util.module_from_spec(spec)
spec.loader.exec_module(observation)

read = observation.read
save = observation.save
sha = observation.sha
image_bytes = observation.image_bytes
MODULE = HERE.name
SOURCE_LAYER = 'synedit-78'
CARRIER = 'pascal-synedit-registry-20261121'
STOCK = observation.history.UNIT
TARGETS = {
    0x8BFCC0: ('SynHighlighterPas.TSynPasSyn.EnumUserSettings', 152),
    0x8BFD7C: ('SynHighlighterPas.ReadDelphi2Or3', 190),
    0x8BFE74: ('SynHighlighterPas.ReadDelphi4OrMore', 140),
    0x8C03E4: ('SynHighlighterPas.TSynPasSyn.GetSampleSource', 17),
}
VARIANT = 'native-source'


def require(condition, message):
    if not condition:
        raise ValueError(message)


def layer_seed(manifest):
    seed, = [layer for layer in manifest['pascal_layers'] if layer.get('module') == SOURCE_LAYER]
    settings = observation.history.settings(manifest)
    for key in ('source_directory', 'unit_directories', 'compiler_profile', 'entry_point', 'output_image',
                'compiler_sha256'):
        require(seed[key] == settings[key], f'Compiler recipe differs at {key}')
    stock_inputs = {row['path']:row['sha256'] for row in seed['sources']}
    for name in ('SynProbe.dpr', 'upstream/SynHighlighterPas.pas'):
        path = f'{STOCK}/{name}'
        require(sha((PROJECT/path).read_bytes()) == stock_inputs.pop(path), f'Changed stock source {path}')
    for name in ('SynProbe.dpr', 'SynHighlighterPas.pas'):
        path = f'{CARRIER}/{name}'
        stock_inputs[path] = sha((PROJECT/path).read_bytes())
    layer = deepcopy(seed)
    layer.update(source_directory=CARRIER,
                 sources=[dict(path=path, sha256=digest) for path,digest in sorted(stock_inputs.items())])
    return layer


def input_hashes():
    pins = observation.proof_inputs()
    del pins['recovery/accepted.json']
    inputs = {key.removeprefix('decomp/'): value for key, value in pins.items()}
    for path in (Path(__file__).resolve(), OBSERVATION/'evidence.json'):
        inputs[path.relative_to(ROOT/'decomp').as_posix()] = sha(path.read_bytes())
    return inputs


def compile_sources(home, seed, manifest):
    for row in seed['sources']:
        path = row['path']
        target = home/path
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(PROJECT/path, target)
        require(sha(target.read_bytes()) == row['sha256'], f'Changed source input {path}')

    # Reproduce the independently established native variant before compiling
    # the committed source. This also checks that no unrelated code changed.
    stock_pas = home/STOCK/'upstream/SynHighlighterPas.pas'
    shutil.copyfile(PROJECT/STOCK/'upstream/SynHighlighterPas.pas', stock_pas)
    observation.source_variant(stock_pas, VARIANT)
    normalized = re.sub(rb'[ \t]+(?=\r?$)', b'', stock_pas.read_bytes(), flags=re.M)
    require(normalized == (home/CARRIER/stock_pas.name).read_bytes(), 'Native Pascal source differs')
    stock_pas.write_bytes(normalized)
    stock_dpr = (PROJECT/STOCK/'SynProbe.dpr').read_bytes()
    declared = stock_dpr.replace(
        b'SynHighlighterPas,SynEditSearch',
        b"SynHighlighterPas in 'SynHighlighterPas.pas',SynEditSearch")
    require(declared == (home/CARRIER/'SynProbe.dpr').read_bytes(), 'Unexpected new carrier source')

    # The scoped observer reads its source and compiler artifacts using
    # the historical directory layout. Copy artifacts after compilation.
    settings = observation.history.settings(manifest)
    settings.update(source_directory=CARRIER)
    stock_pas.unlink()
    compiled = observation.history.base.carrier_compile.compile_carrier(home, settings)
    stock_pas.write_bytes(normalized)
    shutil.copytree(home/CARRIER/'build', home/STOCK/'build')
    text = (home/CARRIER/'build/SynProbe.map').read_text()
    return compiled, text


def recover(home, native, index, manifest, pins):
    seed = layer_seed(manifest)
    compiled, text = compile_sources(home, seed, manifest)

    clean = dict(manifest, pascal_layers=[layer for layer in manifest['pascal_layers']
                 if layer.get('module') != MODULE])
    comparison = observation.inspect(home, compiled, text, native, index, clean, pins, VARIANT)
    selected = {row['va']:row for row in comparison['results'] if row.get('va') in TARGETS}
    require(selected.keys() == TARGETS.keys(), 'Fresh MAP does not contain every selected owner')
    ledger = read(ROOT/'recovery/accepted.json')['functions']
    witness = {row['va']:row for row in read(OBSERVATION/'evidence.json')['rows']
               if row['status']=='local_candidate'}
    report_path = (HERE/'proof.json').relative_to(ROOT).as_posix()
    installed = [(r['va'], r['va']+r['size']) for layer in [clean['pascal'], *clean['pascal_layers']]
                 for r in layer['functions']]
    source_dir = home/CARRIER
    admitted = []
    layer = deepcopy(seed)
    layer.update(module=MODULE, claim='Native Pascal highlighter registry readers and sample source.',
                 origin='recovered_pascal', functions=[])
    for va, (symbol, size) in sorted(TARGETS.items()):
        row = selected[va]
        proof = row['proof']
        end = va+size
        require(row['symbol']==symbol and proof['size']==size and row['owner']=='bound'
                and row['verdict']=='strict body replay', f'Unproved compiler/native owner {symbol}')
        raw = image_bytes(native, va, size)
        require(sha(raw)==proof['native_sha256']==witness[va]['native_sha256'], 'Native span changed')
        indexed = observation.overlay.indexed_owners(va, end, index)
        require(indexed is not None and not any(a<end and va<b for a,b in installed),
                f'Native or manifest owner overlaps {symbol}')
        require(all(old['va']==va and old['ranges']==[[va,end]] and report_path in old['proof_sources']
                    for old in ledger if any(a<end and va<b for a,b in old['ranges'])),
                f'Accepted ledger overlaps {symbol}')
        installed.append((va,end))
        unit, name = symbol.split('.',1)
        source = observation.overlay.declaration(source_dir, symbol)
        ca = proof['compiled_va']
        lines = [line for at,line in observation.history.scene.line_table(text,compiled,unit)
                 if ca <= at < ca+size]
        require(lines and min(lines) >= source['declaration_start'], 'Detailed MAP source span differs')
        link = observation.link_proof(proof)
        require(observation.overlay.ordinary_replay(compiled, dict(va=va,size=size), link)==raw,
                f'Production linker replay differs for {symbol}')
        # Store the original source span, the independently checked entry
        # identity and the inputs needed to reproduce its graph and replay.
        source.update(path=f"{CARRIER}/{source['file']}", map_first_line=min(lines))
        body = dict(proof, symbol=symbol, map_symbol=symbol, name=name,
                    source=source, owner_evidence=witness[va]['owner_evidence'],
                    indexed_bytes=indexed, outside_index_bytes=size-indexed,
                    native_chunks=index['ranges'].get(str(va),{}).get('chunks',[]),
                    status='full_pascal_exact')
        admitted.append(body)
        layer['functions'].append(dict(
            unit=unit, name=name, map_symbol=symbol, va=va, size=size, indexed_bytes=indexed,
            instructions=len(proof['instruction_sizes']), link_proof=link, baseline_sha256=sha(raw),
            file_offset=native.get_offset_from_rva(va-manifest['image_base']),
        ))
        print(symbol, size, 'bytes verified', flush=True)
    total = sum(row['size'] for row in admitted)
    indexed = sum(row['indexed_bytes'] for row in admitted)
    report = dict(module=MODULE, functions=admitted, accepted_count=len(admitted),
                  full_native_bytes=total, indexed_bytes=indexed, outside_index_bytes=total-indexed,
                  sources={row['path']:row['sha256'] for row in seed['sources']},
                  pins={key:value for key,value in pins.items() if key!='manifest_sha256'},
                  source_edit_completed=False, runtime_tested=False)
    return layer, report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true', help='Install freshly verified source bodies')
    args = parser.parse_args()
    archive = (ROOT/'.local'/('sr-'+uuid4().hex[:7])).resolve()
    archive.relative_to((ROOT/'.local').resolve())
    native, index, manifest, pins = observation.history.base.p.inputs()
    before = input_hashes()
    layer, report = recover(archive, native, index, manifest, pins)
    require(before == input_hashes(), 'Pinned verification inputs changed')
    prior = [item for item in manifest['pascal_layers'] if item.get('module') == MODULE]
    proof, receipt = HERE/'proof.json', HERE/'inputs-sha256.json'
    if args.install:
        require(not prior and not proof.exists() and not receipt.exists(), 'Batch already installed')
        manifest['pascal_layers'].append(layer)
        save(PROJECT/'project.json', manifest)
        save(proof, report)
        save(receipt, before)
    else:
        require(prior == [layer] and read(proof) == report and read(receipt) == before,
                'Fresh installed proof differs')


if __name__ == '__main__':
    main()
