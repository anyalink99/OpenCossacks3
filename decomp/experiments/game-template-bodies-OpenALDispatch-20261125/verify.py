"""Fresh proof, interval ownership and installed-layer check for the game template bodies.

    python decomp/experiments/game-template-bodies-OpenALDispatch-20261125/verify.py            # check
    python decomp/experiments/game-template-bodies-OpenALDispatch-20261125/verify.py --freeze   # first install only
"""
import argparse, copy, json, sys
from pathlib import Path
import build
from address_link import sha
EXP, D, ROOT, ENC = build.EXP, build.D, build.ROOT, build.ENC
COUNT, BYTES = 2, 1563
PROOF = 'decomp/experiments/game-template-bodies-OpenALDispatch-20261125/proof.json'


def sources():
    home = D / 'recovered' / build.UNIT
    return {p.relative_to(D / 'recovered').as_posix(): sha(p.read_bytes()) for p in sorted(home.iterdir()) if p.suffix in ('.pas', '.dpr')}


def inputs():
    """decomp-relative pins (checkpoint convention); tools/ checkers are covered by the tooling review."""
    paths = set(EXP.glob('*.py')) | set(EXP.glob('*.json')) - {EXP / 'proof.json', EXP / 'inputs-sha256.json'}
    paths |= {EXP / 'README.md', D / 'recovered' / build.UNIT / 'README.md'}
    paths.update(D / 'recovered' / p for p in sources())
    for module in list(sys.modules.values()):
        value = getattr(module, '__file__', None)
        if value:
            p = Path(value).resolve()
            if p.suffix == '.py' and p.is_relative_to(D.resolve()):
                paths.add(p)
    return {p.resolve().relative_to(D.resolve()).as_posix(): sha(p.read_bytes()) for p in sorted(paths)}


def ownership(report):
    rows = report['functions']
    spans = [(q['va'], q['va'] + q['size']) for q in rows]
    vas = {q['va'] for q in rows}
    assert len(vas) == len(rows) == COUNT and sum(q['size'] for q in rows) == BYTES
    overlaps = lambda lo, hi: any(lo < b and a < hi for a, b in spans)
    index = json.loads((D / 'reference/native_ranges.json').read_bytes())
    for k, q in index['ranges'].items():
        for part in q['chunks']:
            if overlaps(part['start'], part['end']):
                assert int(k) in vas, k
    m = json.loads((D / 'recovered/project.json').read_bytes())
    for layer in [m['pascal']] + m['pascal_layers']:
        if layer.get('module') not in (build.MODULE, build.MODULE + '-loader'):
            for q in layer.get('functions', []):
                assert not overlaps(q['va'], q['va'] + q['size']), hex(q['va'])
    for q in json.loads((ROOT / 'recovery/accepted.json').read_bytes())['functions']:
        if q['va'] in vas:
            assert all(s == PROOF or s.startswith('recovered/project.json:') for s in q['proof_sources'])
        else:
            for lo, hi in q['ranges']:
                assert not overlaps(lo, hi), hex(q['va'])


def install(report, n, write):
    p = D / 'recovered/project.json'
    m = json.loads(p.read_bytes())
    functions = [dict(name=q['name'], map_symbol=q['map_symbol'], unit=q['map_symbol'].split('.')[0], va=q['va'], size=q['size'],
                      indexed_bytes=q['indexed_bytes'], file_offset=n.get_offset_from_rva(q['va'] - m['image_base']),
                      baseline_sha256=q['native_sha256'], instructions=len(q['instruction_sizes']), link_proof=build.link_proof(q))
                 for q in report['functions']]
    layer = dict(copy.deepcopy(m['pascal']), module=build.MODULE, origin='recovered_pascal',
                 compiler_profile=build.base.base.carrier_compile.PROFILE, source_directory=build.UNIT, entry_point=build.ENTRY,
                 output_image=build.IMAGE, functions=functions, sources=[dict(path=k, sha256=v) for k, v in sorted(sources().items())])
    layer.pop('skipped', None)
    layer.pop('unit_directories', None)
    layer['claim'] = 'Exact game routines written from shape templates over declared native call boundaries; edited behavior pending'
    resolver, loader = functions
    assert 'cfg_profile' not in resolver['link_proof']
    assert loader['link_proof']['cfg_profile'] == 'd7-except-multiframe-stack-v2'
    layers = [dict(layer, functions=[resolver]), dict(layer, module=build.MODULE + '-loader', functions=[loader])]
    old = [q for q in m['pascal_layers'] if q.get('module') in (build.MODULE, build.MODULE + '-loader')]
    if write:
        assert not old
        m['pascal_layers'].extend(layers)
        p.write_bytes((json.dumps(m, indent=2) + '\n').encode())
    else:
        assert old == json.loads(ENC(layers))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--freeze', action='store_true')
    args = parser.parse_args()
    before = inputs()
    report, n = build.run()
    ownership(report)
    after = inputs()
    assert all(after[k] == v for k, v in before.items())
    if not args.freeze:
        pinned = json.loads((EXP / 'inputs-sha256.json').read_bytes())
        assert all(sha((D / k).read_bytes()) == v for k, v in pinned.items())
        assert {k for k in after if k.startswith(('toolchain/', 'experiments/game-template-bodies-OpenALDispatch-20261125/', 'recovered/'))} <= set(pinned)
    report.update(sources=sources(), accepted_count=COUNT, indexed_bytes=sum(q['indexed_bytes'] for q in report['functions']), full_native_bytes=BYTES,
                  outside_index_bytes=sum(q['outside_index_bytes'] for q in report['functions']),
                  source_edit_completed=False, behavior_tested=False, full_image_tested=False)
    report = json.loads(ENC(report))
    if args.freeze:
        assert not (EXP / 'proof.json').exists()
        install(report, n, True)
        (EXP / 'proof.json').write_bytes(ENC(report))
        (EXP / 'inputs-sha256.json').write_bytes(ENC(after))
    else:
        install(report, n, False)
        assert json.loads((EXP / 'proof.json').read_bytes()) == report
    print(json.dumps(dict(passed=True, functions=COUNT, bytes=BYTES, behavior_tested=False)), flush=True)


if __name__ == '__main__':
    main()
