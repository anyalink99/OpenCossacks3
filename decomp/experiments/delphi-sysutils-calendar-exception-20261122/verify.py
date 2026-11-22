"""Fresh Delphi SysUtils source evidence for two exact stock-slot replacements."""
import argparse
from functools import partial
import importlib.util
import json
from pathlib import Path
import sys
from tempfile import mkdtemp
from types import SimpleNamespace


HERE = Path(__file__).resolve().parent
EXP = HERE.parent
D = EXP.parent
HISTORICAL = EXP / 'fast-sysutils-106'
MODULE = HERE.name


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def read(path):
    return json.loads(path.read_bytes())


def verify(freeze=False):
    if sys.flags.optimize:
        raise RuntimeError('SysUtils proof requires enabled assertions')
    sys.path.insert(0, str(HISTORICAL))
    old = load('_historic_sysutils_verifier', HISTORICAL / 'verify.py')
    syntax = load('_sysutils_source_syntax', EXP / 'rtl-probe123-batch-20261120/verify.py')
    source_owner = load('_sysutils_map_lines', EXP / 'delphi-system-editable-runtime-20261121/source_owner.py')
    from address_link import replay_link, sha

    for path, digest in read(HISTORICAL / 'inputs-sha256.json').items():
        assert sha((D / path).read_bytes()) == digest, path
    # The guarded compiler aliases only paths owned by this checkout.
    scratch = D.parent / '.local'
    scratch.mkdir(exist_ok=True)
    old.build.tempfile = SimpleNamespace(mkdtemp=partial(mkdtemp, dir=scratch),
                                         gettempdir=lambda: str(scratch))
    fresh, compiled, native, index, _, _, directory, _ = old.build.run()
    try:
        frozen = read(HISTORICAL / 'proof.json')
        frozen_rows = {row['va']: row for row in frozen['zero_credit_dependencies']}
        fresh_rows = {row['va']: row for row in fresh['zero_credit_dependencies']}
        carrier = D / 'recovered' / old.build.UNIT
        unit = carrier / 'SysUtils.pas'
        copied = directory / old.build.UNIT
        assert (copied / unit.name).read_bytes() == unit.read_bytes()
        text = (copied / 'build/RTLProbe106.map').read_text()
        map_entries = old.build.base.b.b.b.map_entries(text, compiled)
        entries = {row['symbol']: {m['address'] for m in map_entries
                   if m['segment'] == 1 and m['symbol'] == row['symbol']}
                   for row in read(HERE / 'cases.json')['targets']}
        lines = source_owner.line_table(text, compiled, unit.name)
        syntax_index = syntax.source_index(unit)
        manifest = read(D / 'recovered/project.json')
        layer, = [item for item in manifest['pascal_layers'] if item.get('module') == MODULE]
        assert layer['origin'] == 'recovered_pascal' and layer['source_directory'] == carrier.name
        results, installed = [], []
        for case in read(HERE / 'cases.json')['targets']:
            va, size, symbol = (case[key] for key in ('va', 'size', 'symbol'))
            row = fresh_rows[va]
            assert row == frozen_rows[va]
            assert row['size'] == row['indexed_bytes'] == size and row['symbol'] == symbol
            at = row['compiled_va']
            assert entries[symbol] == {at}
            source = syntax.source_owner(syntax_index, lines, symbol.casefold(), at, size)
            assert source['declaration'] == case['declaration'] and source['parent'] is None
            assert all(va <= ref['native_target'] < va + size for ref in row['patches'])
            assert row['code'] == row['native'] and row['native_chunks'] == [{'start': va, 'end': va + size}]
            assert [(chunk['start'], chunk['end']) for chunk in index['ranges'][str(va)]['chunks']] == [(va, va + size)]
            receipt = old.build.proof(row)
            assert replay_link(bytes.fromhex(row['code']), at, compiled, va, receipt) == bytes.fromhex(row['native'])
            owners = [fn for item in [manifest['pascal'], *manifest['pascal_layers']]
                      for fn in item['functions'] if fn['va'] < va + size and va < fn['va'] + fn['size']]
            assert len(owners) == 1 and owners[0] in layer['functions']
            fn, = owners
            assert fn['link_proof'] == receipt and fn['map_symbol'] == symbol
            assert fn['va'] == va and fn['size'] == fn['indexed_bytes'] == size
            assert fn['file_offset'] == native.get_offset_from_rva(va - manifest['image_base'])
            assert fn['baseline_sha256'] == row['native_sha256']
            installed.append(fn)
            results.append(dict(row, selected=True, status='full_pascal_exact', source=source))
        assert installed == layer['functions']
        report = dict(module=MODULE, accepted_count=len(results), functions=results,
                      full_native_bytes=184, indexed_bytes=184, outside_index_bytes=0,
                      sources=old.sources(), pins=fresh['pins'], source_edit_completed=False, runtime_tested=False)
        pins = [Path(__file__), HERE / 'cases.json', HISTORICAL / 'build.py', HISTORICAL / 'verify.py',
                HISTORICAL / 'proof.json', HISTORICAL / 'inputs-sha256.json',
                Path(syntax.__file__), Path(source_owner.__file__), unit, carrier / 'RTLProbe106.dpr']
        hashes = {path.relative_to(D).as_posix(): sha(path.read_bytes()) for path in pins}
        for name, data in [('proof.json', report), ('inputs-sha256.json', hashes)]:
            target = HERE / name
            if freeze:
                assert not target.exists()
                target.write_bytes(old.ENC(data))
            else:
                assert target.read_bytes() == old.ENC(data)
        print('2 exact Delphi Pascal bodies / 184 unique installed bytes')
    finally:
        old.build.cleanup(directory)


if __name__ == '__main__':
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument('--freeze', action='store_true')
    verify(cli.parse_args().freeze)
