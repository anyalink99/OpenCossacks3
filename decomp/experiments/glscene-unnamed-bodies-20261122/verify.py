"""Fresh proof, interval ownership and installed-layer check for the GLScene unnamed-entry bodies.

    python decomp/experiments/glscene-unnamed-bodies-20261122/verify.py            # check
    python decomp/experiments/glscene-unnamed-bodies-20261122/verify.py --freeze   # first install only
"""
import argparse, copy, json, sys
from pathlib import Path
import build
from address_link import sha
EXP, D, ROOT, ENC = build.EXP, build.D, build.ROOT, build.ENC
MODULE = 'glscene-unnamed-bodies-20261122'
COUNT, BYTES, INDEXED = 9, 1355, 1316
PROOF = 'decomp/experiments/glscene-unnamed-bodies-20261122/proof.json'


def inputs():
    paths = set(EXP.glob('*.py')) | set(EXP.glob('*.json')) - {EXP / 'proof.json', EXP / 'inputs-sha256.json'}
    paths.add(EXP / 'README.md')
    for module in list(sys.modules.values()):
        value = getattr(module, '__file__', None)
        if value:
            p = Path(value).resolve()
            if p.suffix == '.py' and p.is_relative_to(D.resolve()):
                paths.add(p)
    # decomp-relative keys (checkpoint convention); tools/ checkers are covered by the tooling review.
    return {p.resolve().relative_to(D.resolve()).as_posix(): sha(p.read_bytes()) for p in sorted(paths)}


def ownership(report):
    rows = report['functions']
    spans = [(q['va'], q['va'] + q['size']) for q in rows]
    vas = {q['va'] for q in rows}
    assert len(vas) == len(rows) == COUNT and sum(q['size'] for q in rows) == BYTES
    assert sum(q['indexed_bytes'] for q in rows) == INDEXED
    overlaps = lambda lo, hi: any(lo < b and a < hi for a, b in spans)
    index = json.loads((D / 'reference/native_ranges.json').read_bytes())
    for k, q in index['ranges'].items():
        for part in q['chunks']:
            if overlaps(part['start'], part['end']):
                assert int(k) in vas, k
    m = json.loads((D / 'recovered/project.json').read_bytes())
    for layer in [m['pascal']] + m['pascal_layers']:
        if not str(layer.get('module', '')).startswith(MODULE):
            for q in layer.get('functions', []):
                assert not overlaps(q['va'], q['va'] + q['size']), hex(q['va'])
    for q in json.loads((ROOT / 'recovery/accepted.json').read_bytes())['functions']:
        if q['va'] in vas:
            assert set(q['proof_sources']) - {PROOF} <= {s for s in q['proof_sources'] if s.startswith('recovered/project.json:')}
        else:
            for lo, hi in q['ranges']:
                assert not overlaps(lo, hi), hex(q['va'])


def install(report, native, layers, write):
    p = D / 'recovered/project.json'
    m = json.loads(p.read_bytes())
    new = []
    for directory, (module, settings) in sorted(layers.items()):
        functions = []
        for q in report['functions']:
            if q['source_directory'] == directory:
                functions.append(dict(name=q['name'], map_symbol=q['map_symbol'], unit=q['map_symbol'].split('.')[0],
                                      va=q['va'], size=q['size'], indexed_bytes=q['indexed_bytes'],
                                      file_offset=native.get_offset_from_rva(q['va'] - m['image_base']),
                                      baseline_sha256=q['native_sha256'], instructions=len(q['instruction_sizes']),
                                      link_proof=build.link_proof(q)))
        layer = dict(copy.deepcopy(settings), module=f'{MODULE}-{len(new) + 1}', functions=functions,
                     claim='Exact GLScene bodies with anonymous native entries over declared call boundaries; edited behavior pending')
        new.append(json.loads(ENC(layer)))
    old = [q for q in m['pascal_layers'] if str(q.get('module', '')).startswith(MODULE)]
    if write:
        assert not old
        m['pascal_layers'] += new
        p.write_bytes((json.dumps(m, indent=2) + '\n').encode())
    else:
        assert old == new


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--freeze', action='store_true')
    args = parser.parse_args()
    before = inputs()
    report, native, layers = build.run()
    ownership(report)
    after = inputs()   # the build imports more checker modules lazily
    assert all(after[k] == v for k, v in before.items())
    if not args.freeze:
        # Every pin must still hold, and every loaded checker/experiment module must be pinned.
        # The checkpoint pipeline may have imported its own unrelated modules into this process.
        pinned = json.loads((EXP / 'inputs-sha256.json').read_bytes())
        assert all(sha((D / k).read_bytes()) == v for k, v in pinned.items())
        assert {k for k in after if k.startswith(('toolchain/', 'experiments/glscene-unnamed-bodies-20261122/'))} <= set(pinned)
    report.update(accepted_count=COUNT, full_native_bytes=BYTES, indexed_bytes=INDEXED, outside_index_bytes=BYTES - INDEXED,
                  source_edit_completed=False, behavior_tested=False, full_image_tested=False)
    report = json.loads(ENC(report))
    if args.freeze:
        assert not (EXP / 'proof.json').exists()
        install(report, native, layers, True)
        (EXP / 'proof.json').write_bytes(ENC(report))
        (EXP / 'inputs-sha256.json').write_bytes(ENC(inputs()))
    else:
        install(report, native, layers, False)
        assert json.loads((EXP / 'proof.json').read_bytes()) == report
    print(json.dumps(dict(passed=True, functions=COUNT, bytes=BYTES, indexed=INDEXED, behavior_tested=False)), flush=True)


if __name__ == '__main__':
    main()
