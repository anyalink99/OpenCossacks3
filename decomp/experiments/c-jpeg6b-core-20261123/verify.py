"""Fresh C compile, OMF replay proof, interval ownership and installed-layer check for the JPEG 6b core.

    python decomp/experiments/c-jpeg6b-core-20261123/verify.py            # check
    python decomp/experiments/c-jpeg6b-core-20261123/verify.py --freeze   # first install only

Needs Borland C++ 5.6 (C++Builder 6 Enterprise disk 1, `Install/program files/Borland/CBuilder6`)
under `.local/tools/bcb6/...` of this or an enclosing checkout, or COSSACKS_BCB6_ROOT.
"""
import argparse, json, sys
from pathlib import Path
import build
from address_link import sha
EXP, D, ROOT, ENC = build.EXP, build.D, build.ROOT, build.ENC
COUNT, BYTES = 290, 72740
PROOF = 'decomp/experiments/c-jpeg6b-core-20261123/proof.json'
INSTALLED = ('name', 'map_symbol', 'unit', 'section', 'va', 'size', 'indexed_bytes', 'file_offset',
             'baseline_sha256', 'instructions', 'link_proof')


def inputs():
    paths = {p for p in EXP.iterdir() if p.suffix in ('.py', '.json', '.md') and p.name not in ('proof.json', 'inputs-sha256.json')}
    paths |= {D / 'toolchain/c3/combined_source_install.py', D / 'experiments/jpeg-6b/source-inputs.json',
              D / 'recovered/pascal-fast-script-98aa/jpeg.pas'}
    paths |= {p for p in (D / 'recovered' / build.UNIT).iterdir() if p.is_file()}
    return {p.resolve().relative_to(D.resolve()).as_posix(): sha(p.read_bytes()) for p in sorted(paths)}


def ownership(report):
    rows = report['functions']
    spans = [(q['va'], q['va'] + q['size']) for q in rows]
    assert len({q['va'] for q in rows}) == len(rows) == COUNT and sum(q['size'] for q in rows) == BYTES
    assert all(a < b <= c for (a, b), (c, _) in zip(spans, spans[1:]))
    overlaps = lambda lo, hi: any(lo < b and a < hi for a, b in spans)
    m = json.loads((D / 'recovered/project.json').read_bytes())
    for layer in [m['pascal']] + m['pascal_layers']:
        if layer.get('module') != build.MODULE:
            for q in layer.get('functions', []):
                assert not overlaps(q['va'], q['va'] + q['size']), hex(q['va'])
    for q in json.loads((ROOT / 'recovery/accepted.json').read_bytes())['functions']:
        if PROOF not in q['proof_sources']:
            for lo, hi in q['ranges']:
                assert not overlaps(lo, hi), hex(q['va'])


def install(report, layer, write):
    p = D / 'recovered/project.json'
    m = json.loads(p.read_bytes())
    entry = dict(layer, functions=[{k: q[k] for k in INSTALLED} for q in report['functions']],
                 claim='IJG JPEG 6b C core compiled from source with Borland C++ 5.6 and linked at its native '
                       'addresses by OMF fixup replay; data section and jpeg.pas bridges remain owned elsewhere')
    old = [q for q in m['pascal_layers'] if q.get('module') == build.MODULE]
    if write:
        assert not old
        m['pascal_layers'].append(entry)
        p.write_bytes((json.dumps(m, indent=2) + '\n').encode())
    else:
        assert old == [json.loads(ENC(entry))]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--freeze', action='store_true')
    args = parser.parse_args()
    before = inputs()
    report, layer, _ = build.run()
    for q in report['functions']:
        q['status'] = 'full_c_exact'
    ownership(report)
    after = inputs()
    assert after == before
    if not args.freeze:
        pinned = json.loads((EXP / 'inputs-sha256.json').read_bytes())
        assert pinned == after
    report.update(accepted_count=COUNT, indexed_bytes=sum(q['indexed_bytes'] for q in report['functions']), full_native_bytes=BYTES,
                  source_edit_completed=False, behavior_tested=False, full_image_tested=False,
                  earlier_edit_demonstration='decomp/experiments/jpeg-6b/README.md')
    report = json.loads(ENC(report))
    if args.freeze:
        assert not (EXP / 'proof.json').exists()
        install(report, layer, True)
        (EXP / 'proof.json').write_bytes(ENC(report))
        (EXP / 'inputs-sha256.json').write_bytes(ENC(after))
    else:
        install(report, layer, False)
        assert json.loads((EXP / 'proof.json').read_bytes()) == report
    print(json.dumps(dict(passed=True, functions=COUNT, bytes=BYTES, behavior_tested=False)), flush=True)


if __name__ == '__main__':
    main()
